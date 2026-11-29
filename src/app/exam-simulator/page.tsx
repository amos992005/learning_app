import type { Metadata } from 'next';
import { ExamSimulatorClient } from '@/components/exam/ExamSimulatorClient';

export const metadata: Metadata = {
  title: 'סימולטור מבחנים טכניוני | Technion EE Prep OS',
  description:
    'סימולטור מבחנים אמיתי לסמסטר א׳ בפקולטה להנדסת חשמל ויטרבי עם בודק C99 חי, בדיקת הוכחות ועדכון SM-2 SRS.',
};

export default function ExamSimulatorPage() {
  return <ExamSimulatorClient />;
}
