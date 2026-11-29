'use client';

import React, { useEffect, useMemo, useState } from 'react';
import {
  BookOpen,
  Check,
  Copy,
  ExternalLink,
  Search,
  Sigma,
  X,
} from 'lucide-react';
import { MathMarkdown } from '@/components/common/MathMarkdown';
import {
  FORMULA_TABS,
  TECHNION_FORMULA_CARDS,
  type FormulaTabId,
} from '@/data/formulaSheetData';
import { useLearningOS } from '@/context/LearningOSContext';
import { getCourseVisual } from '@/lib/ui/courseTheme';

interface FormulaSheetDrawerProps {
  isOpen: boolean;
  onClose: () => void;
  defaultCourseTab?: FormulaTabId;
}

export function FormulaSheetDrawer({
  isOpen,
  onClose,
  defaultCourseTab = 'all',
}: FormulaSheetDrawerProps) {
  const { dataset } = useLearningOS();
  const [activeTab, setActiveTab] = useState<FormulaTabId>(defaultCourseTab);
  const [query, setQuery] = useState('');
  const [copiedId, setCopiedId] = useState<string | null>(null);

  useEffect(() => {
    if (!isOpen) return;
    const onKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape') onClose();
    };
    window.addEventListener('keydown', onKeyDown);
    return () => window.removeEventListener('keydown', onKeyDown);
  }, [isOpen, onClose]);

  const filteredCards = useMemo(() => {
    const q = query.trim().toLowerCase();
    return TECHNION_FORMULA_CARDS.filter((card) => {
      if (activeTab !== 'all' && card.courseId !== activeTab) return false;
      if (!q) return true;
      return (
        card.titleHe.toLowerCase().includes(q) ||
        card.categoryHe.toLowerCase().includes(q) ||
        card.bodyMd.toLowerCase().includes(q) ||
        card.tags.some((t) => t.toLowerCase().includes(q))
      );
    });
  }, [activeTab, query]);

  const handleCopy = async (id: string, snippet: string) => {
    try {
      await navigator.clipboard.writeText(snippet);
      setCopiedId(id);
      window.setTimeout(() => setCopiedId((prev) => (prev === id ? null : prev)), 1600);
    } catch {
      // ignore clipboard errors in restricted frames
    }
  };

  if (!isOpen) return null;

  const formulaDriveUrl = dataset.googleDriveFolders?.formula_sheets?.url;

  return (
    <div
      className="fixed inset-0 z-50 flex justify-end bg-slate-950/60 backdrop-blur-sm"
      role="dialog"
      aria-modal="true"
      aria-label="נוסחאון טכניוני גלובלי"
      onClick={onClose}
    >
      <aside
        onClick={(e) => e.stopPropagation()}
        className="w-full max-w-2xl h-full bg-white dark:bg-[#091326] border-r border-slate-200 dark:border-slate-800 shadow-2xl flex flex-col overflow-hidden"
      >
        {/* Drawer Header */}
        <div className="px-5 py-4 border-b border-slate-200 dark:border-slate-800 bg-slate-50/90 dark:bg-[#0D1A33] flex items-center justify-between gap-3">
          <div className="flex items-center gap-2.5">
            <div className="p-2 rounded-xl bg-amber-500/15 text-amber-500 border border-amber-500/30">
              <Sigma className="w-5 h-5" />
            </div>
            <div>
              <h2 className="font-extrabold text-base text-slate-900 dark:text-white">
                📐 נוסחאון טכניוני מהיר (סמסטר א׳ — ויטרבי)
              </h2>
              <p className="text-[11px] text-slate-500 dark:text-slate-400">
                פתוח מעל סביבת העבודה מבלי לאבד טיוטות קוד, הוכחות או מצב מבחן (ESC לסגירה)
              </p>
            </div>
          </div>

          <button
            type="button"
            onClick={onClose}
            aria-label="סגור נוסחאון"
            className="p-2 rounded-xl border border-slate-200 dark:border-slate-700 text-slate-500 dark:text-slate-300 hover:bg-slate-200/70 dark:hover:bg-slate-800 cursor-pointer"
          >
            <X className="w-4 h-4" />
          </button>
        </div>

        {/* Search & Course Tabs */}
        <div className="px-5 py-3.5 border-b border-slate-200 dark:border-slate-800 space-y-3 bg-white dark:bg-[#0A1529]">
          <div className="relative">
            <Search className="w-4 h-4 text-slate-400 absolute right-3 top-1/2 -translate-y-1/2 pointer-events-none" />
            <input
              type="text"
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder="חפש נוסחה, משפט או נושא (למשל: טיילור, קוריוליס, SVD, לורנץ, malloc, שטיינר)..."
              className="w-full rounded-xl pr-9 pl-9 py-2 text-xs sm:text-sm bg-slate-50 dark:bg-[#071122] border border-slate-200 dark:border-slate-700/80 text-slate-900 dark:text-white placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-amber-400/50"
            />
            {query && (
              <button
                type="button"
                onClick={() => setQuery('')}
                className="absolute left-2.5 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-200 cursor-pointer"
              >
                <X className="w-3.5 h-3.5" />
              </button>
            )}
          </div>

          <div className="flex flex-wrap items-center gap-1.5">
            {FORMULA_TABS.map((tab) => {
              const active = activeTab === tab.id;
              return (
                <button
                  key={tab.id}
                  type="button"
                  onClick={() => setActiveTab(tab.id)}
                  className={`px-3 py-1.5 rounded-xl text-xs font-bold transition-all cursor-pointer ${
                    active
                      ? 'bg-amber-400 text-slate-950 shadow-sm'
                      : 'bg-slate-100 dark:bg-[#0D1A33] text-slate-600 dark:text-slate-300 border border-slate-200 dark:border-slate-800 hover:border-amber-400/50'
                  }`}
                >
                  {tab.labelHe}
                </button>
              );
            })}
          </div>
        </div>

        {/* Formula Cards List */}
        <div className="flex-1 overflow-y-auto p-5 space-y-4">
          {filteredCards.length === 0 ? (
            <div className="rounded-2xl border border-dashed border-slate-300 dark:border-slate-700 p-8 text-center text-sm text-slate-500 dark:text-slate-400">
              לא נמצאו נוסחאות התואמות לחיפוש &ldquo;{query}&rdquo;. נסה מילת מפתח אחרת או בחר בכרטיסיית &ldquo;הכל&rdquo;.
            </div>
          ) : (
            filteredCards.map((card) => {
              const visual = getCourseVisual(card.courseId);
              const isCopied = copiedId === card.id;
              return (
                <div
                  key={card.id}
                  className={`rounded-2xl border ${visual.borderClass} bg-slate-50/70 dark:bg-[#0D1A33] p-4 space-y-3`}
                >
                  <div className="flex flex-wrap items-start justify-between gap-2">
                    <div className="space-y-1">
                      <div className="flex flex-wrap items-center gap-1.5">
                        <span
                          className={`text-[10px] font-bold px-2 py-0.5 rounded-full ${visual.badgeClass}`}
                        >
                          {visual.shortHe}
                        </span>
                        <span className="text-[11px] font-semibold text-slate-500 dark:text-slate-400">
                          {card.categoryHe}
                        </span>
                      </div>
                      <h3 className="font-extrabold text-sm text-slate-900 dark:text-white">
                        {card.titleHe}
                      </h3>
                    </div>

                    <button
                      type="button"
                      onClick={() => void handleCopy(card.id, card.copySnippet)}
                      title="העתק LaTeX / קוד ללוח"
                      className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg text-[11px] font-bold border border-slate-200 dark:border-slate-700 bg-white dark:bg-[#091326] text-slate-700 dark:text-cyan-300 hover:border-amber-400 transition-colors cursor-pointer shrink-0"
                    >
                      {isCopied ? (
                        <>
                          <Check className="w-3.5 h-3.5 text-emerald-400" />
                          <span className="text-emerald-400">הועתק!</span>
                        </>
                      ) : (
                        <>
                          <Copy className="w-3.5 h-3.5" />
                          <span>העתק</span>
                        </>
                      )}
                    </button>
                  </div>

                  <div className="rounded-xl bg-white dark:bg-[#071122] border border-slate-200/80 dark:border-slate-800/90 p-3.5 overflow-x-auto">
                    <MathMarkdown content={card.bodyMd} />
                  </div>
                </div>
              );
            })
          )}
        </div>

        {/* Footer with Direct External Official Formula PDFs */}
        <div className="px-5 py-3 border-t border-slate-200 dark:border-slate-800 bg-slate-50/90 dark:bg-[#0D1A33] flex flex-wrap items-center justify-between gap-2 text-xs">
          <div className="flex items-center gap-1.5 text-slate-600 dark:text-slate-300 font-semibold">
            <BookOpen className="w-4 h-4 text-amber-500" />
            <span>{filteredCards.length} כרטיסי נוסחאות מוצגים</span>
          </div>
          <div className="flex flex-wrap items-center gap-2">
            <a
              href="https://phys.technion.ac.il/images/downloads/courses/114071/formulas.pdf"
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg bg-rose-500/10 border border-rose-500/30 text-rose-700 dark:text-rose-300 font-bold hover:bg-rose-500/20"
            >
              <span>נוסחאון פיזיקה 1מ׳ (PDF רשמי)</span>
              <ExternalLink className="w-3 h-3" />
            </a>
            {formulaDriveUrl && (
              <a
                href={formulaDriveUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg bg-amber-500/10 border border-amber-500/30 text-amber-700 dark:text-amber-300 font-bold hover:bg-amber-500/20"
              >
                <span>תיקיית נוסחאונים ב-Drive</span>
                <ExternalLink className="w-3 h-3" />
              </a>
            )}
          </div>
        </div>
      </aside>
    </div>
  );
}
