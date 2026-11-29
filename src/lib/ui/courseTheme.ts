export interface CourseVisualMeta {
  code: string;
  shortHe: string;
  accentHex: string;
  badgeClass: string;
  barClass: string;
  borderClass: string;
  glowClass: string;
}

const COURSE_THEMES: Record<string, CourseVisualMeta> = {
  '00000001': {
    code: '00000001',
    shortHe: 'גשר אקדמי',
    accentHex: '#E6B33E',
    badgeClass:
      'bg-amber-500/15 text-amber-700 dark:text-amber-300 border border-amber-500/35',
    barClass: 'bg-gradient-to-l from-amber-400 to-yellow-500',
    borderClass: 'border-amber-500/30',
    glowClass: 'shadow-amber-500/10',
  },
  '01040064': {
    code: '01040064',
    shortHe: 'אלגברה 1מ1',
    accentHex: '#38BDF8',
    badgeClass: 'bg-sky-500/15 text-sky-700 dark:text-sky-300 border border-sky-500/35',
    barClass: 'bg-gradient-to-l from-sky-400 to-blue-500',
    borderClass: 'border-sky-500/30',
    glowClass: 'shadow-sky-500/10',
  },
  '01040012': {
    code: '01040012',
    shortHe: 'חדו״א 1ת׳',
    accentHex: '#A78BFA',
    badgeClass:
      'bg-violet-500/15 text-violet-700 dark:text-violet-300 border border-violet-500/35',
    barClass: 'bg-gradient-to-l from-violet-400 to-indigo-500',
    borderClass: 'border-violet-500/30',
    glowClass: 'shadow-violet-500/10',
  },
  '02340117': {
    code: '02340117',
    shortHe: 'מדמ״ח C',
    accentHex: '#34D399',
    badgeClass:
      'bg-emerald-500/15 text-emerald-700 dark:text-emerald-300 border border-emerald-500/35',
    barClass: 'bg-gradient-to-l from-emerald-400 to-teal-500',
    borderClass: 'border-emerald-500/30',
    glowClass: 'shadow-emerald-500/10',
  },
  '01140071': {
    code: '01140071',
    shortHe: 'פיזיקה 1מ׳',
    accentHex: '#FB7185',
    badgeClass:
      'bg-rose-500/15 text-rose-700 dark:text-rose-300 border border-rose-500/35',
    barClass: 'bg-gradient-to-l from-rose-400 to-orange-400',
    borderClass: 'border-rose-500/30',
    glowClass: 'shadow-rose-500/10',
  },
};

const DEFAULT_THEME: CourseVisualMeta = {
  code: 'ROADMAP',
  shortHe: 'סמסטר ב׳',
  accentHex: '#94A3B8',
  badgeClass:
    'bg-slate-500/15 text-slate-600 dark:text-slate-300 border border-slate-500/30',
  barClass: 'bg-slate-400',
  borderClass: 'border-slate-500/25',
  glowClass: '',
};

export function getCourseVisual(courseId: string): CourseVisualMeta {
  return COURSE_THEMES[courseId] ?? DEFAULT_THEME;
}

export function getTabLabelHe(tab: string): string {
  switch (tab) {
    case 'theory':
    case 'video':
    case 'worked_example':
      return 'תיאוריה והרצאה מסונכרנת';
    case 'practice':
    case 'c_lab':
      return 'תרגול מדורג';
    case 'notes':
      return 'ספרייה, נוסחאון ומחברת';
    default:
      return 'תיאוריה והרצאה מסונכרנת';
  }
}

export function mapDbTabToWorkspaceTab(tab: string): 'theory' | 'practice' | 'notes' {
  if (tab === 'practice' || tab === 'c_lab') return 'practice';
  if (tab === 'notes') return 'notes';
  return 'theory';
}
