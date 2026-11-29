'use client';

import React from 'react';
import { Award, BookOpen, CheckCircle2, Flame, Layers3 } from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { getCourseVisual } from '@/lib/ui/courseTheme';

interface ProgressOverviewGridProps {
  onSelectCourse: (courseId: string) => void;
}

export function ProgressOverviewGrid({ onSelectCourse }: ProgressOverviewGridProps) {
  const { globalStats } = useLearningOS();

  return (
    <section className="space-y-4">
      {/* Top 3 KPI Summary Cards */}
      <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
        {/* Atomic Units Progress */}
        <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 shadow-sm">
          <div className="flex items-center justify-between mb-3">
            <span className="text-xs font-semibold text-slate-500 dark:text-slate-400">
              יחידות אטומיות שהושלמו
            </span>
            <BookOpen className="w-4 h-4 text-sky-500" />
          </div>
          <div className="flex items-baseline justify-between mb-2">
            <div className="text-2xl font-extrabold text-slate-900 dark:text-white font-mono" dir="ltr">
              {globalStats.completedUnits}
              <span className="text-sm font-medium text-slate-400">
                {' '}
                / {globalStats.totalUnits}
              </span>
            </div>
            <span className="text-sm font-bold text-sky-600 dark:text-cyan-400">
              {globalStats.overallPercent}%
            </span>
          </div>
          <div className="h-2 rounded-full bg-slate-100 dark:bg-slate-800 overflow-hidden">
            <div
              className="h-full rounded-full bg-gradient-to-l from-cyan-400 to-sky-500 transition-all duration-500"
              style={{ width: `${Math.max(globalStats.overallPercent, globalStats.completedUnits > 0 ? 3 : 0)}%` }}
            />
          </div>
          <p className="text-xs text-slate-500 dark:text-slate-400 mt-2">
            {globalStats.inProgressUnits} יחידות בתהליך · {globalStats.completedModules}/
            {globalStats.totalActiveModules} מודולים הושלמו
          </p>
        </div>

        {/* 3-Tier Practice Mastery */}
        <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 shadow-sm">
          <div className="flex items-center justify-between mb-3">
            <span className="text-xs font-semibold text-slate-500 dark:text-slate-400">
              שליטה בתרגול מדורג (3-Tier Mastery)
            </span>
            <Award className="w-4 h-4 text-amber-500" />
          </div>
          <div className="grid grid-cols-3 gap-2">
            <div className="rounded-xl bg-emerald-500/10 border border-emerald-500/20 p-2.5 text-center">
              <div className="text-[11px] font-semibold text-emerald-700 dark:text-emerald-300">
                Tier 1
              </div>
              <div className="text-lg font-extrabold text-slate-900 dark:text-white font-mono">
                {globalStats.tier1Completed}
              </div>
              <div className="text-[10px] text-slate-500 dark:text-slate-400">בסיס</div>
            </div>
            <div className="rounded-xl bg-sky-500/10 border border-sky-500/20 p-2.5 text-center">
              <div className="text-[11px] font-semibold text-sky-700 dark:text-sky-300">
                Tier 2
              </div>
              <div className="text-lg font-extrabold text-slate-900 dark:text-white font-mono">
                {globalStats.tier2Completed}
              </div>
              <div className="text-[10px] text-slate-500 dark:text-slate-400">יישום</div>
            </div>
            <div className="rounded-xl bg-amber-500/10 border border-amber-500/20 p-2.5 text-center">
              <div className="text-[11px] font-semibold text-amber-700 dark:text-amber-300">
                Tier 3
              </div>
              <div className="text-lg font-extrabold text-slate-900 dark:text-white font-mono">
                {globalStats.tier3Completed}
              </div>
              <div className="text-[10px] text-slate-500 dark:text-slate-400">מבחן טכניון</div>
            </div>
          </div>
          <p className="text-xs text-slate-500 dark:text-slate-400 mt-2">
            {globalStats.totalExercises} תרגילי בנק ראשוניים מאומתים זמינים לתרגול
          </p>
        </div>

        {/* Credits & Active Architecture Card */}
        <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 shadow-sm">
          <div className="flex items-center justify-between mb-3">
            <span className="text-xs font-semibold text-slate-500 dark:text-slate-400">
              מבנה התוכנית · ויטרבי סמסטר א׳
            </span>
            <Layers3 className="w-4 h-4 text-violet-500" />
          </div>
          <div className="flex items-baseline gap-2 mb-2">
            <span className="text-2xl font-extrabold text-slate-900 dark:text-white">
              18.0 נ״ז
            </span>
            <span className="text-xs font-semibold px-2 py-0.5 rounded-full bg-violet-500/15 text-violet-700 dark:text-violet-300">
              4 קורסי ליבה + גשר
            </span>
          </div>
          <div className="space-y-1 text-xs text-slate-600 dark:text-slate-300">
            <div className="flex items-center gap-1.5">
              <CheckCircle2 className="w-3.5 h-3.5 text-emerald-500 shrink-0" />
              <span>71 קשרי קדם מאומתים (DAG חסר מעגלים)</span>
            </div>
            <div className="flex items-center gap-1.5">
              <Flame className="w-3.5 h-3.5 text-amber-500 shrink-0" />
              <span>5 יחידות השלמת פערים קריטיות + סדר דדו מתוקן</span>
            </div>
          </div>
        </div>
      </div>

      {/* Per-Course Progress Bars (Layer 0 + 4 Semester A Courses) */}
      <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 shadow-sm">
        <div className="flex flex-wrap items-center justify-between gap-2 mb-4">
          <h2 className="text-sm font-bold text-slate-900 dark:text-white">
            התקדמות לפי קורס — שכבה 0 (גשר) + 4 קורסי סמסטר א׳
          </h2>
          <span className="text-xs text-slate-500 dark:text-slate-400">
            לחץ על קורס לפתיחה מידית בחוקר החופשי
          </span>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-3">
          {globalStats.courseSummaries.map((summary) => {
            const visual = getCourseVisual(summary.course.id);
            return (
              <button
                key={summary.course.id}
                type="button"
                onClick={() => onSelectCourse(summary.course.id)}
                className={`text-right rounded-xl border p-3.5 bg-slate-50/70 dark:bg-[#091326]/80 hover:bg-slate-100 dark:hover:bg-[#122242] transition-all cursor-pointer group ${visual.borderClass}`}
              >
                <div className="flex items-center justify-between gap-2 mb-1.5">
                  <span className={`text-[11px] font-bold px-2 py-0.5 rounded-md ${visual.badgeClass}`}>
                    {summary.course.layer === 0 ? 'Layer 0' : `${summary.course.credits.toFixed(1)} נ״ז`}
                  </span>
                  <span className="font-mono text-[11px] text-slate-500 dark:text-slate-400" dir="ltr">
                    {summary.course.course_code}
                  </span>
                </div>

                <div className="font-bold text-sm text-slate-900 dark:text-white group-hover:text-sky-600 dark:group-hover:text-amber-300 transition-colors line-clamp-1">
                  {summary.course.title_he}
                </div>

                <div className="flex items-center justify-between text-xs text-slate-500 dark:text-slate-400 mt-2 mb-1.5">
                  <span>
                    {summary.completedUnits}/{summary.totalUnits} יחידות
                  </span>
                  <span className="font-bold text-slate-800 dark:text-slate-200">
                    {summary.percentComplete}%
                  </span>
                </div>

                <div className="h-1.5 rounded-full bg-slate-200 dark:bg-slate-800 overflow-hidden">
                  <div
                    className={`h-full rounded-full transition-all duration-500 ${visual.barClass}`}
                    style={{
                      width: `${Math.max(summary.percentComplete, summary.completedUnits > 0 ? 4 : 0)}%`,
                    }}
                  />
                </div>
              </button>
            );
          })}
        </div>
      </div>
    </section>
  );
}
