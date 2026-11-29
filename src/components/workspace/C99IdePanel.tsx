'use client';

import React, { useMemo, useRef, useState } from 'react';
import {
  CheckCircle2,
  Clock,
  Code2,
  FileCode2,
  Loader2,
  Play,
  RotateCcw,
  ShieldCheck,
  Terminal,
  XCircle,
} from 'lucide-react';
import {
  runC99DualMode,
  type ClientCRunnerResponse,
} from '@/lib/c-runner/clientCRunner';
import type { CRunnerResponse, EEExercise } from '@/types/curriculum';

const STANDARD_C99_TEMPLATE = `#include <stdio.h>
#include <stdlib.h>
#include <math.h>

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) {
        return 0;
    }
    printf("%d\\n", n);
    return 0;
}
`;

interface C99IdePanelProps {
  code: string;
  onChangeCode: (nextCode: string) => void;
  exercise?: EEExercise | null;
  onAutoGraded?: (result: CRunnerResponse, submittedCode: string) => Promise<void> | void;
}

export function C99IdePanel({
  code,
  onChangeCode,
  exercise,
  onAutoGraded,
}: C99IdePanelProps) {
  const textareaRef = useRef<HTMLTextAreaElement | null>(null);
  const gutterRef = useRef<HTMLDivElement | null>(null);

  const defaultCustomStdin = useMemo(() => {
    const firstTest = exercise?.test_cases_json?.[0];
    return firstTest?.input ?? firstTest?.stdin ?? '';
  }, [exercise]);

  const [customStdin, setCustomStdin] = useState<string>(defaultCustomStdin);
  const [isRunningCustom, setIsRunningCustom] = useState(false);
  const [isRunningTests, setIsRunningTests] = useState(false);
  const [runnerResult, setRunnerResult] = useState<ClientCRunnerResponse | null>(null);
  const [apiError, setApiError] = useState<string | null>(null);

  const lineCount = useMemo(() => Math.max(12, code.split('\n').length), [code]);
  const hasTests = Boolean(exercise?.test_cases_json && exercise.test_cases_json.length > 0);

  const syncScroll = () => {
    if (textareaRef.current && gutterRef.current) {
      gutterRef.current.scrollTop = textareaRef.current.scrollTop;
    }
  };

  const handleKeyDown = (e: React.KeyboardEvent<HTMLTextAreaElement>) => {
    const el = e.currentTarget;
    const start = el.selectionStart;
    const end = el.selectionEnd;

    if (e.key === 'Tab') {
      e.preventDefault();
      const updated = `${code.slice(0, start)}    ${code.slice(end)}`;
      onChangeCode(updated);
      requestAnimationFrame(() => {
        el.selectionStart = el.selectionEnd = start + 4;
      });
      return;
    }

    if (e.key === 'Enter') {
      e.preventDefault();
      const lineStart = code.lastIndexOf('\n', start - 1) + 1;
      const currentLine = code.slice(lineStart, start);
      const indentMatch = currentLine.match(/^\s*/);
      let indent = indentMatch ? indentMatch[0] : '';
      if (currentLine.trimEnd().endsWith('{')) {
        indent += '    ';
      }
      const insertion = `\n${indent}`;
      const updated = `${code.slice(0, start)}${insertion}${code.slice(end)}`;
      onChangeCode(updated);
      requestAnimationFrame(() => {
        el.selectionStart = el.selectionEnd = start + insertion.length;
      });
    }
  };

  const executeRunner = async (mode: 'run_custom' | 'run_tests') => {
    setApiError(null);
    if (mode === 'run_custom') setIsRunningCustom(true);
    else setIsRunningTests(true);

    try {
      const data = await runC99DualMode({
        code,
        mode,
        customStdin,
        exerciseId: exercise?.id,
        testCases: exercise?.test_cases_json ?? undefined,
      });

      setRunnerResult(data);
      if (mode === 'run_tests' && onAutoGraded) {
        await onAutoGraded(data, code);
      }
    } catch (err) {
      setApiError(err instanceof Error ? err.message : 'שגיאה בהרצת הקוד');
    } finally {
      setIsRunningCustom(false);
      setIsRunningTests(false);
    }
  };

  return (
    <div className="rounded-2xl border border-slate-200 bg-white overflow-hidden shadow-xs">
      {/* Clean Light Chrome Bar */}
      <div className="px-4 py-3 bg-[#F8FAFC] border-b border-slate-200 flex flex-wrap items-center justify-between gap-2">
        <div className="flex items-center gap-2">
          <Code2 className="w-4 h-4 text-blue-700" />
          <span className="font-bold text-xs sm:text-sm text-slate-900">
            עורך קוד שפת C — הרצה ובדיקה חיה
          </span>
        </div>

        <div className="flex flex-wrap items-center gap-1.5">
          {exercise?.starter_code && (
            <button
              type="button"
              onClick={() => onChangeCode(exercise.starter_code ?? '')}
              className="inline-flex items-center gap-1 px-2.5 py-1.5 rounded-lg text-xs font-semibold bg-white hover:bg-slate-100 text-slate-700 border border-slate-200 transition-colors cursor-pointer"
            >
              <RotateCcw className="w-3.5 h-3.5" />
              <span>איפוס לקוד התחלתי</span>
            </button>
          )}
          <button
            type="button"
            onClick={() => onChangeCode(STANDARD_C99_TEMPLATE)}
            className="inline-flex items-center gap-1 px-2.5 py-1.5 rounded-lg text-xs font-semibold bg-white hover:bg-blue-50 text-blue-800 border border-slate-200 hover:border-blue-200 transition-colors cursor-pointer"
          >
            <FileCode2 className="w-3.5 h-3.5" />
            <span>טען תבנית C</span>
          </button>
        </div>
      </div>

      {/* Crisp Code Editor (Strict LTR, clear light syntax-friendly paper surface) */}
      <div className="relative flex bg-slate-900 border-b border-slate-200" dir="ltr">
        <div
          ref={gutterRef}
          aria-hidden
          className="select-none w-12 py-4 pr-3 pl-2 text-right font-mono text-xs leading-6 text-slate-500 bg-slate-950/60 border-r border-slate-800 overflow-hidden shrink-0 max-h-[360px]"
        >
          {Array.from({ length: lineCount }, (_, idx) => (
            <div key={idx}>{idx + 1}</div>
          ))}
        </div>

        <textarea
          ref={textareaRef}
          dir="ltr"
          spellCheck={false}
          autoCapitalize="off"
          autoCorrect="off"
          value={code}
          onScroll={syncScroll}
          onKeyDown={handleKeyDown}
          onChange={(e) => onChangeCode(e.target.value)}
          rows={14}
          placeholder={`#include <stdio.h>\n\nint main(void) {\n    /* כתוב כאן את פתרון שפת C שלך */\n    return 0;\n}`}
          className="w-full h-[360px] resize-y py-4 px-4 font-mono text-[13.5px] leading-6 bg-transparent text-slate-100 placeholder:text-slate-500 focus:outline-none tab-size-4"
        />
      </div>

      {/* Run Controls & Stdin */}
      <div className="p-4 bg-[#F8FAFC] space-y-4">
        <div className="grid grid-cols-1 lg:grid-cols-3 gap-3 items-end">
          <div className="lg:col-span-2 space-y-1">
            <label className="text-xs font-semibold text-slate-700 block">
              קלט לבדיקה עצמית (אופציונלי):
            </label>
            <textarea
              dir="ltr"
              value={customStdin}
              onChange={(e) => setCustomStdin(e.target.value)}
              rows={2}
              placeholder="48 18"
              className="w-full rounded-xl px-3 py-2 font-mono text-xs bg-white border border-slate-200 text-slate-900 placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-blue-600/30 focus:border-blue-600"
            />
          </div>

          <div className="flex flex-col sm:flex-row lg:flex-col gap-2">
            <button
              type="button"
              disabled={isRunningCustom || isRunningTests || !code.trim()}
              onClick={() => void executeRunner('run_custom')}
              className="inline-flex items-center justify-center gap-2 px-4 py-2.5 rounded-xl text-xs font-bold bg-white hover:bg-slate-100 text-slate-800 border border-slate-300 transition-colors disabled:opacity-50 cursor-pointer"
            >
              {isRunningCustom ? (
                <Loader2 className="w-4 h-4 animate-spin text-blue-700" />
              ) : (
                <Play className="w-3.5 h-3.5 text-blue-700 fill-blue-700" />
              )}
              <span>הרץ עם קלט עצמי</span>
            </button>

            {hasTests && (
              <button
                type="button"
                disabled={isRunningCustom || isRunningTests || !code.trim()}
                onClick={() => void executeRunner('run_tests')}
                className="inline-flex items-center justify-center gap-2 px-4 py-2.5 rounded-xl text-xs font-bold bg-blue-700 hover:bg-blue-800 text-white shadow-xs transition-colors disabled:opacity-50 cursor-pointer"
              >
                {isRunningTests ? (
                  <Loader2 className="w-4 h-4 animate-spin" />
                ) : (
                  <ShieldCheck className="w-4 h-4" />
                )}
                <span>בדוק פתרון מול טסטים</span>
              </button>
            )}
          </div>
        </div>

        {apiError && (
          <div className="rounded-xl border border-rose-200 bg-rose-50 px-3.5 py-2.5 text-xs text-rose-800">
            {apiError}
          </div>
        )}

        {runnerResult && (
          <div className="space-y-3 pt-3 border-t border-slate-200">
            {/* Compiler Banner */}
            <div
              className={`rounded-xl border px-3.5 py-2.5 flex flex-wrap items-center justify-between gap-2 text-xs ${
                runnerResult.compileSuccess
                  ? 'border-emerald-200 bg-emerald-50 text-emerald-900'
                  : 'border-rose-200 bg-rose-50 text-rose-900'
              }`}
            >
              <div className="flex items-center gap-2 font-bold">
                <Terminal className="w-4 h-4" />
                <span>
                  {runnerResult.compileSuccess
                    ? 'הקוד התקמפל בהצלחה (0 שגיאות)'
                    : 'נמצאה שגיאת קומפילציה — תקן את השגיאה למטה'}
                </span>
              </div>
              <span className="font-mono text-[11px] opacity-80" dir="ltr">
                {runnerResult.compileTimeMs}ms
              </span>
            </div>

            {runnerResult.compilerOutput && (
              <div className="rounded-xl border border-amber-200 bg-amber-50/70 p-3">
                <div className="text-xs font-bold text-amber-900 mb-1">הודעות מהדר:</div>
                <pre
                  dir="ltr"
                  className="text-left font-mono text-xs text-slate-800 whitespace-pre-wrap overflow-x-auto"
                >
                  {runnerResult.compilerOutput}
                </pre>
              </div>
            )}

            {runnerResult.mode === 'run_custom' && runnerResult.compileSuccess && (
              <div className="rounded-xl border border-slate-200 bg-white p-3.5 space-y-2">
                <div className="flex items-center justify-between text-xs text-slate-500">
                  <span className="font-bold text-slate-800">פלט התוכנית:</span>
                  <span className="font-mono" dir="ltr">
                    {runnerResult.executionTimeMs}ms
                  </span>
                </div>
                <pre
                  dir="ltr"
                  className="text-left font-mono text-xs text-slate-900 bg-[#F8FAFC] p-2.5 rounded-lg whitespace-pre-wrap overflow-x-auto min-h-[28px]"
                >
                  {runnerResult.stdout || '(פלט ריק)'}
                </pre>
                {runnerResult.stderr && (
                  <pre
                    dir="ltr"
                    className="text-left font-mono text-xs text-rose-700 bg-rose-50 p-2.5 rounded-lg whitespace-pre-wrap"
                  >
                    {runnerResult.stderr}
                  </pre>
                )}
              </div>
            )}

            {runnerResult.mode === 'run_tests' && runnerResult.testResults && (
              <div className="space-y-3">
                <div
                  className={`rounded-xl border p-3.5 flex flex-wrap items-center justify-between gap-2 ${
                    runnerResult.passed
                      ? 'border-emerald-200 bg-emerald-50'
                      : 'border-amber-200 bg-amber-50'
                  }`}
                >
                  <div className="flex items-center gap-2">
                    {runnerResult.passed ? (
                      <CheckCircle2 className="w-5 h-5 text-emerald-700" />
                    ) : (
                      <XCircle className="w-5 h-5 text-amber-700" />
                    )}
                    <div>
                      <div className="font-bold text-sm text-slate-900">
                        עברו {runnerResult.passedCount} מתוך {runnerResult.totalCount} מקרי בדיקה ({runnerResult.score}/100)
                      </div>
                      <div className="text-xs text-slate-600">
                        {runnerResult.passed
                          ? 'כל הבדיקות עברו בהצלחה!'
                          : 'השווה בין הפלט המצופה לפלט שהתקבל בטבלה למטה.'}
                      </div>
                    </div>
                  </div>
                  <span className="font-mono text-xl font-extrabold text-slate-900">
                    {runnerResult.score}%
                  </span>
                </div>

                {runnerResult.testResults.length > 0 && (
                  <div className="overflow-x-auto rounded-xl border border-slate-200 bg-white">
                    <table className="w-full text-xs text-right">
                      <thead className="bg-slate-50 text-slate-600 border-b border-slate-200">
                        <tr>
                          <th className="px-3 py-2">#</th>
                          <th className="px-3 py-2">תוצאה</th>
                          <th className="px-3 py-2">קלט</th>
                          <th className="px-3 py-2">פלט מצופה</th>
                          <th className="px-3 py-2">פלט שהתקבל</th>
                          <th className="px-3 py-2">זמן</th>
                        </tr>
                      </thead>
                      <tbody className="divide-y divide-slate-100">
                        {runnerResult.testResults.map((tr) => (
                          <tr
                            key={tr.index}
                            className={tr.passed ? 'bg-emerald-50/40' : 'bg-rose-50/50'}
                          >
                            <td className="px-3 py-2 font-mono text-slate-600">#{tr.index}</td>
                            <td className="px-3 py-2">
                              {tr.passed ? (
                                <span className="inline-flex items-center gap-1 font-bold text-emerald-700">
                                  <CheckCircle2 className="w-3.5 h-3.5" />
                                  עבר
                                </span>
                              ) : (
                                <span className="inline-flex items-center gap-1 font-bold text-rose-700">
                                  <XCircle className="w-3.5 h-3.5" />
                                  {tr.timedOut ? 'חרג מזמן' : 'לא תואם'}
                                </span>
                              )}
                            </td>
                            <td className="px-3 py-2 font-mono text-slate-800" dir="ltr">
                              <pre className="whitespace-pre-wrap text-[11px]">{tr.stdin}</pre>
                            </td>
                            <td className="px-3 py-2 font-mono text-emerald-800" dir="ltr">
                              <pre className="whitespace-pre-wrap text-[11px]">
                                {tr.expected_stdout}
                              </pre>
                            </td>
                            <td
                              className={`px-3 py-2 font-mono ${tr.passed ? 'text-emerald-800' : 'text-rose-800'}`}
                              dir="ltr"
                            >
                              <pre className="whitespace-pre-wrap text-[11px]">
                                {tr.actual_stdout || tr.stderr || '(ריק)'}
                              </pre>
                            </td>
                            <td className="px-3 py-2 font-mono text-slate-500" dir="ltr">
                              <span className="inline-flex items-center gap-1">
                                <Clock className="w-3 h-3" />
                                {tr.executionTimeMs}ms
                              </span>
                            </td>
                          </tr>
                        ))}
                      </tbody>
                    </table>
                  </div>
                )}
              </div>
            )}
          </div>
        )}
      </div>
    </div>
  );
}
