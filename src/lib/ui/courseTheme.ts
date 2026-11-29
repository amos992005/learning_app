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
    shortHe: 'הגשר האקדמי',
    accentHex: '#B45309',
    badgeClass: 'bg-amber-50 text-amber-800 border border-amber-200',
    barClass: 'bg-amber-600',
    borderClass: 'border-slate-200',
    glowClass: '',
  },
  '01040064': {
    code: '01040064',
    shortHe: 'אלגברה לינארית 1מ1',
    accentHex: '#1D4ED8',
    badgeClass: 'bg-blue-50 text-blue-800 border border-blue-200',
    barClass: 'bg-blue-700',
    borderClass: 'border-slate-200',
    glowClass: '',
  },
  '01040012': {
    code: '01040012',
    shortHe: 'חדו״א 1ת׳',
    accentHex: '#0369A1',
    badgeClass: 'bg-sky-50 text-sky-800 border border-sky-200',
    barClass: 'bg-sky-700',
    borderClass: 'border-slate-200',
    glowClass: '',
  },
  '02340117': {
    code: '02340117',
    shortHe: 'מבוא למדמ״ח בשפת C',
    accentHex: '#047857',
    badgeClass: 'bg-emerald-50 text-emerald-800 border border-emerald-200',
    barClass: 'bg-emerald-700',
    borderClass: 'border-slate-200',
    glowClass: '',
  },
  '01140071': {
    code: '01140071',
    shortHe: 'פיזיקה 1מ׳',
    accentHex: '#BE123C',
    badgeClass: 'bg-rose-50 text-rose-800 border border-rose-200',
    barClass: 'bg-rose-700',
    borderClass: 'border-slate-200',
    glowClass: '',
  },
};

const DEFAULT_THEME: CourseVisualMeta = {
  code: 'ROADMAP',
  shortHe: 'המשך התואר',
  accentHex: '#475569',
  badgeClass: 'bg-slate-100 text-slate-700 border border-slate-200',
  barClass: 'bg-slate-600',
  borderClass: 'border-slate-200',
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
      return 'שיעור והסבר מלא';
    case 'practice':
    case 'c_lab':
      return 'תרגול עצמי (מהקל אל הכבד)';
    case 'notes':
      return 'הסיכומים שלי ודפי נוסחאות';
    default:
      return 'שיעור והסבר מלא';
  }
}

export function mapDbTabToWorkspaceTab(tab: string): 'theory' | 'practice' | 'notes' {
  if (tab === 'practice' || tab === 'c_lab') return 'practice';
  if (tab === 'notes') return 'notes';
  return 'theory';
}
