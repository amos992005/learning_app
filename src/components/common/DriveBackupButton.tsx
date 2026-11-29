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
        'קובץ הסיכומים וההתקדמות הוכן והורד למחשב שלך. אפשר להעלות אותו ישירות לתיקיית Google Drive שלך.',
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
          // Seamlessly fall back to browser export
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
          className="inline-flex items-center gap-2 px-3.5 py-2 rounded-xl text-xs font-semibold border border-slate-200 bg-white text-slate-700 hover:bg-blue-50 hover:text-blue-800 hover:border-blue-200 transition-colors disabled:opacity-60 cursor-pointer"
        >
          {isBackingUp ? (
            <Loader2 className="w-3.5 h-3.5 animate-spin text-blue-700" />
          ) : (
            <CloudUpload className="w-3.5 h-3.5 text-blue-700" />
          )}
          <span>גיבוי סיכומים ל-Google Drive</span>
        </button>

        {error && (
          <div className="text-xs text-rose-700 flex items-center gap-1.5">
            <AlertCircle className="w-3.5 h-3.5 shrink-0" />
            <span>{error}</span>
          </div>
        )}

        {result?.ok && (
          <div className="rounded-xl border border-emerald-200 bg-emerald-50 px-3 py-2 text-xs text-emerald-900 flex flex-wrap items-center justify-between gap-2">
            <span className="inline-flex items-center gap-1.5 font-medium">
              <CheckCircle2 className="w-4 h-4 text-emerald-700 shrink-0" />
              <span>{result.noticeHe}</span>
            </span>
            {result.driveFolderUrl && (
              <a
                href={result.driveFileUrl || result.driveFolderUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-1 font-semibold text-blue-700 hover:underline"
              >
                <span>פתח תיקיית Drive</span>
                <ExternalLink className="w-3.5 h-3.5" />
              </a>
            )}
          </div>
        )}
      </div>
    );
  }

  return (
    <div className="rounded-2xl border border-slate-200 bg-white p-5 space-y-3 shadow-sm">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div className="flex items-center gap-3">
          <div className="p-2.5 rounded-xl bg-blue-50 text-blue-700 border border-blue-200">
            <CloudUpload className="w-5 h-5" />
          </div>
          <div>
            <h3 className="font-bold text-sm sm:text-base text-slate-900">
              גיבוי וייצוא הסיכומים וההתקדמות ל-Google Drive
            </h3>
            <p className="text-xs text-slate-600 mt-0.5">
              אוסף את כל הסיכומים האישיים וההתקדמות שלך לקובץ מסודר אחד שניתן לשמור ב-Google Drive.
            </p>
          </div>
        </div>

        <button
          type="button"
          disabled={isBackingUp}
          onClick={() => void handleBackup()}
          className="inline-flex items-center gap-2 px-4 py-2.5 rounded-xl text-xs sm:text-sm font-bold bg-blue-700 hover:bg-blue-800 text-white shadow-sm transition-colors disabled:opacity-60 cursor-pointer"
        >
          {isBackingUp ? (
            <Loader2 className="w-4 h-4 animate-spin" />
          ) : (
            <CloudUpload className="w-4 h-4" />
          )}
          <span>גבה סיכומים ל-Google Drive</span>
        </button>
      </div>

      {error && (
        <div className="rounded-xl border border-rose-200 bg-rose-50 px-3.5 py-2.5 text-xs text-rose-800 flex items-center gap-2">
          <AlertCircle className="w-4 h-4 shrink-0" />
          <span>{error}</span>
        </div>
      )}

      {result?.ok && result.stats && (
        <div className="rounded-xl border border-emerald-200 bg-emerald-50 p-3.5 space-y-2 text-xs">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <div className="flex items-center gap-2 font-semibold text-emerald-900">
              <CheckCircle2 className="w-4 h-4 text-emerald-700 shrink-0" />
              <span>{result.noticeHe}</span>
            </div>
            <span className="text-emerald-800 font-medium">
              {result.stats.completedUnits} מתוך {result.stats.totalUnits} שיעורים ·{' '}
              {result.stats.notesCount} סיכומים
            </span>
          </div>

          <div className="flex flex-wrap items-center gap-2 pt-1">
            {result.filename && result.markdown && (
              <button
                type="button"
                onClick={() => triggerDownload(result.filename!, result.markdown!)}
                className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg font-semibold bg-white border border-emerald-200 text-emerald-900 hover:bg-emerald-100/60 cursor-pointer"
              >
                <Download className="w-3.5 h-3.5" />
                <span>הורד קובץ שוב</span>
              </button>
            )}

            {result.driveFolderUrl && (
              <a
                href={result.driveFileUrl || result.driveFolderUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg font-semibold bg-blue-700 hover:bg-blue-800 text-white transition-colors"
              >
                <span>פתח את תיקיית Google Drive</span>
                <ExternalLink className="w-3.5 h-3.5" />
              </a>
            )}
          </div>
        </div>
      )}
    </div>
  );
}
