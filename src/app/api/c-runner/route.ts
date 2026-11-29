import fs from 'node:fs/promises';
import os from 'node:os';
import path from 'node:path';
import { spawn } from 'node:child_process';
import { NextResponse } from 'next/server';
import { loadLocalCurriculumLock } from '@/lib/data/curriculumServer';
import type { CRunnerResponse, CRunnerTestResult, ExerciseTestCase } from '@/types/curriculum';

export const runtime = 'nodejs';
export const dynamic = 'force-dynamic';

const MAX_CODE_BYTES = 64 * 1024; // 64 KB source cap
const MAX_OUTPUT_BYTES = 64 * 1024; // 64 KB stdout/stderr cap per run
const COMPILE_TIMEOUT_MS = 6000;
const EXEC_TIMEOUT_MS = 3000;

interface SpawnResult {
  stdout: string;
  stderr: string;
  exitCode: number | null;
  timedOut: boolean;
  elapsedMs: number;
}

function runBoundedProcess(
  command: string,
  args: string[],
  options: { cwd: string; stdin?: string; timeoutMs: number }
): Promise<SpawnResult> {
  return new Promise((resolve) => {
    const started = performance.now();
    let stdout = '';
    let stderr = '';
    let stdoutTruncated = false;
    let stderrTruncated = false;
    let timedOut = false;
    let settled = false;

    const child = spawn(command, args, {
      cwd: options.cwd,
      env: {
        PATH: '/usr/local/bin:/usr/bin:/bin',
        LC_ALL: 'C',
        NODE_ENV: 'production',
      },
      stdio: ['pipe', 'pipe', 'pipe'],
    });

    const timer = setTimeout(() => {
      timedOut = true;
      try {
        child.kill('SIGKILL');
      } catch {
        // ignore
      }
    }, options.timeoutMs);

    child.stdout.on('data', (chunk: Buffer) => {
      if (stdout.length < MAX_OUTPUT_BYTES) {
        stdout += chunk.toString('utf-8');
        if (stdout.length > MAX_OUTPUT_BYTES) {
          stdout = stdout.slice(0, MAX_OUTPUT_BYTES);
          stdoutTruncated = true;
        }
      } else {
        stdoutTruncated = true;
      }
    });

    child.stderr.on('data', (chunk: Buffer) => {
      if (stderr.length < MAX_OUTPUT_BYTES) {
        stderr += chunk.toString('utf-8');
        if (stderr.length > MAX_OUTPUT_BYTES) {
          stderr = stderr.slice(0, MAX_OUTPUT_BYTES);
          stderrTruncated = true;
        }
      } else {
        stderrTruncated = true;
      }
    });

    child.on('error', (err) => {
      if (settled) return;
      settled = true;
      clearTimeout(timer);
      resolve({
        stdout,
        stderr: `${stderr}\nProcess spawn error: ${err.message}`.trim(),
        exitCode: -1,
        timedOut,
        elapsedMs: Math.round(performance.now() - started),
      });
    });

    child.on('close', (code) => {
      if (settled) return;
      settled = true;
      clearTimeout(timer);
      if (stdoutTruncated) stdout += '\n[...output truncated at 64KB limit...]';
      if (stderrTruncated) stderr += '\n[...stderr truncated at 64KB limit...]';
      resolve({
        stdout,
        stderr,
        exitCode: code,
        timedOut,
        elapsedMs: Math.round(performance.now() - started),
      });
    });

    if (options.stdin !== undefined) {
      child.stdin.on('error', () => {
        // Ignore EPIPE when program exits before reading all stdin
      });
      child.stdin.end(options.stdin);
    } else {
      child.stdin.end();
    }
  });
}

function normalizeOutput(text: string): string {
  return text
    .replace(/\r\n/g, '\n')
    .split('\n')
    .map((line) => line.replace(/[ \t]+$/g, ''))
    .join('\n')
    .trimEnd();
}

interface CRunnerRequestBody {
  code?: string;
  mode?: 'run_custom' | 'run_tests';
  customStdin?: string;
  exerciseId?: string;
  testCases?: ExerciseTestCase[];
}

