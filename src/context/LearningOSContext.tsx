'use client';

import React, {
  createContext,
  useCallback,
  useContext,
  useEffect,
  useMemo,
  useRef,
  useState,
} from 'react';
import {
  buildDefaultProgressRow,
  fetchCurriculumAndLearner,
  persistSubmission,
  persistUnitProgress,
  persistUserState,
  readLocalSubmissions,
  readLocalUnitProgress,
  readLocalUserState,
} from '@/lib/data/curriculumRepository';
import {
  buildGuidedQueue,
  computeGlobalProgress,
  evaluateModules,
  getNextRecommendedUnit,
  type GlobalProgressStats,
} from '@/lib/engine/guidedQueue';
import {
  applyManualSRSRating,
  buildSRSDueQueue,
  computeNextSRSState,
  computeWeightedMasteryScore,
} from '@/lib/engine/srsEngine';
import type {
  ActiveTab,
  CurriculumDataset,
  EEAtomicUnit,
  EEExercise,
  EESubmission,
  EEUnitProgress,
  EEUserState,
  EvaluatedModule,
  GuidedQueueEntry,
  LearningMode,
  SaveIndicatorState,
  SRSDueItem,
  SRSRating,
  SyncSource,
} from '@/types/curriculum';

type ThemeMode = 'dark' | 'light';

export interface RecordSubmissionInput {
  exercise: EEExercise;
  unitId: string;
  answerMd?: string | null;
  submittedCCode?: string | null;
  compileOutput?: string | null;
  testResultsJson?: unknown;
  score: number;
  isPassed: boolean;
  feedbackMd?: string | null;
}

interface LearningOSContextValue {
  dataset: CurriculumDataset;
  userState: EEUserState;
  progressMap: Record<string, EEUnitProgress>;
  submissions: EESubmission[];
  evaluatedModules: Map<string, EvaluatedModule>;
  globalStats: GlobalProgressStats;
  guidedQueue: GuidedQueueEntry[];
  srsDueUnits: SRSDueItem[];
  syncSource: SyncSource;
  syncError: string | null;
  isHydrating: boolean;
  saveState: SaveIndicatorState;
  lastSavedAt: string | null;
  theme: ThemeMode;
  toggleTheme: () => void;
  refreshFromCloud: () => Promise<void>;
  updateUserState: (patch: Partial<EEUserState>) => Promise<void>;
  enterUnit: (
    unitId: string,
    options?: { tab?: ActiveTab; preserveTimestamp?: boolean }
  ) => Promise<void>;
  markUnitCompletedAndAdvance: (unitId: string) => Promise<EEAtomicUnit | null>;
  toggleUnitCompleted: (unitId: string) => Promise<void>;
  toggleUnitTier: (unitId: string, tier: 1 | 2 | 3) => Promise<void>;
  saveUnitNotes: (unitId: string, notesMd: string) => Promise<void>;
  recordExerciseSubmission: (input: RecordSubmissionInput) => Promise<EESubmission>;
  rateUnitSRS: (unitId: string, rating: SRSRating) => Promise<void>;
  setLearningMode: (mode: LearningMode) => Promise<void>;
}

const LearningOSContext = createContext<LearningOSContextValue | null>(null);

const THEME_LS_KEY = 'ee_prep_os_theme_v1';

