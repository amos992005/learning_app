'use client';

import React, { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import Link from 'next/link';
import { useRouter, useSearchParams } from 'next/navigation';
import {
  AlertTriangle,
  ArrowLeft,
  ArrowRight,
  BookOpen,
  CheckCircle2,
  ChevronLeft,
  Clock,
  FlaskConical,
  FolderOpen,
  Loader2,
  Sparkles,
} from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { MathMarkdown } from '@/components/common/MathMarkdown';
import { YouTubeSyncedPlayer } from '@/components/workspace/YouTubeSyncedPlayer';
import { PracticeTab } from '@/components/workspace/PracticeTab';
import { ResourcesNotesTab } from '@/components/workspace/ResourcesNotesTab';
import { getCourseVisual, mapDbTabToWorkspaceTab } from '@/lib/ui/courseTheme';
import type { ActiveTab } from '@/types/curriculum';

type WorkspaceTab = 'theory' | 'practice' | 'notes';

interface UnitWorkspaceProps {
  unitId: string;
  isResumeQuery?: boolean;
}

export function UnitWorkspace({ unitId, isResumeQuery: isResumeProp = false }: UnitWorkspaceProps) {
  const router = useRouter();
  const searchParams = useSearchParams();
  const isResumeQuery = isResumeProp || searchParams?.get('resume') === '1';

  const {
    dataset,
    userState,
    progressMap,
    evaluatedModules,
    saveState,
    syncSource,
    enterUnit,
    updateUserState,
    markUnitCompletedAndAdvance,
    toggleUnitCompleted,
  } = useLearningOS();

  const unit = useMemo(
    () => dataset.atomicUnits.find((u) => u.id === unitId),
    [dataset.atomicUnits, unitId]
  );

  const moduleData = useMemo(
    () => (unit ? dataset.modules.find((m) => m.id === unit.module_id) : undefined),
    [dataset.modules, unit]
  );

  const course = useMemo(
    () => (moduleData ? dataset.courses.find((c) => c.id === moduleData.course_id) : undefined),
    [dataset.courses, moduleData]
  );

  const siblingUnits = useMemo(() => {
    if (!unit) return [];
    return dataset.atomicUnits
      .filter((u) => u.module_id === unit.module_id)
      .sort((a, b) => a.order_index - b.order_index);
  }, [dataset.atomicUnits, unit]);

  const evaluatedMod = moduleData ? evaluatedModules.get(moduleData.id) : undefined;
  const unitProg = unit ? progressMap[unit.id] : undefined;
  const isCompleted = unitProg?.status === 'completed';

  const [activeTab, setActiveTab] = useState<WorkspaceTab>(() =>
    isResumeQuery && userState.last_atomic_unit_id === unitId
      ? mapDbTabToWorkspaceTab(userState.last_active_tab)
      : 'theory'
  );
  const [isAdvancing, setIsAdvancing] = useState(false);

  const enteredUnitRef = useRef<string | null>(null);

  // Sync active unit into ee_user_state on arrival
  useEffect(() => {
    if (!unit) return;
    if (enteredUnitRef.current === unit.id) return;
    enteredUnitRef.current = unit.id;

    const shouldKeep = isResumeQuery || userState.last_atomic_unit_id === unit.id;
    const restoredTab: WorkspaceTab = shouldKeep
      ? mapDbTabToWorkspaceTab(userState.last_active_tab)
      : 'theory';
    setActiveTab(restoredTab);

    void enterUnit(unit.id, {
      tab: restoredTab,
      preserveTimestamp: shouldKeep,
    });
  }, [unit, isResumeQuery, userState.last_atomic_unit_id, userState.last_active_tab, enterUnit]);

  const handleTabChange = (nextTab: WorkspaceTab) => {
    setActiveTab(nextTab);
    void updateUserState({ last_active_tab: nextTab as ActiveTab });
  };

  const handleVideoTimestampSync = useCallback(
    (videoPointer: string, seconds: number) => {
      void updateUserState({
        video_id: videoPointer,
        video_timestamp_seconds: seconds,
      });
    },
    [updateUserState]
  );

  const handleCompleteAndAdvance = async () => {
    if (!unit || isAdvancing) return;
    setIsAdvancing(true);
    try {
      const nextUnit = await markUnitCompletedAndAdvance(unit.id);
      if (nextUnit && nextUnit.id !== unit.id) {
        router.push(`/workspace/${encodeURIComponent(nextUnit.id)}`);
      }
    } finally {
      setIsAdvancing(false);
    }
  };

  if (!unit || !moduleData || !course) {
    return (
      <div className="rounded-2xl border border-rose-500/30 bg-rose-500/10 p-8 text-center space-y-3">
        <h1 className="text-xl font-extrabold text-slate-900 dark:text-white">
          היחידה האטומית ({unitId}) לא נמצאה
        </h1>
        <p className="text-sm text-slate-600 dark:text-slate-300">
          בדוק את הקישור או חזור ללוח הבקרה כדי לבחור אחת מ-138 היחידות הפעילות.
        </p>
        <Link
          href="/"
          className="inline-flex items-center gap-2 px-5 py-2.5 rounded-xl bg-amber-400 text-slate-950 font-bold text-sm"
        >
          <ArrowRight className="w-4 h-4" />
          <span>חזרה ללוח הבקרה</span>
        </Link>
      </div>
    );
  }

  const visual = getCourseVisual(course.id);

  return (
    <div className="space-y-5">
      {/* Sticky Unit Header & Controls Bar */}
      <section className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 shadow-sm space-y-4">
        {/* Breadcrumbs & Save Status */}
        <div className="flex flex-wrap items-center justify-between gap-2 text-xs">
          <nav className="flex flex-wrap items-center gap-1.5 text-slate-500 dark:text-slate-400">
            <Link href="/" className="hover:text-slate-900 dark:hover:text-white transition-colors">
              לוח בקרה
            </Link>
            <ChevronLeft className="w-3.5 h-3.5" />
            <Link
              href={`/?view=free_explorer&course=${encodeURIComponent(course.id)}#navigation-hub`}
              className="hover:text-slate-900 dark:hover:text-white transition-colors"
            >
              {course.title_he}
            </Link>
            <ChevronLeft className="w-3.5 h-3.5" />
            <span className="font-semibold text-slate-700 dark:text-slate-200">
              {moduleData.id} · {moduleData.title_he}
            </span>
            <ChevronLeft className="w-3.5 h-3.5" />
            <span className="font-mono font-bold text-sky-700 dark:text-amber-300" dir="ltr">
              {unit.id}
            </span>
          </nav>

          <div className="flex items-center gap-2">
            {saveState === 'saving' ? (
              <span className="inline-flex items-center gap-1 text-amber-600 dark:text-amber-300 font-semibold">
                <Loader2 className="w-3.5 h-3.5 animate-spin" />
                <span>שומר...</span>
              </span>
            ) : syncSource === 'supabase' ? (
              <span className="inline-flex items-center gap-1 text-emerald-700 dark:text-emerald-300 font-semibold">
                <CheckCircle2 className="w-3.5 h-3.5" />
                <span>נשמר בענן ✓</span>
              </span>
            ) : (
              <span className="text-slate-500 dark:text-slate-400 font-semibold">
                נשמר מקומית ✓
              </span>
            )}
          </div>
        </div>

        {/* Unit Title & Main Action Row */}
        <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-4">
          <div className="space-y-1.5">
            <div className="flex flex-wrap items-center gap-2 text-xs">
              <span className={`px-2.5 py-0.5 rounded-md font-bold ${visual.badgeClass}`}>
                {visual.shortHe} · <span className="font-mono" dir="ltr">{course.course_code}</span>
              </span>
              <span className="inline-flex items-center gap-1 text-slate-500 dark:text-slate-400">
                <Clock className="w-3.5 h-3.5" />~{unit.estimated_minutes} דקות
              </span>
              {unit.checkpoint_type === 'gap_filler' && (
                <span className="inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full bg-rose-500/15 text-rose-700 dark:text-rose-300 border border-rose-500/30 font-bold">
                  <AlertTriangle className="w-3.5 h-3.5" />
                  <span>יחידת השלמת פער מאומתת</span>
                </span>
              )}
              {isCompleted && (
                <span className="inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full bg-emerald-500/15 text-emerald-700 dark:text-emerald-300 border border-emerald-500/30 font-bold">
                  <CheckCircle2 className="w-3.5 h-3.5" />
                  <span>היחידה הושלמה</span>
                </span>
              )}
            </div>

            <h1 className="text-xl sm:text-2xl font-extrabold text-slate-900 dark:text-white leading-snug">
              {unit.title}
            </h1>
          </div>

          <div className="flex flex-wrap items-center gap-2.5 shrink-0">
            <button
              type="button"
              onClick={() => void toggleUnitCompleted(unit.id)}
              className={`px-3.5 py-2.5 rounded-xl text-xs font-bold border transition-colors cursor-pointer ${
                isCompleted
                  ? 'border-emerald-500/40 bg-emerald-500/15 text-emerald-700 dark:text-emerald-300'
                  : 'border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-900 text-slate-700 dark:text-slate-200 hover:bg-slate-100 dark:hover:bg-slate-800'
              }`}
            >
              {isCompleted ? 'סומן כהושלם ✓' : 'סמן כהושלמה'}
            </button>

            <button
              type="button"
              onClick={() => void handleCompleteAndAdvance()}
              disabled={isAdvancing}
              className="inline-flex items-center gap-2 px-5 py-2.5 rounded-xl text-xs sm:text-sm font-extrabold bg-gradient-to-l from-amber-400 to-yellow-500 hover:from-amber-300 hover:to-yellow-400 text-slate-950 shadow-md shadow-amber-500/20 transition-all disabled:opacity-60 cursor-pointer"
            >
              {isAdvancing ? (
                <Loader2 className="w-4 h-4 animate-spin" />
              ) : (
                <CheckCircle2 className="w-4 h-4" />
              )}
              <span>סמן יחידה כהושלמה והמשך ליחידה הבאה</span>
              <ArrowLeft className="w-4 h-4" />
            </button>
          </div>
        </div>

        {/* Soft Prerequisite Advisory (if entered directly before completing hard prereqs) */}
        {evaluatedMod && evaluatedMod.missingHardPrereqs.length > 0 && (
          <div className="rounded-xl border border-amber-500/30 bg-amber-500/8 px-3.5 py-2 text-xs text-amber-900 dark:text-amber-200 flex flex-wrap items-center gap-2">
            <AlertTriangle className="w-4 h-4 text-amber-500 shrink-0" />
            <span>
              <strong>תזכורת קדם:</strong> למודול זה קיימים מודולי קדם שטרם סומנו כהושלמו (
            </span>
            {evaluatedMod.missingHardPrereqs.map(({ module: pm }) => (
              <span
                key={pm.id}
                className="font-mono px-1.5 py-0.5 rounded bg-amber-500/15 font-bold"
                dir="ltr"
              >
                {pm.id}
              </span>
            ))}
            <span>) — ניתן ללמוד כאן בחופשיות בכל זאת.</span>
          </div>
        )}

        {/* Sibling Units Fast Switcher (U1, U2, U3...) */}
        <div className="flex flex-wrap items-center gap-2 pt-2 border-t border-slate-200/80 dark:border-slate-800">
          <span className="text-xs font-bold text-slate-500 dark:text-slate-400 ml-1">
            יחידות במודול {moduleData.id}:
          </span>
          {siblingUnits.map((sib) => {
            const sibDone = progressMap[sib.id]?.status === 'completed';
            const isCurrent = sib.id === unit.id;
            return (
              <Link
                key={sib.id}
                href={`/workspace/${encodeURIComponent(sib.id)}`}
                title={sib.title}
                className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl text-xs font-bold transition-all ${
                  isCurrent
                    ? 'bg-slate-900 dark:bg-sky-500/20 text-white dark:text-cyan-200 border border-sky-400/50 shadow-sm'
                    : sibDone
                      ? 'bg-emerald-500/12 text-emerald-700 dark:text-emerald-300 border border-emerald-500/30 hover:bg-emerald-500/20'
                      : 'bg-slate-100 dark:bg-slate-900 text-slate-700 dark:text-slate-300 border border-slate-200 dark:border-slate-800 hover:border-slate-400'
                }`}
              >
                <span className="font-mono" dir="ltr">
                  U{sib.order_index}
                </span>
                <span className="hidden md:inline max-w-[180px] truncate font-medium">
                  {sib.title}
                </span>
                {sibDone && <span className="text-emerald-500">✓</span>}
                {sib.checkpoint_type === 'gap_filler' && (
                  <span className="w-2 h-2 rounded-full bg-rose-500" title="השלמת פער" />
                )}
              </Link>
            );
          })}
        </div>

        {/* 3 Workspace Tabs */}
        <div className="grid grid-cols-1 sm:grid-cols-3 gap-2 pt-1">
          <button
            type="button"
            onClick={() => handleTabChange('theory')}
            className={`flex items-center justify-center gap-2 py-3 px-4 rounded-xl text-sm font-bold transition-all cursor-pointer ${
              activeTab === 'theory'
                ? 'bg-gradient-to-l from-sky-600 to-indigo-600 text-white shadow-md shadow-sky-600/20'
                : 'bg-slate-100 dark:bg-[#091326] text-slate-700 dark:text-slate-300 border border-slate-200 dark:border-slate-800 hover:border-sky-400/50'
            }`}
          >
            <BookOpen className="w-4 h-4" />
            <span>1. תיאוריה והרצאה מסונכרנת</span>
          </button>

          <button
            type="button"
            onClick={() => handleTabChange('practice')}
            className={`flex items-center justify-center gap-2 py-3 px-4 rounded-xl text-sm font-bold transition-all cursor-pointer ${
              activeTab === 'practice'
                ? 'bg-gradient-to-l from-sky-600 to-indigo-600 text-white shadow-md shadow-sky-600/20'
                : 'bg-slate-100 dark:bg-[#091326] text-slate-700 dark:text-slate-300 border border-slate-200 dark:border-slate-800 hover:border-sky-400/50'
            }`}
          >
            <FlaskConical className="w-4 h-4" />
            <span>2. תרגול מדורג (3-Tier &amp; Drafts)</span>
          </button>

          <button
            type="button"
            onClick={() => handleTabChange('notes')}
            className={`flex items-center justify-center gap-2 py-3 px-4 rounded-xl text-sm font-bold transition-all cursor-pointer ${
              activeTab === 'notes'
                ? 'bg-gradient-to-l from-sky-600 to-indigo-600 text-white shadow-md shadow-sky-600/20'
                : 'bg-slate-100 dark:bg-[#091326] text-slate-700 dark:text-slate-300 border border-slate-200 dark:border-slate-800 hover:border-sky-400/50'
            }`}
          >
            <FolderOpen className="w-4 h-4" />
            <span>3. ספריית הקורס, נוסחאון ומחברת</span>
          </button>
        </div>
      </section>

      {/* Tab Content Area */}
      {activeTab === 'theory' && (
        <div className="space-y-6">
          {/* Synced YouTube Player */}
          <YouTubeSyncedPlayer
            unit={unit}
            moduleData={moduleData}
            verifiedPlaylists={dataset.verifiedPlaylists}
            userState={userState}
            shouldResumeSavedPosition={isResumeQuery || userState.last_atomic_unit_id === unit.id}
            onSyncTimestamp={handleVideoTimestampSync}
          />

          {/* Theory + Worked Example Two-Column Academic Reading Layout */}
          <div className="grid grid-cols-1 xl:grid-cols-2 gap-6 items-start">
            {/* Theory Summary Card */}
            <article className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-6 shadow-sm space-y-3">
              <div className="flex items-center justify-between pb-3 border-b border-slate-200 dark:border-slate-800">
                <div className="flex items-center gap-2">
                  <BookOpen className="w-5 h-5 text-sky-500" />
                  <h2 className="font-extrabold text-base text-slate-900 dark:text-white">
                    תקציר תיאוריה ונוסחאות מפתח
                  </h2>
                </div>
                <span className="text-[11px] font-mono text-slate-400" dir="ltr">
                  KaTeX · RTL/LTR
                </span>
              </div>
              <MathMarkdown content={unit.theory_md} />
            </article>

            {/* Worked Example Card */}
            <article className="rounded-2xl border border-amber-500/25 dark:border-amber-500/25 bg-white dark:bg-[#0D1A33] p-6 shadow-sm space-y-3">
              <div className="flex items-center justify-between pb-3 border-b border-slate-200 dark:border-slate-800">
                <div className="flex items-center gap-2">
                  <Sparkles className="w-5 h-5 text-amber-400" />
                  <h2 className="font-extrabold text-base text-slate-900 dark:text-white">
                    דוגמה פתורה מלאה (Worked Example)
                  </h2>
                </div>
                <span className="text-[11px] font-semibold px-2 py-0.5 rounded bg-amber-500/15 text-amber-700 dark:text-amber-300">
                  צעד אחר צעד
                </span>
              </div>
              <MathMarkdown content={unit.worked_example_md} />
            </article>
          </div>
        </div>
      )}

      {activeTab === 'practice' && <PracticeTab unit={unit} moduleData={moduleData} />}

      {activeTab === 'notes' && (
        <ResourcesNotesTab unit={unit} moduleData={moduleData} course={course} />
      )}
    </div>
  );
}
