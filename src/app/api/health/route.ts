import { NextResponse } from 'next/server';

export async function GET() {
  return NextResponse.json({
    ok: true,
    service: 'technion-ee-prep-os',
    sprint: 2,
    timestamp: new Date().toISOString(),
  });
}
