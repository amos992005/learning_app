import { NextResponse } from 'next/server';
import { loadLocalCurriculumLock } from '@/lib/data/curriculumServer';

export async function GET() {
  const ds = loadLocalCurriculumLock();
  return NextResponse.json({
    ok: true,
    service: 'technion-ee-prep-os',
    sprint: 4,
    curriculum: {
      courses: ds.courses.length,
      modules: ds.modules.length,
      dependencies: ds.dependencies.length,
      atomicUnits: ds.atomicUnits.length,
      exercises: ds.exercises.length,
      c99Exercises: ds.exercises.filter((e) => e.exercise_type === 'c_code').length,
    },
    timestamp: new Date().toISOString(),
  });
}
