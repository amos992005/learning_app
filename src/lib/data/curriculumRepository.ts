import { DEFAULT_USER_KEY, getSupabaseClient } from '@/lib/supabase/client';
import { isStaticRuntime } from '@/lib/runtime/env';
import type {
  ActiveTab,
  CurriculumDataset,
  EEAtomicUnit,
  EECourse,
  EEExercise,
  EEModule,
  EEModuleDependency,
  EESubmission,
  EEUnitProgress,
  EEUserState,
  SyncSource,
  UnitProgressStatus,
} from '@/types/curriculum';

const LS_USER_STATE_KEY = 'ee_prep_os_user_state_v1';
const LS_UNIT_PROGRESS_KEY = 'ee_prep_os_unit_progress_v1';
const LS_SUBMISSIONS_KEY = 'ee_prep_os_submissions_v1';
const SUPABASE_TIMEOUT_MS = 5500;

function withTimeout<T>(promise: PromiseLike<T>, ms: number): Promise<T> {
  return new Promise<T>((resolve, reject) => {
    const timer = setTimeout(() => reject(new Error(`Supabase request timed out (${ms}ms)`)), ms);
    Promise.resolve(promise).then(
      (value) => {
        clearTimeout(timer);
        resolve(value);
      },
      (err) => {
        clearTimeout(timer);
        reject(err);
      }
    );
  });
}

export function readLocalUserState(fallback: EEUserState): EEUserState {
  if (typeof window === 'undefined') return fallback;
  try {
    const raw = window.localStorage.getItem(LS_USER_STATE_KEY);
    if (!raw) return fallback;
    return { ...fallback, ...(JSON.parse(raw) as Partial<EEUserState>) };
  } catch {
    return fallback;
  }
}

export function writeLocalUserState(state: EEUserState): void {
  if (typeof window === 'undefined') return;
  try {
    window.localStorage.setItem(LS_USER_STATE_KEY, JSON.stringify(state));
  } catch {
    // Ignore quota errors
  }
}

export function readLocalUnitProgress(): Record<string, EEUnitProgress> {
  if (typeof window === 'undefined') return {};
  try {
    const raw = window.localStorage.getItem(LS_UNIT_PROGRESS_KEY);
    if (!raw) return {};
    return JSON.parse(raw) as Record<string, EEUnitProgress>;
  } catch {
    return {};
  }
}

export function writeLocalUnitProgress(progressMap: Record<string, EEUnitProgress>): void {
  if (typeof window === 'undefined') return;
  try {
    window.localStorage.setItem(LS_UNIT_PROGRESS_KEY, JSON.stringify(progressMap));
  } catch {
    // Ignore quota errors
  }
}

export function readLocalSubmissions(): EESubmission[] {
  if (typeof window === 'undefined') return [];
  try {
    const raw = window.localStorage.getItem(LS_SUBMISSIONS_KEY);
    if (!raw) return [];
    const parsed = JSON.parse(raw);
    return Array.isArray(parsed) ? (parsed as EESubmission[]) : [];
  } catch {
    return [];
  }
}

export function writeLocalSubmissions(submissions: EESubmission[]): void {
  if (typeof window === 'undefined') return;
  try {
    window.localStorage.setItem(LS_SUBMISSIONS_KEY, JSON.stringify(submissions.slice(0, 200)));
  } catch {
    // Ignore quota errors
  }
}

export interface HydratedAppPayload {
  dataset: CurriculumDataset;
  userState: EEUserState;
  progressMap: Record<string, EEUnitProgress>;
  submissions: EESubmission[];
  syncSource: SyncSource;
  syncError: string | null;
}

/**
 * Loads curriculum, learner state, progress, and submission history live from Supabase
 * (`ee_*` tables ONLY), automatically falling back to `initialFallback` / `/api/curriculum`
 * (`data/curriculum-lock.json`) + localStorage if offline or temporarily unreachable.
 */
