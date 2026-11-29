import React from 'react';
import { DashboardClient } from '@/components/dashboard/DashboardClient';

interface HomePageProps {
  searchParams: Promise<{ view?: string; course?: string }>;
}

export default async function HomePage({ searchParams }: HomePageProps) {
  const params = await searchParams;
  return (
    <DashboardClient
      initialView={typeof params.view === 'string' ? params.view : undefined}
      initialCourse={typeof params.course === 'string' ? params.course : undefined}
    />
  );
}
