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
import type { CRunnerResponse, EEExercise } from '@/types/curriculum';

const STANDARD_C99_TEMPLATE = `#include <stdio.h>
#include <stdlib.h>
#include <math.h>

int main(void) {
    /* Technion CS 02340117 — Standard C99 Template */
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
  const [runnerResult, setRunnerResult] = useState<CRunnerResponse | null>(null);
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

    // Tab inserts 4 spaces cleanly
    if (e.key === 'Tab') {
      e.preventDefault();
      const updated = `${code.slice(0, start)}    ${code.slice(end)}`;
      onChangeCode(updated);
      requestAnimationFrame(() => {
        el.selectionStart = el.selectionEnd = start + 4;
      });
      return;
    }

    // Enter preserves current line indentation (+4 spaces after '{')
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
      const res = await fetch('/api/c-runner', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          code,
          mode,
          customStdin,
          exerciseId: exercise?.id,
          testCases: exercise?.test_cases_json ?? undefined,
        }),
      });

      const data = (await res.json()) as CRunnerResponse & { error?: string };
      if (!res.ok || data.error) {
        setApiError(data.error || `HTTP ${res.status}`);
        return;
      }

      setRunnerResult(data);
      if (mode === 'run_tests' && onAutoGraded) {
        await onAutoGraded(data, code);
      }
    } catch (err) {
      setApiError(err instanceof Error ? err.message : 'שגיאת תקשורת מול שרת ה-GCC');
    } finally {
      setIsRunningCustom(false);
      setIsRunningTests(false);
    }
  };

  return (
    <div className="rounded-2xl border border-emerald-500/30 bg-[#071122] text-slate-100 overflow-hidden shadow-lg">
      {/* Top IDE Bar */}
      <div className="px-4 py-3 bg-[#0B1931] border-b border-slate-800 flex flex-wrap items-center justify-between gap-2">
        <div className="flex items-center gap-2">
          <Code2 className="w-4 h-4 text-emerald-400" />
          <span className="font-bold text-xs sm:text-sm text-white">
            סביבת פיתוח C99 חיה (Technion GCC Sandbox)
          </span>
          <span
            dir="ltr"
            className="hidden md:inline text-[10px] font-mono px-2 py-0.5 rounded bg-emerald-500/15 text-emerald-300 border border-emerald-500/30"
          >
            gcc -std=c99 -O2 -Wall -Wextra -pedantic-errors -lm
          </span>
        </div>

        <div className="flex flex-wrap items-center gap-1.5">
          {exercise?.starter_code && (
            <button
              type="button"
              onClick={() => onChangeCode(exercise.starter_code ?? '')}
              className="inline-flex items-center gap-1 px-2.5 py-1.5 rounded-lg text-[11px] font-bold bg-slate-800 hover:bg-slate-700 text-slate-200 border border-slate-700 transition-colors cursor-pointer"
            >
              <RotateCcw className="w-3.5 h-3.5" />
              <span>איפוס לקוד התחלתי</span>
            </button>
          )}
          <button
            type="button"
            onClick={() => onChangeCode(STANDARD_C99_TEMPLATE)}
            className="inline-flex items-center gap-1 px-2.5 py-1.5 rounded-lg text-[11px] font-bold bg-slate-800 hover:bg-slate-700 text-cyan-200 border border-slate-700 transition-colors cursor-pointer"
          >
            <FileCode2 className="w-3.5 h-3.5" />
            <span>טען תבנית C99 תקנית</span>
          </button>
        </div>
      </div>

      {/* Line-numbered Code Editor (Strict LTR) */}
      <div className="relative flex bg-[#060E1C] border-b border-slate-800" dir="ltr">
        <div
          ref={gutterRef}
          aria-hidden
          className="select-none w-12 py-4 pr-3 pl-2 text-right font-mono text-xs leading-6 text-slate-500 bg-[#081224] border-r border-slate-800/90 overflow-hidden shrink-0 max-h-[380px]"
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
          rows={15}
          placeholder={`#include <stdio.h>\n\nint main(void) {\n    /* Write your C99 solution here */\n    return 0;\n}`}
          className="w-full h-[380px] resize-y py-4 px-4 font-mono text-[13px] leading-6 bg-transparent text-emerald-100 placeholder:text-slate-600 focus:outline-none tab-size-4"
        />
      </div>

      {/* Action Controls + Custom Stdin */}
      <div className="p-4 bg-[#0A162B] space-y-3">
        <div className="grid grid-cols-1 lg:grid-cols-3 gap-3 items-end">
          <div className="lg:col-span-2 space-y-1">
            <label className="text-[11px] font-bold text-slate-300 flex items-center justify-between">
              <span>קלט חופשי להרצה (Custom stdin):</span>
              <span className="font-mono text-slate-500" dir="ltr">
                Timeout: 3000ms
              </span>
            </label>
            <textarea
              dir="ltr"
              value={customStdin}
              onChange={(e) => setCustomStdin(e.target.value)}
              rows={2}
              placeholder="48 18"
              className="w-full rounded-xl px-3 py-2 font-mono text-xs bg-[#060E1C] border border-slate-700/80 text-cyan-100 placeholder:text-slate-600 focus:outline-none focus:ring-2 focus:ring-cyan-400/40"
            />
          </div>

          <div className="flex flex-col sm:flex-row lg:flex-col gap-2">
            <button
              type="button"
              disabled={isRunningCustom || isRunningTests || !code.trim()}
              onClick={() => void executeRunner('run_custom')}
              className="inline-flex items-center justify-center gap-2 px-4 py-2.5 rounded-xl text-xs font-extrabold bg-cyan-500 hover:bg-cyan-400 text-slate-950 transition-colors disabled:opacity-50 cursor-pointer"
            >
              {isRunningCustom ? (
                <Loader2 className="w-4 h-4 animate-spin" />
              ) : (
                <Play className="w-4 h-4 fill-slate-950" />
              )}
              <span>▶ הרץ קוד (Custom Input)</span>
            </button>

            {hasTests && (
              <button
                type="button"
                disabled={isRunningCustom || isRunningTests || !code.trim()}
                onClick={() => void executeRunner('run_tests')}
                className="inline-flex items-center justify-center gap-2 px-4 py-2.5 rounded-xl text-xs font-extrabold bg-gradient-to-l from-emerald-400 to-teal-500 hover:from-emerald-300 hover:to-teal-400 text-slate-950 shadow-md shadow-emerald-500/20 transition-colors disabled:opacity-50 cursor-pointer"
              >
                {isRunningTests ? (
                  <Loader2 className="w-4 h-4 animate-spin" />
                ) : (
                  <ShieldCheck className="w-4 h-4" />
                )}
                <span>✓ הגש לבדיקת טסטים (Auto-Grader)</span>
              </button>
            )}
          </div>
        </div>

        {/* API Error */}
        {apiError && (
          <div className="rounded-xl border border-rose-500/40 bg-rose-500/15 px-3.5 py-2.5 text-xs text-rose-200">
            {apiError}
          </div>
        )}

        {/* Terminal & Auto-Grader Output */}
        {runnerResult && (
          <div className="space-y-3 pt-2 border-t border-slate-800">
            {/* Compiler Status Banner */}
            <div
              className={`rounded-xl border px-3.5 py-2.5 flex flex-wrap items-center justify-between gap-2 text-xs ${
                runnerResult.compileSuccess
                  ? 'border-emerald-500/35 bg-emerald-500/10 text-emerald-200'
                  : 'border-rose-500/40 bg-rose-500/15 text-rose-200'
              }`}
            >
              <div className="flex items-center gap-2 font-bold">
                <Terminal className="w-4 h-4" />
                <span>
                  {runnerResult.compileSuccess
                    ? 'קומפילציית GCC הצליחה (0 שגיאות)'
                    : 'שגיאת קומפילציה ב-GCC — תקן את השגיאות להלן'}
                </span>
              </div>
              <span className="font-mono text-[11px] opacity-85" dir="ltr">
                compile: {runnerResult.compileTimeMs}ms
                {typeof runnerResult.executionTimeMs === 'number'
                  ? ` · run: ${runnerResult.executionTimeMs}ms`
                  : ''}
              </span>
            </div>

            {/* GCC Warnings / Errors */}
            {runnerResult.compilerOutput && (
              <div className="rounded-xl border border-amber-500/30 bg-[#050B16] p-3">
                <div className="text-[11px] font-bold text-amber-300 mb-1.5">
                  פלט מהדר GCC (Warnings / Errors):
                </div>
                <pre
                  dir="ltr"
                  className="text-left font-mono text-xs text-amber-100 whitespace-pre-wrap overflow-x-auto"
                >
                  {runnerResult.compilerOutput}
                </pre>
              </div>
            )}

            {/* Custom Run Output */}
            {runnerResult.mode === 'run_custom' && runnerResult.compileSuccess && (
              <div className="rounded-xl border border-slate-700/80 bg-[#050B16] p-3.5 space-y-2">
                <div className="flex items-center justify-between text-[11px] text-slate-400">
                  <span className="font-bold text-cyan-300">פלט תוכנית (stdout):</span>
                  <span className="font-mono" dir="ltr">
                    exitCode={String(runnerResult.exitCode ?? '?')} · {runnerResult.executionTimeMs}ms
                  </span>
                </div>
                <pre
                  dir="ltr"
                  className="text-left font-mono text-xs text-slate-100 whitespace-pre-wrap overflow-x-auto min-h-[28px]"
                >
                  {runnerResult.stdout || '(פלט ריק)'}
                </pre>
                {runnerResult.stderr && (
                  <div className="pt-2 border-t border-slate-800">
                    <div className="text-[11px] font-bold text-rose-300 mb-1">stderr:</div>
                    <pre
                      dir="ltr"
                      className="text-left font-mono text-xs text-rose-200 whitespace-pre-wrap"
                    >
                      {runnerResult.stderr}
                    </pre>
                  </div>
                )}
              </div>
            )}

            {/* Auto-Grader Test Matrix */}
            {runnerResult.mode === 'run_tests' && runnerResult.testResults && (
              <div className="space-y-2.5">
                <div
                  className={`rounded-xl border p-3.5 flex flex-wrap items-center justify-between gap-2 ${
                    runnerResult.passed
                      ? 'border-emerald-500/50 bg-emerald-500/15'
                      : 'border-amber-500/40 bg-amber-500/10'
                  }`}
                >
                  <div className="flex items-center gap-2">
                    {runnerResult.passed ? (
                      <CheckCircle2 className="w-5 h-5 text-emerald-400" />
                    ) : (
                      <XCircle className="w-5 h-5 text-amber-400" />
                    )}
                    <div>
                      <div className="font-extrabold text-sm text-white">
                        תוצאת Auto-Grader: {runnerResult.passedCount}/{runnerResult.totalCount}{' '}
                        טסטים עברו ({runnerResult.score}/100)
                      </div>
                      <div className="text-[11px] text-slate-300">
                        {runnerResult.passed
                          ? 'כל הטסטים עברו ב-100%! ההגשה נשמרה ב-ee_submissions וה-Tier המתאים סומן אוטומטית כהושלם.'
                          : 'ההגשה נשמרה בהיסטוריה. בדוק את טבלת ההשוואה למטה ותקן את מקרי הקצה.'}
                      </div>
                    </div>
                  </div>
                  <span className="font-mono text-xl font-black text-white">
                    {runnerResult.score}%
                  </span>
                </div>

                {runnerResult.testResults.length > 0 && (
                  <div className="overflow-x-auto rounded-xl border border-slate-800">
                    <table className="w-full text-xs text-right">
                      <thead className="bg-[#081224] text-slate-400 border-b border-slate-800">
                        <tr>
                          <th className="px-3 py-2">#</th>
                          <th className="px-3 py-2">סטטוס</th>
                          <th className="px-3 py-2">קלט (stdin)</th>
                          <th className="px-3 py-2">פלט מצופה</th>
                          <th className="px-3 py-2">פלט בפועל</th>
                          <th className="px-3 py-2">זמן</th>
                        </tr>
                      </thead>
                      <tbody className="divide-y divide-slate-800/80 bg-[#050B16]">
                        {runnerResult.testResults.map((tr) => (
                          <tr
                            key={tr.index}
                            className={tr.passed ? 'bg-emerald-500/[0.04]' : 'bg-rose-500/[0.07]'}
                          >
                            <td className="px-3 py-2 font-mono text-slate-300">
                              #{tr.index}
                              {tr.isHidden && (
                                <span className="mr-1 text-[10px] px-1.5 py-0.5 rounded bg-violet-500/20 text-violet-300">
                                  נסתר
                                </span>
                              )}
                            </td>
                            <td className="px-3 py-2">
                              {tr.passed ? (
                                <span className="inline-flex items-center gap-1 font-bold text-emerald-400">
                                  <CheckCircle2 className="w-3.5 h-3.5" />
                                  עבר
                                </span>
                              ) : (
                                <span className="inline-flex items-center gap-1 font-bold text-rose-400">
                                  <XCircle className="w-3.5 h-3.5" />
                                  {tr.timedOut ? 'Timeout' : 'נכשל'}
                                </span>
                              )}
                            </td>
                            <td className="px-3 py-2 font-mono text-slate-200" dir="ltr">
                              <pre className="whitespace-pre-wrap text-[11px]">{tr.stdin}</pre>
                            </td>
                            <td className="px-3 py-2 font-mono text-emerald-200" dir="ltr">
                              <pre className="whitespace-pre-wrap text-[11px]">
                                {tr.expected_stdout}
                              </pre>
                            </td>
                            <td
                              className={`px-3 py-2 font-mono ${tr.passed ? 'text-emerald-200' : 'text-rose-200'}`}
                              dir="ltr"
                            >
                              <pre className="whitespace-pre-wrap text-[11px]">
                                {tr.actual_stdout || tr.stderr || '(ריק)'}
                              </pre>
                            </td>
                            <td className="px-3 py-2 font-mono text-slate-400" dir="ltr">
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
