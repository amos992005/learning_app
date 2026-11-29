'use client';

import React, { useMemo, useState } from 'react';
import Link from 'next/link';
import {
  ArrowLeft,
  BookOpen,
  CheckCircle2,
  ChevronDown,
  ChevronUp,
  Circle,
  Clock,
  GraduationCap,
  RefreshCw,
} from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { ResumeHeroCard } from '@/components/dashboard/ResumeHeroCard';
import { DriveBackupButton } from '@/components/common/DriveBackupButton';
import { getCourseVisual } from '@/lib/ui/courseTheme';

const SEMESTER_1_COURSE_ORDER = [
  '00000001',
  '01040064',
  '01040012',
  '02340117',
  '01140071',
] as const;

const PLAIN_COURSE_META: Record<
  string,
  { titleHe: string; subtitleHe: string; codeDisplay?: string }
> = {
  '00000001': {
    titleHe: 'הגשר האקדמי — הכנה מאפס מהתיכון לטכניון',
    subtitleHe:
      'לוגיקה, סימנים מתמטיים, שיטות הוכחה, טריגונומטריה וכלים בפיזיקה — סוגר את הפער בין 5 יח״ל ליום הראשון בטכניון.',
  },
  '01040064': {
    titleHe: 'אלגברה לינארית 1מ1',
    codeDisplay: '01040064',
    subtitleHe:
      'מספרים מרוכבים, מערכות משוואות, מטריצות, מרחבים וקטוריים, העתקות לינאריות וערכים עצמיים.',
  },
  '01040012': {
    titleHe: 'חדו״א 1ת׳',
    codeDisplay: '01040012',
    subtitleHe:
      'גבולות של סדרות ופונקציות, רציפות, נגזרות, פיתוח טיילור ואינטגרלים — עם הסברים והוכחות שלב-אחר-שלב.',
  },
  '02340117': {
    titleHe: 'מבוא למדעי המחשב בשפת C',
    codeDisplay: '02340117',
    subtitleHe:
      'תכנות מאפס בשפת C: משתנים, לולאות, פונקציות, מערכים, מצביעים, רקורסיה וזיכרון דינמי עם הרצת קוד חיה.',
  },
  '01140071': {
    titleHe: 'פיזיקה 1מ׳',
    codeDisplay: '01140071',
    subtitleHe:
      'מכניקה קלאסית ותורת היחסות הפרטית: קינמטיקה, חוקי ניוטון, עבודה ואנרגיה, תנע, גוף קשיח ותנודות.',
  },
};