export async function POST(request: Request) {
  let body: CRunnerRequestBody;
  try {
    body = (await request.json()) as CRunnerRequestBody;
  } catch {
    return NextResponse.json({ error: 'Invalid JSON request body' }, { status: 400 });
  }

  const code = typeof body.code === 'string' ? body.code : '';
  const mode: 'run_custom' | 'run_tests' = body.mode === 'run_tests' ? 'run_tests' : 'run_custom';

  if (!code.trim()) {
    return NextResponse.json(
      { error: 'קוד המקור ריק — יש לכתוב תוכנית C99 לפני הקומפילציה.' },
      { status: 400 }
    );
  }

  if (Buffer.byteLength(code, 'utf-8') > MAX_CODE_BYTES) {
    return NextResponse.json(
      { error: 'קוד המקור חורג ממגבלת 64KB.' },
      { status: 400 }
    );
  }

  // Resolve test cases when in run_tests mode
  let resolvedTests: ExerciseTestCase[] = Array.isArray(body.testCases) ? body.testCases : [];
  if (mode === 'run_tests' && resolvedTests.length === 0 && body.exerciseId) {
    const dataset = loadLocalCurriculumLock();
    const exercise = dataset.exercises.find((e) => e.id === body.exerciseId);
    if (exercise?.test_cases_json && exercise.test_cases_json.length > 0) {
      resolvedTests = exercise.test_cases_json;
    }
  }

  if (mode === 'run_tests' && resolvedTests.length === 0) {
    return NextResponse.json(
      { error: 'לא נמצאו מקרי בדיקה (test_cases_json) עבור תרגיל זה.' },
      { status: 400 }
    );
  }

  // Create isolated temporary working directory inside /tmp
  const tmpDir = await fs.mkdtemp(path.join(os.tmpdir(), 'ee-c-runner-'));
  const sourcePath = path.join(tmpDir, 'main.c');
  const binaryPath = path.join(tmpDir, 'main');

  try {
    await fs.writeFile(sourcePath, code, 'utf-8');

    // Step 1: Compile with strict Technion C99 flags + math library
    const compileResult = await runBoundedProcess(
      'gcc',
      [
        '-std=c99',
        '-O2',
        '-Wall',
        '-Wextra',
        '-pedantic-errors',
        sourcePath,
        '-o',
        binaryPath,
        '-lm',
      ],
      { cwd: tmpDir, timeoutMs: COMPILE_TIMEOUT_MS }
    );

    const sanitizedCompilerOut = [compileResult.stdout, compileResult.stderr]
      .filter(Boolean)
      .join('\n')
      .replaceAll(sourcePath, 'main.c')
      .trim();

    if (compileResult.exitCode !== 0 || compileResult.timedOut) {
      const response: CRunnerResponse = {
        mode,
        compileSuccess: false,
        compilerOutput: compileResult.timedOut
          ? 'שגיאה: הקומפילציה חרגה ממגבלת הזמן (6000ms).'
          : sanitizedCompilerOut || 'שגיאת קומפילציה ב-gcc.',
        compileTimeMs: compileResult.elapsedMs,
        ...(mode === 'run_tests'
          ? {
              testResults: [],
              passedCount: 0,
              totalCount: resolvedTests.length,
              score: 0,
              passed: false,
            }
          : {}),
      };
      return NextResponse.json(response, { status: 200 });
    }

    // Step 2A: Custom stdin execution
    if (mode === 'run_custom') {
      const runResult = await runBoundedProcess(binaryPath, [], {
        cwd: tmpDir,
        stdin: typeof body.customStdin === 'string' ? body.customStdin : '',
        timeoutMs: EXEC_TIMEOUT_MS,
      });

      const response: CRunnerResponse = {
        mode: 'run_custom',
        compileSuccess: true,
        compilerOutput: sanitizedCompilerOut,
        compileTimeMs: compileResult.elapsedMs,
        stdout: runResult.stdout,
        stderr: runResult.timedOut
          ? `${runResult.stderr}\n⏱️ Time Limit Exceeded (${EXEC_TIMEOUT_MS}ms) — בדוק לולאות אינסופיות או רקורסיה ללא תנאי עצירה.`.trim()
          : runResult.stderr,
        exitCode: runResult.exitCode,
        timedOut: runResult.timedOut,
        executionTimeMs: runResult.elapsedMs,
      };
      return NextResponse.json(response, { status: 200 });
    }

    // Step 2B: Auto-Grader Test Suite Execution
    const testResults: CRunnerTestResult[] = [];
    let passedCount = 0;

    for (let i = 0; i < resolvedTests.length; i++) {
      const tc = resolvedTests[i];
      const stdinStr = tc.stdin ?? tc.input ?? '';
      const expectedStr = tc.expected_stdout ?? tc.expected_output ?? '';
      const isHidden = Boolean(tc.is_hidden);

      const runResult = await runBoundedProcess(binaryPath, [], {
        cwd: tmpDir,
        stdin: stdinStr,
        timeoutMs: EXEC_TIMEOUT_MS,
      });

      const normalizedActual = normalizeOutput(runResult.stdout);
      const normalizedExpected = normalizeOutput(expectedStr);
      const isPass =
        !runResult.timedOut &&
        runResult.exitCode === 0 &&
        normalizedActual === normalizedExpected;

      if (isPass) passedCount += 1;

      testResults.push({
        index: i + 1,
        passed: isPass,
        stdin: stdinStr,
        expected_stdout: expectedStr,
        actual_stdout: runResult.stdout,
        stderr: runResult.timedOut
          ? `Time Limit Exceeded (${EXEC_TIMEOUT_MS}ms)`
          : runResult.stderr,
        exitCode: runResult.exitCode,
        timedOut: runResult.timedOut,
        executionTimeMs: runResult.elapsedMs,
        isHidden,
      });
    }

    const totalCount = testResults.length;
    const score = totalCount > 0 ? Math.round((passedCount / totalCount) * 100) : 0;

    const response: CRunnerResponse = {
      mode: 'run_tests',
      compileSuccess: true,
      compilerOutput: sanitizedCompilerOut,
      compileTimeMs: compileResult.elapsedMs,
      testResults,
      passedCount,
      totalCount,
      score,
      passed: passedCount === totalCount && totalCount > 0,
    };

    return NextResponse.json(response, { status: 200 });
  } catch (err) {
    return NextResponse.json(
      {
        error: 'תקלה פנימית בהרצת מהדר ה-C',
        detail: err instanceof Error ? err.message : String(err),
      },
      { status: 500 }
    );
  } finally {
    // Guaranteed cleanup of isolated temp directory
    await fs.rm(tmpDir, { recursive: true, force: true }).catch(() => {
      // ignore cleanup errors
    });
  }
}
