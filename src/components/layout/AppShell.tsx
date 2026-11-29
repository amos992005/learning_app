'use client';

import React, { useState } from 'react';
import Link from 'next/link';
import { usePathname } from 'next/navigation';
import {
  BookOpenCheck,
  CheckCircle2,
  Cloud,
  CloudOff,
  Compass,
  GraduationCap,
  LayoutDashboard,
  ListChecks,
  Loader2,
  Moon,
  RefreshCw,
  Sigma,
  Sun,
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
    theme,
    toggleTheme,
    refreshFromCloud,
  } = useLearningOS();

  const activeUnitId = userState.last_atomic_unit_id || 'BRG-01-U1';
  const isWorkspace = pathname?.startsWith('/workspace');
  const isExamSimulator = pathname?.startsWith('/exam-simulator');

  const renderSyncPill = () => {
    if (isHydrating || saveState === 'saving') {
      return (
        <span className="inline-flex items-center gap-1.5 rounded-full px-3 py-1 text-xs font-medium bg-amber-500/15 text-amber-700 dark:text-amber-300 border border-amber-500/30">
          <Loader2 className="w-3.5 h-3.5 animate-spin" />
          <span>שומר בענן...</span>
        </span>
      );
    }

    if (syncSource === 'supabase' && (saveState === 'saved_cloud' || saveState === 'idle')) {
      return (
        <span
          title="מחובר חי לטבלאות ee_* ב-Supabase"
          className="inline-flex items-center gap-1.5 rounded-full px-3 py-1 text-xs font-medium bg-emerald-500/15 text-emerald-700 dark:text-emerald-300 border border-emerald-500/30"
        >
          <CheckCircle2 className="w-3.5 h-3.5" />
          <span>נשמר בענן ✓</span>
        </span>
      );
    }

    return (
      <button
        type="button"
        onClick={() => void refreshFromCloud()}
        title="עובד מול curriculum-lock.json ושמירה מקומית — לחץ לסנכרון חוזר לענן"
        className="inline-flex items-center gap-1.5 rounded-full px-3 py-1 text-xs font-medium bg-slate-500/15 text-slate-700 dark:text-slate-300 border border-slate-500/30 hover:bg-slate-500/25 transition-colors cursor-pointer"
      >
        <CloudOff className="w-3.5 h-3.5 text-amber-500" />
        <span>מקומי (SSOT)</span>
        <RefreshCw className="w-3 h-3 opacity-75" />
      </button>
    );
  };

  return (
    <div className="min-h-screen flex flex-col">
      <header className="sticky top-0 z-40 border-b border-slate-200/80 dark:border-slate-800/90 bg-white/90 dark:bg-[#091326]/92 backdrop-blur-md">
        <div className="max-w-[1440px] mx-auto px-4 sm:px-6 h-16 flex items-center justify-between gap-3">
          {/* Brand Emblem */}
          <Link href="/" className="flex items-center gap-3 group shrink-0">
            <div className="w-10 h-10 rounded-xl bg-gradient-to-br from-[#0E2244] to-[#071122] border border-amber-400/40 flex items-center justify-center shadow-md shadow-amber-500/10 group-hover:border-amber-400/75 transition-colors">
              <span className="font-extrabold text-sm tracking-tight bg-gradient-to-b from-amber-300 to-amber-500 bg-clip-text text-transparent">
                EE
              </span>
            </div>
            <div className="hidden sm:block leading-tight">
              <div className="font-extrabold text-sm tracking-tight text-slate-900 dark:text-white flex items-center gap-1.5">
                <span>Technion EE Prep OS</span>
                <span className="text-[10px] font-semibold px-1.5 py-0.5 rounded bg-amber-500/15 text-amber-700 dark:text-amber-300 border border-amber-500/30">
                  ויטרבי
                </span>
              </div>
              <div className="text-[11px] text-slate-500 dark:text-slate-400">
                מערכת הכנה מובנית · סמסטר א׳ (18.0 נ״ז)
              </div>
            </div>
          </Link>

          {/* Navigation Links */}
          <nav className="flex items-center gap-1 sm:gap-1.5 bg-slate-100/90 dark:bg-slate-900/75 p-1 rounded-xl border border-slate-200/80 dark:border-slate-800">
            <Link
              href="/"
              className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs sm:text-sm font-medium transition-all ${
                pathname === '/'
                  ? 'bg-white dark:bg-[#13264a] text-slate-950 dark:text-white shadow-sm'
                  : 'text-slate-600 dark:text-slate-400 hover:text-slate-900 dark:hover:text-slate-200'
              }`}
            >
              <LayoutDashboard className="w-4 h-4" />
              <span>לוח בקרה</span>
            </Link>

            <Link
              href="/?view=guided_queue#navigation-hub"
              className="hidden md:inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs sm:text-sm font-medium text-slate-600 dark:text-slate-400 hover:text-slate-900 dark:hover:text-slate-200 transition-colors"
            >
              <ListChecks className="w-4 h-4" />
              <span>מסלול חכם</span>
            </Link>

            <Link
              href="/?view=free_explorer#navigation-hub"
              className="hidden md:inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs sm:text-sm font-medium text-slate-600 dark:text-slate-400 hover:text-slate-900 dark:hover:text-slate-200 transition-colors"
            >
              <Compass className="w-4 h-4" />
              <span>חוקר חופשי</span>
            </Link>

            <Link
              href={`/workspace/${encodeURIComponent(activeUnitId)}?resume=1`}
              className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs sm:text-sm font-semibold transition-all ${
                isWorkspace
                  ? 'bg-amber-500/20 text-amber-800 dark:text-amber-300 border border-amber-500/40 shadow-sm'
                  : 'text-sky-700 dark:text-cyan-300 hover:bg-sky-500/10'
              }`}
            >
              <BookOpenCheck className="w-4 h-4" />
              <span>סביבת לימוד</span>
              <span className="hidden xl:inline font-mono text-[11px] opacity-80" dir="ltr">
                {activeUnitId}
              </span>
            </Link>

            <Link
              href="/exam-simulator"
              className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-xs sm:text-sm font-semibold transition-all ${
                isExamSimulator
                  ? 'bg-amber-400 text-slate-950 shadow-sm'
                  : 'text-amber-700 dark:text-amber-300 hover:bg-amber-500/15'
              }`}
            >
              <GraduationCap className="w-4 h-4" />
              <span className="hidden sm:inline">סימולטור מבחנים</span>
              <span className="sm:hidden">מבחן</span>
            </Link>
          </nav>

          {/* Status, Formula Sheet & Theme */}
          <div className="flex items-center gap-2 shrink-0">
            <button
              type="button"
              onClick={() => setFormulaDrawerOpen(true)}
              title="פתח נוסחאון טכניוני מהיר מעל המסך (שומר טיוטות)"
              className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl text-xs font-extrabold border border-amber-500/40 bg-amber-500/12 text-amber-800 dark:text-amber-300 hover:bg-amber-500/20 transition-colors cursor-pointer"
            >
              <Sigma className="w-3.5 h-3.5" />
              <span className="hidden md:inline">📐 נוסחאון טכניוני</span>
              <span className="md:hidden">נוסחאון</span>
            </button>

            {renderSyncPill()}

            {syncSource === 'supabase' && (
              <button
                type="button"
                onClick={() => void refreshFromCloud()}
                title="רענן נתונים מ-Supabase"
                className="p-2 rounded-lg text-slate-500 dark:text-slate-400 hover:text-slate-900 dark:hover:text-white hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors cursor-pointer"
              >
                <Cloud className="w-4 h-4" />
              </button>
            )}

            <button
              type="button"
              onClick={toggleTheme}
              aria-label="החלף ערכת נושא"
              title={theme === 'dark' ? 'מעבר למצב יום (Light)' : 'מעבר למצב לילה (Dark)'}
              className="p-2 rounded-lg border border-slate-200 dark:border-slate-700/80 bg-slate-50 dark:bg-slate-900/80 text-slate-700 dark:text-amber-300 hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors cursor-pointer"
            >
              {theme === 'dark' ? <Sun className="w-4 h-4" /> : <Moon className="w-4 h-4" />}
            </button>
          </div>
        </div>
      </header>

      <main className="flex-1 w-full max-w-[1440px] mx-auto px-4 sm:px-6 py-6">{children}</main>

      <footer className="border-t border-slate-200/70 dark:border-slate-800/80 py-4 px-4 sm:px-6 text-xs text-slate-500 dark:text-slate-400">
        <div className="max-w-[1440px] mx-auto flex flex-wrap items-center justify-between gap-2">
          <span>
            Technion EE Prep OS · הפקולטה להנדסת חשמל ומחשבים ע״ש ויטרבי · Sprint 4 Release
          </span>
          <span className="font-mono text-[11px]" dir="ltr">
            {dataset.modules.length} Modules · {dataset.dependencies.length} DAG Edges ·{' '}
            {dataset.atomicUnits.length} Atomic Units · {dataset.exercises.length} Exercises ·
            Supabase ee_* Sync
          </span>
        </div>
      </footer>

      {/* Global Slide-Over Technion Formula Sheet Drawer (Preserves Page Draft State) */}
      <FormulaSheetDrawer
        isOpen={formulaDrawerOpen}
        onClose={() => setFormulaDrawerOpen(false)}
      />
    </div>
  );
}
