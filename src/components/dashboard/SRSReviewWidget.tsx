'use client';

import React, { useState } from 'react';
import Link from 'next/link';
import {
  ArrowLeft,
  Brain,
  CheckCircle2,
  Clock,
  Flame,
  Sparkles,
} from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { formatNextReviewHe } from '@/lib/engine/srsEngine';
import { getCourseVisual } from '@/lib/ui/courseTheme';
import type { SRSRating } from '@/types/curriculum';

export function SRSReviewWidget() {
  const { srsDueUnits, progressMap, rateUnitSRS } = useLearningOS();
  const [busyUnitId, setBusyUnitId] = useState<string | null>(null);
  const [recentlyRated, setRecentlyRated] = useState<Record<string, string>>({});

  const trackedUnitsCount = Object.values(progressMap).filter(
    (p) => p.status !== 'not_started'
  ).length;

  const handleRate = async (unitId: string, rating: SRSRating, labelHe: string) => {
    setBusyUnitId(unitId);
    try {
      await rateUnitSRS(unitId, rating);
      setRecentlyRated((prev) => ({ ...prev, [unitId]: labelHe }));
    } finally {
      setBusyUnitId(null);
    }
  };

  return (
    <section className="rounded-2xl border border-violet-500/25 bg-white dark:bg-[#0D1A33] p-5 shadow-sm space-y-4">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div className="flex items-center gap-3">
          <div className="p-2.5 rounded-xl bg-violet-500/15 text-violet-600 dark:text-violet-300">
            <Brain className="w-5 h-5" />
          </div>
          <div>
            <h2 className="text-base font-extrabold text-slate-900 dark:text-white flex items-center gap-2">
              <span>חזרה חכמה (SM-2 SRS) ושימור זיכרון</span>
              {srsDueUnits.length > 0 && (
                <span className="px-2 py-0.5 rounded-full text-xs font-bold bg-rose-500/15 text-rose-700 dark:text-rose-300 border border-rose-500/30">
                  {srsDueUnits.length} לחזרה / חיזוק
                </span>
              )}
            </h2>
            <p className="text-xs text-slate-500 dark:text-slate-400">
              מתזמן אוטומטית חזרות במרווחי 1 → 3 → 7 → 14 → 30 ימים לפי ציון שליטה (
              <span className="font-mono">mastery_score</span>) והצלחה ב-3 ה-Tiers.
            </p>
          </div>
        </div>

        <span className="text-xs font-semibold px-3 py-1 rounded-full bg-slate-100 dark:bg-slate-800/80 text-slate-600 dark:text-slate-300">
          יחידות במעקב SRS: {trackedUnitsCount}
        </span>
      </div>

      {srsDueUnits.length === 0 ? (
        <div className="rounded-xl border border-emerald-500/25 bg-emerald-500/[0.06] p-4 flex items-center gap-3 text-xs text-slate-700 dark:text-slate-200">
          {trackedUnitsCount === 0 ? (
            <>
              <Sparkles className="w-5 h-5 text-violet-400 shrink-0" />
              <span>
                התחל ללמוד ולהגיש תרגילים ביחידה הראשונה — אלגוריתם ה-SM-2 יחשב אוטומטית את
                תאריך החזרה האופטימלי (
                <span className="font-mono">next_review_at</span>) ויעלה לכאן יחידות הדורשות
                שימור או חיזוק מתחת ל-70%.
              </span>
            </>
          ) : (
            <>
              <CheckCircle2 className="w-5 h-5 text-emerald-500 shrink-0" />
              <span>
                מעולה! אין כרגע יחידות שמועד החזרה שלהן חלף או שציון השליטה בהן נמוך מ-70%.
                המשך להתקדם בתור החכם (Guided Queue).
              </span>
            </>
          )}
        </div>
      ) : (
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-3">
          {srsDueUnits.slice(0, 6).map((item) => {
            const visual = getCourseVisual(item.course.id);
            const mastery = Math.round(Number(item.progress.mastery_score ?? 0));
            const isBusy = busyUnitId === item.unit.id;
            const ratedLabel = recentlyRated[item.unit.id];

            return (
              <div
                key={item.unit.id}
                className="rounded-xl border border-slate-200 dark:border-slate-800 bg-slate-50/75 dark:bg-[#091326] p-4 flex flex-col justify-between gap-3"
              >
                <div className="space-y-1.5">
                  <div className="flex flex-wrap items-center justify-between gap-2 text-[11px]">
                    <div className="flex flex-wrap items-center gap-1.5">
                      <span className={`px-2 py-0.5 rounded-md font-bold ${visual.badgeClass}`}>
                        {visual.shortHe}
                      </span>
                      <span className="font-mono text-slate-500 dark:text-slate-400" dir="ltr">
                        {item.unit.id}
                      </span>
                      {item.reason === 'due_review' ? (
                        <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded-full bg-rose-500/15 text-rose-700 dark:text-rose-300 font-bold">
                          <Clock className="w-3 h-3" />
                          <span>
                            {item.overdueDays > 0
                              ? `באיחור ${item.overdueDays} ימים`
                              : 'מועד חזרה היום'}
                          </span>
                        </span>
                      ) : (
                        <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded-full bg-amber-500/15 text-amber-800 dark:text-amber-300 font-bold">
                          <Flame className="w-3 h-3" />
                          <span>דורש חיזוק ({mastery}%)</span>
                        </span>
                      )}
                    </div>

                    <span className="font-mono font-bold text-slate-700 dark:text-slate-300">
                      שליטה: {mastery}%
                    </span>
                  </div>

                  <div className="font-bold text-sm text-slate-900 dark:text-white leading-snug">
                    {item.unit.title}
                  </div>
                  <div className="text-[11px] text-slate-500 dark:text-slate-400">
                    {item.module.title_he} · מרווח נוכחי: {item.progress.srs_interval_days} ימים (
                    {formatNextReviewHe(item.progress.next_review_at)})
                  </div>
                </div>

                {/* Actions: Jump to practice OR rate recall quality directly */}
                <div className="flex flex-wrap items-center justify-between gap-2 pt-2 border-t border-slate-200/70 dark:border-slate-800">
                  <div className="flex items-center gap-1">
                    <span className="text-[10px] font-bold text-slate-500 dark:text-slate-400 ml-1">
                      דרג חזרה:
                    </span>
                    <button
                      type="button"
                      disabled={isBusy}
                      onClick={() => void handleRate(item.unit.id, 'hard', 'קשה (מחר)')}
                      className="px-2 py-1 rounded-lg text-[11px] font-bold bg-rose-500/12 hover:bg-rose-500/25 text-rose-700 dark:text-rose-300 border border-rose-500/30 transition-colors cursor-pointer disabled:opacity-50"
                    >
                      קשה
                    </button>
                    <button
                      type="button"
                      disabled={isBusy}
                      onClick={() => void handleRate(item.unit.id, 'medium', 'בינוני')}
                      className="px-2 py-1 rounded-lg text-[11px] font-bold bg-amber-500/12 hover:bg-amber-500/25 text-amber-800 dark:text-amber-300 border border-amber-500/30 transition-colors cursor-pointer disabled:opacity-50"
                    >
                      בינוני
                    </button>
                    <button
                      type="button"
                      disabled={isBusy}
                      onClick={() => void handleRate(item.unit.id, 'easy', 'קל')}
                      className="px-2 py-1 rounded-lg text-[11px] font-bold bg-emerald-500/12 hover:bg-emerald-500/25 text-emerald-700 dark:text-emerald-300 border border-emerald-500/30 transition-colors cursor-pointer disabled:opacity-50"
                    >
                      קל
                    </button>
                    {ratedLabel && (
                      <span className="text-[10px] text-emerald-500 font-semibold mr-1">
                        עודכן ({ratedLabel}) ✓
                      </span>
                    )}
                  </div>

                  <Link
                    href={`/workspace/${encodeURIComponent(item.unit.id)}`}
                    className="inline-flex items-center gap-1 px-3 py-1.5 rounded-lg text-xs font-bold bg-violet-600 hover:bg-violet-500 text-white transition-colors"
                  >
                    <span>לתרגול חוזר</span>
                    <ArrowLeft className="w-3.5 h-3.5" />
                  </Link>
                </div>
              </div>
            );
          })}
        </div>
      )}
    </section>
  );
}
