'use client';

import React, { useEffect, useRef, useState } from 'react';
import {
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
      {/* Personal Notebook First (Most useful right after a lesson) */}
      <div className="rounded-2xl border border-slate-200 bg-white p-6 space-y-4 shadow-sm">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div className="flex items-center gap-2.5">
            <div className="p-2 rounded-xl bg-blue-50 text-blue-700 border border-blue-200">
              <NotebookPen className="w-5 h-5" />
            </div>
            <div>
              <h3 className="font-bold text-base text-slate-900">
                הסיכום האישי שלי לשיעור זה
              </h3>
              <p className="text-xs text-slate-500">
                רשום כאן נקודות מפתח, טעויות שכדאי להימנע מהן ונוסחאות — הכול נשמר אוטומטית.
              </p>
            </div>
          </div>

          <div className="flex items-center gap-2">
            <button
              type="button"
              onClick={() => setShowPreview((v) => !v)}
              className="inline-flex items-center gap-1.5 px-3 py-2 rounded-xl text-xs font-semibold border border-slate-200 bg-slate-50 text-slate-700 hover:bg-slate-100 cursor-pointer"
            >
              <Eye className="w-3.5 h-3.5" />
              <span>{showPreview ? 'הסתר תצוגה' : 'הצג תצוגה מקדימה'}</span>
            </button>
            <button
              type="button"
              onClick={handleSaveNow}
              className="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl text-xs font-bold bg-blue-700 hover:bg-blue-800 text-white transition-colors cursor-pointer"
            >
              <Save className="w-3.5 h-3.5" />
              <span>שמור סיכום</span>
            </button>
          </div>
        </div>

        <div className={`grid gap-4 ${showPreview ? 'grid-cols-1 lg:grid-cols-2' : 'grid-cols-1'}`}>
          <textarea
            value={notes}
            onChange={(e) => handleNotesChange(e.target.value)}
            rows={10}
            placeholder="כתוב כאן את הסיכום האישי שלך לשיעור, דגשים חשובים או שאלות לחזרה..."
            className="w-full rounded-xl p-4 text-sm bg-[#F8FAFC] border border-slate-200 text-slate-900 placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-blue-600/30 focus:border-blue-600 leading-7"
          />

          {showPreview && (
            <div className="min-h-[256px] rounded-xl p-4 bg-[#F8FAFC] border border-slate-200 overflow-x-auto">
              {notes.trim() ? (
                <MathMarkdown content={notes} />
              ) : (
                <p className="text-xs text-slate-400">
                  המחברת שלך לשיעור זה ריקה כרגע. כל מה שתכתוב כאן יישמר אוטומטית ויוצג בצורה
                  נקייה עם נוסחאות.
                </p>
              )}
            </div>
          )}
        </div>
      </div>

      {/* Course Formula Sheets, Books & Drive Folders */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-5">
        {/* Google Drive Folders */}
        <div className="rounded-2xl border border-slate-200 bg-white p-5 space-y-4 shadow-sm">
          <div className="flex items-center gap-2.5">
            <div className="p-2 rounded-xl bg-amber-50 text-amber-700 border border-amber-200">
              <FolderOpen className="w-5 h-5" />
            </div>
            <div>
              <h3 className="font-bold text-sm text-slate-900">תיקיות הקורס ב-Google Drive</h3>
              <p className="text-xs text-slate-500">
                סיכומים, מבחני עבר ודפי נוסחאות מאורגנים בענן
              </p>
            </div>
          </div>

          <div className="space-y-2.5">
            {courseDriveUrl && (
              <a
                href={courseDriveUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="flex items-center justify-between gap-3 p-3.5 rounded-xl border border-blue-200 bg-blue-50/60 hover:bg-blue-50 transition-colors"
              >
                <div>
                  <div className="font-bold text-sm text-blue-900">
                    תיקיית הקורס: {course.title_he}
                  </div>
                  <div className="text-xs text-slate-600 mt-0.5">
                    חומרי הקורס והרצאות ב-Google Drive
                  </div>
                </div>
                <ExternalLink className="w-4 h-4 text-blue-700 shrink-0" />
              </a>
            )}

            {formulaFolder && (
              <a
                href={formulaFolder.url}
                target="_blank"
                rel="noopener noreferrer"
                className="flex items-center justify-between gap-3 p-3.5 rounded-xl border border-slate-200 bg-[#F8FAFC] hover:bg-blue-50/40 hover:border-blue-200 transition-colors"
              >
                <div className="flex items-center gap-2.5">
                  <FileSpreadsheet className="w-4 h-4 text-blue-700 shrink-0" />
                  <div>
                    <div className="font-bold text-sm text-slate-900">
                      דפי נוסחאות ומבחני עבר
                    </div>
                    <div className="text-xs text-slate-500">תיקיית נוסחאונים משותפת</div>
                  </div>
                </div>
                <ExternalLink className="w-4 h-4 text-slate-500 shrink-0" />
              </a>
            )}

            {driveRoot && (
              <a
                href={driveRoot.url}
                target="_blank"
                rel="noopener noreferrer"
                className="flex items-center justify-between gap-3 p-3 rounded-xl border border-slate-200 bg-white hover:bg-slate-50 transition-colors"
              >
                <div className="text-xs font-semibold text-slate-700">
                  פתח את התיקייה הראשית ב-Google Drive
                </div>
                <ExternalLink className="w-3.5 h-3.5 text-slate-400 shrink-0" />
              </a>
            )}
          </div>
        </div>

        {/* Textbooks, Official Formula Sheets & Playlists */}
        <div className="rounded-2xl border border-slate-200 bg-white p-5 space-y-4 shadow-sm">
          <div className="flex items-center gap-2.5">
            <div className="p-2 rounded-xl bg-emerald-50 text-emerald-700 border border-emerald-200">
              <BookMarked className="w-5 h-5" />
            </div>
            <div>
              <h3 className="font-bold text-sm text-slate-900">
                ספרי לימוד, דפי נוסחאות ופלייליסטים רשמיים
              </h3>
              <p className="text-xs text-slate-500">{course.title_he}</p>
            </div>
          </div>

          <div className="space-y-2.5 text-xs">
            {course.resources_meta?.textbooks?.map((book) => (
              <a
                key={book.url}
                href={book.url}
                target="_blank"
                rel="noopener noreferrer"
                className="flex items-center justify-between gap-2 p-3 rounded-xl border border-emerald-200 bg-emerald-50/50 hover:bg-emerald-50 transition-colors"
              >
                <div>
                  <div className="font-bold text-slate-900">{book.title}</div>
                  <div className="text-slate-600">
                    {book.author}
                    {book.chapters_in_scope ? ` · פרקים רלוונטיים: ${book.chapters_in_scope}` : ''}
                  </div>
                </div>
                <ExternalLink className="w-4 h-4 text-emerald-700 shrink-0" />
              </a>
            ))}

            {course.resources_meta?.interactive_platform && (
              <a
                href={course.resources_meta.interactive_platform.url}
                target="_blank"
                rel="noopener noreferrer"
                className="flex items-center justify-between gap-2 p-3 rounded-xl border border-emerald-200 bg-emerald-50/50 hover:bg-emerald-50 transition-colors"
              >
                <div>
                  <div className="font-bold text-slate-900">
                    {course.resources_meta.interactive_platform.name}
                  </div>
                  <div className="text-slate-600">תרגול אינטראקטיבי בקמפוס IL</div>
                </div>
                <ExternalLink className="w-4 h-4 text-emerald-700 shrink-0" />
              </a>
            )}

            {course.id === '01140071' && (
              <a
                href="https://phys.technion.ac.il/images/downloads/courses/114071/formulas.pdf"
                target="_blank"
                rel="noopener noreferrer"
                className="flex items-center justify-between gap-2 p-3 rounded-xl border border-rose-200 bg-rose-50/60 hover:bg-rose-50 transition-colors"
              >
                <div>
                  <div className="font-bold text-rose-900">
                    דף הנוסחאות הרשמי של פיזיקה 1מ׳ (PDF)
                  </div>
                  <div className="text-rose-800/80">
                    מכניקה, תנע זוויתי, גוף קשיח, כבידה ויחסות פרטית
                  </div>
                </div>
                <ExternalLink className="w-4 h-4 text-rose-700 shrink-0" />
              </a>
            )}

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
                className="flex items-center justify-between gap-2 p-2.5 rounded-xl border border-slate-200 bg-[#F8FAFC] hover:bg-blue-50/50 hover:border-blue-200 transition-colors"
              >
                <div className="flex items-center gap-2 min-w-0">
                  <Video className="w-3.5 h-3.5 text-blue-700 shrink-0" />
                  <span className="truncate font-semibold text-slate-800">
                    {pl.instructor} — {pl.title}
                  </span>
                </div>
                <ExternalLink className="w-3.5 h-3.5 text-slate-400 shrink-0" />
              </a>
            ))}

            {bookMappingEntries.length > 0 && (
              <div className="rounded-xl bg-[#F8FAFC] border border-slate-200 p-3 space-y-1">
                <div className="font-bold text-slate-800">הפניות ספר לימוד לפרק זה:</div>
                {bookMappingEntries.map(([k, v]) => (
                  <div key={k} className="text-slate-600">
                    <span className="font-semibold text-slate-800">{k}:</span>{' '}
                    <span>{typeof v === 'string' ? v : JSON.stringify(v)}</span>
                  </div>
                ))}
              </div>
            )}
          </div>
        </div>
      </div>

      {/* Backup Card */}
      <DriveBackupButton variant="card" />
    </div>
  );
}