export async function fetchCurriculumAndLearner(
  initialFallback: CurriculumDataset
): Promise<HydratedAppPayload> {
  const supabase = getSupabaseClient();

  try {
    const [
      coursesRes,
      modulesRes,
      depsRes,
      unitsRes,
      exercisesRes,
      stateRes,
      progressRes,
      submissionsRes,
    ] = await withTimeout(
      Promise.all([
        supabase.from('ee_courses').select('*').order('display_order', { ascending: true }),
        supabase
          .from('ee_modules')
          .select('*')
          .order('course_id', { ascending: true })
          .order('order_index', { ascending: true }),
        supabase.from('ee_module_dependencies').select('*'),
        supabase
          .from('ee_atomic_units')
          .select('*')
          .order('module_id', { ascending: true })
          .order('order_index', { ascending: true }),
        supabase
          .from('ee_exercises')
          .select('*')
          .order('atomic_unit_id', { ascending: true })
          .order('tier', { ascending: true })
          .order('id', { ascending: true }),
        supabase
          .from('ee_user_state')
          .select('*')
          .eq('user_key', DEFAULT_USER_KEY)
          .maybeSingle(),
        supabase.from('ee_unit_progress').select('*').eq('user_key', DEFAULT_USER_KEY),
        supabase
          .from('ee_submissions')
          .select('*')
          .eq('user_key', DEFAULT_USER_KEY)
          .order('created_at', { ascending: false })
          .limit(200),
      ]),
      SUPABASE_TIMEOUT_MS
    );

    const firstError =
      coursesRes.error ||
      modulesRes.error ||
      depsRes.error ||
      unitsRes.error ||
      exercisesRes.error ||
      stateRes.error ||
      progressRes.error ||
      submissionsRes.error;

    if (firstError) {
      throw new Error(firstError.message);
    }

    const courses = (coursesRes.data ?? []) as EECourse[];
    const modules = (modulesRes.data ?? []) as EEModule[];
    const dependencies = (depsRes.data ?? []) as EEModuleDependency[];
    const atomicUnits = (unitsRes.data ?? []) as EEAtomicUnit[];
    const exercises = (exercisesRes.data ?? []) as EEExercise[];

    if (courses.length === 0 || modules.length === 0 || atomicUnits.length === 0) {
      throw new Error('Supabase ee_* catalog returned empty result');
    }

    const normalizedDataset: CurriculumDataset = {
      ...initialFallback,
      courses: courses.map((c) => ({ ...c, credits: Number(c.credits) })),
      modules: modules.map((m) => ({ ...m, estimated_hours: Number(m.estimated_hours) })),
      dependencies,
      atomicUnits,
      exercises: exercises.map((e) => ({
        ...e,
        hints_json: Array.isArray(e.hints_json) ? e.hints_json : [],
      })),
    };

    const userState: EEUserState = stateRes.data
      ? ({
          ...initialFallback.defaultUserState,
          ...(stateRes.data as Partial<EEUserState>),
          video_timestamp_seconds: Number(
            (stateRes.data as Partial<EEUserState>).video_timestamp_seconds ?? 0
          ),
        } as EEUserState)
      : readLocalUserState(initialFallback.defaultUserState);

    const progressMap: Record<string, EEUnitProgress> = {};
    for (const row of (progressRes.data ?? []) as EEUnitProgress[]) {
      progressMap[row.atomic_unit_id] = {
        ...row,
        mastery_score: Number(row.mastery_score ?? 0),
        srs_ease_factor: Number(row.srs_ease_factor ?? 2.5),
        srs_interval_days: Number(row.srs_interval_days ?? 0),
        notes_md: row.notes_md ?? '',
      };
    }

    const submissions: EESubmission[] = ((submissionsRes.data ?? []) as EESubmission[]).map(
      (s) => ({
        ...s,
        score: Number(s.score ?? 0),
      })
    );

    writeLocalUserState(userState);
    writeLocalUnitProgress(progressMap);
    writeLocalSubmissions(submissions);

    return {
      dataset: normalizedDataset,
      userState,
      progressMap,
      submissions,
      syncSource: 'supabase',
      syncError: null,
    };
  } catch (err) {
    let fallbackDataset = initialFallback;
    if (
      typeof window !== 'undefined' &&
      !isStaticRuntime() &&
      fallbackDataset.atomicUnits.length === 0
    ) {
      try {
        const res = await fetch('/api/curriculum');
        if (res.ok) {
          fallbackDataset = (await res.json()) as CurriculumDataset;
        }
      } catch {
        // Keep initialFallback baked into the static build
      }
    }

    return {
      dataset: fallbackDataset,
      userState: readLocalUserState(fallbackDataset.defaultUserState),
      progressMap: readLocalUnitProgress(),
      submissions: readLocalSubmissions(),
      syncSource: 'local_fallback',
      syncError: err instanceof Error ? err.message : String(err),
    };
  }
}

