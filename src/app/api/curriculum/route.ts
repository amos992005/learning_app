import { NextResponse } from 'next/server';
import { loadLocalCurriculumLock } from '@/lib/data/curriculumServer';

export const dynamic = 'force-static';

export async function GET() {
  try {
    const dataset = loadLocalCurriculumLock();
    return NextResponse.json(dataset, {
      status: 200,
      headers: {
        'Cache-Control': 'public, max-age=300, stale-while-revalidate=600',
      },
    });
  } catch (err) {
    return NextResponse.json(
      { error: 'Failed to load curriculum-lock.json', detail: String(err) },
      { status: 500 }
    );
  }
}
