'use client';

import React, { useEffect, useState } from 'react';
import { Compass, ListChecks } from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { ResumeHeroCard } from '@/components/dashboard/ResumeHeroCard';
import { ProgressOverviewGrid } from '@/components/dashboard/ProgressOverviewGrid';
import { SRSReviewWidget } from '@/components/dashboard/SRSReviewWidget';
import { GuidedQueueView } from '@/components/navigation/GuidedQueueView';
import { FreeExplorerView } from '@/components/navigation/FreeExplorerView';
import type { LearningMode } from '@/types/curriculum';

interface DashboardClientProps {
  initialView?: string;
  initialCourse?: string;
}

export function DashboardClient({ initialView, initialCourse }: DashboardClientProps) {
  const { userState, setLearningMode } = useLearningOS();

  const [mode, setMode] = useState<LearningMode>(() => {
    if (initialView === 'free_explorer' || initialView === 'guided_queue') return initialView;
    return userState.learning_mode ?? 'guided_queue';
  });
  const [selectedCourseId, setSelectedCourseId] = useState<string>(
    initialCourse || userState.last_course_id || '00000001'
  );

  useEffect(() => {
    if (initialView === 'free_explorer' || initialView === 'guided_queue') {
      setMode(initialView);
    } else if (userState.learning_mode) {
      setMode(userState.learning_mode);
    }
    if (initialCourse) {
      setSelectedCourseId(initialCourse);
    }
  }, [initialView, initialCourse, userState.learning_mode]);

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
