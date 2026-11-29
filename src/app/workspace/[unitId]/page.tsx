import React from 'react';
import { UnitWorkspace } from '@/components/workspace/UnitWorkspace';

interface WorkspacePageProps {
  params: Promise<{ unitId: string }>;
  searchParams: Promise<{ resume?: string }>;
}

export default async function WorkspacePage({ params, searchParams }: WorkspacePageProps) {
  const { unitId } = await params;
  const query = await searchParams;
  const decodedId = decodeURIComponent(unitId);

  return <UnitWorkspace unitId={decodedId} isResumeQuery={query.resume === '1'} />;
}
