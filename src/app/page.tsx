import React, { Suspense } from 'react';
import { DashboardClient } from '@/components/dashboard/DashboardClient';

export default function HomePage() {
  return (
    <Suspense
      fallback={
        <div className="min-h-[50vh] flex items-center justify-center text-sm text-slate-500 dark:text-slate-400">
          טוען את לוח הבקרה של Technion EE Prep OS...
        </div>
      }
    >
      <DashboardClient />
    </Suspense>
  );
}
