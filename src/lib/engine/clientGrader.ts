import { gradeAcademicSubmissionDeterministic } from '@/lib/grading/academicGrader';
import { isStaticRuntime } from '@/lib/runtime/env';
import type { EEExercise, GradeSubmissionResponse } from '@/types/curriculum';

export interface DualModeGradeRequest {
  exercise: EEExercise;
  answerMd: string;
  selectedOptionId?: string;
}

/**
 * Dual-Mode Technion Academic Grader:
 * - In local/server mode: tries `POST /api/grade-submission` (supports optional LLM hybrid grading).
 * - On GitHub Pages (static export) or if `/api/grade-submission` is unavailable:
 *   executes `gradeAcademicSubmissionDeterministic` directly in the browser with zero backend dependency.
 */
export async function gradeSubmissionDualMode(
  req: DualModeGradeRequest
): Promise<GradeSubmissionResponse> {
  if (!isStaticRuntime()) {
    try {
      const controller = new AbortController();
      const timer = setTimeout(() => controller.abort(), 9000);
      const res = await fetch('/api/grade-submission', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        signal: controller.signal,
        body: JSON.stringify({
          exerciseId: req.exercise.id,
          exercise: req.exercise,
          answerMd: req.answerMd,
          selectedOptionId: req.selectedOptionId,
        }),
      });
      clearTimeout(timer);

      if (res.ok) {
        const contentType = res.headers.get('content-type') || '';
        if (contentType.includes('application/json')) {
          const data = (await res.json()) as GradeSubmissionResponse & { error?: string };
          if (typeof data.score === 'number' && !data.error) {
            return data;
          }
        }
      }
    } catch {
      // Seamlessly fall back to browser-side deterministic rubric grader
    }
  }

  return gradeAcademicSubmissionDeterministic({
    exercise: req.exercise,
    answerMd: req.answerMd,
    selectedOptionId: req.selectedOptionId,
  });
}
