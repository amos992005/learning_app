'use client';

import React, { useEffect, useMemo, useRef, useState } from 'react';
import Link from 'next/link';
import {
  AlertTriangle,
  Award,
  BookOpenCheck,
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
import { getCourseVisual } from '@/lib/ui/courseTheme';
import type {
  CRunnerResponse,
  EEExercise,
  GradeSubmissionResponse,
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
    labelHe: 'בוחן מהיר',
    questionCount: 3,
    minutes: 30,
    descHe: '3 שאלות · 30 דקות — אידיאלי לחימום ובדיקת שליטה שבועית',
  },
  {
    id: 'midterm',
    labelHe: 'בוחן אמצע סמסטר',
    questionCount: 5,
    minutes: 60,
    descHe: '5 שאלות · 60 דקות — דימוי בוחן אמצע טכניוני תקני',
  },
  {
    id: 'full',
    labelHe: 'מבחן טכניוני מלא',
    questionCount: 8,
    minutes: 120,
    descHe: '8 שאלות · 120 דקות — מרתון סוף סמסטר מלא כולל פערים וקצה',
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
      return 'קוד C99 (GCC Auto-Grader)';
    case 'multiple_choice':
      return 'רב-ברירה';
    case 'math_proof':
      return 'הוכחה מתמטית';
    case 'math_calc':
      return 'חישוב ופתרון מתמטי';
    case 'physics_problem':
      return 'שאלת פיזיקה אנליטית';
    default:
      return type;
  }
}

