import type {
  CurriculumDataset,
  EEAtomicUnit,
  EECourse,
  EEModule,
  EEUnitProgress,
  SRSDueItem,
  SRSRating,
  UnitProgressStatus,
} from '@/types/curriculum';

/**
 * Canonical Technion EE Prep OS SM-2 spaced repetition ladder (in days):
 * 1d -> 3d -> 7d -> 14d -> 30d (scaled dynamically by ease factor afterwards).
 */
const SRS_LADDER_DAYS = [1, 3, 7, 14, 30];
const MIN_EASE_FACTOR = 1.3;
const MAX_EASE_FACTOR = 3.2;

function clamp(val: number, min: number, max: number): number {
  return Math.min(max, Math.max(min, val));
}

function nextLadderInterval(currentDays: number, easeFactor: number, stepJump = 1): number {
  if (currentDays <= 0) return SRS_LADDER_DAYS[0];
  const idx = SRS_LADDER_DAYS.findIndex((d) => d >= currentDays);
  if (idx === -1) {
    return Math.min(90, Math.round(currentDays * Math.max(1.4, easeFactor * 0.75)));
  }
  const targetIdx = idx + stepJump;
  if (targetIdx < SRS_LADDER_DAYS.length) {
    return SRS_LADDER_DAYS[targetIdx];
  }
  return Math.min(90, Math.round(currentDays * Math.max(1.5, easeFactor * 0.8)));
}

function addDaysIso(from: Date, days: number): string {
  return new Date(from.getTime() + days * 24 * 60 * 60 * 1000).toISOString();
}

/**
 * Computes normalized mastery score (0..100) combining unit completion,
 * Tier 1/2/3 completion flags, and latest verified submission performance.
 */
export function computeWeightedMasteryScore(params: {
  status: UnitProgressStatus;
  tier1_completed: boolean;
  tier2_completed: boolean;
  tier3_completed: boolean;
  submissionScore?: number;
  previousMastery?: number;
}): number {
  let base = params.status === 'completed' ? 40 : params.status === 'in_progress' ? 15 : 0;
  if (params.tier1_completed) base += 15;
  if (params.tier2_completed) base += 20;
  if (params.tier3_completed) base += 25;

  if (typeof params.submissionScore === 'number' && !Number.isNaN(params.submissionScore)) {
    // Blend structured tier completion with submission score while rewarding high exam performance
    const prev = params.previousMastery ?? 0;
    const blended = Math.round(0.65 * Math.max(base, prev) + 0.35 * params.submissionScore);
    return Number(clamp(Math.max(base, blended), 0, 100).toFixed(2));
  }

  return Number(clamp(base, 0, 100).toFixed(2));
}

/**
 * Maps an exercise submission score (0..100) to SM-2 recall quality q in [1..5].
 */
function scoreToSM2Quality(score: number): number {
  if (score >= 92) return 5;
  if (score >= 80) return 4;
  if (score >= 65) return 3;
  if (score >= 45) return 2;
  return 1;
}

/**
 * Updates SM-2 SRS fields (`srs_ease_factor`, `srs_interval_days`, `next_review_at`, `mastery_score`)
 * after completing a unit or submitting an exercise.
 */
export function computeNextSRSState(
  existing: Pick<
    EEUnitProgress,
    | 'status'
    | 'tier1_completed'
    | 'tier2_completed'
    | 'tier3_completed'
    | 'mastery_score'
    | 'srs_ease_factor'
    | 'srs_interval_days'
  >,
  outcome: {
    score?: number;
    passed?: boolean;
    completedUnit?: boolean;
  },
  now: Date = new Date()
): {
  mastery_score: number;
  srs_ease_factor: number;
  srs_interval_days: number;
  next_review_at: string;
} {
  const prevEase = clamp(Number(existing.srs_ease_factor || 2.5), MIN_EASE_FACTOR, MAX_EASE_FACTOR);
  const prevInterval = Math.max(0, Math.floor(existing.srs_interval_days || 0));

  const mastery_score = computeWeightedMasteryScore({
    status: existing.status,
    tier1_completed: existing.tier1_completed,
    tier2_completed: existing.tier2_completed,
    tier3_completed: existing.tier3_completed,
    submissionScore: outcome.score,
    previousMastery: existing.mastery_score,
  });

  // Determine effective SM-2 quality q
  const effectiveScore =
    typeof outcome.score === 'number'
      ? outcome.score
      : outcome.completedUnit
        ? Math.max(75, mastery_score)
        : mastery_score;
  const q = scoreToSM2Quality(effectiveScore);

  // Standard SM-2 ease adjustment: EF' = EF + (0.1 - (5-q)*(0.08 + (5-q)*0.02))
  const nextEase = Number(
    clamp(prevEase + (0.1 - (5 - q) * (0.08 + (5 - q) * 0.02)), MIN_EASE_FACTOR, MAX_EASE_FACTOR).toFixed(2)
  );

  let nextInterval: number;
  if (q < 3 || outcome.passed === false) {
    // Needs reinforcement soon
    nextInterval = 1;
  } else if (prevInterval === 0) {
    nextInterval = q >= 5 && existing.tier3_completed ? 3 : 1;
  } else {
    const jump = q >= 5 && mastery_score >= 85 ? 2 : 1;
    nextInterval = nextLadderInterval(prevInterval, nextEase, jump);
  }

  return {
    mastery_score,
    srs_ease_factor: nextEase,
    srs_interval_days: nextInterval,
    next_review_at: addDaysIso(now, nextInterval),
  };
}

