import { NextResponse } from 'next/server';
import { loadLocalCurriculumLock } from '@/lib/data/curriculumServer';
import { gradeAcademicSubmissionDeterministic } from '@/lib/engine/academicGrader';
import type { EEExercise, GradeSubmissionResponse } from '@/types/curriculum';

export const runtime = 'nodejs';
export const dynamic = 'force-dynamic';

interface GradeRequestBody {
  exerciseId?: string;
  exercise?: EEExercise;
  answerMd?: string;
  studentAnswerMd?: string;
  selectedOptionId?: string;
}

async function tryOptionalLLMGrading(
  exercise: EEExercise,
  answerMd: string
): Promise<GradeSubmissionResponse | null> {
  const apiKey = process.env.OPENAI_API_KEY;
  if (!apiKey || exercise.exercise_type === 'multiple_choice') return null;

  const baseUrl = (process.env.OPENAI_BASE_URL || 'https://api.openai.com/v1').replace(/\/$/, '');
  const model = process.env.OPENAI_GRADING_MODEL || 'gpt-4o-mini';

  try {
    const controller = new AbortController();
    const timeout = setTimeout(() => controller.abort(), 12000);

    const res = await fetch(`${baseUrl}/chat/completions`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        Authorization: `Bearer ${apiKey}`,
      },
      signal: controller.signal,
      body: JSON.stringify({
        model,
        temperature: 0.1,
        response_format: { type: 'json_object' },
        messages: [
          {
            role: 'system',
            content:
              'You are a strict Technion Viterbi EE teaching assistant grading a student math/physics solution in Hebrew. Return strictly JSON with keys: score (0-100 number), passed (boolean, score>=75), strengths (string[] in Hebrew), improvements (string[] in Hebrew), rubricBreakdown (array of {criterion, weight, earned, status: "met"|"partial"|"missing", evidence}), feedbackMd (Hebrew Markdown + KaTeX summary).',
          },
          {
            role: 'user',
            content: JSON.stringify({
              exerciseTitle: exercise.title,
              exerciseType: exercise.exercise_type,
              promptMd: exercise.prompt_md,
              gradingRubric: exercise.grading_rubric,
              officialSolutionMd: exercise.official_solution_md,
              studentAnswerMd: answerMd,
            }),
          },
        ],
      }),
    });

    clearTimeout(timeout);
    if (!res.ok) return null;

    const json = (await res.json()) as {
      choices?: Array<{ message?: { content?: string } }>;
    };
    const content = json.choices?.[0]?.message?.content;
    if (!content) return null;

    const parsed = JSON.parse(content) as Partial<GradeSubmissionResponse>;
    if (typeof parsed.score !== 'number' || !Array.isArray(parsed.rubricBreakdown)) {
      return null;
    }

    const score = Math.max(0, Math.min(100, Math.round(parsed.score)));
    return {
      score,
      passed: score >= 75,
      engineMode: 'llm_hybrid',
      strengths: Array.isArray(parsed.strengths) ? parsed.strengths : [],
      improvements: Array.isArray(parsed.improvements) ? parsed.improvements : [],
      rubricBreakdown: parsed.rubricBreakdown,
      feedbackMd:
        typeof parsed.feedbackMd === 'string' && parsed.feedbackMd.trim()
          ? parsed.feedbackMd
          : `**ציון הערכה אקדמית: ${score}/100**`,
    };
  } catch {
    return null;
  }
}

export async function POST(request: Request) {
  let body: GradeRequestBody;
  try {
    body = (await request.json()) as GradeRequestBody;
  } catch {
    return NextResponse.json({ error: 'Invalid JSON request body' }, { status: 400 });
  }

  let exercise: EEExercise | undefined = body.exercise;
  if (!exercise && body.exerciseId) {
    const dataset = loadLocalCurriculumLock();
    exercise = dataset.exercises.find((e) => e.id === body.exerciseId);
  }

  if (!exercise) {
    return NextResponse.json(
      { error: 'לא נמצא תרגיל מתאים לבדיקה (exerciseId חסר או שגוי).' },
      { status: 404 }
    );
  }

  const answerMd =
    typeof body.answerMd === 'string'
      ? body.answerMd
      : typeof body.studentAnswerMd === 'string'
        ? body.studentAnswerMd
        : '';
  const selectedOptionId =
    typeof body.selectedOptionId === 'string' ? body.selectedOptionId : undefined;

  // Try optional LLM grader first when explicitly configured; always fall back seamlessly to deterministic rubric engine
  const llmResult = await tryOptionalLLMGrading(exercise, answerMd);
  if (llmResult) {
    return NextResponse.json(llmResult, { status: 200 });
  }

  const result = gradeAcademicSubmissionDeterministic({
    exercise,
    answerMd,
    selectedOptionId,
  });

  return NextResponse.json(result, { status: 200 });
}