function getTechnionGradeBadge(score: number): {
  titleHe: string;
  cls: string;
} {
  if (score >= 90) {
    return {
      titleHe: 'מצטיין נשיא (90+)',
      cls: 'bg-amber-500/20 text-amber-300 border-amber-400/50',
    };
  }
  if (score >= 85) {
    return {
      titleHe: 'מצטיין דיקן (85+)',
      cls: 'bg-emerald-500/20 text-emerald-300 border-emerald-400/50',
    };
  }
  if (score >= 55) {
    return {
      titleHe: 'עובר אקדמי (55+)',
      cls: 'bg-sky-500/20 text-sky-300 border-sky-400/50',
    };
  }
  return {
    titleHe: 'נדרש חיזוק / מועד ב׳ (<55)',
    cls: 'bg-rose-500/20 text-rose-300 border-rose-400/50',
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

  // Active exam state
  const [questions, setQuestions] = useState<EEExercise[]>([]);
  const [currentIdx, setCurrentIdx] = useState<number>(0);
  const [answers, setAnswers] = useState<Record<string, string>>({});
  const [flaggedIds, setFlaggedIds] = useState<Record<string, boolean>>({});
  const [showPreview, setShowPreview] = useState<boolean>(true);
  const [secondsLeft, setSecondsLeft] = useState<number>(3600);
  const [elapsedSeconds, setElapsedSeconds] = useState<number>(0);
  const [isPaused, setIsPaused] = useState<boolean>(false);
  const [confirmEarlySubmit, setConfirmEarlySubmit] = useState<boolean>(false);

  // Grading & Report state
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

  // Filtered candidate exercises matching setup
  const eligiblePool = useMemo(() => {
    return dataset.exercises.filter((ex) => {
      const cid = moduleCourseMap.get(ex.module_id) ?? '';
      if (courseFilter !== 'mixed' && cid !== courseFilter) return false;
      if (courseFilter === 'mixed' && cid === '00000001') return false; // Mixed focuses on 4 core Semester 1 courses
      if (tierFilter === 'tier2_3' && ex.tier < 2) return false;
      if (tierFilter === 'tier3_only' && ex.tier !== 3) return false;
      return true;
    });
  }, [dataset.exercises, moduleCourseMap, courseFilter, tierFilter]);

  const selectedPreset =
    EXAM_PRESETS.find((p) => p.id === sizePreset) ?? EXAM_PRESETS[1];

  // Timer tick during active phase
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
      // Prefer gap fillers first when requested (up to ~40% of pick)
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
      // Round-robin across the 4 core Semester 1 courses for authentic mixed exam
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
      // Fill remainder from full pool
      pickFrom(eligiblePool, targetCount);
    } else {
      pickFrom(eligiblePool, targetCount);
    }

    // Fallback if strict module uniqueness left us short
    if (chosen.length < targetCount) {
      for (const ex of shuffleArray(eligiblePool)) {
        if (chosen.length >= targetCount) break;
        if (!usedIds.has(ex.id)) {
          chosen.push(ex);
          usedIds.add(ex.id);
        }
      }
    }

    // Sort exam slightly by tier (easier -> harder like real Technion exams)
    chosen = chosen.sort((a, b) => a.tier - b.tier);

    // Pre-populate starter_code for C99 questions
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
          const res = await fetch('/api/c-runner', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({
              code: studentAnswer,
              mode: 'run_tests',
              exerciseId: ex.id,
              testCases: ex.test_cases_json ?? undefined,
            }),
          });
          const data = (await res.json()) as CRunnerResponse;
          const score = data.score ?? 0;
          const passed = Boolean(data.passed);
          const feedbackMd = data.compileSuccess
            ? `קומפילציית GCC C99 הצליחה (${data.compileTimeMs}ms). עברו **${data.passedCount ?? 0}/${data.totalCount ?? 0}** טסטים.`
            : `שגיאת קומפילציה ב-GCC:\n\`\`\`\n${data.compilerOutput || 'Compile failed'}\n\`\`\``;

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
              ? `בחירה מדויקת (**${picked?.id}**)!`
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
        } else {
          // math_proof / math_calc / physics_problem
          if (!studentAnswer) {
            const feedbackMd = 'השאלה הוגשה ריקה (0/100). עיין בפתרון הטכניוני הרשמי להלן ונסה לפתור שוב.';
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
            const res = await fetch('/api/grade-submission', {
              method: 'POST',
              headers: { 'Content-Type': 'application/json' },
              body: JSON.stringify({
                exerciseId: ex.id,
                answerMd: studentAnswer,
              }),
            });
            const graded = (await res.json()) as GradeSubmissionResponse;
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
        }
      } catch (err) {
        const msg = err instanceof Error ? err.message : 'שגיאה בבדיקת השאלה';
        results.push({
          exercise: ex,
          courseId: cid,
          studentAnswer: studentAnswer || '(ריק)',
          score: 0,
          isPassed: false,
          feedbackMd: `שגיאה בבדיקה האוטומטית: ${msg}`,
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
      <div className="space-y-6">
        {/* Hero Banner */}
        <section className="rounded-2xl border border-amber-500/35 bg-gradient-to-l from-[#10244a] via-[#0D1A33] to-[#081224] text-white p-6 sm:p-8 shadow-xl relative overflow-hidden">
          <div className="relative z-10 flex flex-col lg:flex-row lg:items-center justify-between gap-6">
            <div className="space-y-2.5 max-w-2xl">
              <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-amber-400/15 border border-amber-400/40 text-amber-300 text-xs font-bold">
                <GraduationCap className="w-4 h-4" />
                <span>Technion Viterbi EE · Exam Simulator v1.0</span>
              </div>
              <h1 className="text-2xl sm:text-3xl font-black tracking-tight">
                🎓 סימולטור מבחנים טכניוני — הכנה אמיתית למועדי א׳
              </h1>
              <p className="text-sm text-slate-300 leading-6">
                הרכב בוחן מהיר, בוחן אמצע או מבחן טכניוני מלא מתוך בנק{' '}
                <strong className="text-amber-300">{dataset.exercises.length} תרגילים מאומתים</strong>{' '}
                ב-42 מודולים. כל קוד C99 נבדק בזמן אמת ב-GCC, כל הוכחה מתמטית/פיזיקלית נבדקת מול
                המחוון הטכניוני, והציונים מעדכנים אוטומטית את{' '}
                <span className="font-mono text-cyan-300">ee_submissions</span> ותור החזרה{' '}
                <span className="font-mono text-emerald-300">SM-2 SRS</span>!
              </p>
            </div>

            <div className="grid grid-cols-2 gap-3 shrink-0">
              <div className="rounded-xl bg-white/5 border border-white/10 px-4 py-3 text-center">
                <div className="text-2xl font-black text-amber-300">{dataset.exercises.length}</div>
                <div className="text-[11px] text-slate-300">תרגילים במאגר</div>
              </div>
              <div className="rounded-xl bg-white/5 border border-white/10 px-4 py-3 text-center">
                <div className="text-2xl font-black text-emerald-300">
                  {dataset.exercises.filter((e) => e.exercise_type === 'c_code').length}
                </div>
                <div className="text-[11px] text-slate-300">מבדקי C99 אוטומטיים</div>
              </div>
            </div>
          </div>
        </section>

        {/* Configuration Grid */}
        <div className="grid grid-cols-1 lg:grid-cols-3 gap-5">
          {/* 1. Course Selector */}
          <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 space-y-3 shadow-sm">
            <h2 className="font-extrabold text-sm text-slate-900 dark:text-white">
              1. בחר קורס / פורמט מבחן
            </h2>
            <div className="space-y-2">
              <button
                type="button"
                onClick={() => setCourseFilter('mixed')}
                className={`w-full text-right p-3 rounded-xl border transition-all cursor-pointer ${
                  courseFilter === 'mixed'
                    ? 'border-amber-400 bg-amber-500/15 text-slate-950 dark:text-white'
                    : 'border-slate-200 dark:border-slate-800 bg-slate-50 dark:bg-[#091326] text-slate-700 dark:text-slate-300 hover:border-amber-400/50'
                }`}
              >
                <div className="font-extrabold text-sm">
                  ⚡ מעורב — כל 4 קורסי ליבת סמסטר א׳
                </div>
                <div className="text-[11px] opacity-80">
                  אלגברה 1מ1 + חדו״א 1ת׳ + מדמ״ח C + פיזיקה 1מ׳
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
                    className={`w-full text-right p-2.5 rounded-xl border transition-all flex items-center justify-between gap-2 cursor-pointer ${
                      selected
                        ? 'border-amber-400 bg-amber-500/15 text-slate-950 dark:text-white'
                        : 'border-slate-200 dark:border-slate-800 bg-slate-50 dark:bg-[#091326] text-slate-700 dark:text-slate-300 hover:border-slate-400'
                    }`}
                  >
                    <div>
                      <div className="font-bold text-xs sm:text-sm">{c.title_he}</div>
                      <div className="font-mono text-[10px] opacity-75" dir="ltr">
                        {c.course_code}
                      </div>
                    </div>
                    <span className={`text-[10px] font-bold px-2 py-0.5 rounded-full ${vis.badgeClass}`}>
                      {vis.shortHe}
                    </span>
                  </button>
                );
              })}
            </div>
          </div>

          {/* 2. Size & Timer */}
          <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 space-y-3 shadow-sm">
            <h2 className="font-extrabold text-sm text-slate-900 dark:text-white">
              2. אורך מבחן ותזמון
            </h2>
            <div className="space-y-2">
              {EXAM_PRESETS.map((p) => {
                const selected = sizePreset === p.id;
                return (
                  <button
                    key={p.id}
                    type="button"
                    onClick={() => setSizePreset(p.id)}
                    className={`w-full text-right p-3 rounded-xl border transition-all cursor-pointer ${
                      selected
                        ? 'border-sky-400 bg-sky-500/15 text-slate-950 dark:text-white'
                        : 'border-slate-200 dark:border-slate-800 bg-slate-50 dark:bg-[#091326] text-slate-700 dark:text-slate-300 hover:border-sky-400/50'
                    }`}
                  >
                    <div className="flex items-center justify-between">
                      <span className="font-extrabold text-sm">{p.labelHe}</span>
                      <span className="font-mono text-xs font-bold text-sky-600 dark:text-cyan-300">
                        {p.questionCount} שאלות · {p.minutes} דק׳
                      </span>
                    </div>
                    <p className="text-[11px] opacity-80 mt-0.5">{p.descHe}</p>
                  </button>
                );
              })}
            </div>

            <label className="flex items-center justify-between gap-3 p-3 rounded-xl border border-slate-200 dark:border-slate-800 bg-slate-50 dark:bg-[#091326] cursor-pointer">
              <div>
                <div className="font-bold text-xs text-slate-900 dark:text-white flex items-center gap-1.5">
                  <Clock className="w-3.5 h-3.5 text-amber-500" />
                  <span>הפעל טיימר מבחן (אופציונלי)</span>
                </div>
                <div className="text-[11px] text-slate-500 dark:text-slate-400">
                  ספירה לאחור עם אפשרות השהייה בכל שלב
                </div>
              </div>
              <input
                type="checkbox"
                checked={timerEnabled}
                onChange={(e) => setTimerEnabled(e.target.checked)}
                className="w-4 h-4 accent-amber-500"
              />
            </label>
          </div>

          {/* 3. Difficulty & Launch */}
          <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 flex flex-col justify-between gap-4 shadow-sm">
            <div className="space-y-3">
              <h2 className="font-extrabold text-sm text-slate-900 dark:text-white">
                3. רמת קושי ומיקוד פערים
              </h2>

              <div className="space-y-2">
                {(
                  [
                    {
                      id: 'tier2_3',
                      title: 'רמת מבחן טכניוני (Tier 2 + Tier 3)',
                      sub: 'מומלץ — משלב תרגול מרכזי ושאלות מבחן מלאות',
                    },
                    {
                      id: 'tier3_only',
                      title: 'שאלות קצה ומבחן בלבד (Tier 3)',
                      sub: 'רמת מועד א׳ מאתגרת בלבד',
                    },
                    {
                      id: 'all_tiers',
                      title: 'כל הרמות (Tier 1 + 2 + 3)',
                      sub: 'כולל שאלות חימום ורב-ברירה מהירות',
                    },
                  ] as Array<{ id: TierFilterPreset; title: string; sub: string }>
                ).map((opt) => (
                  <button
                    key={opt.id}
                    type="button"
                    onClick={() => setTierFilter(opt.id)}
                    className={`w-full text-right p-2.5 rounded-xl border transition-all cursor-pointer ${
                      tierFilter === opt.id
                        ? 'border-violet-400 bg-violet-500/15 text-slate-950 dark:text-white'
                        : 'border-slate-200 dark:border-slate-800 bg-slate-50 dark:bg-[#091326] text-slate-700 dark:text-slate-300'
                    }`}
                  >
                    <div className="font-bold text-xs">{opt.title}</div>
                    <div className="text-[11px] opacity-75">{opt.sub}</div>
                  </button>
                ))}
              </div>

              <label className="flex items-center justify-between gap-3 p-3 rounded-xl border border-rose-500/30 bg-rose-500/8 cursor-pointer">
                <div>
                  <div className="font-bold text-xs text-rose-900 dark:text-rose-200">
                    תעדף שאלות השלמת פערים (Gap Fillers)
                  </div>
                  <div className="text-[11px] text-rose-700/80 dark:text-rose-300/80">
                    SVD, טיילור/לופיטל, מבנים ב-C ותהודה/Q
                  </div>
                </div>
                <input
                  type="checkbox"
                  checked={prioritizeGaps}
                  onChange={(e) => setPrioritizeGaps(e.target.checked)}
                  className="w-4 h-4 accent-rose-500"
                />
              </label>
            </div>

            <div className="space-y-2.5 pt-2 border-t border-slate-200 dark:border-slate-800">
              <div className="flex items-center justify-between text-xs text-slate-600 dark:text-slate-300">
                <span>שאלות זמינות לפי הסינון:</span>
                <span className="font-mono font-bold text-emerald-600 dark:text-emerald-400">
                  {eligiblePool.length} מתוך {dataset.exercises.length}
                </span>
              </div>

              <button
                type="button"
                disabled={!canStart}
                onClick={startExam}
                className="w-full inline-flex items-center justify-center gap-2 px-5 py-3.5 rounded-xl text-sm font-black bg-gradient-to-l from-amber-400 to-yellow-500 hover:from-amber-300 hover:to-yellow-400 text-slate-950 shadow-lg shadow-amber-500/20 transition-all disabled:opacity-50 cursor-pointer"
              >
                <Sparkles className="w-4 h-4" />
                <span>
                  התחל מבחן עכשיו ({Math.min(selectedPreset.questionCount, eligiblePool.length)}{' '}
                  שאלות)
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
      <div className="max-w-xl mx-auto my-12 rounded-2xl border border-amber-500/35 bg-white dark:bg-[#0D1A33] p-8 text-center space-y-5 shadow-xl">
        <div className="w-16 h-16 rounded-2xl bg-amber-500/15 border border-amber-500/30 text-amber-500 flex items-center justify-center mx-auto">
          <Loader2 className="w-8 h-8 animate-spin" />
        </div>
        <div className="space-y-1.5">
          <h2 className="text-xl font-black text-slate-900 dark:text-white">
            בודק את המבחן הטכניוני שלך ומסנכרן לענן...
          </h2>
          <p className="text-xs text-slate-500 dark:text-slate-400">
            מריץ קומפילציית GCC C99 על שאלות תכנות, בודק הוכחות מול המחוון האקדמי ומעדכן את
            תור ה-SRS.
          </p>
        </div>
        <div className="space-y-2">
          <div className="w-full h-2.5 rounded-full bg-slate-200 dark:bg-slate-800 overflow-hidden">
            <div
              className="h-full bg-gradient-to-l from-amber-400 to-emerald-400 transition-all duration-300"
              style={{
                width: `${Math.round(
                  (gradingProgress.current / Math.max(1, gradingProgress.total)) * 100
                )}%`,
              }}
            />
          </div>
          <div className="text-xs font-mono text-slate-600 dark:text-slate-300">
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
    const badge = getTechnionGradeBadge(avgScore);

    // Per-course summary
    const courseScores = new Map<string, { sum: number; count: number }>();
    for (const item of reportItems) {
      const prev = courseScores.get(item.courseId) ?? { sum: 0, count: 0 };
      courseScores.set(item.courseId, {
        sum: prev.sum + item.score,
        count: prev.count + 1,
      });
    }

    return (
      <div className="space-y-6">
        {/* Overall Grade Banner */}
        <section className="rounded-2xl border border-amber-500/40 bg-gradient-to-l from-[#11264f] via-[#0D1A33] to-[#081224] text-white p-6 sm:p-7 shadow-xl">
          <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-6">
            <div className="space-y-3">
              <div className="flex flex-wrap items-center gap-2">
                <span className={`inline-flex items-center gap-1.5 px-3 py-1 rounded-full text-xs font-extrabold border ${badge.cls}`}>
                  <Award className="w-4 h-4" />
                  <span>{badge.titleHe}</span>
                </span>
                <span className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full text-xs font-bold bg-emerald-500/15 text-emerald-300 border border-emerald-500/35">
                  <ShieldCheck className="w-3.5 h-3.5" />
                  <span>נשמר ב-ee_submissions ועדכן SM-2 SRS ✓</span>
                </span>
              </div>

              <h1 className="text-2xl sm:text-3xl font-black">
                דוח ציונים טכניוני — {selectedPreset.labelHe}
              </h1>

              <div className="flex flex-wrap items-center gap-4 text-xs text-slate-300">
                <span>
                  עברו בהצלחה:{' '}
                  <strong className="text-white">
                    {passedCount} / {reportItems.length}
                  </strong>{' '}
                  שאלות
                </span>
                <span>·</span>
                <span>
                  זמן פתרון:{' '}
                  <strong className="font-mono text-cyan-300" dir="ltr">
                    {formatTimer(elapsedSeconds)}
                  </strong>
                </span>
              </div>

              {/* Per-Course Score Pills */}
              <div className="flex flex-wrap items-center gap-2 pt-1">
                {Array.from(courseScores.entries()).map(([cid, stats]) => {
                  const vis = getCourseVisual(cid);
                  const cAvg = Math.round(stats.sum / stats.count);
                  return (
                    <span
                      key={cid}
                      className={`inline-flex items-center gap-1.5 px-2.5 py-1 rounded-lg text-xs font-bold ${vis.badgeClass}`}
                    >
                      <span>{vis.shortHe}:</span>
                      <span className="font-mono">{cAvg}%</span>
                    </span>
                  );
                })}
              </div>
            </div>

            <div className="flex items-center gap-5 shrink-0">
              <div className="w-28 h-28 rounded-2xl bg-white/5 border-2 border-amber-400/50 flex flex-col items-center justify-center">
                <span className="text-4xl font-black text-amber-300 font-mono">{avgScore}</span>
                <span className="text-[11px] text-slate-300">ציון סופי / 100</span>
              </div>

              <div className="flex flex-col gap-2">
                <button
                  type="button"
                  onClick={() => setPhase('setup')}
                  className="inline-flex items-center justify-center gap-1.5 px-4 py-2.5 rounded-xl text-xs font-extrabold bg-amber-400 hover:bg-amber-300 text-slate-950 transition-colors cursor-pointer"
                >
                  <RotateCcw className="w-4 h-4" />
                  <span>מבחן חדש</span>
                </button>
                <Link
                  href="/"
                  className="inline-flex items-center justify-center gap-1.5 px-4 py-2 rounded-xl text-xs font-bold bg-white/10 hover:bg-white/15 text-white border border-white/15"
                >
                  <span>חזרה ללוח הבקרה</span>
                </Link>
              </div>
            </div>
          </div>
        </section>

        {/* Per-Question Detailed Review vs Official Reference Solution */}
        <div className="space-y-4">
          <h2 className="text-lg font-extrabold text-slate-900 dark:text-white">
            ניתוח שאלה-אחר-שאלה מול הפתרון הטכניוני הרשמי
          </h2>

          {reportItems.map((item, idx) => {
            const vis = getCourseVisual(item.courseId);
            return (
              <article
                key={item.exercise.id}
                className={`rounded-2xl border p-5 bg-white dark:bg-[#0D1A33] space-y-4 shadow-sm ${
                  item.isPassed
                    ? 'border-emerald-500/35'
                    : 'border-rose-500/35'
                }`}
              >
                <div className="flex flex-wrap items-start justify-between gap-3">
                  <div className="space-y-1">
                    <div className="flex flex-wrap items-center gap-1.5">
                      <span className="font-mono text-xs font-bold px-2 py-0.5 rounded bg-slate-100 dark:bg-slate-800 text-slate-700 dark:text-slate-200">
                        שאלה #{idx + 1}
                      </span>
                      <span className={`text-[11px] font-bold px-2 py-0.5 rounded-full ${vis.badgeClass}`}>
                        {vis.shortHe} · {item.exercise.module_id}
                      </span>
                      <span className="text-[11px] font-semibold px-2 py-0.5 rounded-full bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-300">
                        Tier {item.exercise.tier} · {getExerciseTypeLabelHe(item.exercise.exercise_type)}
                      </span>
                    </div>
                    <h3 className="font-extrabold text-base text-slate-900 dark:text-white">
                      {item.exercise.title}
                    </h3>
                  </div>

                  <div className="flex items-center gap-2 shrink-0">
                    <span
                      className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl text-sm font-black font-mono ${
                        item.isPassed
                          ? 'bg-emerald-500/15 text-emerald-700 dark:text-emerald-300 border border-emerald-500/40'
                          : 'bg-rose-500/15 text-rose-700 dark:text-rose-300 border border-rose-500/40'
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
                      className="inline-flex items-center gap-1 px-3 py-1.5 rounded-xl text-xs font-bold bg-sky-500/15 text-sky-700 dark:text-cyan-300 border border-sky-500/35 hover:bg-sky-500/25"
                    >
                      <BookOpenCheck className="w-3.5 h-3.5" />
                      <span>חיזוק היחידה ({item.exercise.atomic_unit_id ?? item.exercise.module_id})</span>
                    </Link>
                  </div>
                </div>

                {/* Question Prompt */}
                <div className="rounded-xl bg-slate-50 dark:bg-[#091326] border border-slate-200 dark:border-slate-800 p-3.5 text-sm">
                  <MathMarkdown content={item.exercise.prompt_md} />
                </div>

                {/* Feedback & Rubric */}
                <div className="rounded-xl border border-amber-500/30 bg-amber-500/8 p-3.5 space-y-2 text-xs">
                  <div className="font-bold text-amber-800 dark:text-amber-300">משוב בודק:</div>
                  <MathMarkdown content={item.feedbackMd} />
                  {item.rubricBreakdown && item.rubricBreakdown.length > 0 && (
                    <div className="grid grid-cols-1 sm:grid-cols-2 gap-2 pt-1">
                      {item.rubricBreakdown.map((rb, rIdx) => (
                        <div
                          key={rIdx}
                          className="rounded-lg bg-white/80 dark:bg-[#071122] border border-slate-200 dark:border-slate-800 p-2 flex items-center justify-between gap-2"
                        >
                          <span className="text-slate-700 dark:text-slate-200">{rb.criterion}</span>
                          <span className="font-mono font-bold text-amber-600 dark:text-amber-300 shrink-0">
                            {rb.earned}/{rb.weight}
                          </span>
                        </div>
                      ))}
                    </div>
                  )}
                </div>

                {/* Side-by-side: Student Answer vs Official Solution */}
                <div className="grid grid-cols-1 lg:grid-cols-2 gap-4">
                  <div className="rounded-xl border border-slate-200 dark:border-slate-800 bg-slate-50/80 dark:bg-[#071122] p-4 space-y-2">
                    <div className="text-xs font-extrabold text-slate-700 dark:text-cyan-300">
                      הפתרון שהגשת:
                    </div>
                    {item.exercise.exercise_type === 'c_code' ? (
                      <pre
                        dir="ltr"
                        className="text-left font-mono text-xs text-emerald-100 bg-[#050B16] p-3 rounded-lg overflow-x-auto whitespace-pre-wrap"
                      >
                        {item.studentAnswer || '(ריק)'}
                      </pre>
                    ) : (
                      <MathMarkdown content={item.studentAnswer || '(לא נענה)'} />
                    )}
                  </div>

                  <div className="rounded-xl border border-emerald-500/30 bg-emerald-500/[0.06] p-4 space-y-2">
                    <div className="text-xs font-extrabold text-emerald-800 dark:text-emerald-300">
                      הפתרון הטכניוני הרשמי:
                    </div>
                    <MathMarkdown content={item.exercise.official_solution_md} />
                    {item.exercise.reference_solution && (
                      <pre
                        dir="ltr"
                        className="text-left font-mono text-xs text-emerald-100 bg-[#050B16] p-3 rounded-lg overflow-x-auto whitespace-pre-wrap mt-2"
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
    <div className="space-y-5">
      {/* Exam Top Control Bar */}
      <div className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-4 shadow-sm space-y-3">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div className="flex flex-wrap items-center gap-2.5">
            <span className="inline-flex items-center gap-1.5 px-3 py-1 rounded-xl bg-amber-500/15 text-amber-800 dark:text-amber-300 border border-amber-500/35 text-xs font-extrabold">
              <GraduationCap className="w-4 h-4" />
              <span>{selectedPreset.labelHe}</span>
            </span>
            <span className="text-xs font-bold text-slate-600 dark:text-slate-300">
              שאלה {currentIdx + 1} מתוך {questions.length} · נענו {answeredCount}/{questions.length}
            </span>
          </div>

          <div className="flex flex-wrap items-center gap-2">
            {timerEnabled && (
              <div
                className={`inline-flex items-center gap-2 px-3 py-1.5 rounded-xl border font-mono text-sm font-black ${
                  isLowTime
                    ? 'border-rose-500/50 bg-rose-500/15 text-rose-500 animate-pulse'
                    : 'border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-[#091326] text-slate-900 dark:text-cyan-300'
                }`}
                dir="ltr"
              >
                <Clock className="w-4 h-4" />
                <span>{formatTimer(secondsLeft)}</span>
                <button
                  type="button"
                  onClick={() => setIsPaused((p) => !p)}
                  title={isPaused ? 'המשך טיימר' : 'השהה טיימר'}
                  className="p-1 rounded hover:bg-slate-200 dark:hover:bg-slate-800 cursor-pointer"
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
              className="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl text-xs sm:text-sm font-extrabold bg-gradient-to-l from-emerald-400 to-teal-500 hover:from-emerald-300 hover:to-teal-400 text-slate-950 shadow-sm cursor-pointer"
            >
              <Send className="w-4 h-4" />
              <span>הגש מבחן לבדיקה</span>
            </button>
          </div>
        </div>

        {/* Question Strip Navigator */}
        <div className="flex flex-wrap items-center gap-1.5 pt-2 border-t border-slate-200/80 dark:border-slate-800">
          {questions.map((q, idx) => {
            const active = idx === currentIdx;
            const answered = isQuestionAnswered(q);
            const flagged = Boolean(flaggedIds[q.id]);
            return (
              <button
                key={q.id}
                type="button"
                onClick={() => setCurrentIdx(idx)}
                className={`relative px-3 py-1.5 rounded-xl text-xs font-extrabold transition-all cursor-pointer border ${
                  active
                    ? 'bg-amber-400 text-slate-950 border-amber-300 shadow-sm'
                    : answered
                      ? 'bg-emerald-500/15 text-emerald-700 dark:text-emerald-300 border-emerald-500/35'
                      : 'bg-slate-100 dark:bg-[#091326] text-slate-600 dark:text-slate-300 border-slate-200 dark:border-slate-800'
                }`}
              >
                <span>ש׳ {idx + 1}</span>
                {flagged && (
                  <span
                    title="מסומן לחזרה"
                    className="absolute -top-1 -left-1 w-2.5 h-2.5 rounded-full bg-rose-500 border border-white dark:border-[#0D1A33]"
                  />
                )}
              </button>
            );
          })}
        </div>

        {/* Unanswered Confirmation Banner */}
        {confirmEarlySubmit && (
          <div className="rounded-xl border border-amber-500/40 bg-amber-500/10 p-3.5 flex flex-wrap items-center justify-between gap-3 text-xs">
            <div className="flex items-center gap-2 text-amber-900 dark:text-amber-200 font-bold">
              <AlertTriangle className="w-4 h-4 text-amber-500 shrink-0" />
              <span>
                נותרו {questions.length - answeredCount} שאלות ללא תשובה. האם להגיש את המבחן כעת
                ולקבל ציון סופי?
              </span>
            </div>
            <div className="flex items-center gap-2">
              <button
                type="button"
                onClick={() => setConfirmEarlySubmit(false)}
                className="px-3 py-1.5 rounded-lg font-bold bg-white dark:bg-[#091326] border border-slate-300 dark:border-slate-700 text-slate-700 dark:text-slate-200 cursor-pointer"
              >
                חזור לפתור
              </button>
              <button
                type="button"
                onClick={() => void submitFullExam()}
                className="px-3.5 py-1.5 rounded-lg font-extrabold bg-emerald-500 hover:bg-emerald-400 text-slate-950 cursor-pointer"
              >
                כן, הגש ובדוק עכשיו
              </button>
            </div>
          </div>
        )}
      </div>

      {/* Active Question Workspace */}
      <section className="rounded-2xl border border-slate-200 dark:border-slate-800 bg-white dark:bg-[#0D1A33] p-5 sm:p-6 space-y-5 shadow-sm">
        <div className="flex flex-wrap items-start justify-between gap-3">
          <div className="space-y-1.5">
            <div className="flex flex-wrap items-center gap-1.5">
              <span className={`text-[11px] font-bold px-2.5 py-0.5 rounded-full ${currentVis.badgeClass}`}>
                {currentVis.shortHe} · {currentQuestion.module_id} ({currentModTitle})
              </span>
              <span className="text-[11px] font-bold px-2.5 py-0.5 rounded-full bg-slate-100 dark:bg-slate-800 text-slate-700 dark:text-slate-200">
                Tier {currentQuestion.tier} · {getExerciseTypeLabelHe(currentQuestion.exercise_type)}
              </span>
              {currentQuestion.is_gap_filler && (
                <span className="text-[11px] font-bold px-2.5 py-0.5 rounded-full bg-rose-500/15 text-rose-700 dark:text-rose-300 border border-rose-500/35">
                  השלמת פער סילבוס
                </span>
              )}
            </div>
            <h2 className="text-lg sm:text-xl font-extrabold text-slate-900 dark:text-white">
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
            className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl text-xs font-bold border transition-colors cursor-pointer ${
              isFlagged
                ? 'border-rose-500/50 bg-rose-500/15 text-rose-700 dark:text-rose-300'
                : 'border-slate-200 dark:border-slate-700 text-slate-600 dark:text-slate-300 hover:border-rose-400'
            }`}
          >
            <Flag className="w-3.5 h-3.5" />
            <span>{isFlagged ? 'מסומן לחזרה ✓' : 'סמן לחזרה'}</span>
          </button>
        </div>

        {/* Prompt */}
        <div className="rounded-xl bg-slate-50 dark:bg-[#091326] border border-slate-200 dark:border-slate-800 p-4">
          <MathMarkdown content={currentQuestion.prompt_md} />
        </div>

        {/* Answer Area by Exercise Type */}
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
                  className={`w-full text-right p-4 rounded-xl border transition-all flex items-start gap-3 cursor-pointer ${
                    picked
                      ? 'border-amber-400 bg-amber-500/15 ring-2 ring-amber-400/30'
                      : 'border-slate-200 dark:border-slate-800 bg-slate-50 dark:bg-[#091326] hover:border-sky-400/50'
                  }`}
                >
                  <span
                    className={`w-7 h-7 rounded-lg font-mono font-black text-xs flex items-center justify-center shrink-0 ${
                      picked
                        ? 'bg-amber-400 text-slate-950'
                        : 'bg-slate-200 dark:bg-slate-800 text-slate-700 dark:text-slate-300'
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
              <span className="text-xs font-bold text-slate-600 dark:text-slate-300">
                כתוב הוכחה / פיתוח מלא ב-Markdown ו-LaTeX:
              </span>
              <button
                type="button"
                onClick={() => setShowPreview((v) => !v)}
                className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg text-xs font-semibold border border-slate-200 dark:border-slate-700 text-slate-600 dark:text-slate-300 hover:bg-slate-100 dark:hover:bg-slate-800 cursor-pointer"
              >
                <Eye className="w-3.5 h-3.5" />
                <span>{showPreview ? 'הסתר תצוגת KaTeX' : 'הצג תצוגת KaTeX'}</span>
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
                placeholder="רשום כאן את שלבי ההוכחה, המשוואות והתוצאה הסופית... (ניתן להיעזר בכפתור '📐 נוסחאון טכניוני' בסרגל העליון בלי לאבד את הטיוטה!)"
                className="w-full rounded-xl p-4 text-sm bg-slate-50 dark:bg-[#091326] border border-slate-200 dark:border-slate-700/80 text-slate-900 dark:text-slate-100 placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-amber-400/50 leading-6"
              />

              {showPreview && (
                <div className="min-h-[260px] rounded-xl p-4 bg-slate-50/70 dark:bg-[#071122] border border-slate-200 dark:border-slate-800 overflow-x-auto">
                  {currentAns.trim() ? (
                    <MathMarkdown content={currentAns} />
                  ) : (
                    <p className="text-xs text-slate-400">
                      תצוגה חיה של הפתרון שלך ב-KaTeX תופיע כאן בזמן אמת...
                    </p>
                  )}
                </div>
              )}
            </div>
          </div>
        )}

        {/* Bottom Prev / Next Question Navigation */}
        <div className="flex items-center justify-between pt-4 border-t border-slate-200 dark:border-slate-800">
          <button
            type="button"
            disabled={currentIdx === 0}
            onClick={() => setCurrentIdx((i) => Math.max(0, i - 1))}
            className="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl text-xs font-bold border border-slate-200 dark:border-slate-700 text-slate-700 dark:text-slate-200 hover:bg-slate-100 dark:hover:bg-slate-800 disabled:opacity-40 cursor-pointer"
          >
            <ChevronRight className="w-4 h-4" />
            <span>שאלה קודמת</span>
          </button>

          {currentIdx < questions.length - 1 ? (
            <button
              type="button"
              onClick={() => setCurrentIdx((i) => Math.min(questions.length - 1, i + 1))}
              className="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl text-xs font-extrabold bg-amber-400 hover:bg-amber-300 text-slate-950 cursor-pointer"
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
              className="inline-flex items-center gap-1.5 px-5 py-2 rounded-xl text-xs font-extrabold bg-emerald-500 hover:bg-emerald-400 text-slate-950 cursor-pointer"
            >
              <Send className="w-4 h-4" />
              <span>סיים והגש מבחן מלא</span>
            </button>
          )}
        </div>
      </section>
    </div>
  );
}
