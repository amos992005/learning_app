'use client';

import React, { useEffect, useMemo, useRef, useState } from 'react';
import {
  CheckCircle2,
  ChevronDown,
  ChevronUp,
  Code2,
  Eye,
  FileText,
  Lightbulb,
  Save,
  Sparkles,
  Terminal,
  Trophy,
} from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { MathMarkdown } from '@/components/common/MathMarkdown';
import type { EEAtomicUnit, EEExercise, EEModule } from '@/types/curriculum';

interface PracticeTabProps {
  unit: EEAtomicUnit;
  moduleData: EEModule;
}

const TIER_INFO: Record<1 | 2 | 3, { title: string; subtitle: string; badgeClass: string }> = {
  1: {
    title: 'Tier 1 — בדיקת הבנה ובסיס',
    subtitle: 'אימות הגדרות, תנאים ושליטה מידית ברעיון',
    badgeClass:
      'bg-emerald-500/15 text-emerald-700 dark:text-emerald-300 border border-emerald-500/35',
  },
  2: {
    title: 'Tier 2 — יישום, חישוב והוכחה קצרה',
    subtitle: 'פתרון מלא צעד-אחר-צעד ברמת תרגול שבועי בטכניון',
    badgeClass: 'bg-sky-500/15 text-sky-700 dark:text-sky-300 border border-sky-500/35',
  },
  3: {
    title: 'Tier 3 — רמת מבחן טכניון (Exam Boss)',
    subtitle: 'אתגר עומק, מקרי קצה או קוד C99 מלא לבדיקת מצוינות',
    badgeClass: 'bg-amber-500/15 text-amber-800 dark:text-amber-300 border border-amber-500/35',
  },
};

