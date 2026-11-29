'use client';

import React, { useState } from 'react';
import {
  CheckCircle2,
  ChevronDown,
  ChevronUp,
  History,
  RotateCcw,
  XCircle,
} from 'lucide-react';
import { MathMarkdown } from '@/components/common/MathMarkdown';
import type { EESubmission } from '@/types/curriculum';

interface SubmissionHistoryListProps {
  submissions: EESubmission[];
  onLoadSubmission: (sub: EESubmission) => void;
}

function formatHebrewDateTime(iso: string): string {
  try {
    return new Intl.DateTimeFormat('he-IL', {
      day: '2-digit',
      month: '2-digit',
      hour: '2-digit',
      minute: '2-digit',
    }).format(new Date(iso));
  } catch {
    return iso;
  }
}

export function SubmissionHistoryList({
  submissions,
  onLoadSubmission,
}: SubmissionHistoryListProps) {
  const [isOpen, setIsOpen] = useState(false);
  const [expandedId, setExpandedId] = useState<string | null>(null);

  if (submissions.length === 0) return null;

  const bestScore = Math.max(...submissions.map((s) => Number(s.score ?? 0)));

  return (
    <div className="pt-2 border-t border-slate-200/70 dark:border-slate-800 space-y-2.5">
      <button
        type="button"
        onClick={() => setIsOpen((v) => !v)}
        className="w-full flex items-center justify-between gap-2 text-xs font-bold text-slate-700 dark:text-slate-200 hover:text-sky-600 dark:hover:text-cyan-300 transition-colors cursor-pointer"
      >
        <span className="inline-flex items-center gap-1.5">
          <History className="w-4 h-4 text-violet-500" />
          <span>היסטוריית הגשות ({submissions.length})</span>
          <span className="px-2 py-0.5 rounded-full bg-violet-500/15 text-violet-700 dark:text-violet-300 font-mono text-[11px]">
            שיא: {Math.round(bestScore)}/100
          </span>
        </span>
        {isOpen ? <ChevronUp className="w-4 h-4" /> : <ChevronDown className="w-4 h-4" />}
      </button>

      {isOpen && (
        <div className="space-y-2">
          {submissions.slice(0, 8).map((sub, idx) => {
            const key = String(sub.id ?? `${sub.created_at}-${idx}`);
            const showFeedback = expandedId === key;

            return (
              <div
                key={key}
                className="rounded-xl border border-slate-200 dark:border-slate-800 bg-slate-50/80 dark:bg-[#091326] p-3 space-y-2"
              >
                <div className="flex flex-wrap items-center justify-between gap-2 text-xs">
                  <div className="flex items-center gap-2">
                    {sub.is_passed ? (
                      <CheckCircle2 className="w-4 h-4 text-emerald-500 shrink-0" />
                    ) : (
                      <XCircle className="w-4 h-4 text-amber-500 shrink-0" />
                    )}
                    <span
                      className={`font-mono font-extrabold ${
                        sub.is_passed
                          ? 'text-emerald-700 dark:text-emerald-300'
                          : 'text-amber-700 dark:text-amber-300'
                      }`}
                    >
                      {Math.round(sub.score)}/100
                    </span>
                    <span className="text-slate-500 dark:text-slate-400">
                      {formatHebrewDateTime(sub.created_at)}
                    </span>
                  </div>

                  <div className="flex items-center gap-2">
                    {sub.feedback_md && (
                      <button
                        type="button"
                        onClick={() => setExpandedId(showFeedback ? null : key)}
                        className="text-[11px] font-semibold text-sky-700 dark:text-cyan-300 hover:underline cursor-pointer"
                      >
                        {showFeedback ? 'הסתר משוב' : 'צפה במשוב'}
                      </button>
                    )}

                    <button
                      type="button"
                      onClick={() => onLoadSubmission(sub)}
                      className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg text-[11px] font-bold bg-white dark:bg-[#102140] border border-slate-200 dark:border-slate-700 text-slate-700 dark:text-slate-200 hover:border-amber-400 transition-colors cursor-pointer"
                    >
                      <RotateCcw className="w-3 h-3" />
                      <span>טען הגשה זו חזרה לעורך</span>
                    </button>
                  </div>
                </div>

                {showFeedback && sub.feedback_md && (
                  <div className="rounded-lg border border-slate-200/80 dark:border-slate-800 bg-white dark:bg-[#071122] p-3 text-xs">
                    <MathMarkdown content={sub.feedback_md} />
                  </div>
                )}
              </div>
            );
          })}
        </div>
      )}
    </div>
  );
}
