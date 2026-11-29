import type { Metadata } from 'next';
import { ExamSimulatorClient } from '@/components/exam/ExamSimulatorClient';

export const metadata: Metadata = {
  title: 'סימולטור מבחנים | הכנה להנדסת חשמל · הטכניון',
  description:
    'סימולטור מבחנים ותרגול מסכם לסמסטר א׳ בפקולטה להנדסת חשמל בטכניון.',
};

export default function ExamSimulatorPage() {
  return <ExamSimulatorClient />;
}
