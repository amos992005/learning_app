import type { Metadata, Viewport } from 'next';
import './globals.css';
import { loadLocalCurriculumLock } from '@/lib/data/curriculumServer';
import { LearningOSProvider } from '@/context/LearningOSContext';
import { AppShell } from '@/components/layout/AppShell';
import { withBasePath } from '@/lib/runtime/env';

export const metadata: Metadata = {
  title: 'Technion EE Prep OS — פלטפורמת הכנה להנדסת חשמל (ויטרבי)',
  description:
    'מערכת למידה אישית לסמסטר א׳ בהנדסת חשמל בטכניון — מסלול חכם מבוסס DAG, מנוע 1-Click Atomic Resume, KaTeX, סנכרון YouTube ו-Google Drive.',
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
    statusBarStyle: 'black-translucent',
    title: 'EE Prep OS',
  },
};

export const viewport: Viewport = {
  themeColor: '#0B1528',
  width: 'device-width',
  initialScale: 1,
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  const initialDataset = loadLocalCurriculumLock();

  return (
    <html lang="he" dir="rtl" className="dark" suppressHydrationWarning>
      <head>
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossOrigin="anonymous" />
        <link
          href="https://fonts.googleapis.com/css2?family=Heebo:wght@400;500;600;700;800&family=JetBrains+Mono:wght@400;500;600;700&display=swap"
          rel="stylesheet"
        />
      </head>
      <body className="min-h-screen bg-[var(--bg-canvas)] text-slate-900 dark:text-slate-100 antialiased selection:bg-amber-400/30 selection:text-amber-200">
        <LearningOSProvider initialDataset={initialDataset}>
          <AppShell>{children}</AppShell>
        </LearningOSProvider>
      </body>
    </html>
  );
}
