import type {
  EEExercise,
  GradeSubmissionResponse,
  RubricBreakdownItem,
} from '@/types/curriculum';

interface ParsedRubricClause {
  text: string;
  weight: number;
}

const HEBREW_STOPWORDS = new Set([
  'של',
  'את',
  'על',
  'עם',
  'או',
  'גם',
  'כי',
  'לא',
  'כן',
  'הוא',
  'היא',
  'הם',
  'הן',
  'זה',
  'זו',
  'אלו',
  'לכל',
  'עבור',
  'לפי',
  'מתקיים',
  'נקבל',
  'כלומר',
  'ולכן',
  'לכן',
  'מכאן',
  'אבל',
  'רק',
  'כל',
  'בין',
  'תוך',
  'על',
  'ידי',
  'דרך',
  'מציאת',
  'חישוב',
  'ביטוי',
  'הוכחת',
  'קביעת',
  'רישום',
  'בדיקת',
  'שימוש',
  'ציון',
  'מפורש',
  'מדויקת',
  'תקינה',
  'מלא',
  'פיתוח',
  'בניסוח',
]);

/**
 * Normalizes mathematical & Hebrew text so equivalent notation
 * (e.g. `\frac{2}{3}g` vs `2/3 g` vs `2g/3`, `\varepsilon` vs `\epsilon` vs `eps`,
 * `\le` vs `<=`, `\ge` vs `>=`, `\theta` vs `theta`) matches cleanly.
 */
