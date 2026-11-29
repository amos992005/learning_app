import { isStaticRuntime } from '@/lib/runtime/env';
import type {
  CRunnerResponse,
  CRunnerTestResult,
  ExerciseTestCase,
} from '@/types/curriculum';

export interface ClientCRunnerRequest {
  code: string;
  mode: 'run_custom' | 'run_tests';
  customStdin?: string;
  exerciseId?: string;
  testCases?: ExerciseTestCase[];
}

export type CRunnerBackend = 'local_gcc' | 'wandbox_gcc' | 'offline_analyzer';

export interface ClientCRunnerResponse extends CRunnerResponse {
  backend: CRunnerBackend;
  compilerName?: string;
}

const WANDBOX_ENDPOINT = 'https://wandbox.org/api/compile.json';
const WANDBOX_CANDIDATE_COMPILERS = ['gcc-head-c', 'gcc-13.2.0-c', 'gcc-12.3.0-c', 'gcc-head'];
const TECHNION_C99_RAW_OPTIONS = [
  '-std=c99',
  '-O2',
  '-Wall',
  '-Wextra',
  '-pedantic-errors',
  '-lm',
].join('\n');

let preferredWandboxCompiler: string | null = null;

function normalizeOutput(s: string): string {
  return s
    .replace(/\r\n/g, '\n')
    .split('\n')
    .map((line) => line.replace(/[ \t]+$/g, ''))
    .join('\n')
    .trim();
}

interface WandboxRawResponse {
  status?: string;
  signal?: string;
  compiler_output?: string;
  compiler_error?: string;
  compiler_message?: string;
  program_output?: string;
  program_error?: string;
  program_message?: string;
  error?: string;
}

async function callWandboxOnce(params: {
  compiler: string;
  code: string;
  stdin: string;
  timeoutMs?: number;
}): Promise<{
  ok: boolean;
  compilerRejected?: boolean;
  data?: WandboxRawResponse;
  elapsedMs: number;
  errorMsg?: string;
}> {
  const startedAt = performance.now();
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), params.timeoutMs ?? 15000);

  try {
    const res = await fetch(WANDBOX_ENDPOINT, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      signal: controller.signal,
      body: JSON.stringify({
        compiler: params.compiler,
        code: params.code,
        stdin: params.stdin,
        'compiler-option-raw': TECHNION_C99_RAW_OPTIONS,
        save: false,
      }),
    });
    clearTimeout(timer);
    const elapsedMs = Math.round(performance.now() - startedAt);

    if (res.status === 400 || res.status === 404) {
      return { ok: false, compilerRejected: true, elapsedMs };
    }
    if (!res.ok) {
      return { ok: false, elapsedMs, errorMsg: `Wandbox HTTP ${res.status}` };
    }

    const data = (await res.json()) as WandboxRawResponse;
    if (data.error && /compiler/i.test(data.error)) {
      return { ok: false, compilerRejected: true, elapsedMs, errorMsg: data.error };
    }

    return { ok: true, data, elapsedMs };
  } catch (err) {
    clearTimeout(timer);
    const elapsedMs = Math.round(performance.now() - startedAt);
    return {
      ok: false,
      elapsedMs,
      errorMsg: err instanceof Error ? err.message : 'Network error calling Wandbox',
    };
  }
}