/**
 * Applies an explicit learner self-rating ("hard" / "medium" / "easy") during SRS review.
 */
export function applyManualSRSRating(
  existing: EEUnitProgress,
  rating: SRSRating,
  now: Date = new Date()
): {
  mastery_score: number;
  srs_ease_factor: number;
  srs_interval_days: number;
  next_review_at: string;
} {
  const prevEase = clamp(Number(existing.srs_ease_factor || 2.5), MIN_EASE_FACTOR, MAX_EASE_FACTOR);
  const prevInterval = Math.max(0, Math.floor(existing.srs_interval_days || 0));
  const prevMastery = clamp(Number(existing.mastery_score || 0), 0, 100);

  if (rating === 'hard') {
    const nextEase = Number(clamp(prevEase - 0.2, MIN_EASE_FACTOR, MAX_EASE_FACTOR).toFixed(2));
    const nextInterval = 1;
    const mastery_score = Number(clamp(Math.max(25, prevMastery - 10), 0, 100).toFixed(2));
    return {
      mastery_score,
      srs_ease_factor: nextEase,
      srs_interval_days: nextInterval,
      next_review_at: addDaysIso(now, nextInterval),
    };
  }

  if (rating === 'medium') {
    const nextEase = Number(clamp(prevEase, MIN_EASE_FACTOR, MAX_EASE_FACTOR).toFixed(2));
    const nextInterval = nextLadderInterval(Math.max(1, prevInterval), nextEase, 1);
    const mastery_score = Number(clamp(Math.max(prevMastery, 70) + 5, 0, 100).toFixed(2));
    return {
      mastery_score,
      srs_ease_factor: nextEase,
      srs_interval_days: nextInterval,
      next_review_at: addDaysIso(now, nextInterval),
    };
  }

  // rating === 'easy'
  const nextEase = Number(clamp(prevEase + 0.15, MIN_EASE_FACTOR, MAX_EASE_FACTOR).toFixed(2));
  const nextInterval = nextLadderInterval(Math.max(3, prevInterval), nextEase, 1);
  const mastery_score = Number(clamp(Math.max(prevMastery, 80) + 10, 0, 100).toFixed(2));
  return {
    mastery_score,
    srs_ease_factor: nextEase,
    srs_interval_days: nextInterval,
    next_review_at: addDaysIso(now, nextInterval),
  };
}

/**
 * Selects all units needing spaced repetition review (`next_review_at <= now`)
 * or mastery reinforcement (`mastery_score < 70` among started/completed units).
 */
export function buildSRSDueQueue(
  dataset: CurriculumDataset,
  progressMap: Record<string, EEUnitProgress>,
  now: Date = new Date()
): SRSDueItem[] {
  const unitById = new Map<string, EEAtomicUnit>(dataset.atomicUnits.map((u) => [u.id, u]));
  const modById = new Map<string, EEModule>(dataset.modules.map((m) => [m.id, m]));
  const courseById = new Map<string, EECourse>(dataset.courses.map((c) => [c.id, c]));

  const items: SRSDueItem[] = [];
  const nowMs = now.getTime();

  for (const progress of Object.values(progressMap)) {
    if (progress.status === 'not_started') continue;
    const unit = unitById.get(progress.atomic_unit_id);
    if (!unit) continue;
    const mod = modById.get(unit.module_id);
    if (!mod) continue;
    const course = courseById.get(mod.course_id);
    if (!course) continue;

    const reviewMs = progress.next_review_at ? Date.parse(progress.next_review_at) : NaN;
    const isDue = !Number.isNaN(reviewMs) && reviewMs <= nowMs;
    const isLowMastery = Number(progress.mastery_score ?? 0) < 70;

    if (!isDue && !isLowMastery) continue;

    const overdueDays = isDue
      ? Math.max(0, Math.floor((nowMs - reviewMs) / (24 * 60 * 60 * 1000)))
      : 0;

    items.push({
      unit,
      module: mod,
      course,
      progress,
      reason: isDue ? 'due_review' : 'low_mastery',
      overdueDays,
    });
  }

  return items.sort((a, b) => {
    if (a.reason === 'due_review' && b.reason !== 'due_review') return -1;
    if (b.reason === 'due_review' && a.reason !== 'due_review') return 1;
    if (a.overdueDays !== b.overdueDays) return b.overdueDays - a.overdueDays;
    return Number(a.progress.mastery_score ?? 0) - Number(b.progress.mastery_score ?? 0);
  });
}

export function formatNextReviewHe(isoDate: string | null | undefined, now: Date = new Date()): string {
  if (!isoDate) return 'לא נקבע';
  const targetMs = Date.parse(isoDate);
  if (Number.isNaN(targetMs)) return 'לא נקבע';
  const diffDays = Math.ceil((targetMs - now.getTime()) / (24 * 60 * 60 * 1000));
  if (diffDays <= 0) return 'הגיע מועד החזרה היום';
  if (diffDays === 1) return 'בעוד יום 1';
  return `בעוד ${diffDays} ימים`;
}
