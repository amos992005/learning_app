'use client';

import React, { useEffect, useState } from 'react';
import Link from 'next/link';
import { useSearchParams } from 'next/navigation';
import { Compass, GraduationCap, ListChecks, Sparkles } from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { ResumeHeroCard } from '@/components/dashboard/ResumeHeroCard';
import { ProgressOverviewGrid } from '@/components/dashboard/ProgressOverviewGrid';
import { SRSReviewWidget } from '@/components/dashboard/SRSReviewWidget';
import { GuidedQueueView } from '@/components/navigation/GuidedQueueView';
import { FreeExplorerView } from '@/components/navigation/FreeExplorerView';
import { DriveBackupButton } from '@/components/common/DriveBackupButton';
import type { LearningMode } from '@/types/curriculum';

interface DashboardClientProps {
  initialView?: string;
  initialCourse?: string;
}

export function DashboardClient({ initialView, initialCourse }: DashboardClientProps = {}) {
  const searchParams = useSearchParams();
  const queryView = searchParams?.get('view') ?? initialView;
  const queryCourse = searchParams?.get('course') ?? initialCourse;
  const { userState, setLearningMode } = useLearningOS();

  const [mode, setMode] = useState<LearningMode>(() => {
    if (queryView === 'free_explorer' || queryView === 'guided_queue') return queryView;
    return userState.learning_mode ?? 'guided_queue';
  });
  const [selectedCourseId, setSelectedCourseId] = useState<string>(
    queryCourse || userState.last_course_id || '00000001'
  );

  useEffect(() => {
    if (queryView === 'free_explorer' || queryView === 'guided_queue') {
      setMode(queryView);
    } else if (userState.learning_mode) {
      setMode(userState.learning_mode);
    }
    if (queryCourse) {
      setSelectedCourseId(queryCourse);
    }
  }, [queryView, queryCourse, userState.learning_mode]);

  const handleModeSwitch = (nextMode: LearningMode) => {
    setMode(nextMode);
    void setLearningMode(nextMode);
  };

  const handleJumpToCourseInExplorer = (courseId: string) => {
    setSelectedCourseId(courseId);
    setMode('free_explorer');
    void setLearningMode('free_explorer');
    const el = document.getElementById('navigation-hub');
    if (el) {
      el.scrollIntoView({ behavior: 'smooth', block: 'start' });
    }
  };

  return (
    <div className="space-y-6">
      {/* 1-Click Atomic Resume Hero */}
      <ResumeHeroCard />

      {/* Global + Per-Course Progress Bars */}
      <ProgressOverviewGrid onSelectCourse={handleJumpToCourseInExplorer} />

      {/* SM-2 Spaced Repetition (SRS) Review & Mastery Reinforcement Widget */}
      <SRSReviewWidget />

      {/* Exam Simulator Quick-Launch & Google Drive Cloud Backup */}
      <section className="grid grid-cols-1 xl:grid-cols-2 gap-4">
        <div className="rounded-2xl border border-amber-500/35 bg-gradient-to-l from-amber-500/12 via-white to-white dark:from-amber-500/12 dark:via-[#0D1A33] dark:to-[#0D1A33] p-5 flex flex-col sm:flex-row sm:items-center justify-between gap-4 shadow-sm">
          <div className="flex items-start gap-3">
            <div className="p-2.5 rounded-xl bg-amber-500/15 text-amber-500 border border-amber-500/30 shrink-0">
              <GraduationCap className="w-5 h-5" />
            </div>
            <div>
              <h3 className="font-extrabold text-sm sm:text-base text-slate-900 dark:text-white">
                🎓 סימולטור מבחנים טכניוני (129 תרגילים · 42 מודולים)
              </h3>
              <p className="text-xs text-slate-600 dark:text-slate-300 mt-0.5">
                הפעל בוחן מהיר, בוחן אמצע או מבחן מלא עם GCC C99 חי, בדיקת הוכחות ועדכון SRS אוטומטי.
              </p>
            </div>
          </div>

          <Link
            href="/exam-simulator"
            className="inline-flex items-center justify-center gap-2 px-4 py-2.5 rounded-xl text-xs sm:text-sm font-extrabold bg-gradient-to-l from-amber-400 to-yellow-500 hover:from-amber-300 hover:to-yellow-400 text-slate-950 shadow-md shadow-amber-500/20 shrink-0 transition-all"
          >
            <Sparkles className="w-4 h-4" />
            <span>פתח סימולטור מבחנים</span>
          </Link>
        </div>

        <DriveBackupButton variant="card" />
      </section>

      {/* Dual Navigation Hub (Guided Queue <-> Free Explorer) */}
      <section id="navigation-hub" className="scroll-mt-20 space-y-4">
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
          <div>
            <h2 className="text-lg font-extrabold text-slate-900 dark:text-white">
              מרכז ניווט למידה — מסלול חכם או חוקר קורסים חופשי
            </h2>
            <p className="text-xs text-slate-500 dark:text-slate-400">
              בחר בין תור הלמידה האוטומטי מבוסס 71 קשרי הקדם לבין עיון חופשי בכל 10 הקורסים, 42
              המודולים ו-138 היחידות.
            </p>
          </div>

          <div className="inline-flex p-1 rounded-xl bg-slate-200/80 dark:bg-[#0D1A33] border border-slate-200 dark:border-slate-800 self-start sm:self-auto">
            <button
              type="button"
              onClick={() => handleModeSwitch('guided_queue')}
              className={`inline-flex items-center gap-2 px-4 py-2 rounded-lg text-xs sm:text-sm font-bold transition-all cursor-pointer ${
                mode === 'guided_queue'
                  ? 'bg-white dark:bg-amber-400 text-slate-950 shadow-sm'
                  : 'text-slate-600 dark:text-slate-300 hover:text-slate-900 dark:hover:text-white'
              }`}
            >
              <ListChecks className="w-4 h-4" />
              <span>מסלול חכם (Guided Queue)</span>
            </button>

            <button
              type="button"
              onClick={() => handleModeSwitch('free_explorer')}
              className={`inline-flex items-center gap-2 px-4 py-2 rounded-lg text-xs sm:text-sm font-bold transition-all cursor-pointer ${
                mode === 'free_explorer'
                  ? 'bg-white dark:bg-amber-400 text-slate-950 shadow-sm'
                  : 'text-slate-600 dark:text-slate-300 hover:text-slate-900 dark:hover:text-white'
              }`}
            >
              <Compass className="w-4 h-4" />
              <span>חוקר חופשי (Free Explorer)</span>
            </button>
          </div>
        </div>

        {mode === 'guided_queue' ? (
          <GuidedQueueView />
        ) : (
          <FreeExplorerView
            selectedCourseId={selectedCourseId}
            onSelectCourse={setSelectedCourseId}
          />
        )}
      </section>
    </div>
  );
}
