'use client';

import React, { useState } from 'react';
import Link from 'next/link';
import { usePathname } from 'next/navigation';
import {
  BookOpen,
  CheckCircle2,
  CloudOff,
  GraduationCap,
  Home,
  Loader2,
  RefreshCw,
  Sigma,
} from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { FormulaSheetDrawer } from '@/components/layout/FormulaSheetDrawer';

export function AppShell({ children }: { children: React.ReactNode }) {
  const pathname = usePathname();
  const [formulaDrawerOpen, setFormulaDrawerOpen] = useState(false);
  const {
    dataset,
    userState,
    syncSource,
    saveState,
    isHydrating,
    refreshFromCloud,
  } = useLearningOS();

  const activeUnitId = userState.last_atomic_unit_id || 'BRG-01-U1';
  const isWorkspace = pathname?.startsWith('/workspace');
  const isExamSimulator = pathname?.startsWith('/exam-simulator');

  const renderSyncPill = () => {
    if (isHydrating || saveState === 'saving') {
      return (
        <span className="inline-flex items-center gap-1.5 rounded-full px-3 py-1 text-xs font-medium bg-slate-100 text-slate-600 border border-slate-200">
          <Loader2 className="w-3.5 h-3.5 animate-spin text-blue-700" />
          <span className="hidden sm:inline">שומר...</span>
        </span>
      );
    }

    if (syncSource === 'supabase' && (saveState === 'saved_cloud' || saveState === 'idle')) {
      return (
        <span
          title="ההתקדמות והסיכומים שלך נשמרים אוטומטית בענן"
          className="inline-flex items-center gap-1.5 rounded-full px-3 py-1 text-xs font-medium bg-emerald-50 text-emerald-800 border border-emerald-200"
        >
          <CheckCircle2 className="w-3.5 h-3.5 text-emerald-700" />
          <span className="hidden sm:inline">נשמר בענן</span>
        </span>
      );
    }

    return (
      <button
        type="button"
        onClick={() => void refreshFromCloud()}
        title="נשמר במכשיר — לחץ לסנכרון חוזר"
        className="inline-flex items-center gap-1.5 rounded-full px-3 py-1 text-xs font-medium bg-slate-100 text-slate-700 border border-slate-200 hover:bg-slate-200/70 transition-colors cursor-pointer"
      >
        <CloudOff className="w-3.5 h-3.5 text-slate-500" />
        <span className="hidden sm:inline">נשמר במכשיר</span>
        <RefreshCw className="w-3 h-3 opacity-70" />
      </button>
    );
  };

  return (
    <div className="min-h-screen flex flex-col bg-[#F8FAFC] text-slate-900">
      <header className="sticky top-0 z-40 border-b border-slate-200 bg-white/95 backdrop-blur-sm">
        <div className="max-w-6xl mx-auto px-4 sm:px-6 h-16 flex items-center justify-between gap-3">
          {/* Calm Academic Brand */}
          <Link href="/" className="flex items-center gap-3 shrink-0 group">
            <div className="w-9 h-9 rounded-xl bg-blue-700 text-white flex items-center justify-center font-extrabold text-sm shadow-sm group-hover:bg-blue-800 transition-colors">
              הח
            </div>
            <div className="hidden sm:block leading-tight">
              <div className="font-bold text-sm text-slate-900">
                הכנה להנדסת חשמל · הטכניון
              </div>
              <div className="text-xs text-slate-500">
                סמסטר א׳ — מסלול למידה אישי
              </div>
            </div>
          </Link>

          {/* Minimalist Primary Navigation */}
          <nav className="flex items-center gap-1">
            <Link
              href="/"
              className={`inline-flex items-center gap-1.5 px-3 py-2 rounded-xl text-xs sm:text-sm font-semibold transition-colors ${
                pathname === '/'
                  ? 'bg-blue-50 text-blue-800 border border-blue-200'
                  : 'text-slate-600 hover:text-slate-900 hover:bg-slate-100'
              }`}
            >
              <Home className="w-4 h-4" />
              <span>עמוד הבית</span>
            </Link>

            <Link
              href={`/workspace/${encodeURIComponent(activeUnitId)}?resume=1`}
              className={`inline-flex items-center gap-1.5 px-3 py-2 rounded-xl text-xs sm:text-sm font-semibold transition-colors ${
                isWorkspace
                  ? 'bg-blue-50 text-blue-800 border border-blue-200'
                  : 'text-slate-600 hover:text-slate-900 hover:bg-slate-100'
              }`}
            >
              <BookOpen className="w-4 h-4" />
              <span>השיעור שלי</span>
            </Link>

            <Link
              href="/exam-simulator"
              className={`inline-flex items-center gap-1.5 px-3 py-2 rounded-xl text-xs sm:text-sm font-semibold transition-colors ${
                isExamSimulator
                  ? 'bg-blue-50 text-blue-800 border border-blue-200'
                  : 'text-slate-600 hover:text-slate-900 hover:bg-slate-100'
              }`}
            >
              <GraduationCap className="w-4 h-4" />
              <span className="hidden sm:inline">סימולטור מבחנים</span>
              <span className="sm:hidden">מבחנים</span>
            </Link>
          </nav>

          {/* Formula Sheet & Sync Indicator */}
          <div className="flex items-center gap-2 shrink-0">
            <button
              type="button"
              onClick={() => setFormulaDrawerOpen(true)}
              title="פתח דף נוסחאות מהיר מעל המסך"
              className="inline-flex items-center gap-1.5 px-3 py-2 rounded-xl text-xs font-semibold border border-slate-200 bg-slate-50 text-slate-800 hover:bg-blue-50 hover:text-blue-800 hover:border-blue-200 transition-colors cursor-pointer"
            >
              <Sigma className="w-3.5 h-3.5 text-blue-700" />
              <span className="hidden md:inline">דף נוסחאות</span>
              <span className="md:hidden">נוסחאות</span>
            </button>

            {renderSyncPill()}
          </div>
        </div>
      </header>

      <main className="flex-1 w-full max-w-6xl mx-auto px-4 sm:px-6 py-8">{children}</main>

      <footer className="border-t border-slate-200 bg-white py-5 px-4 sm:px-6 text-xs text-slate-500">
        <div className="max-w-6xl mx-auto flex flex-wrap items-center justify-between gap-2">
          <span>הכנה להנדסת חשמל בטכניון · הפקולטה ע״ש ויטרבי (סמסטר א׳)</span>
          <span>
            5 קורסי סמסטר א׳ · {dataset.atomicUnits.length} שיעורים · {dataset.exercises.length} תרגילים
          </span>
        </div>
      </footer>

      <FormulaSheetDrawer
        isOpen={formulaDrawerOpen}
        onClose={() => setFormulaDrawerOpen(false)}
      />
    </div>
  );
}
