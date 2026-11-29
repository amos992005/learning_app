import { NextResponse } from 'next/server';

export async function GET() {
  return NextResponse.json({
    ok: true,
    service: 'technion-ee-prep-os',
    sprint: 3,
    timestamp: new Date().toISOString(),
  });
}
