'use client';

import React from 'react';
import Link from 'next/link';
import { ArrowLeft, Clock, Video } from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { formatSecondsMMSS } from '@/lib/engine/videoResolver';
import { getCourseVisual } from '@/lib/ui/courseTheme';

/**
 * Extracts a calm, clean single-sentence Hebrew preview from a lesson's theory text
 * without exposing raw Markdown headings or LaTeX syntax.
 */
function extractPlainSummary(theoryMd: string | undefined, fallback: string): string {
  if (!theoryMd) return fallback;
  const lines = theoryMd.split('\n');
  for (const raw of lines) {
    const line = raw.trim();
    if (!line) continue;
    if (
      line.startsWith('#') ||
      line.startsWith('|') ||
      line.startsWith('---') ||
      line.startsWith('```') ||
      line.startsWith('$$') ||
      line.startsWith('>')
    ) {
      continue;
    }
    const cleaned = line
      .replace(/^\s*[-*•]\s+/, '')
      .replace(/\*\*([^*]+)\*\*/g, '$1')
      .replace(/\*([^*]+)\*/g, '$1')
      .replace(/`([^`]+)`/g, '$1')
      .replace(/\$[^$]+\$/g, '')
      .replace(/\s{2,}/g, ' ')
      .trim();
    if (cleaned.length >= 24) {
      const sentenceEnd = cleaned.search(/[.!?](?:\s|$)/);
      const firstSentence =
        sentenceEnd > 20 ? cleaned.slice(0, sentenceEnd + 1) : cleaned;
      return firstSentence.length > 165
        ? `${firstSentence.slice(0, 162).trim()}...`
        : firstSentence;
    }
  }
  return fallback;
}

export function ResumeHeroCard() {
  const { dataset, userState, progressMap } = useLearningOS();

  const unitId = userState.last_atomic_unit_id || dataset.atomicUnits[0]?.id || 'BRG-01-U1';
  const unit = dataset.atomicUnits.find((u) => u.id === unitId) ?? dataset.atomicUnits[0];
  const mod =
    dataset.modules.find((m) => m.id === (userState.last_module_id || unit?.module_id)) ??
    dataset.modules[0];
  const course =
    dataset.courses.find((c) => c.id === (userState.last_course_id || mod?.course_id)) ??
    dataset.courses[0];

  const visual = getCourseVisual(course?.id ?? '00000001');
  const unitProg = unit ? progressMap[unit.id] : undefined;
  const savedSeconds = Math.max(0, Math.floor(userState.video_timestamp_seconds || 0));

  // Compute 1-based lesson number within the course for friendly natural Hebrew display
  const courseLessonNumber = React.useMemo(() => {
    if (!course || !unit) return 1;
    const courseModuleIds = dataset.modules
      .filter((m) => m.course_id === course.id)
      .sort((a, b) => a.order_index - b.order_index)
      .map((m) => m.id);
    const orderedUnits = courseModuleIds.flatMap((mid) =>
      dataset.atomicUnits
        .filter((u) => u.module_id === mid)
        .sort((a, b) => a.order_index - b.order_index)
    );
    const idx = orderedUnits.findIndex((u) => u.id === unit.id);
    return idx >= 0 ? idx + 1 : 1;
  }, [course, dataset.atomicUnits, dataset.modules, unit]);

  const summaryLine = extractPlainSummary(
    unit?.theory_md,
    'הסבר ברור שלב-אחר-שלב, דוגמה פתורה וסרטון הרצאה מהטכניון.'
  );

  return (
    <section className="rounded-2xl border border-slate-200 bg-white p-6 sm:p-8 shadow-sm">
      <div className="flex flex-col md:flex-row md:items-center justify-between gap-6">
        <div className="space-y-3 max-w-2xl">
          <div className="flex flex-wrap items-center gap-2 text-xs">
            <span className="inline-flex items-center px-3 py-1 rounded-full bg-blue-50 text-blue-800 border border-blue-200 font-semibold">
              המשך מאיפה שעצרת
            </span>
            {course && (
              <span className={`px-2.5 py-1 rounded-full font-semibold ${visual.badgeClass}`}>
                {visual.shortHe} · שיעור {courseLessonNumber}
              </span>
            )}
            {unitProg?.status === 'completed' && (
              <span className="px-2.5 py-1 rounded-full bg-emerald-50 text-emerald-800 border border-emerald-200 font-semibold">
                הושלם ✓
              </span>
            )}
          </div>

          <h1 className="text-2xl sm:text-3xl font-extrabold tracking-tight text-slate-900 leading-snug">
            {unit?.title ?? 'מתחילים ללמוד להנדסת חשמל'}
          </h1>

          <p className="text-sm sm:text-[15px] text-slate-600 leading-relaxed">
            {summaryLine}
          </p>

          <div className="flex flex-wrap items-center gap-4 text-xs text-slate-500 pt-1">
            {unit && (
              <span className="inline-flex items-center gap-1.5">
                <Clock className="w-3.5 h-3.5 text-slate-400" />
                <span>כ-{unit.estimated_minutes} דקות</span>
              </span>
            )}
            {savedSeconds > 0 && (
              <span className="inline-flex items-center gap-1.5 text-blue-700 font-medium">
                <Video className="w-3.5 h-3.5" />
                <span>סרטון נעצר ב-{formatSecondsMMSS(savedSeconds)}</span>
              </span>
            )}
            {mod && (
              <span className="text-slate-400">
                פרק: <span className="text-slate-600 font-medium">{mod.title_he}</span>
              </span>
            )}
          </div>
        </div>

        <div className="shrink-0">
          <Link
            href={`/workspace/${encodeURIComponent(unit?.id ?? 'BRG-01-U1')}?resume=1`}
            className="w-full md:w-auto inline-flex items-center justify-center gap-2.5 px-7 py-4 rounded-xl bg-blue-700 hover:bg-blue-800 text-white font-bold text-base shadow-sm transition-colors"
          >
            <span>כניסה לשיעור</span>
            <ArrowLeft className="w-5 h-5" />
          </Link>
        </div>
      </div>
    </section>
  );
}
