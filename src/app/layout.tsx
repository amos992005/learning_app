import type { Metadata, Viewport } from 'next';
import './globals.css';
import { loadLocalCurriculumLock } from '@/lib/data/curriculumServer';
import { LearningOSProvider } from '@/context/LearningOSContext';
import { AppShell } from '@/components/layout/AppShell';
import { withBasePath } from '@/lib/runtime/env';

export const metadata: Metadata = {
  title: 'הכנה להנדסת חשמל · הטכניון — סמסטר א׳',
  description:
    'פלטפורמת למידה מסודרת ובהירה להכנה לסמסטר א׳ בפקולטה להנדסת חשמל בטכניון — שיעורי וידאו, הסברים מאפס, תרגול מדורג וסימולטור מבחנים.',
  referrer: 'strict-origin-when-cross-origin',
  manifest: withBasePath('/manifest.webmanifest'),
  icons: {
    icon: [
      { url: withBasePath('/icons/icon.svg'), type: 'image/svg+xml' },
      { url: withBasePath('/icons/icon-192.png'), sizes: '192x192', type: 'image/png' },
    ],
    apple: withBasePath('/icons/icon-192.png'),
  },
  appleWebApp: {
    capable: true,
    statusBarStyle: 'default',
    title: 'הכנה להנדסת חשמל',
  },
};

export const viewport: Viewport = {
  themeColor: '#F8FAFC',
  width: 'device-width',
  initialScale: 1,
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  const initialDataset = loadLocalCurriculumLock();

  return (
    <html lang="he" dir="rtl" suppressHydrationWarning>
      <head>
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossOrigin="anonymous" />
        <link
          href="https://fonts.googleapis.com/css2?family=Heebo:wght@400;500;600;700;800&family=JetBrains+Mono:wght@400;500;600;700&display=swap"
          rel="stylesheet"
        />
      </head>
      <body className="min-h-screen bg-[#F8FAFC] text-slate-900 antialiased selection:bg-blue-100 selection:text-blue-900">
        <LearningOSProvider initialDataset={initialDataset}>
          <AppShell>{children}</AppShell>
        </LearningOSProvider>
      </body>
    </html>
  );
}