export function PracticeTab({ unit, moduleData }: PracticeTabProps) {
  const { dataset, userState, progressMap, updateUserState, toggleUnitTier } = useLearningOS();

  const unitProgress = progressMap[unit.id];
  const [draftMd, setDraftMd] = useState(userState.draft_answer_md ?? '');
  const [draftC, setDraftC] = useState(userState.draft_c_code ?? '');
  const [showMdPreview, setShowMdPreview] = useState(true);
  const [revealedHints, setRevealedHints] = useState<Record<string, number>>({});
  const [revealedSolutions, setRevealedSolutions] = useState<Record<string, boolean>>({});
  const [selectedMcq, setSelectedMcq] = useState<Record<string, string>>({});

  const draftTimerRef = useRef<number | null>(null);
  const isCSCourse = moduleData.course_id === '02340117';

  // Keep drafts synced when userState hydrates from cloud
  useEffect(() => {
    setDraftMd(userState.draft_answer_md ?? '');
    setDraftC(userState.draft_c_code ?? '');
  }, [userState.draft_answer_md, userState.draft_c_code]);

  const { unitExercises, moduleExercises } = useMemo(() => {
    const exact = dataset.exercises
      .filter((e) => e.atomic_unit_id === unit.id)
      .sort((a, b) => a.tier - b.tier);
    const sibling = dataset.exercises
      .filter((e) => e.module_id === moduleData.id && e.atomic_unit_id !== unit.id)
      .sort((a, b) => a.tier - b.tier);
    return { unitExercises: exact, moduleExercises: sibling };
  }, [dataset.exercises, unit.id, moduleData.id]);

  const allExercises = useMemo(
    () => [...unitExercises, ...moduleExercises],
    [unitExercises, moduleExercises]
  );

  const scheduleDraftSave = (nextMd: string, nextC: string) => {
    if (draftTimerRef.current) {
      window.clearTimeout(draftTimerRef.current);
    }
    draftTimerRef.current = window.setTimeout(() => {
      void updateUserState({
        draft_answer_md: nextMd,
        draft_c_code: nextC,
      });
    }, 1000);
  };

  useEffect(() => {
    return () => {
      if (draftTimerRef.current) {
        window.clearTimeout(draftTimerRef.current);
      }
    };
  }, []);

  const handleSaveDraftsNow = () => {
    if (draftTimerRef.current) window.clearTimeout(draftTimerRef.current);
    void updateUserState({
      draft_answer_md: draftMd,
      draft_c_code: draftC,
    });
  };

  const renderExerciseCard = (ex: EEExercise, isDirectUnit: boolean) => {
    const tierInfo = TIER_INFO[ex.tier];
    const hintCount = revealedHints[ex.id] ?? 0;
    const isSolutionOpen = revealedSolutions[ex.id] ?? false;
    const chosenOptionId = selectedMcq[ex.id];

    return (
      <div
        key={ex.id}
        className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 space-y-4 shadow-sm"
      >
        {/* Header */}
        <div className="flex flex-wrap items-center justify-between gap-2">
          <div className="flex flex-wrap items-center gap-2 text-xs">
            <span className={`px-2.5 py-0.5 rounded-full font-bold ${tierInfo.badgeClass}`}>
              Tier {ex.tier}
            </span>
            <span className="font-mono text-slate-500 dark:text-slate-400" dir="ltr">
              {ex.id}
            </span>
            {isDirectUnit ? (
              <span className="px-2 py-0.5 rounded-full bg-cyan-500/15 text-cyan-700 dark:text-cyan-300 font-semibold">
                משויך ליחידה זו
              </span>
            ) : (
              <span className="px-2 py-0.5 rounded-full bg-slate-500/15 text-slate-600 dark:text-slate-300 font-semibold">
                תרגיל מודול {moduleData.id}
              </span>
            )}
            {ex.is_gap_filler && (
              <span className="px-2 py-0.5 rounded-full bg-rose-500/15 text-rose-700 dark:text-rose-300 border border-rose-500/30 font-semibold">
                השלמת פער
              </span>
            )}
          </div>
          <span className="text-[11px] font-mono text-slate-400" dir="ltr">
            {ex.exercise_type}
          </span>
        </div>

        <h4 className="font-extrabold text-base text-slate-900 dark:text-white">{ex.title}</h4>

        {/* Prompt rendered via KaTeX + Code Markdown */}
        <div className="rounded-xl bg-slate-50 dark:bg-[#091326] border border-slate-200/80 dark:border-slate-800 p-4">
          <MathMarkdown content={ex.prompt_md} />
        </div>

        {/* Multiple Choice Options */}
        {ex.options_json && ex.options_json.length > 0 && (
          <div className="space-y-2">
            {ex.options_json.map((opt) => {
              const isPicked = chosenOptionId === opt.id;
              let optClass =
                'border-slate-200 dark:border-slate-700/80 bg-white dark:bg-[#091326] hover:border-sky-400';
              if (isPicked) {
                optClass = opt.is_correct
                  ? 'border-emerald-500 bg-emerald-500/15 text-emerald-900 dark:text-emerald-200'
                  : 'border-rose-500 bg-rose-500/15 text-rose-900 dark:text-rose-200';
              }
              return (
                <button
                  key={opt.id}
                  type="button"
                  onClick={() => setSelectedMcq((prev) => ({ ...prev, [ex.id]: opt.id }))}
                  className={`w-full text-right p-3 rounded-xl border transition-all flex items-center justify-between gap-3 cursor-pointer ${optClass}`}
                >
                  <div className="flex items-center gap-2.5">
                    <span className="w-6 h-6 rounded-lg bg-slate-100 dark:bg-slate-800 font-mono text-xs font-bold flex items-center justify-center shrink-0">
                      {opt.id}
                    </span>
                    <MathMarkdown content={opt.label} inline />
                  </div>
                  {isPicked && (
                    <span className="text-xs font-bold shrink-0">
                      {opt.is_correct ? 'תשובה נכונה ✓' : 'נסה שוב ✕'}
                    </span>
                  )}
                </button>
              );
            })}
          </div>
        )}

        {/* C99 Starter Code Helper */}
        {ex.exercise_type === 'c_code' && ex.starter_code && (
          <div className="flex flex-wrap items-center justify-between gap-2 rounded-xl border border-emerald-500/25 bg-emerald-500/8 px-3.5 py-2.5 text-xs">
            <div className="flex items-center gap-2 text-emerald-800 dark:text-emerald-200">
              <Terminal className="w-4 h-4" />
              <span>
                תרגיל תכנות C99 ({ex.test_cases_json?.length ?? 0} מקרי בדיקה מאומתים — מנוע GCC חי
                בספרינט 3)
              </span>
            </div>
            <button
              type="button"
              onClick={() => {
                setDraftC(ex.starter_code ?? '');
                scheduleDraftSave(draftMd, ex.starter_code ?? '');
              }}
              className="px-3 py-1 rounded-lg bg-emerald-600 hover:bg-emerald-500 text-white font-bold transition-colors cursor-pointer"
            >
              טען שלד קוד לעורך למטה
            </button>
          </div>
        )}

        {/* Progressive Hints */}
        {ex.hints_json && ex.hints_json.length > 0 && (
          <div className="space-y-2">
            <div className="flex items-center gap-2">
              <button
                type="button"
                onClick={() =>
                  setRevealedHints((prev) => ({
                    ...prev,
                    [ex.id]: Math.min(ex.hints_json.length, (prev[ex.id] ?? 0) + 1),
                  }))
                }
                disabled={hintCount >= ex.hints_json.length}
                className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl text-xs font-bold bg-amber-500/15 text-amber-800 dark:text-amber-300 border border-amber-500/30 hover:bg-amber-500/25 disabled:opacity-40 cursor-pointer"
              >
                <Lightbulb className="w-3.5 h-3.5" />
                <span>
                  {hintCount === 0
                    ? `חשוף רמז 1 מתוך ${ex.hints_json.length}`
                    : hintCount < ex.hints_json.length
                      ? `חשוף רמז הבא (${hintCount}/${ex.hints_json.length})`
                      : `כל הרמזים נחשפו (${ex.hints_json.length})`}
                </span>
              </button>
              {hintCount > 0 && (
                <button
                  type="button"
                  onClick={() => setRevealedHints((prev) => ({ ...prev, [ex.id]: 0 }))}
                  className="text-xs text-slate-500 hover:text-slate-700 dark:hover:text-slate-300 cursor-pointer"
                >
                  הסתר רמזים
                </button>
              )}
            </div>

            {hintCount > 0 && (
              <div className="space-y-2">
                {ex.hints_json.slice(0, hintCount).map((hint, idx) => (
                  <div
                    key={idx}
                    className="rounded-xl border border-amber-500/25 bg-amber-500/[0.07] p-3 text-xs"
                  >
                    <div className="font-bold text-amber-800 dark:text-amber-300 mb-1">
                      רמז #{idx + 1}:
                    </div>
                    <MathMarkdown content={hint} />
                  </div>
                ))}
              </div>
            )}
          </div>
        )}

        {/* Official Solution + Grading Rubric */}
        <div className="pt-1 border-t border-slate-200/70 dark:border-slate-800">
          <button
            type="button"
            onClick={() =>
              setRevealedSolutions((prev) => ({ ...prev, [ex.id]: !prev[ex.id] }))
            }
            className="inline-flex items-center gap-1.5 text-xs font-bold text-sky-700 dark:text-cyan-300 hover:underline cursor-pointer"
          >
            {isSolutionOpen ? <ChevronUp className="w-4 h-4" /> : <ChevronDown className="w-4 h-4" />}
            <span>{isSolutionOpen ? 'הסתר פתרון רשמי ומחוון' : 'הצג פתרון רשמי ומחוון בדיקה'}</span>
          </button>

          {isSolutionOpen && (
            <div className="mt-3 space-y-3">
              <div className="rounded-xl border border-emerald-500/30 bg-emerald-500/[0.06] p-4">
                <div className="text-xs font-extrabold text-emerald-700 dark:text-emerald-300 mb-2">
                  פתרון רשמי מאומת:
                </div>
                <MathMarkdown content={ex.official_solution_md} />
              </div>

              {ex.reference_solution && (
                <div className="rounded-xl border border-slate-700 bg-[#071122] p-4">
                  <div className="text-xs font-bold text-cyan-300 mb-2">
                    קוד פתרון רפרנס (GCC C99 מאומת):
                  </div>
                  <pre dir="ltr" className="text-left font-mono text-xs text-slate-100 overflow-x-auto">
                    <code>{ex.reference_solution}</code>
                  </pre>
                </div>
              )}

              {ex.grading_rubric && (
                <div className="rounded-xl border border-violet-500/25 bg-violet-500/[0.06] p-3.5 text-xs">
                  <div className="font-bold text-violet-700 dark:text-violet-300 mb-1">
                    מחוון בדיקה (Grading Rubric):
                  </div>
                  <MathMarkdown content={ex.grading_rubric} />
                </div>
              )}
            </div>
          )}
        </div>
      </div>
    );
  };

  return (
    <div className="space-y-6">
      {/* Unit Tier Completion Tracker (persists to ee_unit_progress) */}
      <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 shadow-sm">
        <div className="flex flex-wrap items-center justify-between gap-2 mb-3">
          <div className="flex items-center gap-2">
            <Trophy className="w-5 h-5 text-amber-400" />
            <div>
              <h3 className="font-bold text-sm text-slate-900 dark:text-white">
                סימון שליטה ב-3 רמות התרגול ליחידה ({unit.id})
              </h3>
              <p className="text-xs text-slate-500 dark:text-slate-400">
                כל סימון מתעדכן מידית בטבלת <span className="font-mono">ee_unit_progress</span>{' '}
                ומחשב מחדש את ציון השליטה (<span className="font-mono">mastery_score</span>).
              </p>
            </div>
          </div>
          <div className="text-xs font-bold px-3 py-1 rounded-full bg-amber-500/15 text-amber-800 dark:text-amber-300">
            ציון שליטה נוכחי: {Math.round(unitProgress?.mastery_score ?? 0)}%
          </div>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-3">
          {([1, 2, 3] as const).map((tier) => {
            const checked =
              tier === 1
                ? Boolean(unitProgress?.tier1_completed)
                : tier === 2
                  ? Boolean(unitProgress?.tier2_completed)
                  : Boolean(unitProgress?.tier3_completed);
            const info = TIER_INFO[tier];

            return (
              <button
                key={tier}
                type="button"
                onClick={() => void toggleUnitTier(unit.id, tier)}
                className={`text-right rounded-xl border p-3.5 transition-all cursor-pointer flex items-start gap-3 ${
                  checked
                    ? 'border-emerald-500/50 bg-emerald-500/10'
                    : 'border-slate-200 dark:border-slate-800 bg-slate-50/70 dark:bg-[#091326] hover:border-slate-300 dark:hover:border-slate-700'
                }`}
              >
                <div
                  className={`w-5 h-5 rounded-md flex items-center justify-center shrink-0 mt-0.5 border ${
                    checked
                      ? 'bg-emerald-500 border-emerald-500 text-white'
                      : 'border-slate-300 dark:border-slate-600'
                  }`}
                >
                  {checked && <CheckCircle2 className="w-4 h-4" />}
                </div>
                <div>
                  <div className="font-bold text-xs text-slate-900 dark:text-white">
                    {info.title}
                  </div>
                  <div className="text-[11px] text-slate-500 dark:text-slate-400 mt-0.5">
                    {info.subtitle}
                  </div>
                </div>
              </button>
            );
          })}
        </div>
      </div>

      {/* Seeded Exercises from ee_exercises */}
      <div className="space-y-4">
        <div className="flex items-center justify-between">
          <h3 className="font-extrabold text-base text-slate-900 dark:text-white">
            תרגילים מאומתים ממאגר <span className="font-mono text-sm">ee_exercises</span> (
            {allExercises.length})
          </h3>
          <span className="text-xs text-slate-500 dark:text-slate-400">
            בספרינט 3: יצירת תרגילים דינמית + בדיקת AI + הרצת GCC חיה
          </span>
        </div>

        {allExercises.length === 0 ? (
          <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-6 text-center space-y-2">
            <Sparkles className="w-6 h-6 text-amber-400 mx-auto" />
            <h4 className="font-bold text-sm text-slate-900 dark:text-white">
              אין תרגיל בנק מובנה למודול {moduleData.id} בשלב הראשוני
            </h4>
            <p className="text-xs text-slate-600 dark:text-slate-300 max-w-xl mx-auto">
              ניתן להשתמש כבר עכשיו בטיוטת הפתרון (Markdown + KaTeX) ובעורך C99 למטה לצורך פתרון
              תרגילים מהרצאות הקורס ומתיקיית ה-Drive, ולסמן למעלה את שלוש רמות התרגול שהשלמת.
            </p>
          </div>
        ) : (
          <div className="space-y-4">
            {unitExercises.map((ex) => renderExerciseCard(ex, true))}
            {moduleExercises.map((ex) => renderExerciseCard(ex, false))}
          </div>
        )}
      </div>

      {/* Autosaved Draft Workbench (ee_user_state.draft_answer_md & draft_c_code) */}
      <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 space-y-5 shadow-sm">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div>
            <h3 className="font-extrabold text-base text-slate-900 dark:text-white flex items-center gap-2">
              <FileText className="w-5 h-5 text-cyan-400" />
              <span>סביבת טיוטות מסונכרנת לענן (Autosaved Drafts)</span>
            </h3>
            <p className="text-xs text-slate-500 dark:text-slate-400">
              נשמר אוטומטית ב-<span className="font-mono">ee_user_state</span> ומשוחזר מידית בלחיצה על
              &quot;המשך למידה עכשיו&quot;.
            </p>
          </div>

          <div className="flex items-center gap-2">
            <button
              type="button"
              onClick={() => setShowMdPreview((v) => !v)}
              className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl text-xs font-semibold border border-slate-200 dark:border-slate-700 text-slate-700 dark:text-slate-200 hover:bg-slate-100 dark:hover:bg-slate-800 cursor-pointer"
            >
              <Eye className="w-3.5 h-3.5" />
              <span>{showMdPreview ? 'הסתר תצוגת KaTeX' : 'הצג תצוגת KaTeX'}</span>
            </button>
            <button
              type="button"
              onClick={handleSaveDraftsNow}
              className="inline-flex items-center gap-1.5 px-3.5 py-1.5 rounded-xl text-xs font-bold bg-sky-600 hover:bg-sky-500 text-white transition-colors cursor-pointer"
            >
              <Save className="w-3.5 h-3.5" />
              <span>שמור טיוטה עכשיו</span>
            </button>
          </div>
        </div>

        {/* Markdown + KaTeX Solution Draft */}
        <div className={`grid gap-4 ${showMdPreview ? 'grid-cols-1 lg:grid-cols-2' : 'grid-cols-1'}`}>
          <div className="space-y-1.5">
            <label className="text-xs font-bold text-slate-700 dark:text-slate-300 block">
              טיוטת פתרון מתמטי / פיזיקלי (תומך <span dir="ltr" className="font-mono">$...$</span> ו-
              <span dir="ltr" className="font-mono">$$...$$</span>)
            </label>
            <textarea
              value={draftMd}
              onChange={(e) => {
                setDraftMd(e.target.value);
                scheduleDraftSave(e.target.value, draftC);
              }}
              rows={8}
              placeholder="כתוב כאן הוכחה, חישוב או טיוטת תשובה... לדוגמה: $$\lim_{x \to 0} \frac{\sin x}{x} = 1$$"
              className="w-full rounded-xl p-3.5 text-sm bg-slate-50 dark:bg-[#091326] border border-slate-200 dark:border-slate-700/80 text-slate-900 dark:text-slate-100 placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-cyan-400/50 leading-6"
            />
          </div>

          {showMdPreview && (
            <div className="space-y-1.5">
              <div className="text-xs font-bold text-slate-700 dark:text-slate-300">
                תצוגה חיה (KaTeX + RTL):
              </div>
              <div className="min-h-[212px] rounded-xl p-4 bg-slate-50/70 dark:bg-[#071122] border border-slate-200 dark:border-slate-800 overflow-x-auto">
                {draftMd.trim() ? (
                  <MathMarkdown content={draftMd} />
                ) : (
                  <p className="text-xs text-slate-400">
                    הקלד נוסחאות או טקסט בתיבת הטיוטה לצפייה מידית ברינדור KaTeX...
                  </p>
                )}
              </div>
            </div>
          )}
        </div>

        {/* C99 Code Draft Editor (Always available; highlighted prominently for CS C) */}
        <div className="space-y-1.5 pt-2 border-t border-slate-200/80 dark:border-slate-800">
          <div className="flex items-center justify-between">
            <label className="text-xs font-bold text-slate-700 dark:text-slate-300 flex items-center gap-1.5">
              <Code2 className="w-4 h-4 text-emerald-400" />
              <span>
                עורך טיוטת קוד C99 (<span dir="ltr" className="font-mono">draft_c_code</span>)
                {isCSCourse ? ' — מותאם למבוא למדמ״ח C' : ' — אופציונלי'}
              </span>
            </label>
            <span className="text-[11px] font-mono text-slate-400" dir="ltr">
              gcc -std=c99 -Wall -Wextra (Live Runner in Sprint 3)
            </span>
          </div>
          <textarea
            dir="ltr"
            spellCheck={false}
            value={draftC}
            onChange={(e) => {
              setDraftC(e.target.value);
              scheduleDraftSave(draftMd, e.target.value);
            }}
            rows={isCSCourse ? 12 : 6}
            placeholder={`#include <stdio.h>\n\nint main(void) {\n    /* Write your C99 solution draft here */\n    return 0;\n}`}
            className="w-full text-left font-mono text-xs sm:text-[13px] leading-6 rounded-xl p-4 bg-[#071122] text-emerald-100 border border-slate-700/80 placeholder:text-slate-500 focus:outline-none focus:ring-2 focus:ring-emerald-400/50"
          />
        </div>
      </div>
    </div>
  );
}
