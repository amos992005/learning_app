'use client';

import React, { useMemo, useState } from 'react';
import Link from 'next/link';
import {
  AlertTriangle,
  ArrowLeft,
  BookMarked,
  CheckCircle2,
  ChevronDown,
  ChevronUp,
  Clock,
  ExternalLink,
  FolderOpen,
  LockOpen,
  Map,
  Search,
  ShieldAlert,
} from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { getUnitStatus } from '@/lib/engine/guidedQueue';
import { getCourseVisual } from '@/lib/ui/courseTheme';
import type { EvaluatedModule, ModuleUnlockStatus } from '@/types/curriculum';

interface FreeExplorerViewProps {
  selectedCourseId: string;
  onSelectCourse: (courseId: string) => void;
}

const STATUS_META: Record<
  ModuleUnlockStatus,
  { label: string; className: string; icon: React.ReactNode }
> = {
  completed: {
    label: 'הושלם',
    className:
      'bg-emerald-500/15 text-emerald-700 dark:text-emerald-300 border border-emerald-500/35',
    icon: <CheckCircle2 className="w-3.5 h-3.5" />,
  },
  in_progress: {
    label: 'בתהליך',
    className: 'bg-sky-500/15 text-sky-700 dark:text-sky-300 border border-sky-500/35',
    icon: <Clock className="w-3.5 h-3.5" />,
  },
  available: {
    label: 'זמין ללמידה',
    className: 'bg-cyan-500/15 text-cyan-700 dark:text-cyan-300 border border-cyan-500/35',
    icon: <LockOpen className="w-3.5 h-3.5" />,
  },
  prereq_recommended: {
    label: 'מומלץ להשלים קדם תחילה',
    className: 'bg-amber-500/15 text-amber-800 dark:text-amber-300 border border-amber-500/35',
    icon: <ShieldAlert className="w-3.5 h-3.5" />,
  },
};

