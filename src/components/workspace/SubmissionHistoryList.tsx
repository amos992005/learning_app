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
    <div className="pt-3 border-t border-slate-100 space-y-2.5">
      <button
        type="button"
        onClick={() => setIsOpen((v) => !v)}
        className="w-full flex items-center justify-between gap-2 text-xs font-semibold text-slate-700 hover:text-blue-800 transition-colors cursor-pointer"
      >
        <span className="inline-flex items-center gap-1.5">
          <History className="w-4 h-4 text-blue-700" />
          <span>היסטוריית הגשות קודמות ({submissions.length})</span>
          <span className="px-2 py-0.5 rounded-full bg-blue-50 text-blue-800 border border-blue-200 font-mono text-[11px]">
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
                className="rounded-xl border border-slate-200 bg-[#F8FAFC] p-3 space-y-2"
              >
                <div className="flex flex-wrap items-center justify-between gap-2 text-xs">
                  <div className="flex items-center gap-2">
                    {sub.is_passed ? (
                      <CheckCircle2 className="w-4 h-4 text-emerald-700 shrink-0" />
                    ) : (
                      <XCircle className="w-4 h-4 text-amber-700 shrink-0" />
                    )}
                    <span
                      className={`font-mono font-bold ${
                        sub.is_passed ? 'text-emerald-800' : 'text-amber-800'
                      }`}
                    >
                      {Math.round(sub.score)}/100
                    </span>
                    <span className="text-slate-500">
                      {formatHebrewDateTime(sub.created_at)}
                    </span>
                  </div>

                  <div className="flex items-center gap-2">
                    {sub.feedback_md && (
                      <button
                        type="button"
                        onClick={() => setExpandedId(showFeedback ? null : key)}
                        className="text-xs font-semibold text-blue-700 hover:underline cursor-pointer"
                      >
                        {showFeedback ? 'הסתר משוב' : 'צפה במשוב'}
                      </button>
                    )}

                    <button
                      type="button"
                      onClick={() => onLoadSubmission(sub)}
                      className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg text-xs font-semibold bg-white border border-slate-200 text-slate-700 hover:border-blue-300 hover:text-blue-800 transition-colors cursor-pointer"
                    >
                      <RotateCcw className="w-3 h-3" />
                      <span>טען לעורך</span>
                    </button>
                  </div>
                </div>

                {showFeedback && sub.feedback_md && (
                  <div className="rounded-lg border border-slate-200 bg-white p-3 text-xs">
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
