'use client';

import React, { useMemo, useState } from 'react';
import Link from 'next/link';
import {
  AlertTriangle,
  ArrowLeft,
  Clock,
  GitBranch,
  PlayCircle,
  Sparkles,
} from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { getCourseVisual } from '@/lib/ui/courseTheme';

export function GuidedQueueView() {
  const { dataset, guidedQueue } = useLearningOS();
  const [courseFilter, setCourseFilter] = useState<string>('ALL');
  const [onlyGapFillers, setOnlyGapFillers] = useState<boolean>(false);
  const [visibleLimit, setVisibleLimit] = useState<number>(20);

  const activeCourses = useMemo(
    () =>
      dataset.courses
        .filter((c) => c.status === 'active')
        .sort((a, b) => a.display_order - b.display_order),
    [dataset.courses]
  );

  const filteredQueue = useMemo(() => {
    return guidedQueue.filter((item) => {
      if (courseFilter !== 'ALL' && item.course.id !== courseFilter) return false;
      if (onlyGapFillers && !item.isGapFiller) return false;
      return true;
    });
  }, [guidedQueue, courseFilter, onlyGapFillers]);

  const displayed = filteredQueue.slice(0, visibleLimit);

  return (
    <div className="space-y-4">
      {/* Algorithm Explanation Banner */}
      <div className="rounded-2xl border border-sky-500/25 bg-sky-500/8 dark:bg-sky-950/30 p-4 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
        <div className="flex items-start gap-3">
          <div className="p-2 rounded-xl bg-sky-500/15 text-sky-600 dark:text-cyan-300 shrink-0 mt-0.5">
            <GitBranch className="w-5 h-5" />
          </div>
          <div>
            <h3 className="font-bold text-sm text-slate-900 dark:text-white">
              מסלול חכם מבוסס DAG (Interleaved Guided Queue)
            </h3>
            <p className="text-xs text-slate-600 dark:text-slate-300 leading-relaxed mt-0.5">
              התור אוכף בזמן אמת את כל <strong>71 קשרי הקדם</strong>: מתעדף את שכבת הגשר (
              <span className="font-mono" dir="ltr">
                BRG-01..03
              </span>
              ) ולאחר מכן משלב לסירוגין בין אלגברה 1מ1, חדו״א 1ת׳, מדמ״ח C ופיזיקה 1מ׳ לפי שבועות
              הסמסטר, מבלי לשבור תלויות מתמטיות.
            </p>
          </div>
        </div>

        <div className="text-xs font-semibold text-sky-700 dark:text-cyan-300 shrink-0 px-3 py-1.5 rounded-lg bg-white/70 dark:bg-slate-900/70 border border-sky-500/20">
          נותרו בתור: {filteredQueue.length} יחידות
        </div>
      </div>

      {/* Filters */}
      <div className="flex flex-wrap items-center gap-2">
        <button
          type="button"
          onClick={() => setCourseFilter('ALL')}
          className={`px-3 py-1.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
            courseFilter === 'ALL'
              ? 'bg-slate-900 dark:bg-amber-400 text-white dark:text-slate-950'
              : 'bg-white dark:bg-[#0D1A33] border border-slate-200 dark:border-slate-800 text-slate-600 dark:text-slate-300 hover:bg-slate-100 dark:hover:bg-slate-800'
          }`}
        >
          כל הקורסים ({guidedQueue.length})
        </button>

        {activeCourses.map((course) => {
          const visual = getCourseVisual(course.id);
          const count = guidedQueue.filter((q) => q.course.id === course.id).length;
          return (
            <button
              key={course.id}
              type="button"
              onClick={() => setCourseFilter(course.id)}
              className={`px-3 py-1.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
                courseFilter === course.id
                  ? 'bg-slate-900 dark:bg-amber-400 text-white dark:text-slate-950'
                  : 'bg-white dark:bg-[#0D1A33] border border-slate-200 dark:border-slate-800 text-slate-600 dark:text-slate-300 hover:bg-slate-100 dark:hover:bg-slate-800'
              }`}
            >
              {visual.shortHe} ({count})
            </button>
          );
        })}

        <button
          type="button"
          onClick={() => setOnlyGapFillers((v) => !v)}
          className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer mr-auto ${
            onlyGapFillers
              ? 'bg-rose-500 text-white'
              : 'bg-rose-500/10 text-rose-700 dark:text-rose-300 border border-rose-500/30 hover:bg-rose-500/20'
          }`}
        >
          <AlertTriangle className="w-3.5 h-3.5" />
          <span>השלמות פער בלבד</span>
        </button>
      </div>

      {/* Queue List */}
      {displayed.length === 0 ? (
        <div className="rounded-2xl border border-emerald-500/30 bg-emerald-500/10 p-8 text-center">
          <Sparkles className="w-8 h-8 text-emerald-500 mx-auto mb-2" />
          <h3 className="font-bold text-base text-slate-900 dark:text-white">
            אין יחידות פתוחות בסינון הנוכחי!
          </h3>
          <p className="text-xs text-slate-600 dark:text-slate-300 mt-1">
            כל הכבוד — או שסיימת את כל היחידות במסלול זה, או שניתן לשנות את הסינון למעלה.
          </p>
        </div>
      ) : (
        <div className="space-y-2.5">
          {displayed.map((entry, idx) => {
            const visual = getCourseVisual(entry.course.id);
            const isNextUp = idx === 0 && courseFilter === 'ALL' && !onlyGapFillers;

            return (
              <div
                key={entry.unit.id}
                className={`rounded-2xl border p-4 transition-all flex flex-col sm:flex-row sm:items-center justify-between gap-4 ${
                  isNextUp || entry.isCurrentResume
                    ? 'border-amber-500/45 bg-amber-500/[0.06] dark:bg-amber-500/[0.07] shadow-md shadow-amber-500/5'
                    : 'border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] hover:border-slate-300 dark:hover:border-slate-700'
                }`}
              >
                <div className="flex items-start gap-3.5 min-w-0">
                  {/* Rank circle */}
                  <div
                    className={`w-9 h-9 rounded-xl flex items-center justify-center font-mono text-xs font-extrabold shrink-0 ${
                      isNextUp
                        ? 'bg-amber-400 text-slate-950'
                        : 'bg-slate-100 dark:bg-slate-800/90 text-slate-600 dark:text-slate-300'
                    }`}
                  >
                    #{entry.rank}
                  </div>

                  <div className="min-w-0 space-y-1">
                    <div className="flex flex-wrap items-center gap-1.5 text-[11px]">
                      <span className={`px-2 py-0.5 rounded-md font-bold ${visual.badgeClass}`}>
                        {visual.shortHe}
                      </span>
                      <span className="font-mono text-slate-500 dark:text-slate-400" dir="ltr">
                        {entry.unit.id}
                      </span>
                      {entry.isCurrentResume && (
                        <span className="px-2 py-0.5 rounded-md bg-amber-500/20 text-amber-800 dark:text-amber-300 font-semibold">
                          נקודת המשך נוכחית
                        </span>
                      )}
                      {entry.status === 'in_progress' && (
                        <span className="px-2 py-0.5 rounded-md bg-sky-500/15 text-sky-700 dark:text-sky-300 font-semibold">
                          בתהליך
                        </span>
                      )}
                      {entry.isGapFiller && (
                        <span className="px-2 py-0.5 rounded-md bg-rose-500/15 text-rose-700 dark:text-rose-300 border border-rose-500/30 font-semibold">
                          פער סילבוס מאומת
                        </span>
                      )}
                    </div>

                    <h4 className="font-bold text-sm sm:text-base text-slate-900 dark:text-white leading-snug">
                      {entry.unit.title}
                    </h4>

                    <div className="flex flex-wrap items-center gap-x-3 gap-y-1 text-xs text-slate-500 dark:text-slate-400">
                      <span>{entry.module.title_he}</span>
                      <span>•</span>
                      <span className="text-sky-700 dark:text-cyan-300 font-medium">
                        {entry.reasonHe}
                      </span>
                      <span>•</span>
                      <span className="inline-flex items-center gap-1">
                        <Clock className="w-3.5 h-3.5" />
                        {entry.unit.estimated_minutes} דק׳
                      </span>
                    </div>
                  </div>
                </div>

                <Link
                  href={`/workspace/${encodeURIComponent(entry.unit.id)}`}
                  className={`inline-flex items-center justify-center gap-2 px-4 py-2.5 rounded-xl text-xs sm:text-sm font-bold shrink-0 transition-all ${
                    isNextUp || entry.isCurrentResume
                      ? 'bg-amber-400 hover:bg-amber-300 text-slate-950 shadow-sm'
                      : 'bg-slate-900 dark:bg-slate-800 hover:bg-slate-800 dark:hover:bg-slate-700 text-white'
                  }`}
                >
                  <PlayCircle className="w-4 h-4" />
                  <span>{entry.status === 'in_progress' ? 'המשך יחידה' : 'התחל למידה'}</span>
                  <ArrowLeft className="w-3.5 h-3.5" />
                </Link>
              </div>
            );
          })}

          {filteredQueue.length > visibleLimit && (
            <div className="text-center pt-2">
              <button
                type="button"
                onClick={() => setVisibleLimit((n) => n + 25)}
                className="px-5 py-2.5 rounded-xl text-xs font-bold border border-slate-200 dark:border-slate-700 bg-white dark:bg-[#0D1A33] text-slate-700 dark:text-slate-200 hover:bg-slate-50 dark:hover:bg-slate-800 transition-colors cursor-pointer"
              >
                הצג עוד יחידות בתור ({filteredQueue.length - visibleLimit} נוספות)
              </button>
            </div>
          )}
        </div>
      )}
    </div>
  );
}