async function invokeWandbox(
  code: string,
  stdin: string
): Promise<{
  ok: boolean;
  compiler?: string;
  data?: WandboxRawResponse;
  elapsedMs: number;
  errorMsg?: string;
}> {
  const order = preferredWandboxCompiler
    ? [
        preferredWandboxCompiler,
        ...WANDBOX_CANDIDATE_COMPILERS.filter((c) => c !== preferredWandboxCompiler),
      ]
    : WANDBOX_CANDIDATE_COMPILERS;

  let lastErr = 'Wandbox GCC API לא זמין כרגע';
  let totalElapsed = 0;

  for (const compiler of order) {
    const attempt = await callWandboxOnce({ compiler, code, stdin });
    totalElapsed = attempt.elapsedMs;
    if (attempt.ok && attempt.data) {
      preferredWandboxCompiler = compiler;
      return {
        ok: true,
        compiler,
        data: attempt.data,
        elapsedMs: attempt.elapsedMs,
      };
    }
    if (attempt.errorMsg) lastErr = attempt.errorMsg;
    if (!attempt.compilerRejected) {
      // Network/CORS/offline error — no need to retry other compiler IDs
      break;
    }
  }

  return { ok: false, elapsedMs: totalElapsed, errorMsg: lastErr };
}

function isWandboxCompileFailure(raw: WandboxRawResponse): boolean {
  const compErr = (raw.compiler_error || raw.compiler_message || '').trim();
  const hasOutput = Boolean((raw.program_output || raw.program_message || '').length > 0);
  const statusNum = raw.status !== undefined ? Number(raw.status) : 0;

  if (/\berror:|fatal error:|undefined reference to/i.test(compErr)) {
    return true;
  }
  // If compiler produced error output and program never produced output and exit != 0
  if (compErr.length > 0 && !hasOutput && !raw.program_error && statusNum !== 0 && !raw.signal) {
    return true;
  }
  return false;
}

/**
 * Smart offline / network-blocked fallback analyzer for C99 code.
 * Never fabricates a false pass; instead runs honest static syntax & memory diagnostics
 * so the student still receives actionable Technion C99 feedback offline.
 */
