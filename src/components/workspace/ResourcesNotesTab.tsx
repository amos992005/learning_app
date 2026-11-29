'use client';

import React, { useEffect, useRef, useState } from 'react';
import {
  AlertTriangle,
  BookMarked,
  ExternalLink,
  Eye,
  FileSpreadsheet,
  FolderOpen,
  NotebookPen,
  Save,
  Video,
} from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { MathMarkdown } from '@/components/common/MathMarkdown';
import { DriveBackupButton } from '@/components/common/DriveBackupButton';
import type { EEAtomicUnit, EECourse, EEModule } from '@/types/curriculum';

interface ResourcesNotesTabProps {
  unit: EEAtomicUnit;
  moduleData: EEModule;
  course: EECourse;
}

export function ResourcesNotesTab({ unit, moduleData, course }: ResourcesNotesTabProps) {
  const { dataset, progressMap, saveUnitNotes } = useLearningOS();
  const initialNotes = progressMap[unit.id]?.notes_md ?? '';

  const [notes, setNotes] = useState(initialNotes);
  const [showPreview, setShowPreview] = useState(true);
  const saveTimerRef = useRef<number | null>(null);

  useEffect(() => {
    setNotes(progressMap[unit.id]?.notes_md ?? '');
  }, [unit.id, progressMap]);

  useEffect(() => {
    return () => {
      if (saveTimerRef.current) window.clearTimeout(saveTimerRef.current);
    };
  }, []);

  const handleNotesChange = (val: string) => {
    setNotes(val);
    if (saveTimerRef.current) window.clearTimeout(saveTimerRef.current);
    saveTimerRef.current = window.setTimeout(() => {
      void saveUnitNotes(unit.id, val);
    }, 900);
  };

  const handleSaveNow = () => {
    if (saveTimerRef.current) window.clearTimeout(saveTimerRef.current);
    void saveUnitNotes(unit.id, notes);
  };

  const driveRoot = dataset.googleDriveFolders?.root;
  const formulaFolder = dataset.googleDriveFolders?.formula_sheets;
  const courseDriveUrl = course.resources_meta?.google_drive_folder_url;
  const bookMappingEntries = Object.entries(moduleData.book_mapping_json ?? {});

  return (
    <div className="space-y-6">
      {/* Direct Google Drive & Official Course Resources */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-4">
        {/* Google Drive Hub Card */}
        <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 space-y-4 shadow-sm">
          <div className="flex items-center gap-2.5">
            <div className="p-2 rounded-xl bg-amber-500/15 text-amber-500">
              <FolderOpen className="w-5 h-5" />
            </div>
            <div>
              <h3 className="font-extrabold text-sm text-slate-900 dark:text-white">
                ספריית Google Drive מאומתת (Technion EE Prep Hub)
              </h3>
              <p className="text-xs text-slate-500 dark:text-slate-400">
                גישה מידית לסיכומים, מבחני עבר, נוסחאונים וחומרי הקורס בענן
              </p>
            </div>
          </div>

          <div className="space-y-2.5">
            {courseDriveUrl && (
              <a
                href={courseDriveUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="flex items-center justify-between gap-3 p-3.5 rounded-xl border border-amber-500/35 bg-amber-500/10 hover:bg-amber-500/15 transition-colors"
              >
                <div>
                  <div className="font-bold text-sm text-amber-900 dark:text-amber-200">
                    תיקיית הקורס: {course.title_he}
                  </div>
                  <div className="text-[11px] font-mono text-amber-700/90 dark:text-amber-300/80" dir="ltr">
                    {course.resources_meta.google_drive_folder_name}
                  </div>
                </div>
                <ExternalLink className="w-4 h-4 text-amber-500 shrink-0" />
              </a>
            )}

            {formulaFolder && (
              <a
                href={formulaFolder.url}
                target="_blank"
                rel="noopener noreferrer"
                className="flex items-center justify-between gap-3 p-3.5 rounded-xl border border-sky-500/30 bg-sky-500/8 hover:bg-sky-500/15 transition-colors"
              >
                <div className="flex items-center gap-2.5">
                  <FileSpreadsheet className="w-4 h-4 text-sky-500 shrink-0" />
                  <div>
                    <div className="font-bold text-sm text-slate-900 dark:text-white">
                      תיקיית נוסחאונים ומבחני עבר
                    </div>
                    <div className="text-[11px] font-mono text-slate-500 dark:text-slate-400" dir="ltr">
                      {formulaFolder.name}
                    </div>
                  </div>
                </div>
                <ExternalLink className="w-4 h-4 text-sky-500 shrink-0" />
              </a>
            )}

            {driveRoot && (
              <a
                href={driveRoot.url}
                target="_blank"
                rel="noopener noreferrer"
                className="flex items-center justify-between gap-3 p-3 rounded-xl border border-slate-200 dark:border-slate-800 bg-slate-50 dark:bg-[#091326] hover:border-slate-300 dark:hover:border-slate-700 transition-colors"
              >
                <div className="text-xs font-semibold text-slate-700 dark:text-slate-200">
                  פתח תיקיית שורש מלאה ({driveRoot.name})
                </div>
                <ExternalLink className="w-3.5 h-3.5 text-slate-400 shrink-0" />
              </a>
            )}
          </div>
        </div>

        {/* Textbooks, Formula Sheets & Official Playlists */}
        <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 space-y-4 shadow-sm">
          <div className="flex items-center gap-2.5">
            <div className="p-2 rounded-xl bg-cyan-500/15 text-cyan-500">
              <BookMarked className="w-5 h-5" />
            </div>
            <div>
              <h3 className="font-extrabold text-sm text-slate-900 dark:text-white">
                ספרי לימוד, נוסחאונים ופלייליסטים רשמיים
              </h3>
              <p className="text-xs text-slate-500 dark:text-slate-400">
                משאבים מאומתים עבור {course.title_he} ({course.course_code})
              </p>
            </div>
          </div>

          <div className="space-y-2.5 text-xs">
            {/* Textbooks (e.g. Yekutieli book.pdf) */}
            {course.resources_meta?.textbooks?.map((book) => (
              <a
                key={book.url}
                href={book.url}
                target="_blank"
                rel="noopener noreferrer"
                className="flex items-center justify-between gap-2 p-3 rounded-xl border border-emerald-500/30 bg-emerald-500/8 hover:bg-emerald-500/15 transition-colors"
              >
                <div>
                  <div className="font-bold text-slate-900 dark:text-white">{book.title}</div>
                  <div className="text-slate-600 dark:text-slate-300">
                    {book.author}
                    {book.chapters_in_scope ? ` · תחום סמסטר א׳: ${book.chapters_in_scope}` : ''}
                  </div>
                </div>
                <ExternalLink className="w-4 h-4 text-emerald-500 shrink-0" />
              </a>
            ))}

            {/* Campus IL */}
            {course.resources_meta?.interactive_platform && (
              <a
                href={course.resources_meta.interactive_platform.url}
                target="_blank"
                rel="noopener noreferrer"
                className="flex items-center justify-between gap-2 p-3 rounded-xl border border-emerald-500/30 bg-emerald-500/8 hover:bg-emerald-500/15 transition-colors"
              >
                <div>
                  <div className="font-bold text-slate-900 dark:text-white">
                    {course.resources_meta.interactive_platform.name}
                  </div>
                  <div className="text-slate-600 dark:text-slate-300">
                    פלטפורמת תרגול אינטראקטיבית מאומתת (13 שבועות)
                  </div>
                </div>
                <ExternalLink className="w-4 h-4 text-emerald-500 shrink-0" />
              </a>
            )}

            {/* Physics 1m Official Formula Sheet direct reference */}
            {course.id === '01140071' && (
              <a
                href="https://phys.technion.ac.il/images/downloads/courses/114071/formulas.pdf"
                target="_blank"
                rel="noopener noreferrer"
                className="flex items-center justify-between gap-2 p-3 rounded-xl border border-rose-500/30 bg-rose-500/10 hover:bg-rose-500/15 transition-colors"
              >
                <div>
                  <div className="font-bold text-rose-900 dark:text-rose-200">
                    דף הנוסחאות הרשמי של פיזיקה 1מ׳ (01140071 — הטכניון)
                  </div>
                  <div className="text-rose-700/80 dark:text-rose-300/80">
                    מכניקה, תנע זוויתי, גוף קשיח, כבידה ויחסות פרטית (PDF)
                  </div>
                </div>
                <ExternalLink className="w-4 h-4 text-rose-500 shrink-0" />
              </a>
            )}

            {/* Playlists */}
            {[
              ...(course.resources_meta?.primary_lectures ?? []),
              ...(course.resources_meta?.primary_recitations ?? []),
              ...(course.resources_meta?.complementary_foundation_lectures ?? []),
            ].map((pl) => (
              <a
                key={pl.playlist_id}
                href={pl.url}
                target="_blank"
                rel="noopener noreferrer"
                className="flex items-center justify-between gap-2 p-2.5 rounded-xl border border-slate-200 dark:border-slate-800 bg-slate-50 dark:bg-[#091326] hover:border-sky-400/50 transition-colors"
              >
                <div className="flex items-center gap-2 min-w-0">
                  <Video className="w-3.5 h-3.5 text-sky-500 shrink-0" />
                  <span className="truncate font-semibold text-slate-800 dark:text-slate-200">
                    {pl.instructor} — {pl.title}
                  </span>
                </div>
                <ExternalLink className="w-3.5 h-3.5 text-slate-400 shrink-0" />
              </a>
            ))}

            {/* Module-specific textbook / formula mapping */}
            {bookMappingEntries.length > 0 && (
              <div className="rounded-xl bg-slate-50 dark:bg-[#091326] border border-slate-200 dark:border-slate-800 p-3 space-y-1">
                <div className="font-bold text-slate-800 dark:text-slate-200">
                  מיפוי ספר / סיכום למודול {moduleData.id}:
                </div>
                {bookMappingEntries.map(([k, v]) => (
                  <div key={k} className="text-slate-600 dark:text-slate-300">
                    <span className="font-mono text-[11px] text-sky-600 dark:text-cyan-400">{k}:</span>{' '}
                    <span>{typeof v === 'string' ? v : JSON.stringify(v)}</span>
                  </div>
                ))}
              </div>
            )}

            {/* Gap Filler Warning if module has gap_notes */}
            {moduleData.gap_notes && (
              <div className="rounded-xl border border-rose-500/30 bg-rose-500/10 p-3 flex items-start gap-2 text-rose-900 dark:text-rose-200">
                <AlertTriangle className="w-4 h-4 text-rose-500 shrink-0 mt-0.5" />
                <div>
                  <strong>הערת פער סילבוס למודול:</strong> {moduleData.gap_notes}
                </div>
              </div>
            )}
          </div>
        </div>
      </div>

      {/* Google Drive Cloud Backup & Notebook Compiler */}
      <DriveBackupButton variant="card" />

      {/* Personal Unit Notebook (Autosaved to ee_unit_progress.notes_md) */}
      <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 space-y-4 shadow-sm">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div className="flex items-center gap-2.5">
            <div className="p-2 rounded-xl bg-violet-500/15 text-violet-500">
              <NotebookPen className="w-5 h-5" />
            </div>
            <div>
              <h3 className="font-extrabold text-base text-slate-900 dark:text-white">
                מחברת אישית ליחידה {unit.id} (Autosave לענן)
              </h3>
              <p className="text-xs text-slate-500 dark:text-slate-400">
                סיכומים אישיים, שאלות לחזרה ונוסחאות מפתח נשמרים אוטומטית עבור יחידה זו בעמודת{' '}
                <span className="font-mono">ee_unit_progress.notes_md</span>.
              </p>
            </div>
          </div>

          <div className="flex items-center gap-2">
            <button
              type="button"
              onClick={() => setShowPreview((v) => !v)}
              className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl text-xs font-semibold border border-slate-200 dark:border-slate-700 text-slate-700 dark:text-slate-200 hover:bg-slate-100 dark:hover:bg-slate-800 cursor-pointer"
            >
              <Eye className="w-3.5 h-3.5" />
              <span>{showPreview ? 'הסתר תצוגה' : 'הצג תצוגת KaTeX'}</span>
            </button>
            <button
              type="button"
              onClick={handleSaveNow}
              className="inline-flex items-center gap-1.5 px-3.5 py-1.5 rounded-xl text-xs font-bold bg-violet-600 hover:bg-violet-500 text-white transition-colors cursor-pointer"
            >
              <Save className="w-3.5 h-3.5" />
              <span>שמור מחברת</span>
            </button>
          </div>
        </div>

        <div className={`grid gap-4 ${showPreview ? 'grid-cols-1 lg:grid-cols-2' : 'grid-cols-1'}`}>
          <textarea
            value={notes}
            onChange={(e) => handleNotesChange(e.target.value)}
            rows={10}
            placeholder="כתוב כאן הערות אישיות, טעויות נפוצות להישמר מהן, או סיכום נוסחאות ב-Markdown ו-KaTeX..."
            className="w-full rounded-xl p-4 text-sm bg-slate-50 dark:bg-[#091326] border border-slate-200 dark:border-slate-700/80 text-slate-900 dark:text-slate-100 placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-violet-400/50 leading-6"
          />

          {showPreview && (
            <div className="min-h-[256px] rounded-xl p-4 bg-slate-50/70 dark:bg-[#071122] border border-slate-200 dark:border-slate-800 overflow-x-auto">
              {notes.trim() ? (
                <MathMarkdown content={notes} />
              ) : (
                <p className="text-xs text-slate-400">
                  המחברת שלך ליחידה זו ריקה כרגע. כל מה שתכתוב כאן יישמר אוטומטית ב-Supabase
                  ויוצג כאן עם תמיכת KaTeX מלאה.
                </p>
              )}
            </div>
          )}
        </div>
      </div>
    </div>
  );
}
