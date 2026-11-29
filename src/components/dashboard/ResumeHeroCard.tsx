'use client';

import React from 'react';
import Link from 'next/link';
import {
  Clock,
  FileCode2,
  FolderOpen,
  Layers,
  Play,
  Sparkles,
  Video,
} from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { formatSecondsMMSS } from '@/lib/engine/videoResolver';
import { getCourseVisual, getTabLabelHe } from '@/lib/ui/courseTheme';

export function ResumeHeroCard() {
  const { dataset, userState, progressMap, globalStats } = useLearningOS();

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
  const hasDraft =
    Boolean(userState.draft_answer_md?.trim()) || Boolean(userState.draft_c_code?.trim());
  const driveRoot = dataset.googleDriveFolders?.root;

  return (
    <section className="relative overflow-hidden rounded-2xl border border-slate-200 dark:border-amber-500/25 bg-gradient-to-bl from-[#0E1E3C] via-[#0B1730] to-[#081022] text-white shadow-xl shadow-slate-950/20">
      {/* Subtle geometric accent */}
      <div
        aria-hidden
        className="pointer-events-none absolute -top-24 -left-24 w-72 h-72 rounded-full bg-amber-400/10 blur-3xl"
      />
      <div
        aria-hidden
        className="pointer-events-none absolute -bottom-24 right-1/4 w-72 h-72 rounded-full bg-cyan-400/10 blur-3xl"
      />

      <div className="relative p-6 sm:p-8 flex flex-col lg:flex-row lg:items-center justify-between gap-6">
        <div className="space-y-4 max-w-3xl">
          {/* Status Ribbon */}
          <div className="flex flex-wrap items-center gap-2 text-xs">
            <span className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full bg-amber-400/15 text-amber-300 border border-amber-400/35 font-semibold">
              <Sparkles className="w-3.5 h-3.5" />
              <span>1-Click Atomic Resume</span>
            </span>
            {course && (
              <span className={`px-2.5 py-1 rounded-full font-semibold ${visual.badgeClass}`}>
                {course.title_he} · <span className="font-mono" dir="ltr">{course.course_code}</span>
              </span>
            )}
            <span className="px-2.5 py-1 rounded-full bg-white/10 text-slate-200 font-mono text-[11px]" dir="ltr">
              {unit?.id}
            </span>
            {unit?.checkpoint_type === 'gap_filler' && (
              <span className="px-2.5 py-1 rounded-full bg-rose-500/20 text-rose-200 border border-rose-400/40 font-semibold">
                השלמת פער סילבוס טכניוני
              </span>
            )}
          </div>

          {/* Heading */}
          <div>
            <p className="text-xs sm:text-sm text-slate-300 mb-1">
              {mod ? `${mod.id} — ${mod.title_he}` : 'יחידת הלימוד הפעילה שלך'}
            </p>
            <h1 className="text-2xl sm:text-3xl font-extrabold tracking-tight text-white leading-snug">
              {unit?.title ?? 'מתחילים את המסע להנדסת חשמל'}
            </h1>
          </div>

          {/* Resume Telemetry Chips */}
          <div className="flex flex-wrap items-center gap-3 text-xs sm:text-sm text-slate-200">
            <div className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-white/8 border border-white/10">
              <Layers className="w-4 h-4 text-cyan-300" />
              <span>לשונית אחרונה:</span>
              <strong className="text-white">{getTabLabelHe(userState.last_active_tab)}</strong>
            </div>

            <div className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-white/8 border border-white/10">
              <Video className="w-4 h-4 text-amber-300" />
              <span>חותמת וידאו:</span>
              <strong className="font-mono text-amber-300" dir="ltr">
                {formatSecondsMMSS(savedSeconds)}
              </strong>
            </div>

            {unit && (
              <div className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-white/8 border border-white/10">
                <Clock className="w-4 h-4 text-emerald-300" />
                <span>~{unit.estimated_minutes} דק׳</span>
                {unitProg?.status === 'completed' && (
                  <span className="text-emerald-300 font-semibold">· הושלמה ✓</span>
                )}
              </div>
            )}

            {hasDraft && (
              <div className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-emerald-500/15 border border-emerald-400/30 text-emerald-200">
                <FileCode2 className="w-4 h-4" />
                <span>טיוטת פתרון שמורה וממתינה</span>
              </div>
            )}
          </div>
        </div>

        {/* CTA Column */}
        <div className="flex flex-col sm:flex-row lg:flex-col items-stretch sm:items-center lg:items-end gap-3 shrink-0">
          <Link
            href={`/workspace/${encodeURIComponent(unit?.id ?? 'BRG-01-U1')}?resume=1`}
            className="inline-flex items-center justify-center gap-2.5 px-6 py-4 rounded-xl bg-gradient-to-l from-amber-400 via-amber-400 to-yellow-500 hover:from-amber-300 hover:to-yellow-400 text-slate-950 font-extrabold text-base shadow-lg shadow-amber-500/25 transition-all hover:scale-[1.01] active:scale-[0.99]"
          >
            <span>המשך למידה עכשיו</span>
            <Play className="w-5 h-5 fill-slate-950 rotate-180" />
          </Link>

          <div className="flex items-center gap-2 text-xs">
            {driveRoot && (
              <a
                href={driveRoot.url}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl bg-white/10 hover:bg-white/15 border border-white/15 text-slate-100 font-medium transition-colors"
              >
                <FolderOpen className="w-4 h-4 text-amber-300" />
                <span>ספריית Drive ראשית</span>
              </a>
            )}
            <div className="px-3.5 py-2 rounded-xl bg-white/5 border border-white/10 text-slate-300">
              התקדמות כוללת:{' '}
              <strong className="text-white font-mono" dir="ltr">
                {globalStats.completedUnits}/{globalStats.totalUnits}
              </strong>
            </div>
          </div>
        </div>
      </div>
    </section>
  );
}
