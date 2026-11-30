'use client';

import React, { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import Link from 'next/link';
import { useRouter } from 'next/navigation';
import {
  ArrowLeft,
  ArrowRight,
  BookOpen,
  CheckCircle2,
  ChevronLeft,
  Clock,
  FolderOpen,
  Loader2,
  PenTool,
  Sparkles,
} from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { MathMarkdown } from '@/components/common/MathMarkdown';
import { YouTubeSyncedPlayer } from '@/components/workspace/YouTubeSyncedPlayer';
import { PracticeTab } from '@/components/workspace/PracticeTab';
import { ResourcesNotesTab } from '@/components/workspace/ResourcesNotesTab';
import { getCourseVisual, mapDbTabToWorkspaceTab } from '@/lib/ui/courseTheme';
import { resolveUnitVideoTracks } from '@/lib/engine/videoResolver';
import type { ActiveTab } from '@/types/curriculum';

type WorkspaceTab = 'theory' | 'practice' | 'notes';

interface UnitWorkspaceProps {
  unitId: string;
  isResumeQuery?: boolean;
}

export function UnitWorkspace({ unitId, isResumeQuery: isResumeProp = false }: UnitWorkspaceProps) {
  const router = useRouter();
  const [resumeFromUrl, setResumeFromUrl] = useState<boolean>(isResumeProp);
  const isResumeQuery = isResumeProp || resumeFromUrl;

  useEffect(() => {
    if (typeof window !== 'undefined') {
      const params = new URLSearchParams(window.location.search);
      if (params.get('resume') === '1') {
        setResumeFromUrl(true);
      }
    }
  }, [unitId]);

  const {
    dataset,
    userState,
    progressMap,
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

  const primaryClipMinutes = useMemo(() => {
    if (!unit) return 13;
    const tracks = resolveUnitVideoTracks(
      unit,
      moduleData,
      dataset.verifiedPlaylists,
      siblingUnits
    );
    const primary = tracks.find((t) => t.isPrimary) ?? tracks[0];
    return primary?.clipDurationMinutes || 13;
  }, [unit, moduleData, dataset.verifiedPlaylists, siblingUnits]);

  const readMinutes = 10;
  const practiceMinutes = 10;
  const totalLessonMinutes = Math.round(readMinutes + primaryClipMinutes + practiceMinutes);

  const unitProg = unit ? progressMap[unit.id] : undefined;
  const isCompleted = unitProg?.status === 'completed';

  const [activeTab, setActiveTab] = useState<WorkspaceTab>(() =>
    isResumeQuery && userState.last_atomic_unit_id === unitId
      ? mapDbTabToWorkspaceTab(userState.last_active_tab)
      : 'theory'
  );
  const [isAdvancing, setIsAdvancing] = useState(false);

  const enteredUnitRef = useRef<string | null>(null);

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

  const handleTabChange = (nextTab: WorkspaceTab, scrollToTop = false) => {
    setActiveTab(nextTab);
    void updateUserState({ last_active_tab: nextTab as ActiveTab });
    if (scrollToTop && typeof window !== 'undefined') {
      window.scrollTo({ top: 0, behavior: 'smooth' });
    }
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
      <div className="max-w-xl mx-auto rounded-2xl border border-slate-200 bg-white p-8 text-center space-y-4 shadow-sm">
        <h1 className="text-xl font-bold text-slate-900">השיעור המבוקש לא נמצא</h1>
        <p className="text-sm text-slate-600">
          אפשר לחזור לעמוד הבית ולבחור כל שיעור מתוך חמשת הקורסים.
        </p>
        <Link
          href="/"
          className="inline-flex items-center gap-2 px-5 py-2.5 rounded-xl bg-blue-700 hover:bg-blue-800 text-white font-bold text-sm"
        >
          <ArrowRight className="w-4 h-4" />
          <span>חזרה לעמוד הבית</span>
        </Link>
      </div>
    );
  }

  const visual = getCourseVisual(course.id);

  return (
    <div className="space-y-6">
      {/* Clean White Lesson Header & Navigation Card */}
      <section className="rounded-2xl border border-slate-200 bg-white p-5 sm:p-6 shadow-sm space-y-5">
        {/* Breadcrumbs + Save Indicator */}
        <div className="flex flex-wrap items-center justify-between gap-2 text-xs">
          <nav className="flex flex-wrap items-center gap-1.5 text-slate-500">
            <Link href="/" className="hover:text-blue-700 transition-colors font-medium">
              עמוד הבית
            </Link>
            <ChevronLeft className="w-3.5 h-3.5 text-slate-400" />
            <span className="font-medium text-slate-700">{visual.shortHe}</span>
            <ChevronLeft className="w-3.5 h-3.5 text-slate-400" />
            <span className="text-slate-600">{moduleData.title_he}</span>
          </nav>

          <div className="flex items-center gap-2">
            {saveState === 'saving' ? (
              <span className="inline-flex items-center gap-1 text-slate-500 font-medium">
                <Loader2 className="w-3.5 h-3.5 animate-spin text-blue-700" />
                <span>שומר...</span>
              </span>
            ) : syncSource === 'supabase' ? (
              <span className="inline-flex items-center gap-1 text-emerald-700 font-medium">
                <CheckCircle2 className="w-3.5 h-3.5" />
                <span>נשמר בענן</span>
              </span>
            ) : (
              <span className="text-slate-500 font-medium">נשמר במכשיר</span>
            )}
          </div>
        </div>

        {/* Title & Completion Controls */}
        <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-4">
          <div className="space-y-2">
            <div className="flex flex-wrap items-center gap-2 text-xs">
              <span className={`px-2.5 py-0.5 rounded-full font-semibold ${visual.badgeClass}`}>
                {visual.shortHe}
              </span>
              <span className="text-slate-500 font-medium">{moduleData.title_he}</span>
              {isCompleted && (
                <span className="inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full bg-emerald-50 text-emerald-800 border border-emerald-200 font-semibold">
                  <CheckCircle2 className="w-3.5 h-3.5" />
                  <span>שיעור הושלם</span>
                </span>
              )}
            </div>

            <h1 className="text-2xl sm:text-3xl font-extrabold text-slate-900 leading-snug">
              {unit.title}
            </h1>
          </div>

          <div className="flex flex-wrap items-center gap-2.5 shrink-0">
            <button
              type="button"
              onClick={() => void toggleUnitCompleted(unit.id)}
              className={`px-4 py-2.5 rounded-xl text-xs font-semibold border transition-colors cursor-pointer ${
                isCompleted
                  ? 'border-emerald-200 bg-emerald-50 text-emerald-800 hover:bg-emerald-100/70'
                  : 'border-slate-200 bg-slate-50 text-slate-700 hover:bg-slate-100'
              }`}
            >
              {isCompleted ? 'סומן כהושלם ✓' : 'סמן כהושלם'}
            </button>

            <button
              type="button"
              onClick={() => void handleCompleteAndAdvance()}
              disabled={isAdvancing}
              className="inline-flex items-center gap-2 px-5 py-2.5 rounded-xl text-xs sm:text-sm font-bold bg-blue-700 hover:bg-blue-800 text-white shadow-sm transition-colors disabled:opacity-60 cursor-pointer"
            >
              {isAdvancing ? (
                <Loader2 className="w-4 h-4 animate-spin" />
              ) : (
                <CheckCircle2 className="w-4 h-4" />
              )}
              <span>סיים והמשך לשיעור הבא</span>
              <ArrowLeft className="w-4 h-4" />
            </button>
          </div>
        </div>

        {/* Clear Lesson Time Breakdown Bar */}
        <div className="rounded-xl border border-slate-200 bg-[#F8FAFC] px-4 py-2.5 flex flex-wrap items-center gap-x-2.5 gap-y-1 text-xs text-slate-700">
          <span className="inline-flex items-center gap-1.5 font-bold text-slate-900">
            <Clock className="w-3.5 h-3.5 text-blue-700 shrink-0" />
            <span>זמן משוער לשיעור כולו: ~{totalLessonMinutes} דק׳</span>
          </span>
          <span className="text-slate-400">·</span>
          <span>📖 {readMinutes} דק׳ קריאת ההסבר</span>
          <span className="text-slate-400">·</span>
          <span className="font-semibold text-blue-800">
            🎥 {primaryClipMinutes} דק׳ קטע וידאו ממוקד
          </span>
          <span className="text-slate-400">·</span>
          <span>✏️ {practiceMinutes} דק׳ תרגול</span>
        </div>

        {/* Sibling Lessons Strip inside Current Chapter */}
        {siblingUnits.length > 1 && (
          <div className="flex flex-wrap items-center gap-2 pt-3 border-t border-slate-100">
            <span className="text-xs font-semibold text-slate-500 ml-1">שיעורים בפרק זה:</span>
            {siblingUnits.map((sib) => {
              const sibDone = progressMap[sib.id]?.status === 'completed';
              const isCurrent = sib.id === unit.id;
              return (
                <Link
                  key={sib.id}
                  href={`/workspace/${encodeURIComponent(sib.id)}`}
                  title={sib.title}
                  className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl text-xs font-semibold transition-colors ${
                    isCurrent
                      ? 'bg-blue-50 text-blue-800 border border-blue-200'
                      : sibDone
                        ? 'bg-emerald-50 text-emerald-800 border border-emerald-200 hover:bg-emerald-100/60'
                        : 'bg-slate-50 text-slate-700 border border-slate-200 hover:border-slate-300'
                  }`}
                >
                  <span>שיעור {sib.order_index}</span>
                  {sibDone && <span className="text-emerald-700">✓</span>}
                </Link>
              );
            })}
          </div>
        )}

        {/* 3 Clean Natural-Hebrew Workspace Tabs */}
        <div className="grid grid-cols-1 sm:grid-cols-3 gap-2 pt-1">
          <button
            type="button"
            onClick={() => handleTabChange('theory')}
            className={`flex items-center justify-center gap-2 py-3 px-4 rounded-xl text-sm font-bold transition-colors cursor-pointer ${
              activeTab === 'theory'
                ? 'bg-blue-700 text-white shadow-xs'
                : 'bg-[#F8FAFC] text-slate-700 border border-slate-200 hover:bg-blue-50 hover:text-blue-800 hover:border-blue-200'
            }`}
          >
            <BookOpen className="w-4 h-4" />
            <span>1. שיעור והסבר מלא</span>
          </button>

          <button
            type="button"
            onClick={() => handleTabChange('practice')}
            className={`flex items-center justify-center gap-2 py-3 px-4 rounded-xl text-sm font-bold transition-colors cursor-pointer ${
              activeTab === 'practice'
                ? 'bg-blue-700 text-white shadow-xs'
                : 'bg-[#F8FAFC] text-slate-700 border border-slate-200 hover:bg-blue-50 hover:text-blue-800 hover:border-blue-200'
            }`}
          >
            <PenTool className="w-4 h-4" />
            <span>2. תרגול עצמי (מהקל אל הכבד)</span>
          </button>

          <button
            type="button"
            onClick={() => handleTabChange('notes')}
            className={`flex items-center justify-center gap-2 py-3 px-4 rounded-xl text-sm font-bold transition-colors cursor-pointer ${
              activeTab === 'notes'
                ? 'bg-blue-700 text-white shadow-xs'
                : 'bg-[#F8FAFC] text-slate-700 border border-slate-200 hover:bg-blue-50 hover:text-blue-800 hover:border-blue-200'
            }`}
          >
            <FolderOpen className="w-4 h-4" />
            <span>3. הסיכומים שלי ודפי נוסחאות</span>
          </button>
        </div>
      </section>

      {/* TAB 1: Comfortable Single-Column Vertical Textbook Flow */}
      {activeTab === 'theory' && (
        <div className="max-w-4xl mx-auto space-y-7">
          {/* 1. Wide YouTube Lecture Player */}
          <YouTubeSyncedPlayer
            unit={unit}
            moduleData={moduleData}
            siblingUnits={siblingUnits}
            verifiedPlaylists={dataset.verifiedPlaylists}
            userState={userState}
            shouldResumeSavedPosition={isResumeQuery || userState.last_atomic_unit_id === unit.id}
            onSyncTimestamp={handleVideoTimestampSync}
            onGoToPractice={() => handleTabChange('practice', true)}
          />

          {/* 2. Full-Width Lesson Explanation & Symbol Glossary */}
          <article
            id="lesson-explanation"
            className="rounded-2xl border border-slate-200 bg-white shadow-sm overflow-hidden"
          >
            <div className="px-6 sm:px-8 py-4 border-b border-slate-200 bg-[#F8FAFC] flex items-center gap-2.5">
              <BookOpen className="w-5 h-5 text-blue-700" />
              <h2 className="font-bold text-lg text-slate-900">הסבר השיעור ומילון סימנים</h2>
            </div>
            <div className="p-6 sm:p-8">
              <MathMarkdown content={unit.theory_md} />
            </div>
          </article>

          {/* 3. Full-Width Step-by-Step Worked Example */}
          <article className="rounded-2xl border border-blue-200 bg-white shadow-sm overflow-hidden">
            <div className="px-6 sm:px-8 py-4 border-b border-blue-100 bg-blue-50/70 flex items-center justify-between gap-2">
              <div className="flex items-center gap-2.5">
                <Sparkles className="w-5 h-5 text-blue-700" />
                <h2 className="font-bold text-lg text-slate-900">דוגמה פתורה שלב-אחר-שלב</h2>
              </div>
              <span className="text-xs font-semibold px-3 py-1 rounded-full bg-white text-blue-800 border border-blue-200">
                פתרון מלא בלי לדלג על שלבים
              </span>
            </div>
            <div className="p-6 sm:p-8">
              <MathMarkdown content={unit.worked_example_md} />
            </div>
          </article>

          {/* 4. Clear Transition CTA to Practice */}
          <div className="rounded-2xl border border-slate-200 bg-white p-6 shadow-sm flex flex-col sm:flex-row sm:items-center justify-between gap-4">
            <div className="space-y-1">
              <h3 className="font-bold text-base text-slate-900">
                סיימת לקרוא ולהבין את השיעור?
              </h3>
              <p className="text-sm text-slate-600">
                עבור לתרגול העצמי כדי לוודא שהחומר באמת יושב — מהתרגיל הקל אל הכבד.
              </p>
            </div>

            <button
              type="button"
              onClick={() => handleTabChange('practice', true)}
              className="inline-flex items-center justify-center gap-2 px-6 py-3.5 rounded-xl bg-blue-700 hover:bg-blue-800 text-white font-bold text-sm sm:text-base shadow-sm transition-colors shrink-0 cursor-pointer"
            >
              <span>הבנתי את השיעור — מעבר לתרגול עצמי</span>
              <ArrowLeft className="w-5 h-5" />
            </button>
          </div>
        </div>
      )}

      {/* TAB 2: Graded Practice */}
      {activeTab === 'practice' && (
        <div className="max-w-4xl mx-auto">
          <PracticeTab key={unit.id} unit={unit} moduleData={moduleData} />
        </div>
      )}

      {/* TAB 3: Personal Notes & Formula Sheets */}
      {activeTab === 'notes' && (
        <div className="max-w-4xl mx-auto">
          <ResourcesNotesTab unit={unit} moduleData={moduleData} course={course} />
        </div>
      )}
    </div>
  );
}