export interface PersistResult {
  syncedToCloud: boolean;
  error?: string;
}

/**
 * Upserts learner resume state to `public.ee_user_state` (and mirrors to localStorage).
 */
export async function persistUserState(nextState: EEUserState): Promise<PersistResult> {
  const payload: EEUserState = {
    ...nextState,
    user_key: DEFAULT_USER_KEY,
    video_timestamp_seconds: Math.max(0, Math.floor(nextState.video_timestamp_seconds || 0)),
    updated_at: new Date().toISOString(),
  };

  writeLocalUserState(payload);

  try {
    const supabase = getSupabaseClient();
    const { error } = await withTimeout(
      supabase.from('ee_user_state').upsert(
        {
          user_key: payload.user_key,
          last_course_id: payload.last_course_id,
          last_module_id: payload.last_module_id,
          last_atomic_unit_id: payload.last_atomic_unit_id,
          last_active_tab: normalizeDbTab(payload.last_active_tab),
          video_id: payload.video_id,
          video_timestamp_seconds: payload.video_timestamp_seconds,
          draft_answer_md: payload.draft_answer_md ?? '',
          draft_c_code: payload.draft_c_code ?? '',
          learning_mode: payload.learning_mode,
        },
        { onConflict: 'user_key' }
      ),
      SUPABASE_TIMEOUT_MS
    );

    if (error) {
      return { syncedToCloud: false, error: error.message };
    }
    return { syncedToCloud: true };
  } catch (err) {
    return {
      syncedToCloud: false,
      error: err instanceof Error ? err.message : String(err),
    };
  }
}

/**
 * Upserts a single atomic unit's progress, SRS state & personal notes to `public.ee_unit_progress`.
 */
export async function persistUnitProgress(
  progress: EEUnitProgress,
  allProgress: Record<string, EEUnitProgress>
): Promise<PersistResult> {
  const nowIso = new Date().toISOString();
  const normalized: EEUnitProgress = {
    ...progress,
    user_key: DEFAULT_USER_KEY,
    last_studied_at: progress.last_studied_at ?? nowIso,
    updated_at: nowIso,
    notes_md: progress.notes_md ?? '',
  };

  writeLocalUnitProgress({
    ...allProgress,
    [normalized.atomic_unit_id]: normalized,
  });

  try {
    const supabase = getSupabaseClient();
    const { error } = await withTimeout(
      supabase.from('ee_unit_progress').upsert(
        {
          user_key: normalized.user_key,
          module_id: normalized.module_id,
          atomic_unit_id: normalized.atomic_unit_id,
          status: normalized.status,
          tier1_completed: normalized.tier1_completed,
          tier2_completed: normalized.tier2_completed,
          tier3_completed: normalized.tier3_completed,
          mastery_score: normalized.mastery_score,
          srs_ease_factor: normalized.srs_ease_factor,
          srs_interval_days: normalized.srs_interval_days,
          next_review_at: normalized.next_review_at,
          last_studied_at: normalized.last_studied_at,
          notes_md: normalized.notes_md ?? '',
        },
        { onConflict: 'user_key,atomic_unit_id' }
      ),
      SUPABASE_TIMEOUT_MS
    );

    if (error) {
      return { syncedToCloud: false, error: error.message };
    }
    return { syncedToCloud: true };
  } catch (err) {
    return {
      syncedToCloud: false,
      error: err instanceof Error ? err.message : String(err),
    };
  }
}