export function DashboardClient() {
  const { dataset, progressMap, srsDueUnits, userState } = useLearningOS();

  // Default to expanding the student's current active course (or Bridge first)
  const [expandedCourseId, setExpandedCourseId] = useState<string | null>(
    userState.last_course_id || '00000001'
  );
  const [showDueReviews, setShowDueReviews] = useState<boolean>(false);

  const courseCards = useMemo(() => {
    return SEMESTER_1_COURSE_ORDER.map((courseId) => {
      const course = dataset.courses.find((c) => c.id === courseId);
      const modules = dataset.modules
        .filter((m) => m.course_id === courseId)
        .sort((a, b) => a.order_index - b.order_index)
        .map((mod, mIdx) => {
          const units = dataset.atomicUnits
            .filter((u) => u.module_id === mod.id)
            .sort((a, b) => a.order_index - b.order_index);
          const completedInMod = units.filter(
            (u) => progressMap[u.id]?.status === 'completed'
          ).length;
          return {
            module: mod,
            chapterNumber: mIdx + 1,
            units,
            completedInMod,
          };
        });

      const allUnits = modules.flatMap((m) => m.units);
      const completedCount = allUnits.filter(
        (u) => progressMap[u.id]?.status === 'completed'
      ).length;
      const totalCount = allUnits.length;
      const percent = totalCount > 0 ? Math.round((completedCount / totalCount) * 100) : 0;
      const nextUnit =
        allUnits.find((u) => progressMap[u.id]?.status !== 'completed') ?? allUnits[0];

      return {
        courseId,
        course,
        meta: PLAIN_COURSE_META[courseId],
        visual: getCourseVisual(courseId),
        modules,
        completedCount,
        totalCount,
        percent,
        nextUnit,
      };
    }).filter((entry) => entry.totalCount > 0);
  }, [dataset.atomicUnits, dataset.courses, dataset.modules, progressMap]);

  const totalCompletedAll = courseCards.reduce((sum, c) => sum + c.completedCount, 0);
  const totalLessonsAll = courseCards.reduce((sum, c) => sum + c.totalCount, 0);

  return (
    <div className="max-w-5xl mx-auto space-y-8">
      {/* 1. Single Clean "Continue Where You Left Off" Hero */}
      <ResumeHeroCard />

      {/* 2. Five Calm, Spacious Semester 1 Course Cards */}
      <section className="space-y-4">
        <div className="flex flex-wrap items-end justify-between gap-2">
          <div>
            <h2 className="text-xl font-extrabold text-slate-900">
              הקורסים שלך לסמסטר א׳
            </h2>
            <p className="text-sm text-slate-600 mt-0.5">
              בחר קורס ופתח את רשימת הפרקים והשיעורים המסודרת כדי ללמוד בקצב שלך.
            </p>
          </div>
          <span className="text-xs font-medium text-slate-500">
            סה״כ הושלמו {totalCompletedAll} מתוך {totalLessonsAll} שיעורים
          </span>
        </div>

        <div className="space-y-4">
          {courseCards.map((card) => {
            const isExpanded = expandedCourseId === card.courseId;
            let runningLessonIndex = 0;

            return (
              <div
                key={card.courseId}
                className="rounded-2xl border border-slate-200 bg-white shadow-sm overflow-hidden transition-shadow hover:shadow-md/40"
              >
                {/* Course Summary Header */}
                <div className="p-5 sm:p-6 space-y-4">
                  <div className="flex flex-col sm:flex-row sm:items-start justify-between gap-4">
                    <div className="space-y-1.5 max-w-2xl">
                      <div className="flex flex-wrap items-center gap-2">
                        <span
                          className={`text-xs font-semibold px-2.5 py-0.5 rounded-full ${card.visual.badgeClass}`}
                        >
                          {card.meta.codeDisplay ? `קורס ${card.meta.codeDisplay}` : 'שלב פתיחה מומלץ'}
                        </span>
                        <span className="text-xs text-slate-500">
                          {card.modules.length} פרקים · {card.totalCount} שיעורים
                        </span>
                      </div>

                      <h3 className="text-lg sm:text-xl font-bold text-slate-900">
                        {card.meta.titleHe}
                      </h3>

                      <p className="text-sm text-slate-600 leading-relaxed">
                        {card.meta.subtitleHe}
                      </p>
                    </div>

                    {/* Direct Course Actions */}
                    <div className="flex flex-wrap sm:flex-col items-stretch sm:items-end gap-2 shrink-0">
                      {card.nextUnit && (
                        <Link
                          href={`/workspace/${encodeURIComponent(card.nextUnit.id)}`}
                          className="inline-flex items-center justify-center gap-1.5 px-4 py-2.5 rounded-xl bg-blue-700 hover:bg-blue-800 text-white text-xs sm:text-sm font-bold transition-colors"
                        >
                          <span>
                            {card.completedCount === 0 ? 'התחל בקורס' : 'המשך לשיעור הבא'}
                          </span>
                          <ArrowLeft className="w-4 h-4" />
                        </Link>
                      )}

                      <button
                        type="button"
                        onClick={() =>
                          setExpandedCourseId((prev) =>
                            prev === card.courseId ? null : card.courseId
                          )
                        }
                        className="inline-flex items-center justify-center gap-1.5 px-4 py-2 rounded-xl border border-slate-200 bg-slate-50 hover:bg-slate-100 text-slate-700 text-xs font-semibold transition-colors cursor-pointer"
                      >
                        <BookOpen className="w-3.5 h-3.5 text-slate-500" />
                        <span>{isExpanded ? 'הסתר פרקים ושיעורים' : 'הצג פרקים ושיעורים'}</span>
                        {isExpanded ? (
                          <ChevronUp className="w-4 h-4" />
                        ) : (
                          <ChevronDown className="w-4 h-4" />
                        )}
                      </button>
                    </div>
                  </div>

                  {/* Clean Progress Bar */}
                  <div className="space-y-1.5">
                    <div className="flex items-center justify-between text-xs text-slate-600">
                      <span className="font-medium">
                        {card.completedCount} מתוך {card.totalCount} שיעורים הושלמו
                      </span>
                      <span className="font-semibold text-slate-700">{card.percent}%</span>
                    </div>
                    <div className="w-full h-2 rounded-full bg-slate-100 overflow-hidden">
                      <div
                        className={`h-full rounded-full transition-all duration-300 ${card.visual.barClass}`}
                        style={{ width: `${card.percent}%` }}
                      />
                    </div>
                  </div>
                </div>

                {/* Expandable Ordered Chapter & Lesson List */}
                {isExpanded && (
                  <div className="border-t border-slate-200 bg-[#F8FAFC] p-5 sm:p-6 space-y-5">
                    {card.modules.map(({ module: mod, chapterNumber, units, completedInMod }) => (
                      <div
                        key={mod.id}
                        className="rounded-xl border border-slate-200 bg-white overflow-hidden"
                      >
                        <div className="px-4 py-3 bg-slate-50/90 border-b border-slate-200 flex flex-wrap items-center justify-between gap-2">
                          <h4 className="font-bold text-sm text-slate-900">
                            פרק {chapterNumber}: {mod.title_he}
                          </h4>
                          <span className="text-xs text-slate-500">
                            {completedInMod} / {units.length} הושלמו
                          </span>
                        </div>

                        <div className="divide-y divide-slate-100">
                          {units.map((u) => {
                            runningLessonIndex += 1;
                            const lessonNum = runningLessonIndex;
                            const done = progressMap[u.id]?.status === 'completed';
                            const isRecommended = card.nextUnit?.id === u.id && !done;

                            return (
                              <Link
                                key={u.id}
                                href={`/workspace/${encodeURIComponent(u.id)}`}
                                className="flex items-center justify-between gap-3 px-4 py-3.5 hover:bg-blue-50/50 transition-colors group"
                              >
                                <div className="flex items-center gap-3 min-w-0">
                                  {done ? (
                                    <CheckCircle2 className="w-5 h-5 text-emerald-600 shrink-0" />
                                  ) : (
                                    <Circle className="w-5 h-5 text-slate-300 group-hover:text-blue-600 shrink-0 transition-colors" />
                                  )}
                                  <div className="min-w-0">
                                    <div className="flex flex-wrap items-center gap-2">
                                      <span className="text-xs font-semibold text-slate-500">
                                        שיעור {lessonNum}
                                      </span>
                                      {isRecommended && (
                                        <span className="text-[11px] font-semibold px-2 py-0.5 rounded-full bg-blue-50 text-blue-800 border border-blue-200">
                                          הבא בתור
                                        </span>
                                      )}
                                    </div>
                                    <div className="text-sm font-semibold text-slate-900 group-hover:text-blue-800 transition-colors truncate">
                                      {u.title}
                                    </div>
                                  </div>
                                </div>

                                <div className="flex items-center gap-3 shrink-0 text-xs text-slate-500">
                                  <span className="hidden sm:inline-flex items-center gap-1">
                                    <Clock className="w-3.5 h-3.5 text-slate-400" />
                                    כ-{u.estimated_minutes} דק׳
                                  </span>
                                  <span className="text-blue-700 font-semibold inline-flex items-center gap-1">
                                    <span>כניסה</span>
                                    <ArrowLeft className="w-3.5 h-3.5" />
                                  </span>
                                </div>
                              </Link>
                            );
                          })}
                        </div>
                      </div>
                    ))}
                  </div>
                )}
              </div>
            );
          })}
        </div>
      </section>

      {/* 3. Quiet Bottom Utility Strip (Reviews, Exam Simulator, Backup) */}
      <section className="rounded-2xl border border-slate-200 bg-white p-5 shadow-xs space-y-4">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div className="flex flex-wrap items-center gap-3">
            <Link
              href="/exam-simulator"
              className="inline-flex items-center gap-2 px-4 py-2 rounded-xl text-xs font-semibold border border-slate-200 bg-slate-50 text-slate-800 hover:bg-blue-50 hover:text-blue-800 hover:border-blue-200 transition-colors"
            >
              <GraduationCap className="w-4 h-4 text-blue-700" />
              <span>סימולטור מבחנים ותרגול מסכם</span>
            </Link>

            {srsDueUnits.length > 0 && (
              <button
                type="button"
                onClick={() => setShowDueReviews((v) => !v)}
                className="inline-flex items-center gap-2 px-4 py-2 rounded-xl text-xs font-semibold border border-amber-200 bg-amber-50 text-amber-900 hover:bg-amber-100/70 transition-colors cursor-pointer"
              >
                <RefreshCw className="w-3.5 h-3.5 text-amber-700" />
                <span>חזרה יומית: {srsDueUnits.length} שיעורים שכדאי לרענן</span>
              </button>
            )}
          </div>

          <DriveBackupButton variant="compact" />
        </div>

        {showDueReviews && srsDueUnits.length > 0 && (
          <div className="pt-3 border-t border-slate-100 space-y-2">
            <div className="text-xs font-semibold text-slate-600">
              שיעורים מומלצים לרענון מהיר היום:
            </div>
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
              {srsDueUnits.slice(0, 6).map((item) => (
                <Link
                  key={item.unit.id}
                  href={`/workspace/${encodeURIComponent(item.unit.id)}`}
                  className="flex items-center justify-between gap-2 px-3.5 py-2.5 rounded-xl border border-slate-200 bg-[#F8FAFC] hover:bg-blue-50/60 hover:border-blue-200 transition-colors text-xs"
                >
                  <span className="font-semibold text-slate-800 truncate">
                    {item.unit.title}
                  </span>
                  <span className="text-blue-700 font-semibold shrink-0">לרענון ←</span>
                </Link>
              ))}
            </div>
          </div>
        )}
      </section>
    </div>
  );
}
