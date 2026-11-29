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
      // ignore clipboard errors
    }
  };

  if (!isOpen) return null;

  const formulaDriveUrl = dataset.googleDriveFolders?.formula_sheets?.url;

  return (
    <div
      className="fixed inset-0 z-50 flex justify-end bg-slate-900/40 backdrop-blur-[2px]"
      role="dialog"
      aria-modal="true"
      aria-label="דף נוסחאות טכניוני"
      onClick={onClose}
    >
      <aside
        onClick={(e) => e.stopPropagation()}
        className="w-full max-w-2xl h-full bg-white border-r border-slate-200 shadow-2xl flex flex-col overflow-hidden"
      >
        {/* Header */}
        <div className="px-5 py-4 border-b border-slate-200 bg-[#F8FAFC] flex items-center justify-between gap-3">
          <div className="flex items-center gap-2.5">
            <div className="p-2 rounded-xl bg-blue-50 text-blue-700 border border-blue-200">
              <Sigma className="w-5 h-5" />
            </div>
            <div>
              <h2 className="font-bold text-base text-slate-900">
                דף נוסחאות מהיר — סמסטר א׳
              </h2>
              <p className="text-xs text-slate-500">
                נפתח מעל המסך מבלי לאבד את מה שכתבת (לסגירה לחץ ESC)
              </p>
            </div>
          </div>

          <button
            type="button"
            onClick={onClose}
            aria-label="סגור דף נוסחאות"
            className="p-2 rounded-xl border border-slate-200 bg-white text-slate-600 hover:bg-slate-100 cursor-pointer"
          >
            <X className="w-4 h-4" />
          </button>
        </div>

        {/* Search & Course Tabs */}
        <div className="px-5 py-3.5 border-b border-slate-200 space-y-3 bg-white">
          <div className="relative">
            <Search className="w-4 h-4 text-slate-400 absolute right-3 top-1/2 -translate-y-1/2 pointer-events-none" />
            <input
              type="text"
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder="חפש נוסחה, משפט או נושא (למשל: טיילור, קוריוליס, לורנץ, שטיינר)..."
              className="w-full rounded-xl pr-9 pl-9 py-2.5 text-sm bg-[#F8FAFC] border border-slate-200 text-slate-900 placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-blue-600/30 focus:border-blue-600"
            />
            {query && (
              <button
                type="button"
                onClick={() => setQuery('')}
                className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-700 cursor-pointer"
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
                  className={`px-3 py-1.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
                    active
                      ? 'bg-blue-700 text-white shadow-xs'
                      : 'bg-slate-100 text-slate-700 hover:bg-slate-200/70'
                  }`}
                >
                  {tab.labelHe}
                </button>
              );
            })}
          </div>
        </div>

        {/* Cards */}
        <div className="flex-1 overflow-y-auto p-5 space-y-4 bg-[#F8FAFC]">
          {filteredCards.length === 0 ? (
            <div className="rounded-2xl border border-dashed border-slate-300 bg-white p-8 text-center text-sm text-slate-500">
              לא נמצאו נוסחאות התואמות לחיפוש &ldquo;{query}&rdquo;. נסה מילת חיפוש אחרת.
            </div>
          ) : (
            filteredCards.map((card) => {
              const visual = getCourseVisual(card.courseId);
              const isCopied = copiedId === card.id;
              return (
                <div
                  key={card.id}
                  className="rounded-2xl border border-slate-200 bg-white p-4 space-y-3 shadow-xs"
                >
                  <div className="flex flex-wrap items-start justify-between gap-2">
                    <div className="space-y-1">
                      <div className="flex flex-wrap items-center gap-1.5">
                        <span
                          className={`text-[11px] font-semibold px-2.5 py-0.5 rounded-full ${visual.badgeClass}`}
                        >
                          {visual.shortHe}
                        </span>
                        <span className="text-xs text-slate-500">{card.categoryHe}</span>
                      </div>
                      <h3 className="font-bold text-sm text-slate-900">{card.titleHe}</h3>
                    </div>

                    <button
                      type="button"
                      onClick={() => void handleCopy(card.id, card.copySnippet)}
                      title="העתק נוסחה"
                      className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg text-xs font-semibold border border-slate-200 bg-slate-50 text-slate-700 hover:bg-blue-50 hover:text-blue-800 hover:border-blue-200 transition-colors cursor-pointer shrink-0"
                    >
                      {isCopied ? (
                        <>
                          <Check className="w-3.5 h-3.5 text-emerald-700" />
                          <span className="text-emerald-700">הועתק</span>
                        </>
                      ) : (
                        <>
                          <Copy className="w-3.5 h-3.5" />
                          <span>העתק</span>
                        </>
                      )}
                    </button>
                  </div>

                  <div className="rounded-xl bg-[#F8FAFC] border border-slate-200/80 p-3.5 overflow-x-auto">
                    <MathMarkdown content={card.bodyMd} />
                  </div>
                </div>
              );
            })
          )}
        </div>

        {/* Footer */}
        <div className="px-5 py-3.5 border-t border-slate-200 bg-white flex flex-wrap items-center justify-between gap-2 text-xs">
          <div className="flex items-center gap-1.5 text-slate-600 font-medium">
            <BookOpen className="w-4 h-4 text-blue-700" />
            <span>{filteredCards.length} דפי נוסחאות מוצגים</span>
          </div>
          <div className="flex flex-wrap items-center gap-2">
            <a
              href="https://phys.technion.ac.il/images/downloads/courses/114071/formulas.pdf"
              target="_blank"
              rel="noopener noreferrer"
              className="inline-flex items-center gap-1 px-3 py-1.5 rounded-lg bg-slate-100 text-slate-800 font-semibold hover:bg-blue-50 hover:text-blue-800 transition-colors"
            >
              <span>דף הנוסחאות הרשמי בפיזיקה 1מ׳</span>
              <ExternalLink className="w-3 h-3" />
            </a>
            {formulaDriveUrl && (
              <a
                href={formulaDriveUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-1 px-3 py-1.5 rounded-lg bg-blue-50 text-blue-800 border border-blue-200 font-semibold hover:bg-blue-100 transition-colors"
              >
                <span>נוסחאונים ב-Drive</span>
                <ExternalLink className="w-3 h-3" />
              </a>
            )}
          </div>
        </div>
      </aside>
    </div>
  );
}