/**
 * Inserts a graded submission into `public.ee_submissions` and mirrors to localStorage.
 */
export async function persistSubmission(
  submission: Omit<EESubmission, 'id' | 'user_key' | 'created_at'>,
  existingSubmissions: EESubmission[]
): Promise<{ saved: EESubmission; syncedToCloud: boolean; error?: string }> {
  const nowIso = new Date().toISOString();
  const optimistic: EESubmission = {
    ...submission,
    user_key: DEFAULT_USER_KEY,
    created_at: nowIso,
  };

  try {
    const supabase = getSupabaseClient();
    const { data, error } = await withTimeout(
      supabase
        .from('ee_submissions')
        .insert({
          user_key: optimistic.user_key,
          exercise_id: optimistic.exercise_id,
          module_id: optimistic.module_id,
          atomic_unit_id: optimistic.atomic_unit_id,
          submission_type: optimistic.submission_type,
          answer_md: optimistic.answer_md,
          submitted_c_code: optimistic.submitted_c_code,
          compile_output: optimistic.compile_output,
          test_results_json: optimistic.test_results_json,
          score: optimistic.score,
          is_passed: optimistic.is_passed,
          feedback_md: optimistic.feedback_md,
        })
        .select('*')
        .single(),
      SUPABASE_TIMEOUT_MS
    );

    if (error || !data) {
      writeLocalSubmissions([optimistic, ...existingSubmissions]);
      return {
        saved: optimistic,
        syncedToCloud: false,
        error: error?.message ?? 'Failed to insert ee_submissions',
      };
    }

    const persisted: EESubmission = {
      ...(data as EESubmission),
      score: Number((data as EESubmission).score ?? optimistic.score),
    };
    writeLocalSubmissions([persisted, ...existingSubmissions]);
    return { saved: persisted, syncedToCloud: true };
  } catch (err) {
    writeLocalSubmissions([optimistic, ...existingSubmissions]);
    return {
      saved: optimistic,
      syncedToCloud: false,
      error: err instanceof Error ? err.message : String(err),
    };
  }
}

export function normalizeDbTab(tab: ActiveTab): ActiveTab {
  if (
    tab === 'theory' ||
    tab === 'video' ||
    tab === 'worked_example' ||
    tab === 'practice' ||
    tab === 'c_lab' ||
    tab === 'notes'
  ) {
    return tab;
  }
  return 'theory';
}

export function buildDefaultProgressRow(
  moduleId: string,
  unitId: string,
  overrides: Partial<EEUnitProgress> = {}
): EEUnitProgress {
  return {
    user_key: DEFAULT_USER_KEY,
    module_id: moduleId,
    atomic_unit_id: unitId,
    status: 'not_started',
    tier1_completed: false,
    tier2_completed: false,
    tier3_completed: false,
    mastery_score: 0,
    srs_ease_factor: 2.5,
    srs_interval_days: 0,
    next_review_at: null,
    last_studied_at: new Date().toISOString(),
    notes_md: '',
    ...overrides,
  };
}

export function computeMasteryScore(p: {
  status: UnitProgressStatus;
  tier1_completed: boolean;
  tier2_completed: boolean;
  tier3_completed: boolean;
}): number {
  let score = p.status === 'completed' ? 40 : p.status === 'in_progress' ? 15 : 0;
  if (p.tier1_completed) score += 15;
  if (p.tier2_completed) score += 20;
  if (p.tier3_completed) score += 25;
  return Math.min(100, score);
}