export function LearningOSProvider({
  initialDataset,
  children,
}: {
  initialDataset: CurriculumDataset;
  children: React.ReactNode;
}) {
  const [dataset, setDataset] = useState<CurriculumDataset>(initialDataset);
  const [userState, setUserState] = useState<EEUserState>(initialDataset.defaultUserState);
  const [progressMap, setProgressMap] = useState<Record<string, EEUnitProgress>>({});
  const [submissions, setSubmissions] = useState<EESubmission[]>([]);
  const [syncSource, setSyncSource] = useState<SyncSource>('local_fallback');
  const [syncError, setSyncError] = useState<string | null>(null);
  const [isHydrating, setIsHydrating] = useState<boolean>(true);
  const [saveState, setSaveState] = useState<SaveIndicatorState>('idle');
  const [lastSavedAt, setLastSavedAt] = useState<string | null>(null);
  const [theme, setTheme] = useState<ThemeMode>('dark');

  const userStateRef = useRef(userState);
  userStateRef.current = userState;
  const progressMapRef = useRef(progressMap);
  progressMapRef.current = progressMap;
  const submissionsRef = useRef(submissions);
  submissionsRef.current = submissions;
  const datasetRef = useRef(dataset);
  datasetRef.current = dataset;

  // Initialize theme from localStorage (defaults to Technion Deep Navy Dark)
  useEffect(() => {
    try {
      const saved = window.localStorage.getItem(THEME_LS_KEY) as ThemeMode | null;
      const initial: ThemeMode = saved === 'light' ? 'light' : 'dark';
      setTheme(initial);
      document.documentElement.classList.toggle('dark', initial === 'dark');
    } catch {
      document.documentElement.classList.add('dark');
    }
  }, []);

  const toggleTheme = useCallback(() => {
    setTheme((prev) => {
      const next: ThemeMode = prev === 'dark' ? 'light' : 'dark';
      document.documentElement.classList.toggle('dark', next === 'dark');
      try {
        window.localStorage.setItem(THEME_LS_KEY, next);
      } catch {
        // ignore
      }
      return next;
    });
  }, []);

  const refreshFromCloud = useCallback(async () => {
    setIsHydrating(true);
    const result = await fetchCurriculumAndLearner(datasetRef.current);
    setDataset(result.dataset);
    setUserState(result.userState);
    setProgressMap(result.progressMap);
    setSubmissions(result.submissions);
    setSyncSource(result.syncSource);
    setSyncError(result.syncError);
    setIsHydrating(false);
    if (result.syncSource === 'supabase') {
      setSaveState('saved_cloud');
      setLastSavedAt(new Date().toISOString());
    }
  }, []);

  useEffect(() => {
    setUserState(readLocalUserState(initialDataset.defaultUserState));
    setProgressMap(readLocalUnitProgress());
    setSubmissions(readLocalSubmissions());
    void refreshFromCloud();
  }, [initialDataset.defaultUserState, refreshFromCloud]);

  const applySaveResult = useCallback((syncedToCloud: boolean) => {
    setSaveState(syncedToCloud ? 'saved_cloud' : 'saved_local');
    setLastSavedAt(new Date().toISOString());
    if (syncedToCloud) {
      setSyncSource('supabase');
      setSyncError(null);
    }
  }, []);

  const updateUserState = useCallback(
    async (patch: Partial<EEUserState>) => {
      const next: EEUserState = {
        ...userStateRef.current,
        ...patch,
        updated_at: new Date().toISOString(),
      };
      setUserState(next);
      userStateRef.current = next;
      setSaveState('saving');
      const res = await persistUserState(next);
      applySaveResult(res.syncedToCloud);
    },
    [applySaveResult]
  );

  const enterUnit = useCallback(
    async (
      unitId: string,
      options?: { tab?: ActiveTab; preserveTimestamp?: boolean }
    ) => {
      const unit = datasetRef.current.atomicUnits.find((u) => u.id === unitId);
      if (!unit) return;
      const mod = datasetRef.current.modules.find((m) => m.id === unit.module_id);
      if (!mod) return;

      const isSameUnit = userStateRef.current.last_atomic_unit_id === unitId;
      const shouldKeepTimestamp = options?.preserveTimestamp ?? isSameUnit;

      const nextState: EEUserState = {
        ...userStateRef.current,
        last_course_id: mod.course_id,
        last_module_id: mod.id,
        last_atomic_unit_id: unit.id,
        last_active_tab:
          options?.tab ?? (isSameUnit ? userStateRef.current.last_active_tab : 'theory'),
        video_id: shouldKeepTimestamp ? userStateRef.current.video_id : null,
        video_timestamp_seconds: shouldKeepTimestamp
          ? userStateRef.current.video_timestamp_seconds
          : 0,
        updated_at: new Date().toISOString(),
      };

      setUserState(nextState);
      userStateRef.current = nextState;
      setSaveState('saving');

      const existingProg = progressMapRef.current[unit.id];
      const promises: Array<Promise<{ syncedToCloud: boolean }>> = [persistUserState(nextState)];

      if (!existingProg || existingProg.status === 'not_started') {
        const nextProg = buildDefaultProgressRow(mod.id, unit.id, {
          ...existingProg,
          status: 'in_progress',
          mastery_score: computeWeightedMasteryScore({
            status: 'in_progress',
            tier1_completed: existingProg?.tier1_completed ?? false,
            tier2_completed: existingProg?.tier2_completed ?? false,
            tier3_completed: existingProg?.tier3_completed ?? false,
          }),
          last_studied_at: new Date().toISOString(),
        });
        const nextMap = { ...progressMapRef.current, [unit.id]: nextProg };
        setProgressMap(nextMap);
        progressMapRef.current = nextMap;
        promises.push(persistUnitProgress(nextProg, nextMap));
      }

      const results = await Promise.all(promises);
      applySaveResult(results.every((r) => r.syncedToCloud));
    },
    [applySaveResult]
  );

  const toggleUnitCompleted = useCallback(
    async (unitId: string) => {
      const unit = datasetRef.current.atomicUnits.find((u) => u.id === unitId);
      if (!unit) return;
      const existing = progressMapRef.current[unitId];
      const nextStatus = existing?.status === 'completed' ? 'in_progress' : 'completed';
      const now = new Date();

      const baseRow = buildDefaultProgressRow(unit.module_id, unit.id, {
        ...existing,
        status: nextStatus,
      });

      const srs =
        nextStatus === 'completed'
          ? computeNextSRSState(baseRow, { completedUnit: true }, now)
          : {
              mastery_score: computeWeightedMasteryScore({
                status: nextStatus,
                tier1_completed: baseRow.tier1_completed,
                tier2_completed: baseRow.tier2_completed,
                tier3_completed: baseRow.tier3_completed,
              }),
              srs_ease_factor: baseRow.srs_ease_factor,
              srs_interval_days: baseRow.srs_interval_days,
              next_review_at: baseRow.next_review_at,
            };

      const updated: EEUnitProgress = {
        ...baseRow,
        ...srs,
        last_studied_at: now.toISOString(),
      };

      const nextMap = { ...progressMapRef.current, [unitId]: updated };
      setProgressMap(nextMap);
      progressMapRef.current = nextMap;
      setSaveState('saving');
      const res = await persistUnitProgress(updated, nextMap);
      applySaveResult(res.syncedToCloud);
    },
    [applySaveResult]
  );

  const markUnitCompletedAndAdvance = useCallback(
    async (unitId: string): Promise<EEAtomicUnit | null> => {
      const unit = datasetRef.current.atomicUnits.find((u) => u.id === unitId);
      if (!unit) return null;

      const existing = progressMapRef.current[unitId];
      const now = new Date();
      const baseRow = buildDefaultProgressRow(unit.module_id, unit.id, {
        ...existing,
        status: 'completed',
      });
      const srs = computeNextSRSState(baseRow, { completedUnit: true }, now);

      const completedRow: EEUnitProgress = {
        ...baseRow,
        ...srs,
        last_studied_at: now.toISOString(),
      };

      const nextMap = { ...progressMapRef.current, [unitId]: completedRow };
      setProgressMap(nextMap);
      progressMapRef.current = nextMap;

      const nextUnit = getNextRecommendedUnit(
        unitId,
        datasetRef.current,
        nextMap,
        userStateRef.current
      );

      setSaveState('saving');
      const tasks: Array<Promise<{ syncedToCloud: boolean }>> = [
        persistUnitProgress(completedRow, nextMap),
      ];

      if (nextUnit) {
        const nextMod = datasetRef.current.modules.find((m) => m.id === nextUnit.module_id);
        const nextState: EEUserState = {
          ...userStateRef.current,
          last_course_id: nextMod?.course_id ?? userStateRef.current.last_course_id,
          last_module_id: nextUnit.module_id,
          last_atomic_unit_id: nextUnit.id,
          last_active_tab: 'theory',
          video_id: null,
          video_timestamp_seconds: 0,
          updated_at: now.toISOString(),
        };
        setUserState(nextState);
        userStateRef.current = nextState;
        tasks.push(persistUserState(nextState));
      }

      const results = await Promise.all(tasks);
      applySaveResult(results.every((r) => r.syncedToCloud));
      return nextUnit;
    },
    [applySaveResult]
  );

  const toggleUnitTier = useCallback(
    async (unitId: string, tier: 1 | 2 | 3) => {
      const unit = datasetRef.current.atomicUnits.find((u) => u.id === unitId);
      if (!unit) return;
      const existing = progressMapRef.current[unitId];
      const nextT1 =
        tier === 1 ? !(existing?.tier1_completed ?? false) : existing?.tier1_completed ?? false;
      const nextT2 =
        tier === 2 ? !(existing?.tier2_completed ?? false) : existing?.tier2_completed ?? false;
      const nextT3 =
        tier === 3 ? !(existing?.tier3_completed ?? false) : existing?.tier3_completed ?? false;
      const nextStatus = existing?.status === 'completed' ? 'completed' : 'in_progress';
      const now = new Date();

      const baseRow = buildDefaultProgressRow(unit.module_id, unit.id, {
        ...existing,
        status: nextStatus,
        tier1_completed: nextT1,
        tier2_completed: nextT2,
        tier3_completed: nextT3,
      });

      const srs = computeNextSRSState(baseRow, {}, now);
      const updated: EEUnitProgress = {
        ...baseRow,
        ...srs,
        last_studied_at: now.toISOString(),
      };

      const nextMap = { ...progressMapRef.current, [unitId]: updated };
      setProgressMap(nextMap);
      progressMapRef.current = nextMap;
      setSaveState('saving');
      const res = await persistUnitProgress(updated, nextMap);
      applySaveResult(res.syncedToCloud);
    },
    [applySaveResult]
  );

  const saveUnitNotes = useCallback(
    async (unitId: string, notesMd: string) => {
      const unit = datasetRef.current.atomicUnits.find((u) => u.id === unitId);
      if (!unit) return;
      const existing = progressMapRef.current[unitId];
      const nextStatus = existing?.status ?? 'in_progress';
      const updated = buildDefaultProgressRow(unit.module_id, unit.id, {
        ...existing,
        status: nextStatus === 'not_started' ? 'in_progress' : nextStatus,
        notes_md: notesMd,
        last_studied_at: new Date().toISOString(),
      });
      const nextMap = { ...progressMapRef.current, [unitId]: updated };
      setProgressMap(nextMap);
      progressMapRef.current = nextMap;
      setSaveState('saving');
      const res = await persistUnitProgress(updated, nextMap);
      applySaveResult(res.syncedToCloud);
    },
    [applySaveResult]
  );

  /**
   * Records a graded C99 / Proof / Math / Physics / MCQ submission to `ee_submissions`,
   * automatically marks the matching Tier (1/2/3) on pass, and updates SM-2 SRS + mastery_score
   * in `ee_unit_progress`.
   */
  const recordExerciseSubmission = useCallback(
    async (input: RecordSubmissionInput): Promise<EESubmission> => {
      const { exercise, unitId } = input;
      const targetUnitId = exercise.atomic_unit_id || unitId;
      const now = new Date();

      setSaveState('saving');

      const subResult = await persistSubmission(
        {
          exercise_id: exercise.id,
          module_id: exercise.module_id,
          atomic_unit_id: targetUnitId,
          submission_type: exercise.exercise_type,
          answer_md: input.answerMd ?? null,
          submitted_c_code: input.submittedCCode ?? null,
          compile_output: input.compileOutput ?? null,
          test_results_json: input.testResultsJson ?? null,
          score: input.score,
          is_passed: input.isPassed,
          feedback_md: input.feedbackMd ?? null,
        },
        submissionsRef.current
      );

      const nextSubs = [subResult.saved, ...submissionsRef.current];
      setSubmissions(nextSubs);
      submissionsRef.current = nextSubs;

      // Update ee_unit_progress for the exercise's atomic unit (auto-mark Tier if passed + SM-2 update)
      const targetUnit = datasetRef.current.atomicUnits.find((u) => u.id === targetUnitId);
      let progSynced = true;
      if (targetUnit) {
        const existing = progressMapRef.current[targetUnit.id];
        const nextT1 =
          existing?.tier1_completed || (input.isPassed && exercise.tier === 1);
        const nextT2 =
          existing?.tier2_completed || (input.isPassed && exercise.tier === 2);
        const nextT3 =
          existing?.tier3_completed || (input.isPassed && exercise.tier === 3);
        const nextStatus =
          existing?.status === 'completed' ? 'completed' : 'in_progress';

        const baseRow = buildDefaultProgressRow(targetUnit.module_id, targetUnit.id, {
          ...existing,
          status: nextStatus,
          tier1_completed: nextT1,
          tier2_completed: nextT2,
          tier3_completed: nextT3,
        });

        const srs = computeNextSRSState(
          baseRow,
          { score: input.score, passed: input.isPassed },
          now
        );

        const updatedProg: EEUnitProgress = {
          ...baseRow,
          ...srs,
          last_studied_at: now.toISOString(),
        };

        const nextMap = { ...progressMapRef.current, [targetUnit.id]: updatedProg };
        setProgressMap(nextMap);
        progressMapRef.current = nextMap;

        const progRes = await persistUnitProgress(updatedProg, nextMap);
        progSynced = progRes.syncedToCloud;
      }

      applySaveResult(subResult.syncedToCloud && progSynced);
      return subResult.saved;
    },
    [applySaveResult]
  );

  const rateUnitSRS = useCallback(
    async (unitId: string, rating: SRSRating) => {
      const unit = datasetRef.current.atomicUnits.find((u) => u.id === unitId);
      if (!unit) return;
      const existing =
        progressMapRef.current[unitId] ??
        buildDefaultProgressRow(unit.module_id, unit.id, { status: 'in_progress' });
      const now = new Date();
      const nextSrs = applyManualSRSRating(existing, rating, now);

      const updated: EEUnitProgress = {
        ...existing,
        ...nextSrs,
        last_studied_at: now.toISOString(),
      };

      const nextMap = { ...progressMapRef.current, [unitId]: updated };
      setProgressMap(nextMap);
      progressMapRef.current = nextMap;
      setSaveState('saving');
      const res = await persistUnitProgress(updated, nextMap);
      applySaveResult(res.syncedToCloud);
    },
    [applySaveResult]
  );

  const setLearningMode = useCallback(
    async (mode: LearningMode) => {
      await updateUserState({ learning_mode: mode });
    },
    [updateUserState]
  );

  const evaluatedModules = useMemo(
    () => evaluateModules(dataset, progressMap),
    [dataset, progressMap]
  );

  const globalStats = useMemo(
    () => computeGlobalProgress(dataset, progressMap, evaluatedModules),
    [dataset, progressMap, evaluatedModules]
  );

  const guidedQueue = useMemo(
    () => buildGuidedQueue(dataset, progressMap, userState, evaluatedModules),
    [dataset, progressMap, userState, evaluatedModules]
  );

  const srsDueUnits = useMemo(
    () => buildSRSDueQueue(dataset, progressMap),
    [dataset, progressMap]
  );

  const value = useMemo<LearningOSContextValue>(
    () => ({
      dataset,
      userState,
      progressMap,
      submissions,
      evaluatedModules,
      globalStats,
      guidedQueue,
      srsDueUnits,
      syncSource,
      syncError,
      isHydrating,
      saveState,
      lastSavedAt,
      theme,
      toggleTheme,
      refreshFromCloud,
      updateUserState,
      enterUnit,
      markUnitCompletedAndAdvance,
      toggleUnitCompleted,
      toggleUnitTier,
      saveUnitNotes,
      recordExerciseSubmission,
      rateUnitSRS,
      setLearningMode,
    }),
    [
      dataset,
      userState,
      progressMap,
      submissions,
      evaluatedModules,
      globalStats,
      guidedQueue,
      srsDueUnits,
      syncSource,
      syncError,
      isHydrating,
      saveState,
      lastSavedAt,
      theme,
      toggleTheme,
      refreshFromCloud,
      updateUserState,
      enterUnit,
      markUnitCompletedAndAdvance,
      toggleUnitCompleted,
      toggleUnitTier,
      saveUnitNotes,
      recordExerciseSubmission,
      rateUnitSRS,
      setLearningMode,
    ]
  );

  return <LearningOSContext.Provider value={value}>{children}</LearningOSContext.Provider>;
}

export function useLearningOS(): LearningOSContextValue {
  const ctx = useContext(LearningOSContext);
  if (!ctx) {
    throw new Error('useLearningOS must be used inside LearningOSProvider');
  }
  return ctx;
}
