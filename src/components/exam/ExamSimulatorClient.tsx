'use client';

import React, { useEffect, useMemo, useRef, useState } from 'react';
import Link from 'next/link';
import {
  AlertTriangle,
  Award,
  BookOpen,
  CheckCircle2,
  ChevronLeft,
  ChevronRight,
  Clock,
  Eye,
  Flag,
  GraduationCap,
  Loader2,
  Pause,
  Play,
  RotateCcw,
  Send,
  ShieldCheck,
  Sparkles,
  XCircle,
} from 'lucide-react';
import { useLearningOS } from '@/context/LearningOSContext';
import { MathMarkdown } from '@/components/common/MathMarkdown';
import { MathLatexToolbar } from '@/components/workspace/MathLatexToolbar';
import { C99IdePanel } from '@/components/workspace/C99IdePanel';
import { runC99DualMode } from '@/lib/c-runner/clientCRunner';
import { gradeSubmissionDualMode } from '@/lib/engine/clientGrader';
import { getCourseVisual } from '@/lib/ui/courseTheme';
import type {
  CRunnerResponse,
  EEExercise,
  RubricBreakdownItem,
} from '@/types/curriculum';

type ExamPhase = 'setup' | 'active' | 'grading' | 'report';
type ExamSizePreset = 'quiz' | 'midterm' | 'full';
type TierFilterPreset = 'tier2_3' | 'tier3_only' | 'all_tiers';

interface ExamPresetMeta {
  id: ExamSizePreset;
  labelHe: string;
  questionCount: number;
  minutes: number;
  descHe: string;
}

const EXAM_PRESETS: ExamPresetMeta[] = [
  {
    id: 'quiz',
    labelHe: 'בוחן קצר',
    questionCount: 3,
    minutes: 30,
    descHe: '3 שאלות · 30 דקות — רענון מהיר ובדיקת שליטה שבועית',
  },
  {
    id: 'midterm',
    labelHe: 'בוחן אמצע סמסטר',
    questionCount: 5,
    minutes: 60,
    descHe: '5 שאלות · 60 דקות — תרגול במתכונת בוחן אמצע בטכניון',
  },
  {
    id: 'full',
    labelHe: 'מבחן מסכם מלא',
    questionCount: 8,
    minutes: 120,
    descHe: '8 שאלות · 120 דקות — סימולציה מלאה כהכנה למבחן סוף סמסטר',
  },
];

interface GradedExamItem {
  exercise: EEExercise;
  courseId: string;
  studentAnswer: string;
  score: number;
  isPassed: boolean;
  feedbackMd: string;
  rubricBreakdown?: RubricBreakdownItem[];
  cResult?: CRunnerResponse;
}

function shuffleArray<T>(items: T[]): T[] {
  const arr = [...items];
  for (let i = arr.length - 1; i > 0; i -= 1) {
    const j = Math.floor(Math.random() * (i + 1));
    [arr[i], arr[j]] = [arr[j], arr[i]];
  }
  return arr;
}