export function normalizeAcademicText(raw: string): string {
  return raw
    .toLowerCase()
    .replace(/\r\n/g, '\n')
    .replace(/\\left|\\right|\\,|\\;|\\!|\\quad|\\qquad|\\displaystyle/g, '')
    .replace(/\\text\{([^}]*)\}/g, '$1')
    .replace(/\\mathrm\{([^}]*)\}/g, '$1')
    .replace(/\\mathbb\{([a-z])\}/g, '$1')
    .replace(/\\vec\{([^}]*)\}/g, '$1')
    .replace(/\\hat\{([^}]*)\}/g, '$1')
    .replace(/\\dot\{([^}]*)\}/g, '$1dot')
    .replace(/\\ddot\{([^}]*)\}/g, '$1ddot')
    .replace(/\\varepsilon|\\epsilon/g, 'eps')
    .replace(/\\delta/g, 'delta')
    .replace(/\\theta/g, 'theta')
    .replace(/\\omega/g, 'omega')
    .replace(/\\lambda/g, 'lambda')
    .replace(/\\alpha/g, 'alpha')
    .replace(/\\gamma/g, 'gamma')
    .replace(/\\mu/g, 'mu')
    .replace(/\\pi/g, 'pi')
    .replace(/\\infty/g, 'inf')
    .replace(/\\forall/g, 'forall')
    .replace(/\\exists/g, 'exists')
    .replace(/\\implies|\\Rightarrow/g, '=>')
    .replace(/\\iff|\\Leftrightarrow/g, '<=>')
    .replace(/\\le|\\leq/g, '<=')
    .replace(/\\ge|\\geq/g, '>=')
    .replace(/\\ne|\\neq/g, '!=')
    .replace(/\\cdot|\\times/g, '*')
    .replace(/\\sqrt\{([^}]*)\}/g, 'sqrt($1)')
    .replace(/\\frac\{([^}]*)\}\{([^}]*)\}/g, '($1)/($2)')
    .replace(/\\cap/g, 'cap')
    .replace(/\\subseteq|\\subset/g, 'subset')
    .replace(/\\in/g, 'in')
    .replace(/\\to|\\rightarrow/g, '->')
    .replace(/\$\$|\$/g, ' ')
    .replace(/["'״׳]/g, '')
    .replace(/\s+/g, ' ')
    .trim();
}

function compactMath(str: string): string {
  return normalizeAcademicText(str).replace(/[\s{}()]/g, '');
}

/**
 * Parses Technion rubric strings such as:
 * "בסיס (15%), ניסוח הנחה (15%), ציון מפורש ש-$1+x>0$ (30%), אלגברה והשמטת $nx^2 \ge 0$ (40%)."
 */
export function parseRubricClauses(rubric: string | null | undefined): ParsedRubricClause[] {
  if (!rubric || !rubric.trim()) {
    return [
      { text: 'ניסוח הנחות ותנאי משפט', weight: 35 },
      { text: 'שלבי פיתוח אלגברי / לוגי תקינים', weight: 40 },
      { text: 'מסקנה סופית מדויקת וברורה', weight: 25 },
    ];
  }

  const clauses: ParsedRubricClause[] = [];
  const regex = /([^,;.]+?)\s*\(\s*(\d+)\s*(?:%|נק'?)\s*\)/g;
  let match: RegExpExecArray | null;

  while ((match = regex.exec(rubric)) !== null) {
    const text = match[1].replace(/^[,;\s-]+/, '').trim();
    const weight = Number(match[2]);
    if (text && weight > 0) {
      clauses.push({ text, weight });
    }
  }

  if (clauses.length === 0) {
    const parts = rubric
      .split(/[.;,\n]+/)
      .map((s) => s.trim())
      .filter((s) => s.length > 3);
    const w = parts.length > 0 ? Math.round(100 / parts.length) : 100;
    return parts.map((text, idx) => ({
      text,
      weight: idx === parts.length - 1 ? 100 - w * (parts.length - 1) : w,
    }));
  }

  // Normalize weights to sum to 100
  const sum = clauses.reduce((acc, c) => acc + c.weight, 0);
  if (sum !== 100 && sum > 0) {
    let running = 0;
    return clauses.map((c, idx) => {
      if (idx === clauses.length - 1) {
        return { ...c, weight: Math.max(1, 100 - running) };
      }
      const scaled = Math.round((c.weight / sum) * 100);
      running += scaled;
      return { ...c, weight: scaled };
    });
  }

  return clauses;
}

/**
 * Extracts meaningful math expressions, Hebrew domain concepts, and numeric targets
 * from a rubric clause + matching lines of the official solution.
 */
function extractSignalsFromClause(clauseText: string): {
  mathPatterns: string[];
  keywords: string[];
} {
  const mathPatterns: string[] = [];
  const dollarMatches = clauseText.match(/\$[^$]+\$/g) ?? [];
  for (const m of dollarMatches) {
    const norm = compactMath(m);
    if (norm.length >= 2) {
      mathPatterns.push(norm);
    }
    // Also add parts separated by =, <=, >=, <, >
    const subParts = norm.split(/=|<=|>=|<|>/).filter((p) => p.length >= 2);
    for (const sp of subParts) {
      if (!mathPatterns.includes(sp)) mathPatterns.push(sp);
    }
  }

  const stripped = normalizeAcademicText(clauseText.replace(/\$[^$]+\$/g, ' '));
  const rawTokens = stripped
    .split(/[^a-z0-9\u0590-\u05ff]+/)
    .filter((t) => t.length >= 2 && !HEBREW_STOPWORDS.has(t));

  // Add domain synonym expansions for Technion math/physics Hebrew terms
  const synonyms: Record<string, string[]> = {
    בסיס: ['n=1', 'n=0', 'בסיס', 'בדיקת בסיס'],
    הנחה: ['הנחת', 'נניח', 'אינדוקציה'],
    הנחת: ['נניח', 'הנחה', 'אינדוקציה'],
    גראסמן: ['גראסמן', 'grassmann', 'dim(u+w)', 'dim(u', 'dimu+dimw'],
    ישר: ['סכום ישר', 'oplus', '!=0', 'חיתוך'],
    קוטבי: ['cis', 'polar', 'r*cos', 'theta', 'rhat', 'thetahat', 'קוטבי'],
    קוטבית: ['cis', 'cos', 'sin', 'pi', 'קוטבי'],
    אופייני: ['det', 'lambda', 'p_a', 'p(lambda)', 'tr(', 'עקבה'],
    קיילי: ['cayley', 'hamilton', 'קיילי', 'המילטון', 'a^2-5a+5i', 'a^2'],
    חיתוך: ['cap', 'חיתוך', 'ker', 'im', '=0', '{0}'],
    פרישה: ['span', 'ממד', 'dim', 'דרגה', 'rank', 'v=ker', 'שוויון ממדים'],
    ממדים: ['dim', 'ממד', 'דרגה', 'rank'],
    פירוק: ['(x-3)', 'x-3', 'x+1', 'פירוק', 'גורמים'],
    חסימת: ['|x+1|', '<5', 'delta<=1', 'delta=min', 'חסימה', 'חסם'],
    סדרות: ['x_n', 'y_n', 'sqrt(n', 'n+1', 'סדרות', 'סדרה'],
    שלילה: ['אינה רציפה', 'לא רציפה', 'סתירה', 'שלילה'],
    אסימפטוטות: ['אסימפטוטה', 'x=1', 'y=x+1', 'משופעת', 'אנכית'],
    קיצון: ["f'(x)", 'נגזרת', 'קיצון', 'מינימום', 'מקסימום'],
    קמירות: ["f''(x)", 'קמירות', 'קעירות', 'פיתול'],
    שרשרת: ['שרשרת', '3x^2', '2x', 'sin(x^3)', 'sin(x^2)'],
    רדיוס: ['r=3', 'רדיוס', 'התכנסות', '|x-2|<3'],
    צנטריפוגלי: ['צנטריפוגלי', 'm*omega^2', 'omega^2', 'rsintheta', 'r*sin'],
    קוריוליס: ['קוריוליס', 'coriolis', 'v\'=0', 'מהירות אפס', 'שיווי משקל'],
    משיקית: ['משיק', 'mg*sin', 'cos', 'g/(r*omega^2)', 'g/r'],
    מהירות: ['v=', 'sqrt(2gx)', 'dot', 'מהירות'],
    תאוצה: ['a=', 'ddot', 'תאוצה', 'omega^2'],
    מומנטים: ['מומנט', 'tau', 'i*alpha', '1/2*mr^2', 'tr='],
    אילוץ: ['a=alpha*r', 'a/r', 'ללא החלקה', 'גלגול', 'אילוץ'],
    אנרגטי: ['אנרגיה', '1/2*mv^2', '1/2*i*omega^2', 'mgh', 'mgy'],
    אנרגיה: ['אנרגיה', 'e=', '-gmm', '1/2*mv^2', 'שימור'],
    שימור: ['שימור', 'l=', 'r*v', 'p=', 'e='],
    אמפליטודה: ['a(', 'f_0', 'אמפליטודה', 'תהודה'],
    הספק: ['הספק', 'power', 'p_avg', 'p='],
    אינווריאנט: ['אינווריאנט', 'e^2-(pc)^2', 'e_tot^2', 'cm', 'מרכז מסה'],
    אלגברי: ['e_gamma', 'mc^2', '(m+m)^2', 'מסה', 'סף'],
  };

  const keywords = new Set<string>(rawTokens);
  for (const tok of rawTokens) {
    for (const [root, exps] of Object.entries(synonyms)) {
      if (tok.includes(root) || root.includes(tok)) {
        for (const e of exps) keywords.add(e);
      }
    }
  }

  return {
    mathPatterns,
    keywords: Array.from(keywords),
  };
}

/**
 * Extracts salient mathematical anchors (final numeric answers, key equations)
 * from `official_solution_md` for holistic verification.
 */
function extractSolutionAnchors(solutionMd: string): string[] {
  const anchors = new Set<string>();
  const dollarExprs = solutionMd.match(/\$\$[^$]+\$\$|\$[^$]+\$/g) ?? [];
  for (const expr of dollarExprs) {
    const compacted = compactMath(expr);
    if (compacted.length >= 3 && compacted.length <= 42) {
      anchors.add(compacted);
    }
    const eqSides = compacted.split(/=|=>/);
    const rhs = eqSides[eqSides.length - 1];
    if (rhs && rhs.length >= 2 && rhs.length <= 24) {
      anchors.add(rhs);
    }
  }
  return Array.from(anchors).slice(0, 18);
}

/**
 * Deterministic academic grading engine for Technion math proofs, calculations,
 * physics problems, and multiple-choice items.
 */
export function gradeAcademicSubmissionDeterministic(params: {
  exercise: EEExercise;
  answerMd: string;
  selectedOptionId?: string;
}): GradeSubmissionResponse {
  const { exercise, answerMd, selectedOptionId } = params;

  // 1) Exact evaluation for Multiple Choice exercises
  if (exercise.exercise_type === 'multiple_choice' && exercise.options_json) {
    const correctOpt = exercise.options_json.find((o) => o.is_correct);
    const chosenId = (selectedOptionId || answerMd.trim()).toUpperCase();
    const pickedOpt = exercise.options_json.find(
      (o) => o.id.toUpperCase() === chosenId || answerMd.includes(o.id)
    );
    const isCorrect = Boolean(correctOpt && pickedOpt && pickedOpt.id === correctOpt.id);
    const score = isCorrect ? 100 : 0;

    return {
      score,
      passed: isCorrect,
      engineMode: 'rubric_academic_engine',
      strengths: isCorrect
        ? [`בחירה מדויקת באפשרות **${correctOpt?.id}** התואמת להגדרות המתמטיות והלוגיות של התרגיל.`]
        : [],
      improvements: isCorrect
        ? []
        : [
            `נבחרה אפשרות ${pickedOpt?.id ?? 'לא מזוהה'}, אך יש לבדוק שוב את שלילת הכמתים/התנאי הלוגי המרכזי (מומלץ להיעזר ברמזים לפני חשיפת הפתרון).`,
          ],
      rubricBreakdown: [
        {
          criterion: exercise.grading_rubric || `בחירה נכונה (${correctOpt?.id ?? ''})`,
          weight: 100,
          earned: score,
          status: isCorrect ? 'met' : 'missing',
          evidence: isCorrect
            ? `נבחרה האפשרות הנכונה (${pickedOpt?.id}).`
            : `נבחרה אפשרות שגויה (${pickedOpt?.id ?? 'ללא בחירה'}).`,
        },
      ],
      feedbackMd: isCorrect
        ? `**ציון: 100/100 — עבר בהצלחה!** בחרת במדויק באפשרות **${correctOpt?.id}**.`
        : `**ציון: 0/100 — נדרש תיקון.** האפשרות שנבחרה אינה תואמת את תנאי השאלה. בדוק את הרמזים המדורגים ונסה שנית.`,
    };
  }

  const trimmed = (answerMd || '').trim();
  if (trimmed.length < 12) {
    const clauses = parseRubricClauses(exercise.grading_rubric);
    return {
      score: 0,
      passed: false,
      engineMode: 'rubric_academic_engine',
      strengths: [],
      improvements: [
        'הטיוטה שהוגשה קצרה מדי ולא כוללת שלבי פתרון, ניסוח מתמטי או הסבר פיזיקלי מספק לבדיקה.',
        'כתוב את השלבים המרכזיים כולל הגדרת משתנים, תנאי המשפטים והתוצאה הסופית.',
      ],
      rubricBreakdown: clauses.map((c) => ({
        criterion: c.text,
        weight: c.weight,
        earned: 0,
        status: 'missing',
        evidence: 'לא זוהה מענה לסעיף זה.',
      })),
      feedbackMd:
        '**ציון: 0/100.** התשובה קצרה מדי להערכה אקדמית. יש לפרט שלבי פתרון מלאים לפי רובריקת הטכניון.',
    };
  }

  const normAnswer = normalizeAcademicText(trimmed);
  const compactAnswer = compactMath(trimmed);
  const clauses = parseRubricClauses(exercise.grading_rubric);
  const solutionAnchors = extractSolutionAnchors(exercise.official_solution_md || '');

  // Evaluate holistic solution anchor overlap
  const matchedAnchors = solutionAnchors.filter((a) => compactAnswer.includes(a));
  const anchorCoverage =
    solutionAnchors.length > 0 ? matchedAnchors.length / Math.min(solutionAnchors.length, 6) : 0;

  const rubricBreakdown: RubricBreakdownItem[] = [];
  const strengths: string[] = [];
  const improvements: string[] = [];

  for (const clause of clauses) {
    const { mathPatterns, keywords } = extractSignalsFromClause(clause.text);

    const mathHits = mathPatterns.filter((p) => compactAnswer.includes(p));
    const kwHits = keywords.filter(
      (k) => normAnswer.includes(k) || compactAnswer.includes(k.replace(/[\s{}()]/g, ''))
    );

    const mathRatio = mathPatterns.length > 0 ? mathHits.length / mathPatterns.length : 0;
    const kwRatio =
      keywords.length > 0 ? Math.min(1, kwHits.length / Math.min(3, keywords.length)) : 0;

    // Combine direct rubric signals with holistic solution overlap
    let confidence: number;
    if (mathPatterns.length > 0 && keywords.length > 0) {
      confidence = 0.55 * mathRatio + 0.35 * kwRatio + 0.1 * Math.min(1, anchorCoverage);
    } else if (mathPatterns.length > 0) {
      confidence = 0.75 * mathRatio + 0.25 * Math.min(1, anchorCoverage);
    } else {
      confidence = 0.75 * kwRatio + 0.25 * Math.min(1, anchorCoverage);
    }

    let status: 'met' | 'partial' | 'missing';
    let earned: number;
    let evidence: string;

    if (confidence >= 0.58 || (mathHits.length >= 1 && kwHits.length >= 1)) {
      status = 'met';
      earned = clause.weight;
      const sample = [...mathHits.slice(0, 2), ...kwHits.slice(0, 2)].join(', ');
      evidence = sample
        ? `זוהו רכיבים תואמים בפתרון (${sample}).`
        : 'הסעיף כוסה באופן מלא בפתרון.';
      strengths.push(`כיסוי מלא של סעיף הרובריקה: **${clause.text}** (${earned}/${clause.weight}).`);
    } else if (confidence >= 0.24 || kwHits.length >= 1 || mathHits.length >= 1) {
      status = 'partial';
      earned = Math.round(clause.weight * 0.55);
      evidence = 'זוהה כיסוי חלקי — מומלץ לחדד את הנימוק הפורמלי או הביטוי המתמטי המדויק.';
      improvements.push(
        `דייק והרחב את סעיף **${clause.text}** — נראה שהכיוון נכון אך חסר שלב קישור מפורש או ביטוי סופי (${earned}/${clause.weight}).`
      );
    } else {
      status = 'missing';
      earned = 0;
      evidence = 'לא זוהה בפתרון שלב מפורש הממלא דרישה זו.';
      improvements.push(
        `חסר סעיף קריטי לפי רובריקת הטכניון: **${clause.text}** (משקל ${clause.weight}%).`
      );
    }

    rubricBreakdown.push({
      criterion: clause.text,
      weight: clause.weight,
      earned,
      status,
      evidence,
    });
  }

  // Exercise-type specific Technion academic rigor checks
  const hasMathFormatting = /\$|\\frac|\\lim|\\sum|\\int|\\sqrt|=/.test(trimmed);
  if (exercise.exercise_type === 'math_proof') {
    const hasLogicalConnectives =
      /יהי|נניח|לכן|מכאן|כלומר|=>|implies|בסיס|הנחת|סתירה|forall|exists/.test(normAnswer);
    if (hasLogicalConnectives) {
      strengths.push('נעשה שימוש תקין במילות קישור ולוגיקה של הוכחה פורמלית.');
    } else {
      improvements.push(
        'בהוכחות מתמטיות בטכניון חשוב להשתמש בניסוח פורמלי מפורש ("יהי...", "נניח...", "מכאן נובע...").'
      );
    }
  } else if (exercise.exercise_type === 'physics_problem') {
    const hasPhysicsStructure =
      /שימור|כוח|מומנט|אנרגיה|תנע|מערכת|יחידות|rad\/s|m\/s|watt|w|n|kg|theta|omega|g/.test(
        normAnswer
      );
    if (hasPhysicsStructure) {
      strengths.push('הפתרון משלב עקרונות פיזיקליים וניסוח משוואות תנועה/שימור.');
    } else {
      improvements.push(
        'בפיזיקה 1מ׳ הקפד לציין מפורשות את חוקי השימור/משוואות הכוחות, הגדרת מערכת הצירים ובדיקת ממדים/יחידות.'
      );
    }
  }

  if (!hasMathFormatting) {
    improvements.push(
      'מומלץ להשתמש בסרגל ה-LaTeX המהיר לכתיבת משוואות ברורות בין `$...$` או `$$...$$`.'
    );
  }

  // Final score calculation
  let rawScore = rubricBreakdown.reduce((acc, item) => acc + item.earned, 0);
  // Small bonus (up to +5) if strong holistic anchor match & multi-step proof depth
  if (matchedAnchors.length >= 3 && rawScore < 100 && rawScore >= 50) {
    rawScore = Math.min(100, rawScore + 5);
  }
  const score = Math.max(0, Math.min(100, Math.round(rawScore)));
  const passed = score >= 75;

  if (strengths.length === 0 && score >= 30) {
    strengths.push('זוהו חלק מהמושגים הנדרשים בפתרון, ויש בסיס להשלמה לציון מלא.');
  }
  if (improvements.length === 0 && passed) {
    improvements.push(
      'פתרון מרשים העומד בקריטריוני הרובריקה! השווה מול הפתרון הרשמי כדי לוודא שכל מקרה קצה סגור.'
    );
  }

  const rubricLines = rubricBreakdown
    .map((r) => {
      const icon = r.status === 'met' ? '✅' : r.status === 'partial' ? '🟡' : '❌';
      return `- ${icon} **${r.criterion}** (${r.earned}/${r.weight}): ${r.evidence}`;
    })
    .join('\n');

  const feedbackMd = [
    `### ציון הערכה אקדמית: ${score}/100 (${passed ? 'עבר בהצלחה ✓' : 'נדרש שיפור — סף מעבר 75'})`,
    '',
    '**פירוט לפי רובריקת הטכניון:**',
    rubricLines,
    '',
    strengths.length > 0 ? `**חוזקות שזוהו:** ${strengths.join(' ')}` : '',
    improvements.length > 0 ? `**דגשים לדיוק:** ${improvements.join(' ')}` : '',
  ]
    .filter(Boolean)
    .join('\n');

  return {
    score,
    passed,
    engineMode: 'rubric_academic_engine',
    strengths,
    improvements,
    rubricBreakdown,
    feedbackMd,
  };
}
