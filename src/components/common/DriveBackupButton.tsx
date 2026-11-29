'use client';

import React, { useState } from 'react';
import {
  CheckCircle2,
  CloudUpload,
  Download,
  ExternalLink,
  Loader2,
  AlertCircle,
} from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { compileNotebookMarkdown } from '@/lib/backup/notebookCompiler';
import { isStaticRuntime } from '@/lib/runtime/env';

const DRIVE_HUB_FALLBACK_URL =
  'https://drive.google.com/drive/folders/12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3';

interface DriveBackupApiResponse {
  ok: boolean;
  filename?: string;
  markdown?: string;
  stats?: {
    totalModules: number;
    completedUnits: number;
    totalUnits: number;
    globalMasteryPct: number;
    notesCount: number;
    submissionsCount: number;
    passedSubmissionsCount: number;
    generatedAtIso: string;
  };
  localSnapshotPath?: string | null;
  driveSyncMode?: 'direct_drive_api' | 'download_and_hub_link';
  driveFolderUrl?: string;
  driveFileUrl?: string | null;
  noticeHe?: string;
  error?: string;
}

interface DriveBackupButtonProps {
  variant?: 'compact' | 'card';
}

export function DriveBackupButton({ variant = 'card' }: DriveBackupButtonProps) {
  const { dataset, userState, progressMap, submissions } = useLearningOS();
  const [isBackingUp, setIsBackingUp] = useState(false);
  const [result, setResult] = useState<DriveBackupApiResponse | null>(null);
  const [error, setError] = useState<string | null>(null);

  const triggerDownload = (filename: string, markdown: string) => {
    const blob = new Blob([markdown], { type: 'text/markdown;charset=utf-8' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = filename;
    document.body.appendChild(a);
    a.click();
    a.remove();
    window.setTimeout(() => URL.revokeObjectURL(url), 1000);
  };

  const runClientSideBackup = (): DriveBackupApiResponse => {
    const compiled = compileNotebookMarkdown({
      dataset,
      userState,
      progressMap,
      submissions,
    });
    const folderUrl = dataset.googleDriveFolders?.root?.url || DRIVE_HUB_FALLBACK_URL;
    return {
      ok: true,
      filename: compiled.filename,
      markdown: compiled.markdown,
      stats: compiled.stats,
      driveSyncMode: 'download_and_hub_link',
      driveFolderUrl: folderUrl,
      driveFileUrl: null,
      noticeHe:
        'קובץ המחברת ודוח השליטה קומפל בדפדפן והורד אוטומטית למחשבך. לחץ על הכפתור לפתיחת תיקיית Technion_EE_Prep_Hub ב-Google Drive.',
    };
  };

  const handleBackup = async () => {
    setIsBackingUp(true);
    setError(null);
    try {
      let data: DriveBackupApiResponse | null = null;

      if (!isStaticRuntime()) {
        try {
          const res = await fetch('/api/drive-backup', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({
              userState,
              progressMap,
              submissions,
            }),
          });
          if (res.ok) {
            const ct = res.headers.get('content-type') || '';
            if (ct.includes('application/json')) {
              const json = (await res.json()) as DriveBackupApiResponse;
              if (json.ok) {
                data = json;
              }
            }
          }
        } catch {
          // Seamlessly fall back to client-side Markdown compiler
        }
      }

      if (!data) {
        data = runClientSideBackup();
      }

      setResult(data);
      if (data.filename && data.markdown) {
        triggerDownload(data.filename, data.markdown);
      }
    } catch (err) {
      setError(err instanceof Error ? err.message : 'שגיאה בהפקת הגיבוי');
    } finally {
      setIsBackingUp(false);
    }
  };

  if (variant === 'compact') {
    return (
      <div className="space-y-2">
        <button
          type="button"
          disabled={isBackingUp}
          onClick={() => void handleBackup()}
          className="inline-flex items-center gap-2 px-3.5 py-2 rounded-xl text-xs font-extrabold bg-sky-600 hover:bg-sky-500 text-white shadow-sm transition-colors disabled:opacity-60 cursor-pointer"
        >
          {isBackingUp ? (
            <Loader2 className="w-4 h-4 animate-spin" />
          ) : (
            <CloudUpload className="w-4 h-4" />
          )}
          <span>☁️ גבה מחברות והתקדמות ל-Google Drive</span>
        </button>

        {error && (
          <div className="text-xs text-rose-600 dark:text-rose-300 flex items-center gap-1.5">
            <AlertCircle className="w-3.5 h-3.5 shrink-0" />
            <span>{error}</span>
          </div>
        )}

        {result?.ok && (
          <div className="rounded-xl border border-emerald-500/35 bg-emerald-500/10 px-3 py-2 text-xs text-emerald-900 dark:text-emerald-200 flex flex-wrap items-center justify-between gap-2">
            <span className="inline-flex items-center gap-1.5 font-semibold">
              <CheckCircle2 className="w-4 h-4 text-emerald-500 shrink-0" />
              <span>{result.noticeHe}</span>
            </span>
            {result.driveFolderUrl && (
              <a
                href={result.driveFileUrl || result.driveFolderUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-1 font-bold text-emerald-700 dark:text-emerald-300 underline"
              >
                <span>פתח Technion_EE_Prep_Hub</span>
                <ExternalLink className="w-3.5 h-3.5" />
              </a>
            )}
          </div>
        )}
      </div>
    );
  }

  return (
    <div className="rounded-2xl border border-sky-500/30 bg-gradient-to-l from-sky-500/10 via-white to-white dark:from-sky-500/12 dark:via-[#0D1A33] dark:to-[#0D1A33] p-5 space-y-3 shadow-sm">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div className="flex items-center gap-3">
          <div className="p-2.5 rounded-xl bg-sky-500/15 text-sky-500 border border-sky-500/30">
            <CloudUpload className="w-5 h-5" />
          </div>
          <div>
            <h3 className="font-extrabold text-sm sm:text-base text-slate-900 dark:text-white">
              גיבוי וייצוא מחברות + דוח שליטה ל-Google Drive
            </h3>
            <p className="text-xs text-slate-600 dark:text-slate-300">
              מקמפל את כל המחברות האישיות (<span className="font-mono">notes_md</span>), מטריצת 42 המודולים ויומן ההגשות לקובץ{' '}
              <span className="font-mono text-sky-700 dark:text-cyan-300">
                Technion_EE_My_Notebook_and_Progress.md
              </span>
            </p>
          </div>
        </div>

        <button
          type="button"
          disabled={isBackingUp}
          onClick={() => void handleBackup()}
          className="inline-flex items-center gap-2 px-4 py-2.5 rounded-xl text-xs sm:text-sm font-extrabold bg-gradient-to-l from-sky-500 to-cyan-500 hover:from-sky-400 hover:to-cyan-400 text-slate-950 shadow-md shadow-sky-500/20 transition-all disabled:opacity-60 cursor-pointer"
        >
          {isBackingUp ? (
            <Loader2 className="w-4 h-4 animate-spin" />
          ) : (
            <CloudUpload className="w-4 h-4" />
          )}
          <span>☁️ גבה מחברות והתקדמות ל-Google Drive</span>
        </button>
      </div>

      {error && (
        <div className="rounded-xl border border-rose-500/35 bg-rose-500/10 px-3.5 py-2.5 text-xs text-rose-700 dark:text-rose-200 flex items-center gap-2">
          <AlertCircle className="w-4 h-4 shrink-0" />
          <span>{error}</span>
        </div>
      )}

      {result?.ok && result.stats && (
        <div className="rounded-xl border border-emerald-500/35 bg-emerald-500/10 p-3.5 space-y-2 text-xs">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <div className="flex items-center gap-2 font-bold text-emerald-900 dark:text-emerald-200">
              <CheckCircle2 className="w-4 h-4 text-emerald-500 shrink-0" />
              <span>{result.noticeHe}</span>
            </div>
            <span className="font-mono text-[11px] text-emerald-700 dark:text-emerald-300" dir="ltr">
              {result.stats.completedUnits}/{result.stats.totalUnits} units · {result.stats.notesCount} notes · {result.stats.submissionsCount} subs
            </span>
          </div>

          <div className="flex flex-wrap items-center gap-2 pt-1">
            {result.filename && result.markdown && (
              <button
                type="button"
                onClick={() => triggerDownload(result.filename!, result.markdown!)}
                className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg font-bold bg-white dark:bg-[#091326] border border-emerald-500/40 text-emerald-800 dark:text-emerald-200 hover:bg-emerald-500/10 cursor-pointer"
              >
                <Download className="w-3.5 h-3.5" />
                <span>הורד שוב ({result.filename})</span>
              </button>
            )}

            {result.driveFolderUrl && (
              <a
                href={result.driveFileUrl || result.driveFolderUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg font-bold bg-emerald-600 hover:bg-emerald-500 text-white transition-colors"
              >
                <span>פתח תיקיית Technion_EE_Prep_Hub ב-Drive</span>
                <ExternalLink className="w-3.5 h-3.5" />
              </a>
            )}
          </div>
        </div>
      )}
    </div>
  );
}