function formatTimer(totalSec: number): string {
  const clamped = Math.max(0, totalSec);
  const mins = Math.floor(clamped / 60);
  const secs = clamped % 60;
  return `${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
}

function getExerciseTypeLabelHe(type: EEExercise['exercise_type']): string {
  switch (type) {
    case 'c_code':
      return 'תכנות בשפת C';
    case 'multiple_choice':
      return 'שאלת בחירה';
    case 'math_proof':
      return 'הוכחה מתמטית';
    case 'math_calc':
      return 'חישוב ופתרון מתמטי';
    case 'physics_problem':
      return 'שאלה בפיזיקה';
    default:
      return type;
  }
}

function getGradeBadge(score: number): { titleHe: string; cls: string } {
  if (score >= 90) {
    return {
      titleHe: 'מצוין (90+)',
      cls: 'bg-emerald-50 text-emerald-800 border-emerald-200',
    };
  }
  if (score >= 75) {
    return {
      titleHe: 'שליטה טובה מאוד (75+)',
      cls: 'bg-blue-50 text-blue-800 border-blue-200',
    };
  }
  if (score >= 55) {
    return {
      titleHe: 'עובר (55+)',
      cls: 'bg-amber-50 text-amber-800 border-amber-200',
    };
  }
  return {
    titleHe: 'כדאי לחזור על החומר',
    cls: 'bg-rose-50 text-rose-800 border-rose-200',
  };
}

export function ExamSimulatorClient() {
  const { dataset, recordExerciseSubmission } = useLearningOS();

  const [phase, setPhase] = useState<ExamPhase>('setup');
  const [courseFilter, setCourseFilter] = useState<string>('mixed');
  const [sizePreset, setSizePreset] = useState<ExamSizePreset>('midterm');
  const [tierFilter, setTierFilter] = useState<TierFilterPreset>('tier2_3');
  const [prioritizeGaps, setPrioritizeGaps] = useState<boolean>(true);
  const [timerEnabled, setTimerEnabled] = useState<boolean>(true);

  const [questions, setQuestions] = useState<EEExercise[]>([]);
  const [currentIdx, setCurrentIdx] = useState<number>(0);
  const [answers, setAnswers] = useState<Record<string, string>>({});
  const [flaggedIds, setFlaggedIds] = useState<Record<string, boolean>>({});
  const [showPreview, setShowPreview] = useState<boolean>(true);
  const [secondsLeft, setSecondsLeft] = useState<number>(3600);
  const [elapsedSeconds, setElapsedSeconds] = useState<number>(0);
  const [isPaused, setIsPaused] = useState<boolean>(false);
  const [confirmEarlySubmit, setConfirmEarlySubmit] = useState<boolean>(false);

  const [gradingProgress, setGradingProgress] = useState<{ current: number; total: number }>({
    current: 0,
    total: 0,
  });
  const [reportItems, setReportItems] = useState<GradedExamItem[]>([]);

  const mathTextareaRef = useRef<HTMLTextAreaElement | null>(null);

  const activeCourses = useMemo(
    () => dataset.courses.filter((c) => c.status === 'active'),
    [dataset.courses]
  );

  const moduleCourseMap = useMemo(() => {
    const map = new Map<string, string>();
    for (const m of dataset.modules) {
      map.set(m.id, m.course_id);
    }
    return map;
  }, [dataset.modules]);

  const moduleTitleMap = useMemo(() => {
    const map = new Map<string, string>();
    for (const m of dataset.modules) {
      map.set(m.id, m.title_he);
    }
    return map;
  }, [dataset.modules]);

  const eligiblePool = useMemo(() => {
    return dataset.exercises.filter((ex) => {
      const cid = moduleCourseMap.get(ex.module_id) ?? '';
      if (courseFilter !== 'mixed' && cid !== courseFilter) return false;
      if (courseFilter === 'mixed' && cid === '00000001') return false;
      if (tierFilter === 'tier2_3' && ex.tier < 2) return false;
      if (tierFilter === 'tier3_only' && ex.tier !== 3) return false;
      return true;
    });
  }, [dataset.exercises, moduleCourseMap, courseFilter, tierFilter]);

  const selectedPreset =
    EXAM_PRESETS.find((p) => p.id === sizePreset) ?? EXAM_PRESETS[1];

  useEffect(() => {
    if (phase !== 'active' || isPaused) return;
    const id = window.setInterval(() => {
      setElapsedSeconds((prev) => prev + 1);
      if (timerEnabled) {
        setSecondsLeft((prev) => Math.max(0, prev - 1));
      }
    }, 1000);
    return () => window.clearInterval(id);
  }, [phase, isPaused, timerEnabled]);

  const startExam = () => {
    const targetCount = Math.min(selectedPreset.questionCount, eligiblePool.length);
    if (targetCount === 0) return;

    let chosen: EEExercise[] = [];
    const usedModules = new Set<string>();
    const usedIds = new Set<string>();

    const pickFrom = (candidates: EEExercise[], count: number) => {
      const shuffled = shuffleArray(candidates);
      const ordered = prioritizeGaps
        ? [
            ...shuffled.filter((e) => e.is_gap_filler).slice(0, Math.max(1, Math.floor(count / 2))),
            ...shuffled.filter((e) => !e.is_gap_filler),
            ...shuffled.filter((e) => e.is_gap_filler),
          ]
        : shuffled;

      for (const ex of ordered) {
        if (chosen.length >= targetCount) break;
        if (usedIds.has(ex.id)) continue;
        if (usedModules.has(ex.module_id) && ordered.length > targetCount) continue;
        chosen.push(ex);
        usedIds.add(ex.id);
        usedModules.add(ex.module_id);
      }
    };

    if (courseFilter === 'mixed') {
      const coreIds = ['01040064', '01040012', '02340117', '01140071'];
      const perCourseTarget = Math.max(1, Math.floor(targetCount / coreIds.length));
      for (const cid of coreIds) {
        const sub = eligiblePool.filter((e) => moduleCourseMap.get(e.module_id) === cid);
        const before = chosen.length;
        const subOrdered = shuffleArray(sub);
        const picked = prioritizeGaps
          ? [...subOrdered.filter((e) => e.is_gap_filler), ...subOrdered.filter((e) => !e.is_gap_filler)]
          : subOrdered;
        for (const ex of picked) {
          if (chosen.length - before >= perCourseTarget || chosen.length >= targetCount) break;
          if (usedIds.has(ex.id)) continue;
          chosen.push(ex);
          usedIds.add(ex.id);
          usedModules.add(ex.module_id);
        }
      }
      pickFrom(eligiblePool, targetCount);
    } else {
      pickFrom(eligiblePool, targetCount);
    }

    if (chosen.length < targetCount) {
      for (const ex of shuffleArray(eligiblePool)) {
        if (chosen.length >= targetCount) break;
        if (!usedIds.has(ex.id)) {
          chosen.push(ex);
          usedIds.add(ex.id);
        }
      }
    }

    chosen = chosen.sort((a, b) => a.tier - b.tier);

    const initialAnswers: Record<string, string> = {};
    for (const ex of chosen) {
      if (ex.exercise_type === 'c_code' && ex.starter_code) {
        initialAnswers[ex.id] = ex.starter_code;
      } else {
        initialAnswers[ex.id] = '';
      }
    }

    setQuestions(chosen);
    setAnswers(initialAnswers);
    setFlaggedIds({});
    setCurrentIdx(0);
    setSecondsLeft(selectedPreset.minutes * 60);
    setElapsedSeconds(0);
    setIsPaused(false);
    setConfirmEarlySubmit(false);
    setReportItems([]);
    setPhase('active');
  };

  const currentQuestion = questions[currentIdx] ?? null;

  const isQuestionAnswered = (ex: EEExercise): boolean => {
    const val = (answers[ex.id] ?? '').trim();
    if (!val) return false;
    if (ex.exercise_type === 'c_code' && ex.starter_code) {
      return val !== ex.starter_code.trim();
    }
    return true;
  };

  const answeredCount = useMemo(
    () => questions.filter((q) => isQuestionAnswered(q)).length,
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [questions, answers]
  );

  const handleInsertLatex = (snippet: string) => {
    if (!currentQuestion) return;
    const exId = currentQuestion.id;
    const curVal = answers[exId] ?? '';
    const el = mathTextareaRef.current;
    if (!el) {
      setAnswers((prev) => ({ ...prev, [exId]: `${curVal}${snippet}` }));
      return;
    }
    const start = el.selectionStart ?? curVal.length;
    const end = el.selectionEnd ?? curVal.length;
    const nextVal = `${curVal.slice(0, start)}${snippet}${curVal.slice(end)}`;
    setAnswers((prev) => ({ ...prev, [exId]: nextVal }));
    requestAnimationFrame(() => {
      el.focus();
      const pos = start + snippet.length;
      el.setSelectionRange(pos, pos);
    });
  };

  const submitFullExam = async () => {
    setConfirmEarlySubmit(false);
    setIsPaused(true);
    setPhase('grading');
    setGradingProgress({ current: 0, total: questions.length });

    const results: GradedExamItem[] = [];

    for (let i = 0; i < questions.length; i += 1) {
      const ex = questions[i];
      setGradingProgress({ current: i + 1, total: questions.length });
      const studentAnswer = (answers[ex.id] ?? '').trim();
      const cid = moduleCourseMap.get(ex.module_id) ?? '01040064';
      const fallbackUnitId =
        ex.atomic_unit_id ??
        dataset.atomicUnits.find((u) => u.module_id === ex.module_id)?.id ??
        'BRG-01-U1';

      try {
        if (ex.exercise_type === 'c_code') {
          const data = await runC99DualMode({
            code: studentAnswer,
            mode: 'run_tests',
            exerciseId: ex.id,
            testCases: ex.test_cases_json ?? undefined,
          });
          const score = data.score ?? 0;
          const passed = Boolean(data.passed);
          const feedbackMd = data.compileSuccess
            ? `הקוד התקמפל בהצלחה. עברו **${data.passedCount ?? 0}/${data.totalCount ?? 0}** מקרי בדיקה.`
            : `שגיאת קומפילציה:\n\`\`\`\n${data.compilerOutput || 'Compile failed'}\n\`\`\``;

          await recordExerciseSubmission({
            exercise: ex,
            unitId: fallbackUnitId,
            submittedCCode: studentAnswer,
            compileOutput: data.compilerOutput ?? null,
            testResultsJson: data.testResults ?? null,
            score,
            isPassed: passed,
            feedbackMd,
          });

          results.push({
            exercise: ex,
            courseId: cid,
            studentAnswer,
            score,
            isPassed: passed,
            feedbackMd,
            cResult: data,
          });
        } else if (ex.exercise_type === 'multiple_choice') {
          const picked = ex.options_json?.find((o) => o.id === studentAnswer);
          const correctOpt = ex.options_json?.find((o) => o.is_correct);
          const isPassed = Boolean(picked?.is_correct);
          const score = isPassed ? 100 : 0;
          const feedbackMd = !studentAnswer
            ? `לא נבחרה תשובה. התשובה הנכונה היא **${correctOpt?.id ?? ''}**.`
            : isPassed
              ? `תשובה נכונה (**${picked?.id}**)!`
              : `נבחרה אפשרות **${studentAnswer}**, אך התשובה הנכונה היא **${correctOpt?.id ?? ''}**.`;

          await recordExerciseSubmission({
            exercise: ex,
            unitId: fallbackUnitId,
            answerMd: studentAnswer || '(ללא תשובה)',
            score,
            isPassed,
            feedbackMd,
          });

          results.push({
            exercise: ex,
            courseId: cid,
            studentAnswer: picked ? `${picked.id}: ${picked.label}` : '(לא נענה)',
            score,
            isPassed,
            feedbackMd,
          });
        } else if (!studentAnswer) {
          const feedbackMd = 'השאלה הוגשה ללא תשובה (0/100). עיין בפתרון המלא למטה.';
          await recordExerciseSubmission({
            exercise: ex,
            unitId: fallbackUnitId,
            answerMd: '(ללא תשובה)',
            score: 0,
            isPassed: false,
            feedbackMd,
          });
          results.push({
            exercise: ex,
            courseId: cid,
            studentAnswer: '(לא נענה)',
            score: 0,
            isPassed: false,
            feedbackMd,
          });
        } else {
          const graded = await gradeSubmissionDualMode({
            exercise: ex,
            answerMd: studentAnswer,
          });
          const score = typeof graded.score === 'number' ? graded.score : 0;
          const isPassed = Boolean(graded.passed);
          const feedbackMd = graded.feedbackMd || 'הבדיקה הושלמה.';

          await recordExerciseSubmission({
            exercise: ex,
            unitId: fallbackUnitId,
            answerMd: studentAnswer,
            score,
            isPassed,
            feedbackMd,
          });

          results.push({
            exercise: ex,
            courseId: cid,
            studentAnswer,
            score,
            isPassed,
            feedbackMd,
            rubricBreakdown: graded.rubricBreakdown,
          });
        }
      } catch (err) {
        const msg = err instanceof Error ? err.message : 'שגיאה בבדיקת השאלה';
        results.push({
          exercise: ex,
          courseId: cid,
          studentAnswer: studentAnswer || '(ריק)',
          score: 0,
          isPassed: false,
          feedbackMd: `שגיאה בבדיקה: ${msg}`,
        });
      }
    }

    setReportItems(results);
    setPhase('report');
  };

  // ==================== SETUP PHASE ====================
  if (phase === 'setup') {
    const canStart = eligiblePool.length > 0;
    return (
      <div className="max-w-5xl mx-auto space-y-6">
        <section className="rounded-2xl border border-slate-200 bg-white p-6 sm:p-8 shadow-sm">
          <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-6">
            <div className="space-y-2.5 max-w-2xl">
              <span className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-blue-50 text-blue-800 border border-blue-200 text-xs font-semibold">
                <GraduationCap className="w-4 h-4" />
                <span>סימולטור מבחנים — סמסטר א׳</span>
              </span>
              <h1 className="text-2xl sm:text-3xl font-extrabold text-slate-900">
                סימולטור מבחנים טכניוני
              </h1>
              <p className="text-sm text-slate-600 leading-relaxed">
                הרכב בוחן קצר, בוחן אמצע או מבחן מלא מתוך מאגר של{' '}
                <strong className="text-slate-900">{dataset.exercises.length} תרגילים</strong>.
                תרגילי C נבדקים בהרצה אמיתית, והפתרונות המתמטיים והפיזיקליים מקבלים משוב מסודר
                והשוואה לפתרון מלא.
              </p>
            </div>

            <div className="grid grid-cols-2 gap-3 shrink-0">
              <div className="rounded-xl bg-[#F8FAFC] border border-slate-200 px-4 py-3 text-center">
                <div className="text-2xl font-extrabold text-blue-700">
                  {dataset.exercises.length}
                </div>
                <div className="text-xs text-slate-600">תרגילים במאגר</div>
              </div>
              <div className="rounded-xl bg-[#F8FAFC] border border-slate-200 px-4 py-3 text-center">
                <div className="text-2xl font-extrabold text-emerald-700">
                  {dataset.exercises.filter((e) => e.exercise_type === 'c_code').length}
                </div>
                <div className="text-xs text-slate-600">שאלות C עם בדיקה חיה</div>
              </div>
            </div>
          </div>
        </section>

        <div className="grid grid-cols-1 lg:grid-cols-3 gap-5">
          {/* 1. Course */}
          <div className="rounded-2xl border border-slate-200 bg-white p-5 space-y-3 shadow-sm">
            <h2 className="font-bold text-sm text-slate-900">1. בחר קורס</h2>
            <div className="space-y-2">
              <button
                type="button"
                onClick={() => setCourseFilter('mixed')}
                className={`w-full text-right p-3 rounded-xl border transition-colors cursor-pointer ${
                  courseFilter === 'mixed'
                    ? 'border-blue-600 bg-blue-50/70 text-slate-900'
                    : 'border-slate-200 bg-[#F8FAFC] text-slate-700 hover:border-blue-300'
                }`}
              >
                <div className="font-bold text-sm">מעורב — כל 4 קורסי הליבה</div>
                <div className="text-xs text-slate-500 mt-0.5">
                  אלגברה 1מ1, חדו״א 1ת׳, מדמ״ח C ופיזיקה 1מ׳
                </div>
              </button>

              {activeCourses.map((c) => {
                const vis = getCourseVisual(c.id);
                const selected = courseFilter === c.id;
                return (
                  <button
                    key={c.id}
                    type="button"
                    onClick={() => setCourseFilter(c.id)}
                    className={`w-full text-right p-2.5 rounded-xl border transition-colors flex items-center justify-between gap-2 cursor-pointer ${
                      selected
                        ? 'border-blue-600 bg-blue-50/70 text-slate-900'
                        : 'border-slate-200 bg-[#F8FAFC] text-slate-700 hover:border-slate-300'
                    }`}
                  >
                    <span className="font-semibold text-xs sm:text-sm">{vis.shortHe}</span>
                    <span className={`text-[11px] font-semibold px-2 py-0.5 rounded-full ${vis.badgeClass}`}>
                      {c.course_code === '00000001' ? 'גשר' : c.course_code}
                    </span>
                  </button>
                );
              })}
            </div>
          </div>

          {/* 2. Size & Timer */}
          <div className="rounded-2xl border border-slate-200 bg-white p-5 space-y-3 shadow-sm">
            <h2 className="font-bold text-sm text-slate-900">2. אורך מבחן וזמן</h2>
            <div className="space-y-2">
              {EXAM_PRESETS.map((p) => {
                const selected = sizePreset === p.id;
                return (
                  <button
                    key={p.id}
                    type="button"
                    onClick={() => setSizePreset(p.id)}
                    className={`w-full text-right p-3 rounded-xl border transition-colors cursor-pointer ${
                      selected
                        ? 'border-blue-600 bg-blue-50/70 text-slate-900'
                        : 'border-slate-200 bg-[#F8FAFC] text-slate-700 hover:border-blue-300'
                    }`}
                  >
                    <div className="flex items-center justify-between">
                      <span className="font-bold text-sm">{p.labelHe}</span>
                      <span className="text-xs font-semibold text-blue-700">
                        {p.questionCount} שאלות · {p.minutes} דק׳
                      </span>
                    </div>
                    <p className="text-xs text-slate-500 mt-0.5">{p.descHe}</p>
                  </button>
                );
              })}
            </div>

            <label className="flex items-center justify-between gap-3 p-3 rounded-xl border border-slate-200 bg-[#F8FAFC] cursor-pointer">
              <div>
                <div className="font-semibold text-xs text-slate-900 flex items-center gap-1.5">
                  <Clock className="w-3.5 h-3.5 text-blue-700" />
                  <span>הפעל טיימר ספירה לאחור</span>
                </div>
                <div className="text-[11px] text-slate-500">ניתן להשהות בכל רגע</div>
              </div>
              <input
                type="checkbox"
                checked={timerEnabled}
                onChange={(e) => setTimerEnabled(e.target.checked)}
                className="w-4 h-4 accent-blue-700"
              />
            </label>
          </div>

          {/* 3. Level & Launch */}
          <div className="rounded-2xl border border-slate-200 bg-white p-5 flex flex-col justify-between gap-4 shadow-sm">
            <div className="space-y-3">
              <h2 className="font-bold text-sm text-slate-900">3. רמת קושי</h2>

              <div className="space-y-2">
                {(
                  [
                    {
                      id: 'tier2_3',
                      title: 'רמת מבחן מומלצת (רמה 2 + רמה 3)',
                      sub: 'שילוב תרגילים מרכזיים ושאלות מבחן',
                    },
                    {
                      id: 'tier3_only',
                      title: 'שאלות אתגר ומבחן בלבד (רמה 3)',
                      sub: 'רמת מועד א׳ מאתגרת',
                    },
                    {
                      id: 'all_tiers',
                      title: 'כל הרמות (מהקל אל הכבד)',
                      sub: 'כולל שאלות חימום ובדיקת הבנה',
                    },
                  ] as Array<{ id: TierFilterPreset; title: string; sub: string }>
                ).map((opt) => (
                  <button
                    key={opt.id}
                    type="button"
                    onClick={() => setTierFilter(opt.id)}
                    className={`w-full text-right p-2.5 rounded-xl border transition-colors cursor-pointer ${
                      tierFilter === opt.id
                        ? 'border-blue-600 bg-blue-50/70 text-slate-900'
                        : 'border-slate-200 bg-[#F8FAFC] text-slate-700 hover:border-slate-300'
                    }`}
                  >
                    <div className="font-semibold text-xs">{opt.title}</div>
                    <div className="text-[11px] text-slate-500">{opt.sub}</div>
                  </button>
                ))}
              </div>

              <label className="flex items-center justify-between gap-3 p-3 rounded-xl border border-slate-200 bg-[#F8FAFC] cursor-pointer">
                <div>
                  <div className="font-semibold text-xs text-slate-900">
                    שלב נושאים חשובים שמופיעים תדיר במבחנים
                  </div>
                  <div className="text-[11px] text-slate-500">
                    טיילור, לופיטל, פירוקים, מבנים ב-C ותנודות
                  </div>
                </div>
                <input
                  type="checkbox"
                  checked={prioritizeGaps}
                  onChange={(e) => setPrioritizeGaps(e.target.checked)}
                  className="w-4 h-4 accent-blue-700"
                />
              </label>
            </div>

            <div className="space-y-2.5 pt-3 border-t border-slate-100">
              <div className="flex items-center justify-between text-xs text-slate-600">
                <span>שאלות זמינות לפי הבחירה:</span>
                <span className="font-bold text-blue-700">
                  {eligiblePool.length} מתוך {dataset.exercises.length}
                </span>
              </div>

              <button
                type="button"
                disabled={!canStart}
                onClick={startExam}
                className="w-full inline-flex items-center justify-center gap-2 px-5 py-3.5 rounded-xl text-sm font-bold bg-blue-700 hover:bg-blue-800 text-white shadow-sm transition-colors disabled:opacity-50 cursor-pointer"
              >
                <Sparkles className="w-4 h-4" />
                <span>
                  התחל מבחן ({Math.min(selectedPreset.questionCount, eligiblePool.length)} שאלות)
                </span>
              </button>
            </div>
          </div>
        </div>
      </div>
    );
  }

  // ==================== GRADING PHASE ====================
  if (phase === 'grading') {
    return (
      <div className="max-w-xl mx-auto my-12 rounded-2xl border border-slate-200 bg-white p-8 text-center space-y-5 shadow-sm">
        <div className="w-14 h-14 rounded-2xl bg-blue-50 border border-blue-200 text-blue-700 flex items-center justify-center mx-auto">
          <Loader2 className="w-7 h-7 animate-spin" />
        </div>
        <div className="space-y-1.5">
          <h2 className="text-xl font-bold text-slate-900">בודק את המבחן שלך...</h2>
          <p className="text-xs text-slate-500">
            מריץ בדיקות על שאלות התכנות ומנתח את הפתרונות המתמטיים והפיזיקליים.
          </p>
        </div>
        <div className="space-y-2">
          <div className="w-full h-2.5 rounded-full bg-slate-100 overflow-hidden">
            <div
              className="h-full bg-blue-700 transition-all duration-300"
              style={{
                width: `${Math.round(
                  (gradingProgress.current / Math.max(1, gradingProgress.total)) * 100
                )}%`,
              }}
            />
          </div>
          <div className="text-xs font-medium text-slate-600">
            שאלה {gradingProgress.current} מתוך {gradingProgress.total}
          </div>
        </div>
      </div>
    );
  }

  // ==================== REPORT PHASE ====================
  if (phase === 'report') {
    const avgScore =
      reportItems.length > 0
        ? Math.round(reportItems.reduce((s, r) => s + r.score, 0) / reportItems.length)
        : 0;
    const passedCount = reportItems.filter((r) => r.isPassed).length;
    const badge = getGradeBadge(avgScore);

    const courseScores = new Map<string, { sum: number; count: number }>();
    for (const item of reportItems) {
      const prev = courseScores.get(item.courseId) ?? { sum: 0, count: 0 };
      courseScores.set(item.courseId, {
        sum: prev.sum + item.score,
        count: prev.count + 1,
      });
    }

    return (
      <div className="max-w-5xl mx-auto space-y-6">
        <section className="rounded-2xl border border-slate-200 bg-white p-6 sm:p-8 shadow-sm">
          <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-6">
            <div className="space-y-3">
              <div className="flex flex-wrap items-center gap-2">
                <span className={`inline-flex items-center gap-1.5 px-3 py-1 rounded-full text-xs font-bold border ${badge.cls}`}>
                  <Award className="w-4 h-4" />
                  <span>{badge.titleHe}</span>
                </span>
                <span className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full text-xs font-semibold bg-emerald-50 text-emerald-800 border border-emerald-200">
                  <ShieldCheck className="w-3.5 h-3.5" />
                  <span>התוצאות נשמרו</span>
                </span>
              </div>

              <h1 className="text-2xl sm:text-3xl font-extrabold text-slate-900">
                סיכום מבחן — {selectedPreset.labelHe}
              </h1>

              <div className="flex flex-wrap items-center gap-4 text-xs text-slate-600">
                <span>
                  עברו בהצלחה: <strong className="text-slate-900">{passedCount} מתוך {reportItems.length}</strong> שאלות
                </span>
                <span>·</span>
                <span>
                  זמן פתרון:{' '}
                  <strong className="font-mono text-blue-700" dir="ltr">
                    {formatTimer(elapsedSeconds)}
                  </strong>
                </span>
              </div>

              <div className="flex flex-wrap items-center gap-2 pt-1">
                {Array.from(courseScores.entries()).map(([cid, stats]) => {
                  const vis = getCourseVisual(cid);
                  const cAvg = Math.round(stats.sum / stats.count);
                  return (
                    <span
                      key={cid}
                      className={`inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full text-xs font-semibold ${vis.badgeClass}`}
                    >
                      <span>{vis.shortHe}:</span>
                      <span className="font-mono">{cAvg}%</span>
                    </span>
                  );
                })}
              </div>
            </div>

            <div className="flex items-center gap-5 shrink-0">
              <div className="w-28 h-28 rounded-2xl bg-[#F8FAFC] border-2 border-blue-200 flex flex-col items-center justify-center">
                <span className="text-4xl font-extrabold text-blue-700 font-mono">{avgScore}</span>
                <span className="text-xs text-slate-500">ציון סופי</span>
              </div>

              <div className="flex flex-col gap-2">
                <button
                  type="button"
                  onClick={() => setPhase('setup')}
                  className="inline-flex items-center justify-center gap-1.5 px-4 py-2.5 rounded-xl text-xs font-bold bg-blue-700 hover:bg-blue-800 text-white transition-colors cursor-pointer"
                >
                  <RotateCcw className="w-4 h-4" />
                  <span>מבחן חדש</span>
                </button>
                <Link
                  href="/"
                  className="inline-flex items-center justify-center gap-1.5 px-4 py-2 rounded-xl text-xs font-semibold bg-slate-100 hover:bg-slate-200/70 text-slate-800"
                >
                  <span>חזרה לעמוד הבית</span>
                </Link>
              </div>
            </div>
          </div>
        </section>

        <div className="space-y-4">
          <h2 className="text-lg font-bold text-slate-900">ניתוח שאלה-אחר-שאלה מול הפתרון המלא</h2>

          {reportItems.map((item, idx) => {
            const vis = getCourseVisual(item.courseId);
            return (
              <article
                key={item.exercise.id}
                className="rounded-2xl border border-slate-200 p-5 sm:p-6 bg-white space-y-4 shadow-sm"
              >
                <div className="flex flex-wrap items-start justify-between gap-3">
                  <div className="space-y-1">
                    <div className="flex flex-wrap items-center gap-1.5">
                      <span className="text-xs font-bold px-2.5 py-0.5 rounded-full bg-slate-100 text-slate-700">
                        שאלה {idx + 1}
                      </span>
                      <span className={`text-xs font-semibold px-2.5 py-0.5 rounded-full ${vis.badgeClass}`}>
                        {vis.shortHe}
                      </span>
                      <span className="text-xs text-slate-500">
                        רמה {item.exercise.tier} · {getExerciseTypeLabelHe(item.exercise.exercise_type)}
                      </span>
                    </div>
                    <h3 className="font-bold text-base text-slate-900">{item.exercise.title}</h3>
                  </div>

                  <div className="flex items-center gap-2 shrink-0">
                    <span
                      className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl text-sm font-bold font-mono border ${
                        item.isPassed
                          ? 'bg-emerald-50 text-emerald-800 border-emerald-200'
                          : 'bg-rose-50 text-rose-800 border-rose-200'
                      }`}
                    >
                      {item.isPassed ? (
                        <CheckCircle2 className="w-4 h-4" />
                      ) : (
                        <XCircle className="w-4 h-4" />
                      )}
                      <span>{item.score}/100</span>
                    </span>

                    <Link
                      href={`/workspace/${encodeURIComponent(
                        item.exercise.atomic_unit_id ??
                          dataset.atomicUnits.find((u) => u.module_id === item.exercise.module_id)
                            ?.id ??
                          'BRG-01-U1'
                      )}`}
                      className="inline-flex items-center gap-1 px-3 py-1.5 rounded-xl text-xs font-semibold bg-blue-50 text-blue-800 border border-blue-200 hover:bg-blue-100"
                    >
                      <BookOpen className="w-3.5 h-3.5" />
                      <span>חזור לשיעור</span>
                    </Link>
                  </div>
                </div>

                <div className="rounded-xl bg-[#F8FAFC] border border-slate-200 p-4 text-sm">
                  <MathMarkdown content={item.exercise.prompt_md} />
                </div>

                <div className="rounded-xl border border-amber-200 bg-amber-50/60 p-4 space-y-2 text-xs">
                  <div className="font-bold text-amber-900">משוב:</div>
                  <MathMarkdown content={item.feedbackMd} />
                  {item.rubricBreakdown && item.rubricBreakdown.length > 0 && (
                    <div className="grid grid-cols-1 sm:grid-cols-2 gap-2 pt-1">
                      {item.rubricBreakdown.map((rb, rIdx) => (
                        <div
                          key={rIdx}
                          className="rounded-lg bg-white border border-slate-200 p-2.5 flex items-center justify-between gap-2"
                        >
                          <span className="text-slate-700">{rb.criterion}</span>
                          <span className="font-mono font-bold text-blue-800 shrink-0">
                            {rb.earned}/{rb.weight}
                          </span>
                        </div>
                      ))}
                    </div>
                  )}
                </div>

                <div className="grid grid-cols-1 lg:grid-cols-2 gap-4">
                  <div className="rounded-xl border border-slate-200 bg-[#F8FAFC] p-4 space-y-2">
                    <div className="text-xs font-bold text-slate-800">הפתרון שהגשת:</div>
                    {item.exercise.exercise_type === 'c_code' ? (
                      <pre
                        dir="ltr"
                        className="text-left font-mono text-xs text-slate-100 bg-slate-900 p-3 rounded-lg overflow-x-auto whitespace-pre-wrap"
                      >
                        {item.studentAnswer || '(ריק)'}
                      </pre>
                    ) : (
                      <MathMarkdown content={item.studentAnswer || '(לא נענה)'} />
                    )}
                  </div>

                  <div className="rounded-xl border border-emerald-200 bg-emerald-50/50 p-4 space-y-2">
                    <div className="text-xs font-bold text-emerald-900">הפתרון המלא:</div>
                    <MathMarkdown content={item.exercise.official_solution_md} />
                    {item.exercise.reference_solution && (
                      <pre
                        dir="ltr"
                        className="text-left font-mono text-xs text-slate-100 bg-slate-900 p-3 rounded-lg overflow-x-auto whitespace-pre-wrap mt-2"
                      >
                        {item.exercise.reference_solution}
                      </pre>
                    )}
                  </div>
                </div>
              </article>
            );
          })}
        </div>
      </div>
    );
  }

  // ==================== ACTIVE EXAM PHASE ====================
  if (!currentQuestion) return null;
  const currentCourseId = moduleCourseMap.get(currentQuestion.module_id) ?? '01040064';
  const currentVis = getCourseVisual(currentCourseId);
  const currentModTitle = moduleTitleMap.get(currentQuestion.module_id) ?? currentQuestion.module_id;
  const currentAns = answers[currentQuestion.id] ?? '';
  const isFlagged = Boolean(flaggedIds[currentQuestion.id]);
  const isLowTime = timerEnabled && secondsLeft <= 300;

  return (
    <div className="max-w-4xl mx-auto space-y-5">
      {/* Control Bar */}
      <div className="rounded-2xl border border-slate-200 bg-white p-4 shadow-sm space-y-3">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div className="flex flex-wrap items-center gap-2.5">
            <span className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-blue-50 text-blue-800 border border-blue-200 text-xs font-bold">
              <GraduationCap className="w-4 h-4" />
              <span>{selectedPreset.labelHe}</span>
            </span>
            <span className="text-xs font-semibold text-slate-600">
              שאלה {currentIdx + 1} מתוך {questions.length} · נענו {answeredCount}/{questions.length}
            </span>
          </div>

          <div className="flex flex-wrap items-center gap-2">
            {timerEnabled && (
              <div
                className={`inline-flex items-center gap-2 px-3 py-1.5 rounded-xl border font-mono text-sm font-bold ${
                  isLowTime
                    ? 'border-rose-300 bg-rose-50 text-rose-700'
                    : 'border-slate-200 bg-[#F8FAFC] text-slate-800'
                }`}
                dir="ltr"
              >
                <Clock className="w-4 h-4 text-blue-700" />
                <span>{formatTimer(secondsLeft)}</span>
                <button
                  type="button"
                  onClick={() => setIsPaused((p) => !p)}
                  title={isPaused ? 'המשך טיימר' : 'השהה טיימר'}
                  className="p-1 rounded hover:bg-slate-200 cursor-pointer"
                >
                  {isPaused ? <Play className="w-3.5 h-3.5" /> : <Pause className="w-3.5 h-3.5" />}
                </button>
              </div>
            )}

            <button
              type="button"
              onClick={() => {
                if (answeredCount < questions.length) setConfirmEarlySubmit(true);
                else void submitFullExam();
              }}
              className="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl text-xs sm:text-sm font-bold bg-blue-700 hover:bg-blue-800 text-white shadow-xs transition-colors cursor-pointer"
            >
              <Send className="w-4 h-4" />
              <span>הגש מבחן לבדיקה</span>
            </button>
          </div>
        </div>

        {/* Question Pills */}
        <div className="flex flex-wrap items-center gap-1.5 pt-2 border-t border-slate-100">
          {questions.map((q, idx) => {
            const active = idx === currentIdx;
            const answered = isQuestionAnswered(q);
            const flagged = Boolean(flaggedIds[q.id]);
            return (
              <button
                key={q.id}
                type="button"
                onClick={() => setCurrentIdx(idx)}
                className={`relative px-3 py-1.5 rounded-xl text-xs font-bold transition-colors cursor-pointer border ${
                  active
                    ? 'bg-blue-700 text-white border-blue-700'
                    : answered
                      ? 'bg-emerald-50 text-emerald-800 border-emerald-200'
                      : 'bg-[#F8FAFC] text-slate-600 border-slate-200 hover:border-blue-300'
                }`}
              >
                <span>שאלה {idx + 1}</span>
                {flagged && (
                  <span
                    title="מסומן לחזרה"
                    className="absolute -top-1 -left-1 w-2.5 h-2.5 rounded-full bg-rose-600 border border-white"
                  />
                )}
              </button>
            );
          })}
        </div>

        {confirmEarlySubmit && (
          <div className="rounded-xl border border-amber-200 bg-amber-50 p-3.5 flex flex-wrap items-center justify-between gap-3 text-xs">
            <div className="flex items-center gap-2 text-amber-900 font-semibold">
              <AlertTriangle className="w-4 h-4 text-amber-700 shrink-0" />
              <span>
                נותרו {questions.length - answeredCount} שאלות ללא תשובה. להגיש בכל זאת?
              </span>
            </div>
            <div className="flex items-center gap-2">
              <button
                type="button"
                onClick={() => setConfirmEarlySubmit(false)}
                className="px-3 py-1.5 rounded-lg font-semibold bg-white border border-slate-300 text-slate-700 cursor-pointer"
              >
                חזור לפתור
              </button>
              <button
                type="button"
                onClick={() => void submitFullExam()}
                className="px-3.5 py-1.5 rounded-lg font-bold bg-blue-700 hover:bg-blue-800 text-white cursor-pointer"
              >
                כן, הגש ובדוק
              </button>
            </div>
          </div>
        )}
      </div>

      {/* Active Question Card */}
      <section className="rounded-2xl border border-slate-200 bg-white p-6 space-y-5 shadow-sm">
        <div className="flex flex-wrap items-start justify-between gap-3">
          <div className="space-y-1.5">
            <div className="flex flex-wrap items-center gap-1.5">
              <span className={`text-xs font-semibold px-2.5 py-0.5 rounded-full ${currentVis.badgeClass}`}>
                {currentVis.shortHe} · {currentModTitle}
              </span>
              <span className="text-xs font-medium px-2.5 py-0.5 rounded-full bg-slate-100 text-slate-700">
                רמה {currentQuestion.tier} · {getExerciseTypeLabelHe(currentQuestion.exercise_type)}
              </span>
            </div>
            <h2 className="text-lg sm:text-xl font-bold text-slate-900">
              {currentQuestion.title}
            </h2>
          </div>

          <button
            type="button"
            onClick={() =>
              setFlaggedIds((prev) => ({
                ...prev,
                [currentQuestion.id]: !prev[currentQuestion.id],
              }))
            }
            className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl text-xs font-semibold border transition-colors cursor-pointer ${
              isFlagged
                ? 'border-rose-200 bg-rose-50 text-rose-800'
                : 'border-slate-200 bg-slate-50 text-slate-600 hover:border-rose-300'
            }`}
          >
            <Flag className="w-3.5 h-3.5" />
            <span>{isFlagged ? 'מסומן לחזרה ✓' : 'סמן לחזרה'}</span>
          </button>
        </div>

        <div className="rounded-xl bg-[#F8FAFC] border border-slate-200 p-4 sm:p-5">
          <MathMarkdown content={currentQuestion.prompt_md} />
        </div>

        {currentQuestion.exercise_type === 'c_code' ? (
          <C99IdePanel
            key={currentQuestion.id}
            code={currentAns}
            onChangeCode={(nextCode) =>
              setAnswers((prev) => ({ ...prev, [currentQuestion.id]: nextCode }))
            }
            exercise={currentQuestion}
          />
        ) : currentQuestion.exercise_type === 'multiple_choice' && currentQuestion.options_json ? (
          <div className="space-y-2.5">
            {currentQuestion.options_json.map((opt) => {
              const picked = currentAns === opt.id;
              return (
                <button
                  key={opt.id}
                  type="button"
                  onClick={() =>
                    setAnswers((prev) => ({ ...prev, [currentQuestion.id]: opt.id }))
                  }
                  className={`w-full text-right p-4 rounded-xl border transition-colors flex items-start gap-3 cursor-pointer ${
                    picked
                      ? 'border-blue-600 bg-blue-50/70'
                      : 'border-slate-200 bg-[#F8FAFC] hover:border-blue-300'
                  }`}
                >
                  <span
                    className={`w-7 h-7 rounded-lg font-mono font-bold text-xs flex items-center justify-center shrink-0 ${
                      picked ? 'bg-blue-700 text-white' : 'bg-slate-200 text-slate-700'
                    }`}
                  >
                    {opt.id}
                  </span>
                  <div className="flex-1 text-sm">
                    <MathMarkdown content={opt.label} />
                  </div>
                </button>
              );
            })}
          </div>
        ) : (
          <div className="space-y-3">
            <MathLatexToolbar onInsert={handleInsertLatex} />

            <div className="flex items-center justify-between">
              <span className="text-xs font-semibold text-slate-700">
                כתוב כאן את ההוכחה או הפתרון המלא:
              </span>
              <button
                type="button"
                onClick={() => setShowPreview((v) => !v)}
                className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg text-xs font-semibold border border-slate-200 bg-slate-50 text-slate-700 hover:bg-slate-100 cursor-pointer"
              >
                <Eye className="w-3.5 h-3.5" />
                <span>{showPreview ? 'הסתר תצוגה' : 'הצג תצוגה מקדימה'}</span>
              </button>
            </div>

            <div className={`grid gap-4 ${showPreview ? 'grid-cols-1 lg:grid-cols-2' : 'grid-cols-1'}`}>
              <textarea
                ref={mathTextareaRef}
                value={currentAns}
                onChange={(e) =>
                  setAnswers((prev) => ({ ...prev, [currentQuestion.id]: e.target.value }))
                }
                rows={11}
                placeholder="כתוב כאן את שלבי ההוכחה, החישוב והתשובה הסופית... (אפשר לפתוח את דף הנוסחאות בסרגל העליון מבלי לאבד מה שכתבת)"
                className="w-full rounded-xl p-4 text-sm bg-[#F8FAFC] border border-slate-200 text-slate-900 placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-blue-600/30 focus:border-blue-600 leading-7"
              />

              {showPreview && (
                <div className="min-h-[260px] rounded-xl p-4 bg-[#F8FAFC] border border-slate-200 overflow-x-auto">
                  {currentAns.trim() ? (
                    <MathMarkdown content={currentAns} />
                  ) : (
                    <p className="text-xs text-slate-400">
                      הפתרון שלך יופיע כאן בזמן אמת...
                    </p>
                  )}
                </div>
              )}
            </div>
          </div>
        )}

        {/* Bottom Prev / Next */}
        <div className="flex items-center justify-between pt-4 border-t border-slate-100">
          <button
            type="button"
            disabled={currentIdx === 0}
            onClick={() => setCurrentIdx((i) => Math.max(0, i - 1))}
            className="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl text-xs font-semibold border border-slate-200 bg-slate-50 text-slate-700 hover:bg-slate-100 disabled:opacity-40 cursor-pointer"
          >
            <ChevronRight className="w-4 h-4" />
            <span>שאלה קודמת</span>
          </button>

          {currentIdx < questions.length - 1 ? (
            <button
              type="button"
              onClick={() => setCurrentIdx((i) => Math.min(questions.length - 1, i + 1))}
              className="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl text-xs font-bold bg-blue-700 hover:bg-blue-800 text-white cursor-pointer"
            >
              <span>שאלה הבאה</span>
              <ChevronLeft className="w-4 h-4" />
            </button>
          ) : (
            <button
              type="button"
              onClick={() => {
                if (answeredCount < questions.length) setConfirmEarlySubmit(true);
                else void submitFullExam();
              }}
              className="inline-flex items-center gap-1.5 px-5 py-2 rounded-xl text-xs font-bold bg-emerald-700 hover:bg-emerald-800 text-white cursor-pointer"
            >
              <Send className="w-4 h-4" />
              <span>סיים והגש מבחן</span>
            </button>
          )}
        </div>
      </section>
    </div>
  );
}
