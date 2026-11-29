import React, { Suspense } from 'react';
import { DashboardClient } from '@/components/dashboard/DashboardClient';

export default function HomePage() {
  return (
    <Suspense
      fallback={
        <div className="min-h-[50vh] flex items-center justify-center text-sm text-slate-500">
          טוען את הקורסים והשיעורים שלך...
        </div>
      }
    >
      <DashboardClient />
    </Suspense>
  );
}
