import type {
  CurriculumDataset,
  EESubmission,
  EEUnitProgress,
  EEUserState,
} from '@/types/curriculum';

export interface CompiledBackupResult {
  filename: string;
  markdown: string;
  stats: {
    totalModules: number;
    completedUnits: number;
    totalUnits: number;
    globalMasteryPct: number;
    notesCount: number;
    submissionsCount: number;
    passedSubmissionsCount: number;
    generatedAtIso: string;
  };
}

export function compileNotebookAndProgressMarkdown(params: {
  dataset: CurriculumDataset;
  userState: EEUserState;
  progressMap: Record<string, EEUnitProgress>;
  submissions: EESubmission[];
}): CompiledBackupResult {
  const { dataset, userState, progressMap, submissions } = params;
  const nowIso = new Date().toISOString();
  const driveRoot = dataset.googleDriveFolders?.root;

  const activeCourses = dataset.courses.filter((c) => c.status === 'active');
  const totalUnits = dataset.atomicUnits.length;
  const completedUnits = dataset.atomicUnits.filter(
    (u) => progressMap[u.id]?.status === 'completed'
  ).length;
  const totalMasterySum = dataset.atomicUnits.reduce(
    (acc, u) => acc + (progressMap[u.id]?.mastery_score ?? 0),
    0
  );
  const globalMasteryPct =
    totalUnits > 0 ? Math.round(totalMasterySum / totalUnits) : 0;

  const unitsWithNotes = dataset.atomicUnits.filter(
    (u) => (progressMap[u.id]?.notes_md ?? '').trim().length > 0
  );
  const passedSubmissions = submissions.filter((s) => s.is_passed);

  const lines: string[] = [];
  lines.push('# Technion EE Prep OS — מחברת אישית ודוח שליטה אקדמית');
  lines.push('');
  lines.push(`- **תאריך סנכרון (UTC):** \`${nowIso}\``);
  lines.push(`- **פקולטה:** הנדסת חשמל ומחשבים ע״ש ויטרבי, הטכניון — סמסטר א׳ (18.0 נ״ז)`);
  lines.push(
    `- **נקודת המשך אחרונה:** \`${userState.last_atomic_unit_id ?? 'BRG-01-U1'}\` (מודול \`${userState.last_module_id ?? 'BRG-01'}\`, מצב \`${userState.learning_mode}\`)`
  );
  if (driveRoot?.url) {
    lines.push(`- **תיקיית Google Drive Hub:** [${driveRoot.name}](${driveRoot.url})`);
  }
  lines.push('');

  // Section 1: Executive Summary
  lines.push('## 1. סיכום שליטה והתקדמות כללית');
  lines.push('');
  lines.push('| מדד | ערך |');
  lines.push('| --- | --- |');
  lines.push(`| יחידות אטומיות שהושלמו | **${completedUnits} / ${totalUnits}** (${Math.round((completedUnits / Math.max(1, totalUnits)) * 100)}%) |`);
  lines.push(`| ציון שליטה ממוצע (SM-2 Mastery) | **${globalMasteryPct}%** |`);
  lines.push(`| בנק תרגילים מאומתים במערכת | **${dataset.exercises.length}** תרגילים על פני **${dataset.modules.length}** מודולים |`);
  lines.push(`| מחברות אישיות עם תוכן | **${unitsWithNotes.length}** יחידות |`);
  lines.push(`| הגשות מדורגות (C99 / הוכחות / מבחנים) | **${submissions.length}** (עברו בהצלחה: **${passedSubmissions.length}**) |`);
  lines.push('');

  // Section 2: Course Breakdown
  lines.push('## 2. פילוח התקדמות לפי קורסי ליבה');
  lines.push('');
  lines.push('| קוד קורס | שם הקורס | נ״ז | מודולים | יחידות שהושלמו | שליטה ממוצעת |');
  lines.push('| --- | --- | --- | --- | --- | --- |');

  for (const course of activeCourses) {
    const cModules = dataset.modules.filter((m) => m.course_id === course.id);
    const modIds = new Set(cModules.map((m) => m.id));
    const cUnits = dataset.atomicUnits.filter((u) => modIds.has(u.module_id));
    const cDone = cUnits.filter((u) => progressMap[u.id]?.status === 'completed').length;
    const cAvg =
      cUnits.length > 0
        ? Math.round(
            cUnits.reduce((s, u) => s + (progressMap[u.id]?.mastery_score ?? 0), 0) /
              cUnits.length
          )
        : 0;
    lines.push(
      `| \`${course.course_code}\` | ${course.title_he} | ${course.credits.toFixed(1)} | ${cModules.length} | ${cDone}/${cUnits.length} | ${cAvg}% |`
    );
  }
  lines.push('');

  // Section 3: 42-Module Mastery Matrix
  lines.push('## 3. מטריצת שליטה מלאה — 42 מודולים (סדר טופולוגי)');
  lines.push('');
  lines.push('| # | מודול | כותרת | יחידות | T1 / T2 / T3 | שליטה | חזרת SRS הבאה |');
  lines.push('| --- | --- | --- | --- | --- | --- | --- |');

  const moduleById = new Map(dataset.modules.map((m) => [m.id, m]));
  const orderedModules = dataset.topologicalOrder
    .map((id) => moduleById.get(id))
    .filter((m): m is NonNullable<typeof m> => Boolean(m));

  orderedModules.forEach((mod, idx) => {
    const mUnits = dataset.atomicUnits.filter((u) => u.module_id === mod.id);
    const done = mUnits.filter((u) => progressMap[u.id]?.status === 'completed').length;
    const t1 = mUnits.some((u) => progressMap[u.id]?.tier1_completed) ? '✓' : '·';
    const t2 = mUnits.some((u) => progressMap[u.id]?.tier2_completed) ? '✓' : '·';
    const t3 = mUnits.some((u) => progressMap[u.id]?.tier3_completed) ? '✓' : '·';
    const avg =
      mUnits.length > 0
        ? Math.round(
            mUnits.reduce((s, u) => s + (progressMap[u.id]?.mastery_score ?? 0), 0) /
              mUnits.length
          )
        : 0;
    const nextReviews = mUnits
      .map((u) => progressMap[u.id]?.next_review_at)
      .filter((v): v is string => Boolean(v))
      .sort();
    const nextReviewLabel = nextReviews[0] ? nextReviews[0].slice(0, 10) : '—';
    const gapTag = mod.gap_notes ? ' ⚑' : '';

    lines.push(
      `| ${idx + 1} | \`${mod.id}\` | ${mod.title_he}${gapTag} | ${done}/${mUnits.length} | ${t1} / ${t2} / ${t3} | ${avg}% | ${nextReviewLabel} |`
    );
  });
  lines.push('');

  // Section 4: Personal Notes (notes_md)
  lines.push('## 4. ריכוז המחברות האישיות (Markdown + KaTeX)');
  lines.push('');
  if (unitsWithNotes.length === 0) {
    lines.push(
      '> עדיין לא נכתבו הערות אישיות במחברות היחידות. כל סיכום שייכתב בלשונית **ספרייה, נוסחאון ומחברת** יופיע כאן אוטומטית בגיבוי הבא.'
    );
    lines.push('');
  } else {
    for (const unit of unitsWithNotes) {
      const mod = moduleById.get(unit.module_id);
      const prog = progressMap[unit.id];
      lines.push(`### ${unit.id} — ${unit.title}`);
      if (mod) {
        lines.push(`*מודול: \`${mod.id}\` (${mod.title_he}) · שליטה: ${prog?.mastery_score ?? 0}%*`);
      }
      lines.push('');
      lines.push((prog?.notes_md ?? '').trim());
      lines.push('');
      lines.push('---');
      lines.push('');
    }
  }

  // Section 5: Graded Submissions & Exam Log
  lines.push('## 5. יומן הגשות, קוד C99 ומבחני סימולציה אחרונים');
  lines.push('');
  if (submissions.length === 0) {
    lines.push(
      '> טרם נשמרו הגשות במערכת. בצע תרגול ב-Auto-Grader או הפעל את **סימולטור המבחנים הטכניוני** כדי לתעד ביצועים כאן.'
    );
    lines.push('');
  } else {
    lines.push('| תאריך | מזהה תרגיל | מודול | סוג | ציון | סטטוס |');
    lines.push('| --- | --- | --- | --- | --- | --- |');
    for (const sub of submissions.slice(0, 50)) {
      const dt = sub.created_at ? sub.created_at.slice(0, 16).replace('T', ' ') : '—';
      const statusLabel = sub.is_passed ? 'עבר ✓' : 'לחיזוק';
      lines.push(
        `| \`${dt}\` | \`${sub.exercise_id}\` | \`${sub.module_id}\` | \`${sub.submission_type}\` | **${sub.score}/100** | ${statusLabel} |`
      );
    }
    lines.push('');
  }

  lines.push('---');
  lines.push('*נוצר אוטומטית ע״י Technion EE Prep OS (Sprint 4) — מגובה ל-Technion_EE_Prep_Hub.*');
  lines.push('');

  return {
    filename: 'Technion_EE_My_Notebook_and_Progress.md',
    markdown: lines.join('\n'),
    stats: {
      totalModules: dataset.modules.length,
      completedUnits,
      totalUnits,
      globalMasteryPct,
      notesCount: unitsWithNotes.length,
      submissionsCount: submissions.length,
      passedSubmissionsCount: passedSubmissions.length,
      generatedAtIso: nowIso,
    },
  };
}

export const compileNotebookMarkdown = compileNotebookAndProgressMarkdown;