function buildOfflineFallbackResponse(
  req: ClientCRunnerRequest,
  networkReason: string
): ClientCRunnerResponse {
  const issues: string[] = [];
  const src = req.code || '';

  if (!/#include\s*<stdio\.h>/.test(src)) {
    issues.push('אזהרה: חסר `#include <stdio.h>` עבור פונקציות קלט/פלט (`scanf`/`printf`).');
  }
  if (!/\bint\s+main\s*\(/.test(src)) {
    issues.push('שגיאה מבנית: לא נמצאה פונקציית כניסה תקנית `int main(void)` או `int main(...)`.');
  }

  // Brace / parenthesis balance check (ignoring simple string literals)
  const stripped = src
    .replace(/\/\*[\s\S]*?\*\//g, '')
    .replace(/\/\/[^\n]*/g, '')
    .replace(/"(?:\\.|[^"\\])*"/g, '""')
    .replace(/'(?:\\.|[^'\\])*'/g, "''");

  let braces = 0;
  let parens = 0;
  let brackets = 0;
  for (const ch of stripped) {
    if (ch === '{') braces += 1;
    else if (ch === '}') braces -= 1;
    else if (ch === '(') parens += 1;
    else if (ch === ')') parens -= 1;
    else if (ch === '[') brackets += 1;
    else if (ch === ']') brackets -= 1;
  }
  if (braces !== 0) {
    issues.push(`שגיאת תחביר: סוגריים מסולסלים \`{}\` אינם מאוזנים (הפרש: ${braces}).`);
  }
  if (parens !== 0) {
    issues.push(`שגיאת תחביר: סוגריים עגולים \`()\` אינם מאוזנים (הפרש: ${parens}).`);
  }
  if (brackets !== 0) {
    issues.push(`שגיאת תחביר: סוגריים מרובעים \`[]\` אינם מאוזנים (הפרש: ${brackets}).`);
  }
  if (/\bmalloc\s*\(/.test(stripped) && !/\bfree\s*\(/.test(stripped)) {
    issues.push('אזהרת זיכרון (טכניון): זוהתה הקצאת `malloc` ללא שחרור `free` תואם.');
  }
  if (/\bgets\s*\(/.test(stripped)) {
    issues.push('שגיאת C99: הפונקציה `gets()` מסוכנת והוסרה — השתמש ב-`fgets()`.');
  }

  const headerLine =
    `[Cloud GCC Offline Fallback] שרת הקומפילציה המרוחק (Wandbox GCC) אינו זמין כרגע (${networkReason}).`;
  const diagnosticsBlock =
    issues.length > 0
      ? `בדיקה סטטית מקומית בדפדפן זיהתה את הנקודות הבאות:\n- ${issues.join('\n- ')}`
      : 'בדיקה סטטית מקומית בדפדפן עברה ללא שגיאות מבנה בסיסיות (סוגריים, main ו-headers תקינים).';
  const guidanceLine =
    'להרצה וקומפילציה מלאה של הטסטים: ודא חיבור אינטרנט פתוח אל wandbox.org ולחץ שוב, או הפעל מקומית את שרת Technion EE Prep OS (`npm run start`).';

  const combinedOutput = `${headerLine}\n\n${diagnosticsBlock}\n\n${guidanceLine}`;

  if (req.mode === 'run_tests') {
    const tests = req.testCases ?? [];
    return {
      mode: 'run_tests',
      backend: 'offline_analyzer',
      compilerName: 'Offline C99 Static Analyzer',
      compileSuccess: false,
      compilerOutput: combinedOutput,
      compileTimeMs: 1,
      testResults: [],
      passedCount: 0,
      totalCount: tests.length,
      score: 0,
      passed: false,
    };
  }

  return {
    mode: 'run_custom',
    backend: 'offline_analyzer',
    compilerName: 'Offline C99 Static Analyzer',
    compileSuccess: false,
    compilerOutput: combinedOutput,
    compileTimeMs: 1,
    stdout: '',
    stderr: combinedOutput,
    exitCode: 1,
    timedOut: false,
    executionTimeMs: 0,
  };
}

/**
 * Dual-Mode C99 Compiler & Auto-Grader:
 * 1. When running on a local/preview Node.js server (`!isStaticRuntime()`), tries `/api/c-runner` first.
 * 2. On GitHub Pages (static export) or when `/api/c-runner` is unavailable, compiles and executes live
 *    via Wandbox GCC API (`-std=c99 -O2 -Wall -Wextra -pedantic-errors -lm`) directly from the browser.
 * 3. If offline / Wandbox unreachable, returns honest C99 static diagnostics without crashing.
 */
export async function runC99DualMode(
  req: ClientCRunnerRequest
): Promise<ClientCRunnerResponse> {
  // 1) Try local server GCC sandbox when not explicitly running in static export mode
  if (!isStaticRuntime()) {
    try {
      const res = await fetch('/api/c-runner', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(req),
      });
      if (res.ok) {
        const ct = res.headers.get('content-type') || '';
        if (ct.includes('application/json')) {
          const data = (await res.json()) as CRunnerResponse & { error?: string };
          if (typeof data.compileSuccess === 'boolean' && !data.error) {
            return {
              ...data,
              backend: 'local_gcc',
              compilerName: 'Local GCC Sandbox',
            };
          }
        }
      }
    } catch {
      // Fall through seamlessly to Wandbox Cloud GCC
    }
  }

  // 2) Run via Wandbox GCC Cloud API directly from the browser
  if (req.mode === 'run_custom') {
    const wb = await invokeWandbox(req.code, req.customStdin ?? '');
    if (!wb.ok || !wb.data) {
      return buildOfflineFallbackResponse(req, wb.errorMsg || 'Unreachable');
    }

    const raw = wb.data;
    const compilerOut = (raw.compiler_message || raw.compiler_error || raw.compiler_output || '').trim();
    const compileFailed = isWandboxCompileFailure(raw);
    const timedOut = Boolean(raw.signal && /kill|xcpu|alrm/i.test(raw.signal));

    return {
      mode: 'run_custom',
      backend: 'wandbox_gcc',
      compilerName: `Wandbox (${wb.compiler})`,
      compileSuccess: !compileFailed,
      compilerOutput: compilerOut,
      compileTimeMs: wb.elapsedMs,
      stdout: raw.program_output ?? '',
      stderr: raw.program_error ?? (timedOut ? `Process terminated (${raw.signal})` : ''),
      exitCode: raw.status !== undefined ? Number(raw.status) : null,
      timedOut,
      executionTimeMs: wb.elapsedMs,
    };
  }

  // mode === 'run_tests': execute all test cases against Wandbox GCC
  const testCases = req.testCases ?? [];
  if (testCases.length === 0) {
    return {
      mode: 'run_tests',
      backend: 'wandbox_gcc',
      compilerName: 'Wandbox GCC',
      compileSuccess: true,
      compilerOutput: '',
      compileTimeMs: 0,
      testResults: [],
      passedCount: 0,
      totalCount: 0,
      score: 100,
      passed: true,
    };
  }

  const results: CRunnerTestResult[] = [];
  let firstCompilerOut = '';
  let firstCompileTimeMs = 0;
  let compilerLabel = 'Wandbox GCC';

  for (let i = 0; i < testCases.length; i += 1) {
    const tc = testCases[i];
    const stdin = tc.stdin ?? tc.input ?? '';
    const expected = tc.expected_stdout ?? tc.expected_output ?? '';

    const wb = await invokeWandbox(req.code, stdin);
    if (!wb.ok || !wb.data) {
      if (i === 0) {
        return buildOfflineFallbackResponse(req, wb.errorMsg || 'Unreachable');
      }
      results.push({
        index: i + 1,
        passed: false,
        stdin,
        expected_stdout: expected,
        actual_stdout: '',
        stderr: wb.errorMsg || 'Wandbox request failed',
        exitCode: null,
        timedOut: false,
        executionTimeMs: wb.elapsedMs,
        isHidden: Boolean(tc.is_hidden),
      });
      continue;
    }

    const raw = wb.data;
    const compOut = (raw.compiler_message || raw.compiler_error || raw.compiler_output || '').trim();
    if (i === 0) {
      firstCompilerOut = compOut;
      firstCompileTimeMs = wb.elapsedMs;
      compilerLabel = `Wandbox (${wb.compiler})`;
      if (isWandboxCompileFailure(raw)) {
        return {
          mode: 'run_tests',
          backend: 'wandbox_gcc',
          compilerName: compilerLabel,
          compileSuccess: false,
          compilerOutput: compOut || 'GCC compilation failed',
          compileTimeMs: wb.elapsedMs,
          testResults: [],
          passedCount: 0,
          totalCount: testCases.length,
          score: 0,
          passed: false,
        };
      }
    }

    const actualStdout = raw.program_output ?? '';
    const actualStderr = raw.program_error ?? '';
    const exitCode = raw.status !== undefined ? Number(raw.status) : null;
    const timedOut = Boolean(raw.signal && /kill|xcpu|alrm/i.test(raw.signal));
    const passed =
      !timedOut &&
      exitCode === 0 &&
      normalizeOutput(actualStdout) === normalizeOutput(expected);

    results.push({
      index: i + 1,
      passed,
      stdin,
      expected_stdout: expected,
      actual_stdout: actualStdout,
      stderr: actualStderr || (timedOut ? `Timeout / ${raw.signal}` : ''),
      exitCode,
      timedOut,
      executionTimeMs: wb.elapsedMs,
      isHidden: Boolean(tc.is_hidden),
    });
  }

  const passedCount = results.filter((r) => r.passed).length;
  const totalCount = results.length;
  const score = totalCount > 0 ? Math.round((passedCount / totalCount) * 100) : 0;

  return {
    mode: 'run_tests',
    backend: 'wandbox_gcc',
    compilerName: compilerLabel,
    compileSuccess: true,
    compilerOutput: firstCompilerOut,
    compileTimeMs: firstCompileTimeMs,
    testResults: results,
    passedCount,
    totalCount,
    score,
    passed: totalCount > 0 && passedCount === totalCount,
  };
}
