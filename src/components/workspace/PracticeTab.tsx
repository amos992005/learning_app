'use client';

import React, { useEffect, useMemo, useRef, useState } from 'react';
import {
  AlertCircle,
  CheckCircle2,
  ChevronDown,
  ChevronUp,
  Eye,
  FileText,
  GraduationCap,
  Lightbulb,
  Loader2,
  Save,
  Sparkles,
  Trophy,
  XCircle,
} from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { MathMarkdown } from '@/components/common/MathMarkdown';
import { MathLatexToolbar } from '@/components/workspace/MathLatexToolbar';
import { C99IdePanel } from '@/components/workspace/C99IdePanel';
import { SubmissionHistoryList } from '@/components/workspace/SubmissionHistoryList';
import { formatNextReviewHe } from '@/lib/engine/srsEngine';
import type {
  CRunnerResponse,
  EEAtomicUnit,
  EEExercise,
  EEModule,
  EESubmission,
  GradeSubmissionResponse,
} from '@/types/curriculum';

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
  const {
    dataset,
    userState,
    progressMap,
    submissions,
    updateUserState,
    toggleUnitTier,
    recordExerciseSubmission,
  } = useLearningOS();

  const unitProgress = progressMap[unit.id];
  const isCSCourse = moduleData.course_id === '02340117';

  // Global cloud-synced draft states
  const [draftMd, setDraftMd] = useState(userState.draft_answer_md ?? '');
  const [draftC, setDraftC] = useState(userState.draft_c_code ?? '');
  const [showMdPreview, setShowMdPreview] = useState(true);

  // Per-exercise working states
  const [exerciseAnswers, setExerciseAnswers] = useState<Record<string, string>>({});
  const [exerciseCodes, setExerciseCodes] = useState<Record<string, string>>({});
  const [selectedMcq, setSelectedMcq] = useState<Record<string, string>>({});
  const [revealedHints, setRevealedHints] = useState<Record<string, number>>({});
  const [revealedSolutions, setRevealedSolutions] = useState<Record<string, boolean>>({});
  const [gradingExerciseId, setGradingExerciseId] = useState<string | null>(null);
  const [gradeReports, setGradeReports] = useState<Record<string, GradeSubmissionResponse>>({});
  const [gradeErrors, setGradeErrors] = useState<Record<string, string>>({});

  const textareaRefs = useRef<Record<string, HTMLTextAreaElement | null>>({});
  const standaloneMdRef = useRef<HTMLTextAreaElement | null>(null);
  const draftTimerRef = useRef<number | null>(null);

  // Sync hydrated cloud drafts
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

  // Seed default code for C exercises from draft_c_code or starter_code
  useEffect(() => {
    setExerciseCodes((prev) => {
      const next = { ...prev };
      for (const ex of allExercises) {
        if (ex.exercise_type === 'c_code' && next[ex.id] === undefined) {
          next[ex.id] =
            userState.last_atomic_unit_id === unit.id && userState.draft_c_code?.trim()
              ? userState.draft_c_code
              : ex.starter_code ?? '';
        }
      }
      return next;
    });
  }, [allExercises, unit.id, userState.last_atomic_unit_id, userState.draft_c_code]);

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

  /**
   * Inserts a LaTeX snippet at the current caret position inside a textarea.
   */
  const insertAtCursor = (
    el: HTMLTextAreaElement | null,
    currentVal: string,
    snippet: string,
    onUpdate: (nextVal: string) => void
  ) => {
    if (!el) {
      onUpdate(`${currentVal}${snippet}`);
      return;
    }
    const start = el.selectionStart ?? currentVal.length;
    const end = el.selectionEnd ?? currentVal.length;
    const nextVal = `${currentVal.slice(0, start)}${snippet}${currentVal.slice(end)}`;
    onUpdate(nextVal);
    requestAnimationFrame(() => {
      el.focus();
      const caretPos = start + snippet.length;
      el.setSelectionRange(caretPos, caretPos);
    });
  };

  const handleGradeAcademicExercise = async (ex: EEExercise) => {
    setGradingExerciseId(ex.id);
    setGradeErrors((prev) => ({ ...prev, [ex.id]: '' }));

    const currentAnswer =
      ex.exercise_type === 'multiple_choice'
        ? selectedMcq[ex.id] || ''
        : exerciseAnswers[ex.id] ?? draftMd;

    try {
      const res = await fetch('/api/grade-submission', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          exerciseId: ex.id,
          exercise: ex,
          answerMd: currentAnswer,
          selectedOptionId:
            ex.exercise_type === 'multiple_choice' ? selectedMcq[ex.id] : undefined,
        }),
      });

      const data = (await res.json()) as GradeSubmissionResponse & { error?: string };
      if (!res.ok || data.error) {
        setGradeErrors((prev) => ({
          ...prev,
          [ex.id]: data.error || `שגיאת בדיקה (HTTP ${res.status})`,
        }));
        return;
      }

      setGradeReports((prev) => ({ ...prev, [ex.id]: data }));

      await recordExerciseSubmission({
        exercise: ex,
        unitId: unit.id,
        answerMd: currentAnswer,
        score: data.score,
        isPassed: data.passed,
        feedbackMd: data.feedbackMd,
        testResultsJson: {
          engineMode: data.engineMode,
          rubricBreakdown: data.rubricBreakdown,
        },
      });
    } catch (err) {
      setGradeErrors((prev) => ({
        ...prev,
        [ex.id]: err instanceof Error ? err.message : 'שגיאת רשת בבדיקת ההגשה',
      }));
    } finally {
      setGradingExerciseId(null);
    }
  };

  const handleCAutoGraded = async (
    ex: EEExercise,
    result: CRunnerResponse,
    submittedCode: string
  ) => {
    const score = result.score ?? 0;
    const passed = Boolean(result.compileSuccess && result.passed);
    const feedbackMd = !result.compileSuccess
      ? `**שגיאת קומפילציה ב-GCC (0/100):**\n\`\`\`text\n${result.compilerOutput}\n\`\`\``
      : `**תוצאת Auto-Grader (C99): ${score}/100** — עברו ${result.passedCount ?? 0}/${result.totalCount ?? 0} מקרי בדיקה (${passed ? 'עבר בהצלחה ✓' : 'נדרש תיקון'}).`;

    await recordExerciseSubmission({
      exercise: ex,
      unitId: unit.id,
      submittedCCode: submittedCode,
      compileOutput: result.compilerOutput || null,
      testResultsJson: result.testResults ?? [],
      score,
      isPassed: passed,
      feedbackMd,
    });
  };

  const handleLoadPastSubmission = (ex: EEExercise, sub: EESubmission) => {
    if (ex.exercise_type === 'c_code' && sub.submitted_c_code) {
      setExerciseCodes((prev) => ({ ...prev, [ex.id]: sub.submitted_c_code ?? '' }));
      setDraftC(sub.submitted_c_code);
      scheduleDraftSave(draftMd, sub.submitted_c_code);
    } else if (sub.answer_md) {
      if (ex.exercise_type === 'multiple_choice') {
        setSelectedMcq((prev) => ({ ...prev, [ex.id]: sub.answer_md ?? '' }));
      } else {
        setExerciseAnswers((prev) => ({ ...prev, [ex.id]: sub.answer_md ?? '' }));
        setDraftMd(sub.answer_md);
        scheduleDraftSave(sub.answer_md, draftC);
      }
    }
  };

  const renderExerciseCard = (ex: EEExercise, isDirectUnit: boolean) => {
    const tierInfo = TIER_INFO[ex.tier];
    const hintCount = revealedHints[ex.id] ?? 0;
    const isSolutionOpen = revealedSolutions[ex.id] ?? false;
    const chosenOptionId = selectedMcq[ex.id];
    const exAnswer = exerciseAnswers[ex.id] ?? '';
    const exCode = exerciseCodes[ex.id] ?? ex.starter_code ?? '';
    const report = gradeReports[ex.id];
    const gradeError = gradeErrors[ex.id];
    const isGrading = gradingExerciseId === ex.id;
    const exerciseHistory = submissions.filter((s) => s.exercise_id === ex.id);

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

        {/* Interactive Mode A: C99 Embedded GCC IDE + Auto-Grader */}
        {ex.exercise_type === 'c_code' && (
          <C99IdePanel
            code={exCode}
            exercise={ex}
            onChangeCode={(nextCode) => {
              setExerciseCodes((prev) => ({ ...prev, [ex.id]: nextCode }));
              setDraftC(nextCode);
              scheduleDraftSave(draftMd, nextCode);
            }}
            onAutoGraded={(res, codeStr) => handleCAutoGraded(ex, res, codeStr)}
          />
        )}

        {/* Interactive Mode B: Multiple Choice + Cloud Save */}
        {ex.exercise_type === 'multiple_choice' && ex.options_json && (
          <div className="space-y-3">
            <div className="space-y-2">
              {ex.options_json.map((opt) => {
                const isPicked = chosenOptionId === opt.id;
                let optClass =
                  'border-slate-200 dark:border-slate-700/80 bg-white dark:bg-[#091326] hover:border-sky-400';
                if (isPicked) {
                  optClass = 'border-sky-500 bg-sky-500/10 ring-1 ring-sky-500/40';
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
                  </button>
                );
              })}
            </div>

            <button
              type="button"
              disabled={!chosenOptionId || isGrading}
              onClick={() => void handleGradeAcademicExercise(ex)}
              className="inline-flex items-center gap-2 px-4 py-2.5 rounded-xl text-xs font-extrabold bg-gradient-to-l from-sky-500 to-indigo-600 hover:from-sky-400 hover:to-indigo-500 text-white shadow-sm disabled:opacity-50 cursor-pointer"
            >
              {isGrading ? (
                <Loader2 className="w-4 h-4 animate-spin" />
              ) : (
                <GraduationCap className="w-4 h-4" />
              )}
              <span>✓ בדוק ושמור תשובה (ee_submissions)</span>
            </button>
          </div>
        )}

        {/* Interactive Mode C: Math Proof / Math Calc / Physics Problem + Quick LaTeX Toolbar + Academic Grader */}
        {(ex.exercise_type === 'math_proof' ||
          ex.exercise_type === 'math_calc' ||
          ex.exercise_type === 'physics_problem') && (
          <div className="space-y-3">
            <MathLatexToolbar
              onInsert={(snippet) =>
                insertAtCursor(textareaRefs.current[ex.id] ?? null, exAnswer, snippet, (nextVal) => {
                  setExerciseAnswers((prev) => ({ ...prev, [ex.id]: nextVal }));
                  setDraftMd(nextVal);
                  scheduleDraftSave(nextVal, draftC);
                })
              }
            />

            <div className="grid grid-cols-1 lg:grid-cols-2 gap-3">
              <div className="space-y-1.5">
                <label className="text-xs font-bold text-slate-700 dark:text-slate-300 flex items-center justify-between">
                  <span>פתרון מלא להגשה אקדמית (Markdown + KaTeX):</span>
                  {draftMd.trim() && !exAnswer.trim() && (
                    <button
                      type="button"
                      onClick={() => setExerciseAnswers((prev) => ({ ...prev, [ex.id]: draftMd }))}
                      className="text-[11px] text-sky-600 dark:text-cyan-300 hover:underline cursor-pointer"
                    >
                      העתק מטיוטת הענן
                    </button>
                  )}
                </label>
                <textarea
                  ref={(el) => {
                    textareaRefs.current[ex.id] = el;
                  }}
                  value={exAnswer}
                  onChange={(e) => {
                    const val = e.target.value;
                    setExerciseAnswers((prev) => ({ ...prev, [ex.id]: val }));
                    setDraftMd(val);
                    scheduleDraftSave(val, draftC);
                  }}
                  rows={7}
                  placeholder="פרט כאן את תנאי המשפט / הנחות היסוד, שלבי ההוכחה או החישוב הפיזיקלי, והמסקנה הסופית..."
                  className="w-full rounded-xl p-3.5 text-sm bg-slate-50 dark:bg-[#091326] border border-slate-200 dark:border-slate-700/80 text-slate-900 dark:text-slate-100 placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-sky-400/50 leading-6"
                />
              </div>

              <div className="space-y-1.5">
                <div className="text-xs font-bold text-slate-700 dark:text-slate-300">
                  תצוגה חיה (KaTeX + RTL/LTR):
                </div>
                <div className="min-h-[192px] max-h-[260px] overflow-y-auto rounded-xl p-3.5 bg-slate-50/70 dark:bg-[#071122] border border-slate-200 dark:border-slate-800">
                  {exAnswer.trim() ? (
                    <MathMarkdown content={exAnswer} />
                  ) : (
                    <p className="text-xs text-slate-400">
                      השתמש במקלדת ה-LaTeX למעלה או הקלד משוואות בין{' '}
                      <span dir="ltr" className="font-mono">
                        $...$
                      </span>{' '}
                      לצפייה מידית...
                    </p>
                  )}
                </div>
              </div>
            </div>

            <div className="flex flex-wrap items-center gap-2">
              <button
                type="button"
                disabled={isGrading || !exAnswer.trim()}
                onClick={() => void handleGradeAcademicExercise(ex)}
                className="inline-flex items-center gap-2 px-5 py-2.5 rounded-xl text-xs sm:text-sm font-extrabold bg-gradient-to-l from-amber-400 to-yellow-500 hover:from-amber-300 hover:to-yellow-400 text-slate-950 shadow-md shadow-amber-500/20 disabled:opacity-50 transition-all cursor-pointer"
              >
                {isGrading ? (
                  <Loader2 className="w-4 h-4 animate-spin" />
                ) : (
                  <GraduationCap className="w-4 h-4" />
                )}
                <span>✓ הגש לבדיקה אקדמית (רובריקת טכניון + שמירה ל-SRS)</span>
              </button>
            </div>
          </div>
        )}

        {/* Academic Grader Error */}
        {gradeError && (
          <div className="rounded-xl border border-rose-500/40 bg-rose-500/10 p-3 text-xs text-rose-700 dark:text-rose-200 flex items-center gap-2">
            <AlertCircle className="w-4 h-4 shrink-0" />
            <span>{gradeError}</span>
          </div>
        )}

        {/* Academic Grader Structured Feedback Report */}
        {report && (
          <div
            className={`rounded-2xl border p-4 space-y-3.5 ${
              report.passed
                ? 'border-emerald-500/45 bg-emerald-500/[0.07]'
                : 'border-amber-500/45 bg-amber-500/[0.07]'
            }`}
          >
            <div className="flex flex-wrap items-center justify-between gap-2">
              <div className="flex items-center gap-2">
                {report.passed ? (
                  <CheckCircle2 className="w-5 h-5 text-emerald-500" />
                ) : (
                  <XCircle className="w-5 h-5 text-amber-500" />
                )}
                <div>
                  <div className="font-extrabold text-sm text-slate-900 dark:text-white">
                    {report.passed
                      ? `עבר בהצלחה! ציון אקדמי: ${report.score}/100`
                      : `ציון אקדמי: ${report.score}/100 (סף מעבר: 75)`}
                  </div>
                  <div className="text-[11px] text-slate-600 dark:text-slate-300">
                    {report.passed
                      ? `ההגשה נשמרה ב-ee_submissions, Tier ${ex.tier} סומן אוטומטית ומועד ה-SRS עודכן.`
                      : 'ההגשה נשמרה בהיסטוריה — דייק את הסעיפים החסרים ברובריקה והגש שנית.'}
                  </div>
                </div>
              </div>
              <span className="font-mono text-2xl font-black text-slate-900 dark:text-white">
                {report.score}%
              </span>
            </div>

            {/* Rubric Breakdown */}
            {report.rubricBreakdown.length > 0 && (
              <div className="space-y-1.5">
                <div className="text-xs font-bold text-slate-800 dark:text-slate-200">
                  פירוט עמידה בסעיפי הרובריקה:
                </div>
                <div className="grid grid-cols-1 gap-1.5">
                  {report.rubricBreakdown.map((item, idx) => (
                    <div
                      key={idx}
                      className="rounded-xl border border-slate-200/80 dark:border-slate-800 bg-white/80 dark:bg-[#091326] px-3 py-2 flex flex-wrap items-start justify-between gap-2 text-xs"
                    >
                      <div className="space-y-0.5 flex-1 min-w-[200px]">
                        <div className="font-bold text-slate-900 dark:text-white flex items-center gap-1.5">
                          <span>
                            {item.status === 'met' ? '✅' : item.status === 'partial' ? '🟡' : '❌'}
                          </span>
                          <MathMarkdown content={item.criterion} inline />
                        </div>
                        <div className="text-[11px] text-slate-600 dark:text-slate-400">
                          {item.evidence}
                        </div>
                      </div>
                      <span
                        dir="ltr"
                        className={`font-mono font-bold px-2 py-0.5 rounded-md text-[11px] shrink-0 ${
                          item.status === 'met'
                            ? 'bg-emerald-500/15 text-emerald-700 dark:text-emerald-300'
                            : item.status === 'partial'
                              ? 'bg-amber-500/15 text-amber-800 dark:text-amber-300'
                              : 'bg-rose-500/15 text-rose-700 dark:text-rose-300'
                        }`}
                      >
                        {item.earned}/{item.weight}
                      </span>
                    </div>
                  ))}
                </div>
              </div>
            )}

            {/* Strengths & Improvements */}
            <div className="grid grid-cols-1 md:grid-cols-2 gap-3 text-xs">
              {report.strengths.length > 0 && (
                <div className="rounded-xl border border-emerald-500/25 bg-emerald-500/[0.06] p-3 space-y-1">
                  <div className="font-bold text-emerald-700 dark:text-emerald-300">
                    מה נעשה היטב:
                  </div>
                  <ul className="list-disc pr-4 space-y-1 text-slate-700 dark:text-slate-200">
                    {report.strengths.map((s, idx) => (
                      <li key={idx}>
                        <MathMarkdown content={s} inline />
                      </li>
                    ))}
                  </ul>
                </div>
              )}

              {report.improvements.length > 0 && (
                <div className="rounded-xl border border-amber-500/25 bg-amber-500/[0.06] p-3 space-y-1">
                  <div className="font-bold text-amber-800 dark:text-amber-300">
                    מה לחזק / לדייק לפי סטנדרט הטכניון:
                  </div>
                  <ul className="list-disc pr-4 space-y-1 text-slate-700 dark:text-slate-200">
                    {report.improvements.map((imp, idx) => (
                      <li key={idx}>
                        <MathMarkdown content={imp} inline />
                      </li>
                    ))}
                  </ul>
                </div>
              )}
            </div>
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

        {/* Submission History from ee_submissions */}
        <SubmissionHistoryList
          submissions={exerciseHistory}
          onLoadSubmission={(sub) => handleLoadPastSubmission(ex, sub)}
        />
      </div>
    );
  };

  return (
    <div className="space-y-6">
      {/* Unit Tier Completion + SRS Telemetry Tracker (persists to ee_unit_progress) */}
      <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 shadow-sm">
        <div className="flex flex-wrap items-center justify-between gap-2 mb-3">
          <div className="flex items-center gap-2">
            <Trophy className="w-5 h-5 text-amber-400" />
            <div>
              <h3 className="font-bold text-sm text-slate-900 dark:text-white">
                שליטה ב-3 רמות התרגול ותזמון SM-2 ליחידה ({unit.id})
              </h3>
              <p className="text-xs text-slate-500 dark:text-slate-400">
                מעבר בהצלחה ב-Auto-Grader או בבדיקה האקדמית מסמן אוטומטית את ה-Tier המתאים ומעדכן
                את תאריך החזרה הבא ב-<span className="font-mono">ee_unit_progress</span>.
              </p>
            </div>
          </div>

          <div className="flex flex-wrap items-center gap-2 text-xs">
            <span className="font-bold px-3 py-1 rounded-full bg-amber-500/15 text-amber-800 dark:text-amber-300">
              שליטה: {Math.round(unitProgress?.mastery_score ?? 0)}%
            </span>
            {unitProgress?.next_review_at && (
              <span className="font-semibold px-3 py-1 rounded-full bg-violet-500/15 text-violet-700 dark:text-violet-300">
                חזרה הבאה: {formatNextReviewHe(unitProgress.next_review_at)}
              </span>
            )}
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
        <div className="flex flex-wrap items-center justify-between gap-2">
          <h3 className="font-extrabold text-base text-slate-900 dark:text-white">
            מעבדת תרגול אינטראקטיבית (<span className="font-mono text-sm">ee_exercises</span> ·{' '}
            {allExercises.length})
          </h3>
          <span className="text-xs text-emerald-700 dark:text-emerald-300 font-semibold">
            GCC C99 Live Auto-Grader + בודק הוכחות ופיזיקה פעילים ✓
          </span>
        </div>

        {allExercises.length === 0 ? (
          <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-6 text-center space-y-2">
            <Sparkles className="w-6 h-6 text-amber-400 mx-auto" />
            <h4 className="font-bold text-sm text-slate-900 dark:text-white">
              סביבת תרגול חופשית למודול {moduleData.id}
            </h4>
            <p className="text-xs text-slate-600 dark:text-slate-300 max-w-xl mx-auto">
              ניתן להשתמש כבר עכשיו בסביבת הטיוטות עם מקלדת ה-LaTeX המהירה או ב-IDE החי לשפת C99
              למטה לצורך תרגול שיעורי הבית מתיקיית ה-Drive / קמפוס IL. (הרחבת בנק התרגילים לכל 42
              המודולים תושלם בספרינט 4.)
            </p>
          </div>
        ) : (
          <div className="space-y-4">
            {unitExercises.map((ex) => renderExerciseCard(ex, true))}
            {moduleExercises.map((ex) => renderExerciseCard(ex, false))}
          </div>
        )}
      </div>

      {/* Standalone Autosaved Cloud Draft Workbench + Live C99 Sandbox */}
      <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 space-y-5 shadow-sm">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div>
            <h3 className="font-extrabold text-base text-slate-900 dark:text-white flex items-center gap-2">
              <FileText className="w-5 h-5 text-cyan-400" />
              <span>טיוטה אישית חופשית ומעבדת GCC (מסונכרנת לענן)</span>
            </h3>
            <p className="text-xs text-slate-500 dark:text-slate-400">
              נשמרת אוטומטית ב-<span className="font-mono">ee_user_state</span> ומשוחזרת בלחיצה על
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
              <span>שמור טיוטה</span>
            </button>
          </div>
        </div>

        {/* Quick LaTeX Toolbar + Markdown Draft */}
        <MathLatexToolbar
          onInsert={(snippet) =>
            insertAtCursor(standaloneMdRef.current, draftMd, snippet, (nextVal) => {
              setDraftMd(nextVal);
              scheduleDraftSave(nextVal, draftC);
            })
          }
        />

        <div className={`grid gap-4 ${showMdPreview ? 'grid-cols-1 lg:grid-cols-2' : 'grid-cols-1'}`}>
          <div className="space-y-1.5">
            <label className="text-xs font-bold text-slate-700 dark:text-slate-300 block">
              טיוטת פתרון מתמטי / פיזיקלי (<span dir="ltr" className="font-mono">draft_answer_md</span>)
            </label>
            <textarea
              ref={standaloneMdRef}
              value={draftMd}
              onChange={(e) => {
                setDraftMd(e.target.value);
                scheduleDraftSave(e.target.value, draftC);
              }}
              rows={7}
              placeholder="כתוב כאן הוכחה, חישוב או טיוטת תשובה..."
              className="w-full rounded-xl p-3.5 text-sm bg-slate-50 dark:bg-[#091326] border border-slate-200 dark:border-slate-700/80 text-slate-900 dark:text-slate-100 placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-cyan-400/50 leading-6"
            />
          </div>

          {showMdPreview && (
            <div className="space-y-1.5">
              <div className="text-xs font-bold text-slate-700 dark:text-slate-300">
                תצוגה חיה (KaTeX + RTL):
              </div>
              <div className="min-h-[192px] rounded-xl p-4 bg-slate-50/70 dark:bg-[#071122] border border-slate-200 dark:border-slate-800 overflow-x-auto">
                {draftMd.trim() ? (
                  <MathMarkdown content={draftMd} />
                ) : (
                  <p className="text-xs text-slate-400">
                    הקלד נוסחאות או השתמש בסרגל ה-LaTeX לצפייה מידית ברינדור KaTeX...
                  </p>
                )}
              </div>
            </div>
          )}
        </div>

        {/* Standalone C99 Live Sandbox (especially useful for CS C modules without a starter exercise yet) */}
        {(isCSCourse || !allExercises.some((e) => e.exercise_type === 'c_code')) && (
          <div className="pt-2 border-t border-slate-200/80 dark:border-slate-800">
            <C99IdePanel
              code={draftC}
              onChangeCode={(nextCode) => {
                setDraftC(nextCode);
                scheduleDraftSave(draftMd, nextCode);
              }}
            />
          </div>
        )}
      </div>
    </div>
  );
}
