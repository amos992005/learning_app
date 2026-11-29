import React, { Suspense } from 'react';
import { loadLocalCurriculumLock } from '@/lib/data/curriculumServer';
import { UnitWorkspace } from '@/components/workspace/UnitWorkspace';

export const dynamicParams = false;

export async function generateStaticParams(): Promise<Array<{ unitId: string }>> {
  const dataset = loadLocalCurriculumLock();
  return dataset.atomicUnits.map((unit) => ({
    unitId: unit.id,
  }));
}

interface WorkspacePageProps {
  params: Promise<{ unitId: string }>;
}

export default async function WorkspacePage({ params }: WorkspacePageProps) {
  const { unitId } = await params;
  const decodedId = decodeURIComponent(unitId);

  return (
    <Suspense
      fallback={
        <div className="min-h-[50vh] flex items-center justify-center text-sm text-slate-500 dark:text-slate-400">
          טוען את סביבת הלימוד ליחידה {decodedId}...
        </div>
      }
    >
      <UnitWorkspace unitId={decodedId} />
    </Suspense>
  );
}