export function FreeExplorerView({
  selectedCourseId,
  onSelectCourse,
}: FreeExplorerViewProps) {
  const { dataset, progressMap, evaluatedModules } = useLearningOS();
  const [searchQuery, setSearchQuery] = useState('');
  const [expandedModules, setExpandedModules] = useState<Record<string, boolean>>({});

  const coursesByLayer = useMemo(() => {
    const sorted = [...dataset.courses].sort((a, b) => a.display_order - b.display_order);
    return {
      layer0: sorted.filter((c) => c.layer === 0),
      layer1: sorted.filter((c) => c.layer === 1),
      layer2: sorted.filter((c) => c.layer === 2),
    };
  }, [dataset.courses]);

  const selectedCourse =
    dataset.courses.find((c) => c.id === selectedCourseId) ?? dataset.courses[0];

  const courseModules = useMemo(() => {
    if (!selectedCourse) return [];
    const mods = Array.from(evaluatedModules.values())
      .filter((em) => em.course.id === selectedCourse.id)
      .sort((a, b) => a.module.order_index - b.module.order_index);

    const q = searchQuery.trim().toLowerCase();
    if (!q) return mods;

    return mods.filter((em) => {
      if (
        em.module.id.toLowerCase().includes(q) ||
        em.module.title_he.toLowerCase().includes(q) ||
        (em.module.title_en ?? '').toLowerCase().includes(q) ||
        em.module.core_topics_he.toLowerCase().includes(q)
      ) {
        return true;
      }
      return em.units.some(
        (u) => u.id.toLowerCase().includes(q) || u.title.toLowerCase().includes(q)
      );
    });
  }, [evaluatedModules, selectedCourse, searchQuery]);

  const toggleModule = (modId: string) => {
    setExpandedModules((prev) => ({ ...prev, [modId]: !(prev[modId] ?? true) }));
  };

  const renderCourseCard = (courseId: string) => {
    const course = dataset.courses.find((c) => c.id === courseId);
    if (!course) return null;
    const visual = getCourseVisual(course.id);
    const isSelected = selectedCourse?.id === course.id;
    const mods = Array.from(evaluatedModules.values()).filter((m) => m.course.id === course.id);
    const totalUnits = mods.reduce((acc, m) => acc + m.totalUnits, 0);
    const doneUnits = mods.reduce((acc, m) => acc + m.completedUnitCount, 0);
    const pct = totalUnits > 0 ? Math.round((doneUnits / totalUnits) * 100) : 0;

    return (
      <button
        key={course.id}
        type="button"
        onClick={() => onSelectCourse(course.id)}
        className={`text-right rounded-2xl border p-4 transition-all cursor-pointer ${
          isSelected
            ? 'border-amber-400 bg-amber-500/[0.08] dark:bg-[#132648] shadow-md shadow-amber-500/10 ring-1 ring-amber-400/40'
            : 'border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] hover:border-slate-300 dark:hover:border-slate-700'
        }`}
      >
        <div className="flex items-center justify-between gap-2 mb-1.5">
          <span className={`text-[11px] font-bold px-2 py-0.5 rounded-md ${visual.badgeClass}`}>
            {course.layer === 0
              ? 'שכבה 0 · גשר'
              : course.layer === 1
                ? `${course.credits.toFixed(1)} נ״ז`
                : `סמסטר ב׳ · ${course.credits.toFixed(1)} נ״ז`}
          </span>
          <span className="font-mono text-[11px] text-slate-500 dark:text-slate-400" dir="ltr">
            {course.course_code}
          </span>
        </div>

        <div className="font-bold text-sm text-slate-900 dark:text-white leading-snug">
          {course.title_he}
        </div>
        <div className="text-[11px] text-slate-500 dark:text-slate-400 mt-0.5 line-clamp-1" dir="ltr">
          {course.title_en}
        </div>

        {course.status === 'active' ? (
          <div className="mt-3">
            <div className="flex items-center justify-between text-[11px] text-slate-500 dark:text-slate-400 mb-1">
              <span>
                {mods.length} מודולים · {doneUnits}/{totalUnits} יחידות
              </span>
              <span className="font-bold text-slate-800 dark:text-slate-200">{pct}%</span>
            </div>
            <div className="h-1.5 rounded-full bg-slate-200 dark:bg-slate-800 overflow-hidden">
              <div
                className={`h-full rounded-full ${visual.barClass}`}
                style={{ width: `${Math.max(pct, doneUnits > 0 ? 4 : 0)}%` }}
              />
            </div>
          </div>
        ) : (
          <div className="mt-3 inline-flex items-center gap-1 text-[11px] text-slate-500 dark:text-slate-400">
            <Map className="w-3.5 h-3.5" />
            <span>מפת דרכים (Layer 2 Roadmap)</span>
          </div>
        )}
      </button>
    );
  };

  return (
    <div className="space-y-6">
      {/* All 10 Courses Grid grouped by Layer */}
      <div className="space-y-4">
        <div>
          <h3 className="text-xs font-bold uppercase tracking-wider text-slate-500 dark:text-slate-400 mb-2">
            שכבה 0 (גשר אקדמי) + שכבה 1 (סמסטר א׳ פעיל — 18.0 נ״ז)
          </h3>
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-3">
            {coursesByLayer.layer0.map((c) => renderCourseCard(c.id))}
            {coursesByLayer.layer1.map((c) => renderCourseCard(c.id))}
          </div>
        </div>

        <div>
          <h3 className="text-xs font-bold uppercase tracking-wider text-slate-500 dark:text-slate-400 mb-2">
            שכבה 2 — מפת דרכים סמסטר ב׳ (22.0 נ״ז · Roadmap)
          </h3>
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-3">
            {coursesByLayer.layer2.map((c) => renderCourseCard(c.id))}
          </div>
        </div>
      </div>

      {/* Selected Course Detail & Module Tree */}
      {selectedCourse && (
        <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 sm:p-6 shadow-sm space-y-5">
          {/* Course Header */}
          <div className="flex flex-col lg:flex-row lg:items-start justify-between gap-4 pb-4 border-b border-slate-200 dark:border-slate-800">
            <div className="space-y-1.5">
              <div className="flex flex-wrap items-center gap-2">
                <span
                  className={`px-2.5 py-0.5 rounded-md text-xs font-bold ${getCourseVisual(selectedCourse.id).badgeClass}`}
                >
                  {selectedCourse.course_code}
                </span>
                <span className="text-xs text-slate-500 dark:text-slate-400">
                  {selectedCourse.credits.toFixed(1)} נק״ז ·{' '}
                  {selectedCourse.status === 'active' ? 'פעיל ללמידה מלאה' : 'מפת דרכים (סמסטר ב׳)'}
                </span>
              </div>
              <h3 className="text-xl font-extrabold text-slate-900 dark:text-white">
                {selectedCourse.title_he}
              </h3>
              {selectedCourse.description_he && (
                <p className="text-sm text-slate-600 dark:text-slate-300 max-w-3xl leading-relaxed">
                  {selectedCourse.description_he}
                </p>
              )}
            </div>

            {/* Course Quick External Links */}
            <div className="flex flex-wrap items-center gap-2 shrink-0">
              {selectedCourse.resources_meta?.google_drive_folder_url && (
                <a
                  href={selectedCourse.resources_meta.google_drive_folder_url}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl text-xs font-semibold bg-amber-500/15 text-amber-800 dark:text-amber-300 border border-amber-500/30 hover:bg-amber-500/25 transition-colors"
                >
                  <FolderOpen className="w-4 h-4" />
                  <span>תיקיית Drive של הקורס</span>
                  <ExternalLink className="w-3 h-3" />
                </a>
              )}
              {selectedCourse.resources_meta?.textbooks?.map((book) => (
                <a
                  key={book.url}
                  href={book.url}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl text-xs font-semibold bg-sky-500/10 text-sky-700 dark:text-cyan-300 border border-sky-500/25 hover:bg-sky-500/20 transition-colors"
                >
                  <BookMarked className="w-4 h-4" />
                  <span>{book.author} (PDF)</span>
                  <ExternalLink className="w-3 h-3" />
                </a>
              ))}
              {selectedCourse.resources_meta?.interactive_platform && (
                <a
                  href={selectedCourse.resources_meta.interactive_platform.url}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl text-xs font-semibold bg-emerald-500/10 text-emerald-700 dark:text-emerald-300 border border-emerald-500/25 hover:bg-emerald-500/20 transition-colors"
                >
                  <span>קמפוס IL</span>
                  <ExternalLink className="w-3 h-3" />
                </a>
              )}
            </div>
          </div>

          {selectedCourse.status === 'roadmap' ? (
            <div className="rounded-xl border border-slate-200 dark:border-slate-700/80 bg-slate-50 dark:bg-[#091326] p-5 space-y-3">
              <div className="flex items-center gap-2 font-bold text-sm text-slate-900 dark:text-white">
                <Map className="w-4 h-4 text-amber-400" />
                <span>קורס המשך בסמסטר ב׳ — פתוח לצפייה במפת הדרכים</span>
              </div>
              {selectedCourse.resources_meta?.prerequisites_semester_a && (
                <div className="text-xs text-slate-600 dark:text-slate-300">
                  <strong>דרישות קדם מסמסטר א׳:</strong>{' '}
                  <span className="font-mono" dir="ltr">
                    {selectedCourse.resources_meta.prerequisites_semester_a.join(', ')}
                  </span>
                </div>
              )}
              {selectedCourse.resources_meta?.playlist_continuation_note && (
                <p className="text-xs text-sky-700 dark:text-cyan-300">
                  {selectedCourse.resources_meta.playlist_continuation_note}
                </p>
              )}
              <p className="text-xs text-slate-500 dark:text-slate-400">
                מודולי הלימוד המפורטים של סמסטר ב׳ ייפתחו בשלב ההמשך לאחר סיום 18.0 הנ״ז של סמסטר א׳.
              </p>
            </div>
          ) : (
            <>
              {/* Search inside course */}
              <div className="relative max-w-md">
                <Search className="w-4 h-4 text-slate-400 absolute right-3.5 top-1/2 -translate-y-1/2" />
                <input
                  type="text"
                  value={searchQuery}
                  onChange={(e) => setSearchQuery(e.target.value)}
                  placeholder="חפש מודול, יחידה אטומית או נושא (למשל: דדו, רציפות, מצביעים)..."
                  className="w-full pr-10 pl-4 py-2.5 rounded-xl text-sm bg-slate-50 dark:bg-[#091326] border border-slate-200 dark:border-slate-700/80 text-slate-900 dark:text-white placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-amber-400/50"
                />
              </div>

              {/* Module Tree */}
              <div className="space-y-3">
                {courseModules.map((em: EvaluatedModule) => {
                  const statusInfo = STATUS_META[em.unlockStatus];
                  const isOpen = expandedModules[em.module.id] ?? true;

                  return (
                    <div
                      key={em.module.id}
                      className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-slate-50/70 dark:bg-[#091326]/70 overflow-hidden"
                    >
                      {/* Module Header Row */}
                      <button
                        type="button"
                        onClick={() => toggleModule(em.module.id)}
                        className="w-full p-4 text-right flex flex-col sm:flex-row sm:items-center justify-between gap-3 hover:bg-slate-100/70 dark:hover:bg-[#10203D]/70 transition-colors cursor-pointer"
                      >
                        <div className="space-y-1.5 min-w-0">
                          <div className="flex flex-wrap items-center gap-2 text-xs">
                            <span className="font-mono font-bold text-slate-700 dark:text-amber-300" dir="ltr">
                              {em.module.id}
                            </span>
                            <span
                              className={`inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full font-semibold ${statusInfo.className}`}
                            >
                              {statusInfo.icon}
                              <span>{statusInfo.label}</span>
                            </span>
                            {em.module.recommended_week && (
                              <span className="text-slate-500 dark:text-slate-400">
                                שבוע {em.module.recommended_week}
                              </span>
                            )}
                            {em.module.has_gap_filler && (
                              <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded-full bg-rose-500/15 text-rose-700 dark:text-rose-300 border border-rose-500/30 font-semibold">
                                <AlertTriangle className="w-3 h-3" />
                                <span>כולל השלמת פער</span>
                              </span>
                            )}
                            {em.module.is_optional_enrichment && (
                              <span className="px-2 py-0.5 rounded-full bg-violet-500/15 text-violet-700 dark:text-violet-300 font-semibold">
                                העשרה
                              </span>
                            )}
                          </div>

                          <div className="font-bold text-base text-slate-900 dark:text-white">
                            {em.module.title_he}
                          </div>
                          <p className="text-xs text-slate-600 dark:text-slate-400 line-clamp-2">
                            {em.module.core_topics_he}
                          </p>

                          {/* Missing prerequisites detail when applicable */}
                          {em.missingHardPrereqs.length > 0 && (
                            <div className="flex flex-wrap items-center gap-1.5 pt-1 text-[11px]">
                              <span className="text-amber-700 dark:text-amber-300 font-semibold">
                                קדם מומלץ שטרם הושלם:
                              </span>
                              {em.missingHardPrereqs.map(({ module: pm, dep }) => (
                                <span
                                  key={`${em.module.id}-${pm.id}`}
                                  title={dep.notes_he ?? undefined}
                                  className="px-2 py-0.5 rounded bg-amber-500/15 text-amber-800 dark:text-amber-200 border border-amber-500/30 font-mono"
                                  dir="ltr"
                                >
                                  {pm.id}
                                </span>
                              ))}
                            </div>
                          )}
                        </div>

                        <div className="flex items-center gap-3 shrink-0 self-end sm:self-center">
                          <div className="text-left">
                            <div className="text-xs font-bold text-slate-800 dark:text-slate-200">
                              {em.completedUnitCount}/{em.totalUnits} יחידות
                            </div>
                            <div className="text-[11px] text-slate-500 dark:text-slate-400">
                              ~{em.module.estimated_hours} שעות · {em.exercises.length} תרגילים
                            </div>
                          </div>
                          {isOpen ? (
                            <ChevronUp className="w-5 h-5 text-slate-400" />
                          ) : (
                            <ChevronDown className="w-5 h-5 text-slate-400" />
                          )}
                        </div>
                      </button>

                      {/* Atomic Units List */}
                      {isOpen && (
                        <div className="border-t border-slate-200/80 dark:border-slate-800 divide-y divide-slate-200/60 dark:divide-slate-800/80 bg-white dark:bg-[#0D1A33]">
                          {em.units.map((unit) => {
                            const uStatus = getUnitStatus(unit.id, progressMap);
                            const isGap = unit.checkpoint_type === 'gap_filler';
                            return (
                              <Link
                                key={unit.id}
                                href={`/workspace/${encodeURIComponent(unit.id)}`}
                                className="px-4 py-3 flex items-center justify-between gap-3 hover:bg-slate-50 dark:hover:bg-[#132445] transition-colors group"
                              >
                                <div className="flex items-center gap-3 min-w-0">
                                  <span
                                    className={`w-6 h-6 rounded-full flex items-center justify-center text-[11px] font-bold shrink-0 ${
                                      uStatus === 'completed'
                                        ? 'bg-emerald-500 text-white'
                                        : uStatus === 'in_progress'
                                          ? 'bg-sky-500/20 text-sky-600 dark:text-sky-300 border border-sky-500/40'
                                          : 'bg-slate-100 dark:bg-slate-800 text-slate-500 dark:text-slate-400'
                                    }`}
                                  >
                                    {uStatus === 'completed' ? '✓' : `U${unit.order_index}`}
                                  </span>

                                  <div className="min-w-0">
                                    <div className="flex flex-wrap items-center gap-2">
                                      <span className="font-semibold text-sm text-slate-900 dark:text-slate-100 group-hover:text-sky-600 dark:group-hover:text-amber-300 transition-colors">
                                        {unit.title}
                                      </span>
                                      {isGap && (
                                        <span className="text-[10px] font-bold px-2 py-0.5 rounded-full bg-rose-500/15 text-rose-700 dark:text-rose-300 border border-rose-500/35">
                                          השלמת פער ({unit.id})
                                        </span>
                                      )}
                                    </div>
                                    <div className="text-[11px] text-slate-500 dark:text-slate-400 flex items-center gap-2">
                                      <span className="font-mono" dir="ltr">
                                        {unit.id}
                                      </span>
                                      <span>·</span>
                                      <span>{unit.estimated_minutes} דק׳</span>
                                      {unit.video_resources_json.length > 0 && (
                                        <>
                                          <span>·</span>
                                          <span>
                                            {unit.video_resources_json.length} מקורות וידאו
                                          </span>
                                        </>
                                      )}
                                    </div>
                                  </div>
                                </div>

                                <span className="inline-flex items-center gap-1 text-xs font-semibold text-sky-700 dark:text-cyan-300 shrink-0 opacity-80 group-hover:opacity-100">
                                  <span>פתח</span>
                                  <ArrowLeft className="w-3.5 h-3.5" />
                                </span>
                              </Link>
                            );
                          })}
                        </div>
                      )}
                    </div>
                  );
                })}
              </div>
            </>
          )}
        </div>
      )}
    </div>
  );
}
