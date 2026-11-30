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
  ShieldCheck,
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
import { gradeSubmissionDualMode } from '@/lib/engine/clientGrader';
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

const LEVEL_INFO: Record<1 | 2 | 3, { title: string; subtitle: string; badgeClass: string }> = {
  1: {
    title: 'רמה 1 — חימום ובדיקת הבנה',
    subtitle: 'וידוא שהמושגים והסימנים מהשיעור ברורים לגמרי',
    badgeClass: 'bg-emerald-50 text-emerald-800 border border-emerald-200',
  },
  2: {
    title: 'רמה 2 — תרגול ופתרון מלא',
    subtitle: 'תרגיל מלא שלב-אחר-שלב ברמת שיעורי בית בטכניון',
    badgeClass: 'bg-blue-50 text-blue-800 border border-blue-200',
  },
  3: {
    title: 'רמה 3 — אתגר ברמת מבחן',
    subtitle: 'שאלת עומק, מקרי קצה או תכנות C מלא',
    badgeClass: 'bg-amber-50 text-amber-800 border border-amber-200',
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

  const [draftMd, setDraftMd] = useState(userState.draft_answer_md ?? '');
  const [draftC, setDraftC] = useState(userState.draft_c_code ?? '');
  const [showMdPreview, setShowMdPreview] = useState(true);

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

  useEffect(() => {
    setDraftMd(userState.draft_answer_md ?? '');
    setDraftC(userState.draft_c_code ?? '');
  }, [userState.draft_answer_md, userState.draft_c_code]);

  // Strictly unit-scoped exercises ONLY (Zero Forward-Reference Guarantee)
  const unitExercises = useMemo(() => {
    return dataset.exercises
      .filter((e) => e.atomic_unit_id === unit.id)
      .sort((a, b) => a.tier - b.tier || a.id.localeCompare(b.id));
  }, [dataset.exercises, unit.id]);

  // Reset ephemeral per-lesson practice state cleanly whenever switching to a different unit
  useEffect(() => {
    setExerciseAnswers({});
    setSelectedMcq({});
    setRevealedHints({});
    setRevealedSolutions({});
    setGradingExerciseId(null);
    setGradeReports({});
    setGradeErrors({});
    const initialCodes: Record<string, string> = {};
    for (const ex of unitExercises) {
      if (ex.exercise_type === 'c_code') {
        initialCodes[ex.id] =
          userState.last_atomic_unit_id === unit.id && userState.draft_c_code?.trim()
            ? userState.draft_c_code
            : ex.starter_code ?? '';
      }
    }
    setExerciseCodes(initialCodes);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [unit.id]);

  useEffect(() => {
    setExerciseCodes((prev) => {
      let changed = false;
      const next = { ...prev };
      for (const ex of unitExercises) {
        if (ex.exercise_type === 'c_code' && next[ex.id] === undefined) {
          next[ex.id] =
            userState.last_atomic_unit_id === unit.id && userState.draft_c_code?.trim()
              ? userState.draft_c_code
              : ex.starter_code ?? '';
          changed = true;
        }
      }
      return changed ? next : prev;
    });
  }, [unitExercises, unit.id, userState.last_atomic_unit_id, userState.draft_c_code]);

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
      const data = await gradeSubmissionDualMode({
        exercise: ex,
        answerMd: currentAnswer,
        selectedOptionId:
          ex.exercise_type === 'multiple_choice' ? selectedMcq[ex.id] : undefined,
      });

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
        [ex.id]: err instanceof Error ? err.message : 'שגיאה בבדיקת ההגשה',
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
      ? `**שגיאת קומפילציה (0/100):**\n\`\`\`text\n${result.compilerOutput}\n\`\`\``
      : `**תוצאת הבדיקה: ${score}/100** — עברו ${result.passedCount ?? 0}/${result.totalCount ?? 0} מקרי בדיקה (${passed ? 'עבר בהצלחה ✓' : 'נדרש תיקון'}).`;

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

  const renderExerciseCard = (ex: EEExercise) => {
    const levelInfo = LEVEL_INFO[ex.tier];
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
        className="rounded-2xl border border-slate-200 bg-white p-6 space-y-5 shadow-sm"
      >
        {/* Header */}
        <div className="flex flex-wrap items-center justify-between gap-2">
          <div className="flex flex-wrap items-center gap-2 text-xs">
            <span className={`px-3 py-0.5 rounded-full font-semibold ${levelInfo.badgeClass}`}>
              {levelInfo.title}
            </span>
            <span className="px-2.5 py-0.5 rounded-full bg-blue-50 text-blue-800 border border-blue-200 font-medium">
              תרגיל לשיעור זה
            </span>
          </div>
          <span dir="ltr" className="text-[11px] font-mono text-slate-400">
            {ex.id}
          </span>
        </div>

        <h4 className="font-bold text-lg text-slate-900">{ex.title}</h4>

        {/* Prompt */}
        <div className="rounded-xl bg-[#F8FAFC] border border-slate-200 p-4 sm:p-5">
          <MathMarkdown content={ex.prompt_md} />
        </div>

        {/* Mode A: C99 Editor */}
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

        {/* Mode B: Multiple Choice */}
        {ex.exercise_type === 'multiple_choice' && ex.options_json && (
          <div className="space-y-3">
            <div className="space-y-2">
              {ex.options_json.map((opt) => {
                const isPicked = chosenOptionId === opt.id;
                return (
                  <button
                    key={opt.id}
                    type="button"
                    onClick={() => setSelectedMcq((prev) => ({ ...prev, [ex.id]: opt.id }))}
                    className={`w-full text-right p-3.5 rounded-xl border transition-colors flex items-center gap-3 cursor-pointer ${
                      isPicked
                        ? 'border-blue-600 bg-blue-50/70'
                        : 'border-slate-200 bg-white hover:border-blue-300 hover:bg-slate-50'
                    }`}
                  >
                    <span
                      className={`w-7 h-7 rounded-lg font-mono text-xs font-bold flex items-center justify-center shrink-0 ${
                        isPicked
                          ? 'bg-blue-700 text-white'
                          : 'bg-slate-100 text-slate-700'
                      }`}
                    >
                      {opt.id}
                    </span>
                    <MathMarkdown content={opt.label} inline />
                  </button>
                );
              })}
            </div>

            <button
              type="button"
              disabled={!chosenOptionId || isGrading}
              onClick={() => void handleGradeAcademicExercise(ex)}
              className="inline-flex items-center gap-2 px-5 py-2.5 rounded-xl text-sm font-bold bg-blue-700 hover:bg-blue-800 text-white shadow-xs disabled:opacity-50 transition-colors cursor-pointer"
            >
              {isGrading ? (
                <Loader2 className="w-4 h-4 animate-spin" />
              ) : (
                <GraduationCap className="w-4 h-4" />
              )}
              <span>בדוק תשובה</span>
            </button>
          </div>
        )}

        {/* Mode C: Math / Physics Written Solution */}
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

            <div className="grid grid-cols-1 lg:grid-cols-2 gap-4">
              <div className="space-y-1.5">
                <label className="text-xs font-semibold text-slate-700 flex items-center justify-between">
                  <span>הפתרון שלך:</span>
                  {draftMd.trim() && !exAnswer.trim() && (
                    <button
                      type="button"
                      onClick={() => setExerciseAnswers((prev) => ({ ...prev, [ex.id]: draftMd }))}
                      className="text-xs text-blue-700 hover:underline cursor-pointer"
                    >
                      טען מטיוטה שמורה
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
                  placeholder="כתוב כאן את שלבי ההוכחה או החישוב ואת התשובה הסופית..."
                  className="w-full rounded-xl p-3.5 text-sm bg-[#F8FAFC] border border-slate-200 text-slate-900 placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-blue-600/30 focus:border-blue-600 leading-7"
                />
              </div>

              <div className="space-y-1.5">
                <div className="text-xs font-semibold text-slate-700">תצוגה מקדימה:</div>
                <div className="min-h-[196px] max-h-[260px] overflow-y-auto rounded-xl p-4 bg-[#F8FAFC] border border-slate-200">
                  {exAnswer.trim() ? (
                    <MathMarkdown content={exAnswer} />
                  ) : (
                    <p className="text-xs text-slate-400">
                      הפתרון שלך יופיע כאן בצורה נקייה עם נוסחאות מסודרות...
                    </p>
                  )}
                </div>
              </div>
            </div>

            <button
              type="button"
              disabled={isGrading || !exAnswer.trim()}
              onClick={() => void handleGradeAcademicExercise(ex)}
              className="inline-flex items-center gap-2 px-5 py-2.5 rounded-xl text-sm font-bold bg-blue-700 hover:bg-blue-800 text-white shadow-xs disabled:opacity-50 transition-colors cursor-pointer"
            >
              {isGrading ? (
                <Loader2 className="w-4 h-4 animate-spin" />
              ) : (
                <GraduationCap className="w-4 h-4" />
              )}
              <span>בדוק פתרון וקבל משוב</span>
            </button>
          </div>
        )}

        {/* Grader Error */}
        {gradeError && (
          <div className="rounded-xl border border-rose-200 bg-rose-50 p-3 text-xs text-rose-800 flex items-center gap-2">
            <AlertCircle className="w-4 h-4 shrink-0" />
            <span>{gradeError}</span>
          </div>
        )}

        {/* Structured Feedback Report */}
        {report && (
          <div
            className={`rounded-2xl border p-4 space-y-3.5 ${
              report.passed
                ? 'border-emerald-200 bg-emerald-50/70'
                : 'border-amber-200 bg-amber-50/70'
            }`}
          >
            <div className="flex flex-wrap items-center justify-between gap-2">
              <div className="flex items-center gap-2.5">
                {report.passed ? (
                  <CheckCircle2 className="w-5 h-5 text-emerald-700" />
                ) : (
                  <XCircle className="w-5 h-5 text-amber-700" />
                )}
                <div>
                  <div className="font-bold text-sm text-slate-900">
                    {report.passed
                      ? `כל הכבוד! ציון: ${report.score}/100`
                      : `ציון: ${report.score}/100 (ציון מעבר: 75)`}
                  </div>
                  <div className="text-xs text-slate-600">
                    {report.passed
                      ? `ההגשה נשמרה ורמה ${ex.tier} סומנה כהושלמה.`
                      : 'אפשר לעבור על ההערות למטה, לדייק את הפתרון ולהגיש שוב.'}
                  </div>
                </div>
              </div>
              <span className="font-mono text-2xl font-extrabold text-slate-900">
                {report.score}%
              </span>
            </div>

            {report.rubricBreakdown.length > 0 && (
              <div className="space-y-1.5">
                <div className="text-xs font-bold text-slate-800">פירוט הבדיקה:</div>
                <div className="grid grid-cols-1 gap-1.5">
                  {report.rubricBreakdown.map((item, idx) => (
                    <div
                      key={idx}
                      className="rounded-xl border border-slate-200 bg-white px-3.5 py-2.5 flex flex-wrap items-start justify-between gap-2 text-xs"
                    >
                      <div className="space-y-0.5 flex-1 min-w-[200px]">
                        <div className="font-semibold text-slate-900 flex items-center gap-1.5">
                          <span>
                            {item.status === 'met' ? '✅' : item.status === 'partial' ? '🟡' : '❌'}
                          </span>
                          <MathMarkdown content={item.criterion} inline />
                        </div>
                        <div className="text-xs text-slate-600">{item.evidence}</div>
                      </div>
                      <span
                        dir="ltr"
                        className={`font-mono font-bold px-2 py-0.5 rounded-md text-xs shrink-0 ${
                          item.status === 'met'
                            ? 'bg-emerald-50 text-emerald-800 border border-emerald-200'
                            : item.status === 'partial'
                              ? 'bg-amber-50 text-amber-800 border border-amber-200'
                              : 'bg-rose-50 text-rose-800 border border-rose-200'
                        }`}
                      >
                        {item.earned}/{item.weight}
                      </span>
                    </div>
                  ))}
                </div>
              </div>
            )}

            <div className="grid grid-cols-1 md:grid-cols-2 gap-3 text-xs">
              {report.strengths.length > 0 && (
                <div className="rounded-xl border border-emerald-200 bg-white p-3 space-y-1">
                  <div className="font-bold text-emerald-800">מה נעשה היטב:</div>
                  <ul className="list-disc pr-4 space-y-1 text-slate-700">
                    {report.strengths.map((s, idx) => (
                      <li key={idx}>
                        <MathMarkdown content={s} inline />
                      </li>
                    ))}
                  </ul>
                </div>
              )}

              {report.improvements.length > 0 && (
                <div className="rounded-xl border border-amber-200 bg-white p-3 space-y-1">
                  <div className="font-bold text-amber-900">מה כדאי לחזק או לדייק:</div>
                  <ul className="list-disc pr-4 space-y-1 text-slate-700">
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
                className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl text-xs font-semibold bg-amber-50 text-amber-900 border border-amber-200 hover:bg-amber-100/70 disabled:opacity-40 transition-colors cursor-pointer"
              >
                <Lightbulb className="w-3.5 h-3.5 text-amber-700" />
                <span>
                  {hintCount === 0
                    ? `צריך רמז? (${ex.hints_json.length} רמזים זמינים)`
                    : hintCount < ex.hints_json.length
                      ? `הצג רמז נוסף (${hintCount}/${ex.hints_json.length})`
                      : `כל הרמזים פתוחים (${ex.hints_json.length})`}
                </span>
              </button>
              {hintCount > 0 && (
                <button
                  type="button"
                  onClick={() => setRevealedHints((prev) => ({ ...prev, [ex.id]: 0 }))}
                  className="text-xs text-slate-500 hover:text-slate-800 cursor-pointer"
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
                    className="rounded-xl border border-amber-200 bg-amber-50/60 p-3.5 text-sm"
                  >
                    <div className="font-bold text-xs text-amber-900 mb-1">רמז {idx + 1}:</div>
                    <MathMarkdown content={hint} />
                  </div>
                ))}
              </div>
            )}
          </div>
        )}

        {/* Official Solution */}
        <div className="pt-2 border-t border-slate-100">
          <button
            type="button"
            onClick={() =>
              setRevealedSolutions((prev) => ({ ...prev, [ex.id]: !prev[ex.id] }))
            }
            className="inline-flex items-center gap-1.5 text-xs font-bold text-blue-700 hover:text-blue-800 hover:underline cursor-pointer"
          >
            {isSolutionOpen ? <ChevronUp className="w-4 h-4" /> : <ChevronDown className="w-4 h-4" />}
            <span>{isSolutionOpen ? 'הסתר פתרון מלא' : 'הצג פתרון מלא להשוואה'}</span>
          </button>

          {isSolutionOpen && (
            <div className="mt-3 space-y-3">
              <div className="rounded-xl border border-emerald-200 bg-emerald-50/50 p-4 sm:p-5">
                <div className="text-xs font-bold text-emerald-800 mb-2">פתרון מלא:</div>
                <MathMarkdown content={ex.official_solution_md} />
              </div>

              {ex.reference_solution && (
                <div className="rounded-xl border border-slate-200 bg-slate-900 p-4">
                  <div className="text-xs font-semibold text-slate-300 mb-2">קוד פתרון מלא:</div>
                  <pre dir="ltr" className="text-left font-mono text-xs text-slate-100 overflow-x-auto">
                    <code>{ex.reference_solution}</code>
                  </pre>
                </div>
              )}

              {ex.grading_rubric && (
                <div className="rounded-xl border border-slate-200 bg-[#F8FAFC] p-4 text-xs">
                  <div className="font-bold text-slate-800 mb-1">על מה שמים דגש בבדיקה:</div>
                  <MathMarkdown content={ex.grading_rubric} />
                </div>
              )}
            </div>
          )}
        </div>

        {/* Submission History */}
        <SubmissionHistoryList
          submissions={exerciseHistory}
          onLoadSubmission={(sub) => handleLoadPastSubmission(ex, sub)}
        />
      </div>
    );
  };

  return (
    <div className="space-y-6">
      {/* Focused-Lesson Reassurance Banner (Strictly Unit-Scoped, Zero Forward References) */}
      <div className="rounded-2xl border border-emerald-200 bg-emerald-50/75 px-5 py-4 shadow-xs flex items-start gap-3.5">
        <div className="p-2 rounded-xl bg-white border border-emerald-200 text-emerald-700 shrink-0 mt-0.5">
          <ShieldCheck className="w-5 h-5" />
        </div>
        <div className="space-y-1">
          <h3 className="font-bold text-sm sm:text-base text-emerald-950">
            תרגול ממוקד אך ורק לשיעור זה: {unit.title}
          </h3>
          <p className="text-xs sm:text-sm text-emerald-900/85 leading-relaxed">
            כל התרגילים כאן ({unitExercises.length} תרגילים מדורגים — מרמת חימום ועד רמת מבחן)
            מבוססים על החומר שנלמד עד כה בלבד, ללא נושאים מתקדמים משיעורים עתידיים.
          </p>
        </div>
      </div>

      {/* 3-Level Progress Checklist */}
      <div className="rounded-2xl border border-slate-200 bg-white p-5 sm:p-6 shadow-sm space-y-4">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <div className="flex items-center gap-2.5">
            <div className="p-2 rounded-xl bg-blue-50 text-blue-700 border border-blue-200">
              <Trophy className="w-4 h-4" />
            </div>
            <div>
              <h3 className="font-bold text-base text-slate-900">
                התקדמות בתרגול השיעור (מהקל אל הכבד)
              </h3>
              <p className="text-xs text-slate-500">
                סמן לעצמך או עבור אוטומטית כל רמה אחרי שהפתרון שלך נבדק בהצלחה.
              </p>
            </div>
          </div>

          <div className="flex flex-wrap items-center gap-2 text-xs">
            <span className="font-semibold px-3 py-1 rounded-full bg-blue-50 text-blue-800 border border-blue-200">
              שליטה: {Math.round(unitProgress?.mastery_score ?? 0)}%
            </span>
            {unitProgress?.next_review_at && (
              <span className="font-medium px-3 py-1 rounded-full bg-slate-100 text-slate-700">
                רענון מומלץ: {formatNextReviewHe(unitProgress.next_review_at)}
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
            const info = LEVEL_INFO[tier];

            return (
              <button
                key={tier}
                type="button"
                onClick={() => void toggleUnitTier(unit.id, tier)}
                className={`text-right rounded-xl border p-3.5 transition-colors cursor-pointer flex items-start gap-3 ${
                  checked
                    ? 'border-emerald-200 bg-emerald-50/70'
                    : 'border-slate-200 bg-[#F8FAFC] hover:border-blue-200 hover:bg-blue-50/30'
                }`}
              >
                <div
                  className={`w-5 h-5 rounded-md flex items-center justify-center shrink-0 mt-0.5 border ${
                    checked
                      ? 'bg-emerald-600 border-emerald-600 text-white'
                      : 'border-slate-300 bg-white'
                  }`}
                >
                  {checked && <CheckCircle2 className="w-3.5 h-3.5" />}
                </div>
                <div>
                  <div className="font-bold text-xs text-slate-900">{info.title}</div>
                  <div className="text-[11px] text-slate-500 mt-0.5">{info.subtitle}</div>
                </div>
              </button>
            );
          })}
        </div>
      </div>

      {/* Exercises List */}
      <div className="space-y-4">
        <div className="flex flex-wrap items-center justify-between gap-2">
          <h3 className="font-bold text-lg text-slate-900">
            תרגילים לתרגול עצמי בשיעור זה ({unitExercises.length})
          </h3>
        </div>

        {unitExercises.length === 0 ? (
          <div className="rounded-2xl border border-slate-200 bg-white p-6 text-center space-y-2 shadow-sm">
            <Sparkles className="w-6 h-6 text-blue-700 mx-auto" />
            <h4 className="font-bold text-sm text-slate-900">דף טיוטה חופשי לשיעור זה</h4>
            <p className="text-xs text-slate-600 max-w-xl mx-auto">
              השתמש בדף הטיוטה או בעורך הקוד למטה כדי לתרגל בעצמך שאלות מהתרגול והסיכומים.
            </p>
          </div>
        ) : (
          <div className="space-y-5">
            {unitExercises.map((ex) => renderExerciseCard(ex))}
          </div>
        )}
      </div>

      {/* Clean Personal Scratchpad */}
      <div className="rounded-2xl border border-slate-200 bg-white p-6 space-y-4 shadow-sm">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div>
            <h3 className="font-bold text-base text-slate-900 flex items-center gap-2">
              <FileText className="w-5 h-5 text-blue-700" />
              <span>דף טיוטה חופשי (נשמר אוטומטית)</span>
            </h3>
            <p className="text-xs text-slate-500">
              מקום נוח לחישובים צדדיים, הוכחות או ניסיונות קוד — נשמר אוטומטית לחזרה מהירה.
            </p>
          </div>

          <div className="flex items-center gap-2">
            <button
              type="button"
              onClick={() => setShowMdPreview((v) => !v)}
              className="inline-flex items-center gap-1.5 px-3 py-2 rounded-xl text-xs font-semibold border border-slate-200 bg-slate-50 text-slate-700 hover:bg-slate-100 cursor-pointer"
            >
              <Eye className="w-3.5 h-3.5" />
              <span>{showMdPreview ? 'הסתר תצוגה' : 'הצג תצוגה מקדימה'}</span>
            </button>
            <button
              type="button"
              onClick={handleSaveDraftsNow}
              className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-xl text-xs font-bold bg-blue-700 hover:bg-blue-800 text-white transition-colors cursor-pointer"
            >
              <Save className="w-3.5 h-3.5" />
              <span>שמור טיוטה</span>
            </button>
          </div>
        </div>

        <MathLatexToolbar
          onInsert={(snippet) =>
            insertAtCursor(standaloneMdRef.current, draftMd, snippet, (nextVal) => {
              setDraftMd(nextVal);
              scheduleDraftSave(nextVal, draftC);
            })
          }
        />

        <div className={`grid gap-4 ${showMdPreview ? 'grid-cols-1 lg:grid-cols-2' : 'grid-cols-1'}`}>
          <textarea
            ref={standaloneMdRef}
            value={draftMd}
            onChange={(e) => {
              setDraftMd(e.target.value);
              scheduleDraftSave(e.target.value, draftC);
            }}
            rows={7}
            placeholder="כתוב כאן חישובים, הוכחה או טיוטה..."
            className="w-full rounded-xl p-3.5 text-sm bg-[#F8FAFC] border border-slate-200 text-slate-900 placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-blue-600/30 focus:border-blue-600 leading-7"
          />

          {showMdPreview && (
            <div className="min-h-[192px] rounded-xl p-4 bg-[#F8FAFC] border border-slate-200 overflow-x-auto">
              {draftMd.trim() ? (
                <MathMarkdown content={draftMd} />
              ) : (
                <p className="text-xs text-slate-400">
                  הטיוטה שלך תוצג כאן בזמן אמת עם כל הסימנים והנוסחאות...
                </p>
              )}
            </div>
          )}
        </div>

        {(isCSCourse || !unitExercises.some((e) => e.exercise_type === 'c_code')) && (
          <div className="pt-3 border-t border-slate-100">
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
