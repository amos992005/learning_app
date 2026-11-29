-- ============================================================================
-- Technion EE Prep OS — Idempotent Curriculum Seed (ee_* tables ONLY)
-- Strictly UPSERT (ON CONFLICT DO UPDATE / DO NOTHING). Zero destructive SQL.
-- ============================================================================

-- Seed: ee_exercises (129 ALL 42 modules)
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-01-T1-01', 'BRG-01', 'BRG-01-U1', 1, 'multiple_choice', 'שלילת טענה עם כמתים (ε-δ)', 'נתונה הטענה: $$\forall \varepsilon > 0 \; \exists \delta > 0 \; \forall x : (0 < |x - x_0| < \delta \implies |f(x) - L| < \varepsilon)$$
מהי **השלילה הלוגית המדויקת** של הטענה?', '[{"id":"A","label":"$\\exists \\varepsilon > 0 \\; \\forall \\delta > 0 \\; \\exists x : (0 < |x - x_0| < \\delta \\land |f(x) - L| \\ge \\varepsilon)$","is_correct":true},{"id":"B","label":"$\\exists \\varepsilon > 0 \\; \\forall \\delta > 0 \\; \\exists x : (0 < |x - x_0| < \\delta \\implies |f(x) - L| \\ge \\varepsilon)$","is_correct":false},{"id":"C","label":"$\\forall \\varepsilon > 0 \\; \\exists \\delta > 0 \\; \\exists x : (0 < |x - x_0| < \\delta \\land |f(x) - L| \\ge \\varepsilon)$","is_correct":false},{"id":"D","label":"$\\exists \\varepsilon \\le 0 \\; \\forall \\delta \\le 0 \\; \\exists x : (|f(x) - L| \\ge \\varepsilon)$","is_correct":false}]'::jsonb, '["בשלילת כמתים: $\\forall$ הופך ל-$\\exists$ ו-$\\exists$ הופך ל-$\\forall$, אך **תחום הכמת ($>0$) אינו מתהפך**.","שלילת גרירה $\\neg(P \\implies Q)$ שקולה ל-$P \\land \\neg Q$ (ולא לגרירה!)."]'::jsonb, 'התשובה הנכונה היא **A**.
1. הופכים כל כמת: $\forall\varepsilon>0 \mapsto \exists\varepsilon>0$, $\exists\delta>0 \mapsto \forall\delta>0$, $\forall x \mapsto \exists x$.
2. שוללים את הגרירה הפנימית: $\neg(P \implies Q) \equiv P \land \neg Q$, וכך מקבלים $0 < |x - x_0| < \delta \land |f(x) - L| \ge \varepsilon$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-01-T2-02', 'BRG-01', 'BRG-01-U4', 2, 'math_proof', 'אינדוקציה: אי-שוויון ברנולי', 'הוכח באינדוקציה מתמטית כי לכל מספר ממשי $x > -1$ ולכל $n \in \mathbb{N}$ מתקיים **אי-שוויון ברנולי**: $$(1 + x)^n \ge 1 + nx$$', NULL, '["בדוק את הבסיס $n=1$ (מתקיים שוויון).","בצעד האינדוקציה הכפל את הנחת האינדוקציה ב-$(1+x)$ — הסבר מדוע מותר לשמור על כיוון האי-שוויון!","פתח סוגריים ושים לב שהאיבר $nx^2 \\ge 0$."]'::jsonb, '**בסיס ($n=1$):** $(1+x)^1 = 1 + 1\cdot x$, מתקיים שוויון.

**הנחת אינדוקציה:** נניח של-$n \ge 1$ מתקיים $(1+x)^n \ge 1 + nx$.

**צעד האינדוקציה ($n+1$):** מאחר ש-$x > -1$, מתקיים $1+x > 0$, ולכן כפל ב-$(1+x)$ שומר על כיוון האי-שוויון:
$$(1+x)^{n+1} = (1+x)^n(1+x) \ge (1+nx)(1+x) = 1 + (n+1)x + nx^2 \ge 1 + (n+1)x$$
(כי $n \ge 1$ ו-$x^2 \ge 0$). מ.ש.ל.', 'בסיס (15%), ניסוח הנחה (15%), ציון מפורש ש-$1+x>0$ (30%), אלגברה והשמטת $nx^2 \ge 0$ (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-01-T3-01', 'BRG-01', 'BRG-01-U3', 3, 'math_proof', 'רמת מבחן: הוכחה בשלילה לאי-רציונליות של $\sqrt{3}$ ושימוש באינדוקציה שלמה', '1. הוכח בדרך השלילה כי $\sqrt{3} \notin \mathbb{Q}$.
2. נתונה סדרה המקיימת $a_1 = 1,\; a_2 = 3$ ו-$a_n = 2a_{n-1} - a_{n-2}$ לכל $n \ge 3$. הוכח באינדוקציה שלמה (חזקה) כי $a_n = 2n - 1$ לכל $n \in \mathbb{N}$.', NULL, '["בחלק 1: הנח $\\sqrt{3} = p/q$ בשבר מצומצם ($\\gcd(p,q)=1$) והראה שאם $3 \\mid p^2$ אז $3 \\mid p$.","בחלק 2: בדוק שני מקרי בסיס ($n=1, n=2$) משום שנוסחת הנסיגה תלויה בשני איברים קודמים."]'::jsonb, '**חלק 1 (שלילה):** נניח בשלילה כי $\sqrt{3} = \frac{p}{q}$ כאשר $p,q \in \mathbb{Z},\; q \ne 0$ ו-$\gcd(p,q) = 1$. נעלה בריבוע: $p^2 = 3q^2$, ולכן $3 \mid p^2$. מאחר ש-$3$ ראשוני, $3 \mid p$, כלומר $p = 3k$. הצבה נותנת $9k^2 = 3q^2 \implies q^2 = 3k^2 \implies 3 \mid q$. זו סתירה להנחת הצמצום $\gcd(p,q)=1$. לכן $\sqrt{3} \notin \mathbb{Q}$.

**חלק 2 (אינדוקציה שלמה):**
- **בסיס:** עבור $n=1$: $2(1)-1=1=a_1$; עבור $n=2$: $2(2)-1=3=a_2$.
- **הנחת אינדוקציה שלמה:** נניח כי לכל $1 \le k < n$ (עבור $n \ge 3$) מתקיים $a_k = 2k - 1$.
- **צעד:** $a_n = 2a_{n-1} - a_{n-2} = 2(2(n-1)-1) - (2(n-2)-1) = (4n-6) - (2n-5) = 2n - 1$. מש"ל.', 'הנחת שבר מצומצם וסתירת התחלקות ב-3 (50%), שני מקרי בסיס n=1,2 (20%), הנחת אינדוקציה שלמה וצעד אלגברי מדויק (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-02-T1-01', 'BRG-02', 'BRG-02-U2', 1, 'math_calc', 'חישוב מדויק של sin(arctan(x))', 'בטא באופן אלגברי סגור (ללא פונקציות טריגונומטריות) את $\sin(\arctan(x))$ לכל $x \in \mathbb{R}$, וחשב את הערך עבור $x = -\frac{3}{4}$.', NULL, '["סמן $\\theta = \\arctan(x) \\in (-\\frac{\\pi}{2}, \\frac{\\pi}{2})$, ואז $\\tan\\theta = x$ ו-$\\cos\\theta > 0$.","השתמש ב-$1 + \\tan^2\\theta = \\frac{1}{\\cos^2\\theta}$ ובכך שסימן $\\sin\\theta$ כסימן $x$."]'::jsonb, 'נסמן $\theta = \arctan(x) \in (-\frac{\pi}{2}, \frac{\pi}{2})$. אז $\cos\theta > 0$ ו-$\tan\theta = x$.
מ-$\cos\theta = \frac{1}{\sqrt{1+x^2}}$ מקבלים:
$$\sin(\arctan(x)) = \tan\theta\cos\theta = \frac{x}{\sqrt{1 + x^2}}$$
עבור $x = -\frac{3}{4}$: $\frac{-3/4}{\sqrt{1 + 9/16}} = \frac{-3/4}{5/4} = -\frac{3}{5}$.', 'קביעת תחום $\theta$ וחיוביות $\cos\theta$ (35%), נוסחה כללית (40%), הצבה מדויקת $-3/5$ (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-02-T2-01', 'BRG-02', 'BRG-02-U1', 2, 'math_calc', 'פתרון אי-שוויון עם ערכים מוחלטים ושורש ממשי', 'מצא את כל ערכי $x \in \mathbb{R}$ המקיימים את האי-שוויון:
$$|2x - 1| - |x + 2| < 3$$
הצג את הפתרון כאיחוד של קטעים.', NULL, '["חלק את הישר הממשי ל-3 תחומים לפי נקודות האיפוס $x = -2$ ו-$x = \\frac{1}{2}$.","בדוק את החיתוך של תנאי כל תחום עם הפתרון שהתקבל באותו תחום."]'::jsonb, 'נקודות איפוס: $x = -2,\; x = \frac{1}{2}$.
1. **תחום $x < -2$:** $-(2x-1) - (-(x+2)) = -x + 3 < 3 \implies x > 0$. אין חיתוך עם $x < -2$ ($\emptyset$).
2. **תחום $-2 \le x < \frac{1}{2}$:** $-(2x-1) - (x+2) = -3x - 1 < 3 \implies -3x < 4 \implies x > -\frac{4}{3}$. חיתוך: $(-\frac{4}{3}, \frac{1}{2})$.
3. **תחום $x \ge \frac{1}{2}$:** $(2x-1) - (x+2) = x - 3 < 3 \implies x < 6$. חיתוך: $[\frac{1}{2}, 6)$.

**איחוד התחומים:** $x \in \left(-\frac{4}{3}, 6\right)$.', 'חלוקה ל-3 תחומים לפי נקודות איפוס (30%), פתרון וחיתוך נכון בכל תחום (45%), איחוד סופי $(-4/3, 6)$ (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-02-T3-01', 'BRG-02', 'BRG-02-U3', 3, 'math_proof', 'רמת מבחן: זהות טריגונומטרית ומעבר לייצוג פרמטרי $t = \tan(\theta/2)$', 'יהי $\theta \in (-\pi, \pi)$ ונסמן $t = \tan\left(\frac{\theta}{2}\right)$.
1. הוכח את זהויות ויירשטראס: $\sin\theta = \frac{2t}{1+t^2}$ ו-$\cos\theta = \frac{1-t^2}{1+t^2}$.
2. השתמש בהן לפתרון המשוואה $3\sin\theta + 4\cos\theta = 5$ בקטע $(-\pi, \pi)$.', NULL, '["השתמש ב-$\\sin\\theta = 2\\sin(\\theta/2)\\cos(\\theta/2)$ וחלק ב-$1 = \\sin^2(\\theta/2) + \\cos^2(\\theta/2)$.","הצב את הביטויים במשוואה וראה שמתקבלת משוואה ריבועית עם שורש כפול ב-$t$."]'::jsonb, '1. נכתוב $\sin\theta = \frac{2\sin(\theta/2)\cos(\theta/2)}{\cos^2(\theta/2)+\sin^2(\theta/2)}$. חלוקת מונה ומכנה ב-$\cos^2(\theta/2) \ne 0$ נותנת $\sin\theta = \frac{2t}{1+t^2}$.
בדומה, $\cos\theta = \frac{\cos^2(\theta/2)-\sin^2(\theta/2)}{\cos^2(\theta/2)+\sin^2(\theta/2)} = \frac{1-t^2}{1+t^2}$.
2. הצבה במשוואה: $3\cdot\frac{2t}{1+t^2} + 4\cdot\frac{1-t^2}{1+t^2} = 5 \implies 6t + 4 - 4t^2 = 5 + 5t^2 \implies 9t^2 - 6t + 1 = 0 \implies (3t - 1)^2 = 0$.
לכן $t = \frac{1}{3} \implies \theta = 2\arctan\left(\frac{1}{3}\right)$.', 'הוכחת זהויות sin ו-cos דרך חלוקה ב-cos^2 (50%), הצבה וקבלת $(3t-1)^2=0$ (30%), מציאת $\theta = 2\arctan(1/3)$ (20%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-03-T1-01', 'BRG-03', 'BRG-03-U1', 1, 'multiple_choice', 'חימום: היטל וקטור ומכפלה וקטורית ב-$\mathbb{R}^3$', 'נתונים הווקטורים $\vec{u} = (1, 2, -1)$ ו-$\vec{v} = (2, -1, 0)$.
מהו ערך המכפלה הסקלרית $\vec{u}\cdot\vec{v}$ ומהו כיוון המכפלה הווקטורית $\vec{u}\times\vec{v}$?', '[{"id":"A","label":"$\\vec{u}\\cdot\\vec{v} = 0$, והווקטור $\\vec{u}\\times\\vec{v} = (-1, -2, -5)$ ניצב לשניהם.","is_correct":true},{"id":"B","label":"$\\vec{u}\\cdot\\vec{v} = 4$, והווקטור $\\vec{u}\\times\\vec{v} = (1, 2, 5)$.","is_correct":false},{"id":"C","label":"$\\vec{u}\\cdot\\vec{v} = 0$, ולכן $\\vec{u}\\times\\vec{v} = \\vec{0}$.","is_correct":false},{"id":"D","label":"$\\vec{u}\\cdot\\vec{v} = -1$, והווקטור $\\vec{u}\\times\\vec{v} = (-1, 2, -5)$.","is_correct":false}]'::jsonb, '["חשב $1\\cdot 2 + 2\\cdot(-1) + (-1)\\cdot 0$.","השתמש בדטרמיננטה עם $\\hat{i},\\hat{j},\\hat{k}$ עבור $\\vec{u}\\times\\vec{v}$."]'::jsonb, 'התשובה הנכונה היא **A**.
1. $\vec{u}\cdot\vec{v} = 1\cdot 2 + 2(-1) + (-1)\cdot 0 = 0$ (ניצבים, אך לא מקבילים ולכן המכפלה הווקטורית אינה אפס).
2. $\vec{u}\times\vec{v} = (2\cdot 0 - (-1)(-1),\; (-1)\cdot 2 - 1\cdot 0,\; 1(-1) - 2\cdot 2) = (-1, -2, -5)$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-03-T2-01', 'BRG-03', 'BRG-03-U3', 2, 'physics_problem', 'גשר לפיזיקה: גזירת וקטור מיקום בקואורדינטות קוטביות', 'חלקיק נע במסלול מעגלי ברדיוס קבוע $R$ אך בזווית משתנה $\theta(t) = \frac{1}{2}\alpha t^2$ ($\alpha > 0$ קבוע).
1. בטא את $\vec{v}(t)$ ואת $\vec{a}(t)$ בבסיס הקוטבי $(\hat{r}, \hat{\theta})$.
2. באיזה רגע $t^*$ יהיו גדלי התאוצה הרדיאלית והמשיקית שווים?', NULL, '["השתמש ב-$\\dot{\\hat{r}} = \\dot{\\theta}\\hat{\\theta}$ ו-$\\dot{\\hat{\\theta}} = -\\dot{\\theta}\\hat{r}$ כש-$r=R$ קבוע.","השווה $|a_r| = R\\dot{\\theta}^2$ ל-$|a_\\theta| = R\\ddot{\\theta}$."]'::jsonb, 'נתון $r = R$ (לכן $\dot{r}=\ddot{r}=0$), $\dot{\theta} = \alpha t$, $\ddot{\theta} = \alpha$.
1. $\vec{v}(t) = R\dot{\theta}\hat{\theta} = R\alpha t\,\hat{\theta}$.
גזירה שנייה: $\vec{a}(t) = R\ddot{\theta}\hat{\theta} + R\dot{\theta}(-\dot{\theta}\hat{r}) = (-R\alpha^2 t^2)\hat{r} + (R\alpha)\hat{\theta}$.
2. שוויון גדלים: $R\alpha^2 (t^*)^2 = R\alpha \implies t^* = \frac{1}{\sqrt{\alpha}}$.', 'ביטוי מהירות (25%), ביטוי תאוצה קוטבי (45%), מציאת $t^* = 1/\sqrt{\alpha}$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-03-T3-01', 'BRG-03', 'BRG-03-U4', 3, 'physics_problem', 'רמת מבחן: מד"ר מופרדת משתנים לגוף נופל עם גרר ליניארי', 'גוף במסה $m$ משוחרר ממנוחה ($v(0)=0$) בנפילה חופשית תחת כבידה $g$ והתנגדות אוויר ליניארית $f = -bv$ ($b > 0$).
1. רשום את משוואת התנועה ופתור את המד"ר למציאת $v(t)$.
2. מצא את המהירות הטרמינלית $v_\infty = \lim_{t\to\infty} v(t)$ וחשב את $v(t)$ בקירוב טיילור מסדר ראשון ל-$t \ll m/b$.', NULL, '["הפרד משתנים: $\\frac{dv}{g - (b/m)v} = dt$ ובצע אינטגרציה מ-$0$ עד $t$.","השתמש בפיתוח $e^{-u} \\approx 1 - u$ עבור $u = bt/m \\ll 1$."]'::jsonb, '1. $m\frac{dv}{dt} = mg - bv \implies \frac{dv}{g - \frac{b}{m}v} = dt$.
אינטגרציה עם $v(0)=0$: $-\frac{m}{b}\ln\left(1 - \frac{b}{mg}v\right) = t \implies v(t) = \frac{mg}{b}\left(1 - e^{-\frac{b}{m}t}\right)$.
2. עבור $t \to \infty$: $e^{-\frac{b}{m}t} \to 0 \implies v_\infty = \frac{mg}{b}$.
עבור $t \ll \frac{m}{b}$: $1 - e^{-\frac{b}{m}t} \approx \frac{b}{m}t \implies v(t) \approx \frac{mg}{b}\cdot\frac{b}{m}t = gt$ (נפילה חופשית ללא גרר).', 'רישום והפרדת משתנים (30%), פתרון מדויק $v(t)=\frac{mg}{b}(1-e^{-bt/m})$ עם תנאי התחלה (40%), מהירות טרמינלית וקירוב $gt$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-01-T1-01', 'ALG-01', 'ALG-01-U1', 1, 'multiple_choice', 'חימום: שדה סופי $\mathbb{Z}_p$ והופכי כפלי', 'בשדה $\mathbb{Z}_7$ (חיבור וכפל מודולו $7$), מהו האיבר ההופכי הכפלי של $5$, כלומר $5^{-1}$?', '[{"id":"A","label":"$3$, משום ש-$5 \\cdot 3 = 15 \\equiv 1 \\pmod{7}$.","is_correct":true},{"id":"B","label":"$2$, משום ש-$5 + 2 = 7 \\equiv 0 \\pmod{7}$.","is_correct":false},{"id":"C","label":"$4$, משום ש-$5 \\cdot 4 = 20 \\equiv 6 \\pmod{7}$.","is_correct":false},{"id":"D","label":"לא קיים הופכי ל-$5$ ב-$\\mathbb{Z}_7$.","is_correct":false}]'::jsonb, '["חפש $x \\in \\{1,\\dots,6\\}$ כך ש-$5x$ משאיר שארית $1$ בחלוקה ב-$7$."]'::jsonb, 'התשובה הנכונה היא **A**. מאחר ש-$7$ ראשוני, $\mathbb{Z}_7$ שדה ולכל איבר שונה מאפס קיים הופכי יחיד: $5 \cdot 3 = 15 = 2\cdot 7 + 1 \equiv 1 \pmod{7}$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-01-T2-01', 'ALG-01', 'ALG-01-U3', 2, 'math_calc', 'שורשי יחידה ומשוואה מרוכבת', 'מצא את כל הפתרונות ב-$\mathbb{C}$ של המשוואה $z^4 + 16 = 0$, וכתוב אותם הן בהצגה קוטבית והן בהצגה אלגברית $a + bi$.', NULL, '["כתוב $-16 = 16\\,\\text{cis}(\\pi + 2\\pi k)$.","הוצא שורש רביעי למודול ולזווית עבור $k = 0, 1, 2, 3$."]'::jsonb, '$z^4 = 16\,\text{cis}(\pi + 2\pi k) \implies z_k = 2\,\text{cis}\left(\frac{\pi}{4} + \frac{\pi k}{2}\right)$ לכל $k \in \{0,1,2,3\}$.
בהצגה אלגברית (מאחר ש-$\cos(\pm\pi/4) = \frac{\sqrt{2}}{2}$):
$$z \in \{\sqrt{2} + i\sqrt{2},\; -\sqrt{2} + i\sqrt{2},\; -\sqrt{2} - i\sqrt{2},\; \sqrt{2} - i\sqrt{2}\}$$', 'הצגה קוטבית של $-16$ (25%), כל 4 השורשים הקוטביים (40%), המרה מדויקת ל-$\pm\sqrt{2} \pm i\sqrt{2}$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-01-T3-01', 'ALG-01', 'ALG-01-U4', 3, 'math_proof', 'רמת מבחן: שורשים מרוכבים של פולינום ממשי ופירוק מעל $\mathbb{R}$ ו-$\mathbb{C}$', 'נתון הפולינום $p(z) = z^4 - 4z^3 + 9z^2 - 16z + 20 \in \mathbb{R}[z]$.
1. הוכח כי אם $z_0 \in \mathbb{C}$ שורש של פולינום עם מקדמים ממשיים, אז גם הצמוד $\overline{z_0}$ הוא שורש.
2. נתון כי $z_1 = 2i$ הוא שורש של $p(z)$. מצא את כל שורשי $p(z)$ ופרק אותו לגורמים אי-פריקים מעל $\mathbb{C}$ ומעל $\mathbb{R}$.', NULL, '["השתמש בתכונות ההצמדה $\\overline{u+v}=\\bar{u}+\\bar{v}$, $\\overline{uv}=\\bar{u}\\bar{v}$ ו-$\\bar{a}=a$ לכל $a\\in\\mathbb{R}$.","חלק את $p(z)$ בגורם $(z-2i)(z+2i) = z^2 + 4$."]'::jsonb, '1. יהי $p(z)=\sum_{k=0}^n a_k z^k$ עם $a_k \in \mathbb{R}$. אם $p(z_0)=0$, אז:
$p(\overline{z_0}) = \sum_{k=0}^n a_k (\overline{z_0})^k = \sum_{k=0}^n \overline{a_k} \overline{z_0^k} = \overline{\sum_{k=0}^n a_k z_0^k} = \overline{p(z_0)} = \overline{0} = 0$.
2. מאחר ש-$2i$ שורש והמקדמים ממשיים, גם $-2i$ שורש, ולכן $(z-2i)(z+2i) = z^2+4$ מחלק את $p(z)$.
חילוק פולינומים נותן: $p(z) = (z^2 + 4)(z^2 - 4z + 5)$.
שורשי $z^2 - 4z + 5 = 0$ הם $z = \frac{4 \pm \sqrt{-4}}{2} = 2 \pm i$.
- מעל $\mathbb{R}$: $p(z) = (z^2 + 4)(z^2 - 4z + 5)$.
- מעל $\mathbb{C}$: $p(z) = (z-2i)(z+2i)(z-2-i)(z-2+i)$.', 'הוכחת שורש צמוד באמצעות תכונות הצמדה (35%), חילוק ב-$z^2+4$ וקבלת $z^2-4z+5$ (35%), שורשים $2\pm i$ ופירוק מלא מעל R ו-C (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-02-T1-01', 'ALG-02', 'ALG-02-U1', 1, 'multiple_choice', 'חימום: מספר פתרונות של מערכת ליניארית מדורגת', 'למערכת משוואות $Ax = b$ עם $A \in M_{3\times 4}(\mathbb{R})$ מתקיים $\text{rank}(A) = \text{rank}(A|b) = 3$.
מה ניתן להסיק על קבוצת הפתרונות של המערכת?', '[{"id":"A","label":"קיימים אינסוף פתרונות התלויים במשתנה חופשי יחיד.","is_correct":true},{"id":"B","label":"קיים פתרון יחיד משום ש-$\\text{rank}(A) = 3$.","is_correct":false},{"id":"C","label":"אין פתרון משום ש-$A$ אינה ריבועית.","is_correct":false},{"id":"D","label":"קיימים אינסוף פתרונות התלויים בשני משתנים חופשיים.","is_correct":false}]'::jsonb, '["מספר המשתנים החופשיים במערכת עקבית הוא $n - \\text{rank}(A)$."]'::jsonb, 'התשובה הנכונה היא **A**. מאחר ש-$\text{rank}(A)=\text{rank}(A|b)$, המערכת עקבית (יש פתרון), ומספר המשתנים החופשיים הוא $n - r = 4 - 3 = 1$, לכן אינסוף פתרונות בדרגת חופש 1.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-02-T2-01', 'ALG-02', 'ALG-02-U2', 2, 'math_calc', 'דירוג גאוס עם פרמטר $a$: סיווג פתרונות', 'נתונה מערכת המשוואות מעל $\mathbb{R}$:
$$\begin{cases} x + y + z = 2 \\ 2x + 3y + 2z = 5 \\ x + y + (a^2 - 3)z = a \end{cases}$$
קבע עבור אילו ערכי $a \in \mathbb{R}$ למערכת יש פתרון יחיד, אינסוף פתרונות, או אף פתרון.', NULL, '["החסר את השורה הראשונה מהשלישית ($R_3 \\leftarrow R_3 - R_1$) ופעמיים הראשונה מהשנייה.","שים לב לפירוק $a^2 - 4 = (a-2)(a+2)$."]'::jsonb, 'נדרג את המטריצה המורחבת: $R_2 \leftarrow R_2 - 2R_1,\; R_3 \leftarrow R_3 - R_1$:
$$\left(\begin{array}{ccc|c} 1 & 1 & 1 & 2 \\ 0 & 1 & 0 & 1 \\ 0 & 0 & a^2 - 4 & a - 2 \end{array}\right)$$
- **פתרון יחיד:** $a^2 - 4 \ne 0 \iff a \ne 2$ וגם $a \ne -2$.
- **אינסוף פתרונות:** $a = 2$ (השורה השלישית הופכת ל-$0 = 0$).
- **אין פתרון:** $a = -2$ (השורה השלישית הופכת ל-$0 = -4$, סתירה).', 'דירוג נכון לשורה $(0,0,a^2-4|a-2)$ (40%), תנאי פתרון יחיד $a\ne \pm 2$ (20%), הבחנה מדויקת בין $a=2$ לאינסוף ו-$a=-2$ לאין פתרון (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-02-T3-01', 'ALG-02', 'ALG-02-U3', 3, 'math_proof', 'רמת מבחן: מטריצה הפיכה מתוך משוואה מטריציונית והפיכות של $I - A$', 'תהי $A \in M_n(\mathbb{R})$ מטריצה המקיימת $A^3 = 0$ (נילפוטנטית מסדר 3).
1. הוכח כי $I - A$ הפיכה ומצא ביטוי מפורש ל-$(I - A)^{-1}$ כפולינום ב-$A$.
2. הוכח כי $A$ עצמה אינה יכולה להיות הפיכה.', NULL, '["היזכר בנוסחת הסכום ההנדסי $(I - A)(I + A + A^2) = I - A^3$.","בחלק 2: הנח בשלילה ש-$A^{-1}$ קיימת והכפל את $A^3 = 0$ ב-$(A^{-1})^3$."]'::jsonb, '1. נחשב ישירות:
$$(I - A)(I + A + A^2) = I + A + A^2 - A - A^2 - A^3 = I - A^3 = I - 0 = I$$
ובדומה $(I + A + A^2)(I - A) = I$. לכן $I - A$ הפיכה והופכיתה היא $(I - A)^{-1} = I + A + A^2$.
2. נניח בשלילה כי $A$ הפיכה. נכפול את $A^3 = 0$ שלוש פעמים משמאל ב-$A^{-1}$ ונקבל $I = 0$, סתירה (כי במטריצות מעל שדה $1 \ne 0$). לכן $A$ אינה הפיכה.', 'בדיקת מכפלה $(I-A)(I+A+A^2)=I$ וציון $A^3=0$ (55%), מציאת ההופכית המפורשת (15%), הוכחת אי-הפיכות A בשלילה (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-03-T1-01', 'ALG-03', 'ALG-03-U1', 1, 'multiple_choice', 'חימום: זיהוי תת-מרחב וקטורי ב-$\mathbb{R}^3$', 'איזו מבין הקבוצות הבאות היא **תת-מרחב וקטורי** של $\mathbb{R}^3$?', '[{"id":"A","label":"$W_1 = \\{(x,y,z) \\in \\mathbb{R}^3 : 2x - y + 5z = 0\\}$","is_correct":true},{"id":"B","label":"$W_2 = \\{(x,y,z) \\in \\mathbb{R}^3 : x + y + z = 1\\}$","is_correct":false},{"id":"C","label":"$W_3 = \\{(x,y,z) \\in \\mathbb{R}^3 : x^2 + y^2 = z\\}$","is_correct":false},{"id":"D","label":"$W_4 = \\{(x,y,z) \\in \\mathbb{R}^3 : xyz = 0\\}$","is_correct":false}]'::jsonb, '["בדוק הכלה של וקטור האפס $(0,0,0)$ וסגירות לחיבור ולכפל בסקלר."]'::jsonb, 'התשובה הנכונה היא **A**. $W_1$ הוא מרחב הפתרונות של משוואה ליניארית הומוגנית (כולל $0$ וסגור לצירופים ליניאריים). $W_2$ לא כולל את $0$, $W_3$ לא סגור לכפל בסקלר, ו-$W_4$ לא סגור לחיבור (למשל $(1,1,0)+(0,0,1)=(1,1,1)\notin W_4$).', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-03-T2-01', 'ALG-03', 'ALG-03-U4', 2, 'math_proof', 'משפט הממדים לסכום תת-מרחבים (גראסמן)', 'יהיו $U, W \subseteq \mathbb{R}^5$ תת-מרחבים המקיימים $\dim U = 3$ ו-$\dim W = 4$.
1. מהם הערכים האפשריים של $\dim(U \cap W)$?
2. האם ייתכן כי $\mathbb{R}^5 = U \oplus W$? נמק.', NULL, '["השתמש ב-$\\dim(U+W) = \\dim U + \\dim W - \\dim(U\\cap W)$ ובחסמים $\\dim W \\le \\dim(U+W) \\le 5$."]'::jsonb, '1. מאחר ש-$W \subseteq U+W \subseteq \mathbb{R}^5$, מתקיים $4 \le \dim(U+W) \le 5$.
ממשפט גראסמן: $\dim(U\cap W) = \dim U + \dim W - \dim(U+W) = 7 - \dim(U+W)$.
לכן $\dim(U\cap W) \in \{2, 3\}$.
2. **לא ייתכן**, שכן לסכום ישר נדרש $\dim(U\cap W) = 0$, ואילו כאן $\dim(U\cap W) \ge 2$.', 'חסמי $\dim(U+W)$ (35%), שימוש בגראסמן לקבלת $\{2,3\}$ (40%), שלילת סכום ישר (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-03-T3-01', 'ALG-03', 'ALG-03-U3', 3, 'math_proof', 'רמת מבחן: בסיס לסכום וחיתוך תת-מרחבים ב-$\mathbb{R}^4$', 'ב-$\mathbb{R}^4$ נתונים תת-המרחבים:
$U = \text{Span}\{(1, 1, 0, 1),\; (1, 0, 1, 0)\}$ ו-$W = \{(x,y,z,w) \in \mathbb{R}^4 : x - y - z = 0,\; x - w = 0\}$.
1. מצא בסיס וממד ל-$U \cap W$.
2. השתמש במשפט גראסמן לחישוב $\dim(U + W)$ ומצא בסיס ל-$U + W$.', NULL, '["וקטור כללי ב-$U$ הוא $a(1,1,0,1) + b(1,0,1,0) = (a+b, a, b, a)$. הצב אותו במשוואות $W$.","מצא תחילה בסיס וממד ל-$W$ מפתרון המערכת ההומוגנית."]'::jsonb, '1. וקטור ב-$U$ הוא $(a+b, a, b, a)$. נדרוש שיקיים את משוואות $W$:
- $x - y - z = (a+b) - a - b = 0$ (מתקיים תמיד!).
- $x - w = (a+b) - a = b = 0 \implies b = 0$.
לכן $U \cap W = \text{Span}\{(1, 1, 0, 1)\}$, ו-$\dim(U \cap W) = 1$.
2. ב-$W$: $x=w$ ו-$z = x - y$, לכן פתרון כללי $(x, y, x-y, x) = x(1,0,1,1) + y(0,1,-1,0)$, כלומר $\dim W = 2$.
מאחר ששני הווקטורים הפורשים את $U$ בת"ל, $\dim U = 2$.
לפי גראסמן: $\dim(U + W) = \dim U + \dim W - \dim(U \cap W) = 2 + 2 - 1 = 3$.
בסיס ל-$U+W$: נרחיב בסיס של $U \cap W$ — למשל $\{(1,1,0,1), (1,0,1,0), (0,1,-1,0)\}$.', 'הצבת וקטור כללי מ-U במשוואות W ומציאת בסיס $U\cap W$ (40%), חישוב $\dim W = 2$ ו-$\dim(U+W) = 3$ מגראסמן (35%), בניית בסיס תקין ל-$U+W$ (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-04-T1-01', 'ALG-04', 'ALG-04-U1', 1, 'math_calc', 'חימום: תכונות הדטרמיננטה על מכפלות וכפל בסקלר', 'תהיינה $A, B \in M_3(\mathbb{R})$ מטריצות המקיימות $\det(A) = 2$ ו-$\det(B) = -3$.
חשב את $\det(2 A^T B^{-1} A^2)$.', NULL, '["זכור כי עבור מטריצה מסדר $n \\times n$ מתקיים $\\det(cM) = c^n \\det(M)$!","השתמש בכפליות הדטרמיננטה וב-$\\det(A^T) = \\det(A)$, $\\det(B^{-1}) = 1/\\det(B)$."]'::jsonb, 'מאחר שהסדר הוא $n = 3$, מוציאים $2^3 = 8$:
$$\det(2 A^T B^{-1} A^2) = 2^3 \cdot \det(A^T) \cdot \det(B^{-1}) \cdot (\det A)^2 = 8 \cdot 2 \cdot \left(-\frac{1}{3}\right) \cdot 2^2 = -\frac{64}{3}$$', 'הוצאת $2^3=8$ (35%), שימוש בכפליות, שחלוף והופכית (35%), חישוב סופי $-64/3$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-04-T2-01', 'ALG-04', 'ALG-04-U2', 2, 'math_calc', 'חישוב דטרמיננטה $4 \times 4$ באמצעות פעולות שורה ופיתוח לפי עמודה', 'חשב את הדטרמיננטה של המטריצה:
$$A = \begin{pmatrix} 1 & 2 & 0 & 3 \\ 2 & 5 & 1 & 6 \\ 0 & 1 & 2 & 1 \\ 1 & 3 & 0 & 4 \end{pmatrix}$$', NULL, '["אפס מתחת לאיבר הפיבוט בעמודה הראשונה ($R_2 \\leftarrow R_2 - 2R_1,\\; R_4 \\leftarrow R_4 - R_1$).","לאחר מכן פתח לפי העמודה הראשונה וקבל דטרמיננטה $3 \\times 3$ פשוטה."]'::jsonb, 'נבצע $R_2 \leftarrow R_2 - 2R_1$ ו-$R_4 \leftarrow R_4 - R_1$ (אינן משנות דטרמיננטה):
$$\det(A) = \det\begin{pmatrix} 1 & 2 & 0 & 3 \\ 0 & 1 & 1 & 0 \\ 0 & 1 & 2 & 1 \\ 0 & 1 & 0 & 1 \end{pmatrix} = 1\cdot \det\begin{pmatrix} 1 & 1 & 0 \\ 1 & 2 & 1 \\ 1 & 0 & 1 \end{pmatrix}$$
נחסר שורה 1 משורות 2 ו-3: $\det\begin{pmatrix} 1 & 1 & 0 \\ 0 & 1 & 1 \\ 0 & -1 & 1 \end{pmatrix} = 1 \cdot (1\cdot 1 - 1(-1)) = 2$.', 'פעולות שורה משמרות דטרמיננטה (40%), צמצום למטריצה $3\times 3$ (30%), תוצאה סופית $\det(A)=2$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-04-T3-01', 'ALG-04', 'ALG-04-U3', 3, 'math_proof', 'רמת מבחן: דטרמיננטה של מטריצה אנטי-סימטרית מסדר אי-זוגי ונוסחת $\text{adj}(A)$', '1. תהי $A \in M_n(\mathbb{R})$ מטריצה אנטי-סימטרית ($A^T = -A$) כאשר $n$ **אי-זוגי**. הוכח כי $A$ אינה הפיכה.
2. תהי $B \in M_n(\mathbb{R})$ הפיכה ($n \ge 2$). הוכח כי $\det(\text{adj}(B)) = (\det B)^{n-1}$.', NULL, '["בחלק 1: קח דטרמיננטה משני אגפי $A^T = -A$ והשתמש ב-$(-1)^n = -1$.","בחלק 2: קח דטרמיננטה משני אגפי הזהות $B \\cdot \\text{adj}(B) = \\det(B) \\cdot I_n$."]'::jsonb, '1. $\det(A) = \det(A^T) = \det(-A) = (-1)^n \det(A)$. מאחר ש-$n$ אי-זוגי, $(-1)^n = -1$, ולכן $\det(A) = -\det(A) \implies 2\det(A) = 0 \implies \det(A) = 0$. מכאן $A$ אינה הפיכה.
2. ידוע כי $B \cdot \text{adj}(B) = \det(B) I_n$. ניקח דטרמיננטה משני האגפים:
$\det(B) \cdot \det(\text{adj}(B)) = \det(\det(B) I_n) = (\det B)^n$.
מאחר ש-$B$ הפיכה, $\det(B) \ne 0$, ונחלק ב-$\det(B)$ לקבלת $\det(\text{adj}(B)) = (\det B)^{n-1}$.', 'שימוש ב-$\det(A^T)=\det(-A)=(-1)^n\det(A)$ והסקת $\det(A)=0$ (50%), זהות $B\cdot\text{adj}(B)=\det(B)I_n$ והסקת $(\det B)^{n-1}$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-05-T1-01', 'ALG-05', 'ALG-05-U1', 1, 'multiple_choice', 'חימום: משפט הממדים להעתקות ליניאריות (Rank-Nullity)', 'תהי $T: \mathbb{R}^5 \to \mathbb{R}^3$ העתקה ליניארית שהיא **על** (Surjective).
מהו ממד הגרעין $\dim(\ker T)$?', '[{"id":"A","label":"$2$, כי $\\dim(\\ker T) = 5 - \\dim(\\text{Im} T) = 5 - 3 = 2$.","is_correct":true},{"id":"B","label":"$0$, כי כל העתקה על היא גם חד-חד-ערכית.","is_correct":false},{"id":"C","label":"$3$, כי ממד הטווח הוא $3$.","is_correct":false},{"id":"D","label":"אי אפשר לדעת בלי נוסחת $T$ המפורשת.","is_correct":false}]'::jsonb, '["אם $T$ על $\\mathbb{R}^3$, אז $\\text{Im}(T) = \\mathbb{R}^3$ ולכן $\\dim(\\text{Im} T) = 3$."]'::jsonb, 'התשובה הנכונה היא **A**. לפי משפט הממדים $\dim(\ker T) + \dim(\text{Im} T) = \dim(\mathbb{R}^5) = 5$. מכיוון ש-$T$ על, $\dim(\text{Im} T) = 3$ ולכן $\dim(\ker T) = 2$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-05-T2-01', 'ALG-05', 'ALG-05-U2', 2, 'math_proof', 'גרעין, תמונה ומשפט הממדים בהעתקה ליניארית', 'תהי $T: V \to V$ העתקה ליניארית ממרחב ממימד סופי $V$ לעצמו המקיימת $T^2 = T$ (הטלה).
הוכח כי $V = \ker(T) \oplus \text{Im}(T)$.', NULL, '["כדי להראות $\\ker(T) \\cap \\text{Im}(T) = \\{0\\}$, קח $w = T(u)$ המקיים $T(w)=0$ והפעל $T^2=T$.","הוכח ש-$V = \\ker(T) + \\text{Im}(T)$ בעזרת פירוק מפורש $v = (v - T(v)) + T(v)$ (או בעזרת משפט הממדים!)."]'::jsonb, '**חיתוך טריוויאלי:** יהי $w \in \ker(T) \cap \text{Im}(T)$. אז $w = T(u)$ עבור $u\in V$ וכן $T(w) = 0$.
לכן $0 = T(w) = T(T(u)) = T^2(u) = T(u) = w$, כלומר $\ker(T) \cap \text{Im}(T) = \{0\}$.

**סכום מלא:** לכל $v \in V$ נכתוב $v = (v - T(v)) + T(v)$. אכן $T(v) \in \text{Im}(T)$, ו-$T(v - T(v)) = T(v) - T^2(v) = 0 \implies v - T(v) \in \ker(T)$.
(לחלופין, ממשפט הממדים $\dim(\ker T + \text{Im} T) = \dim\ker T + \dim\text{Im} T - 0 = \dim V$). מ.ש.ל.', 'הוכחת חיתוך אפס (50%), הוכחת פרישה/שוויון ממדים (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-05-T3-01', 'ALG-05', 'ALG-05-U3', 3, 'math_proof', 'רמת מבחן: בניית העתקה ליניארית מאופיינים של גרעין ותמונה (איזומורפיזם)', 'יהי $V = \mathbb{R}_2[x]$ מרחב הפולינומים ממעלה $\le 2$, ותוגדר $T: \mathbb{R}_2[x] \to \mathbb{R}^3$ ע"י:
$$T(p) = (p(0),\; p''(0),\; p(1))$$
1. הוכח כי $T$ ליניארית.
2. הוכח כי $T$ איזומורפיזם (ח"ע ועל) ומצא את $T^{-1}(a, b, c)$.', NULL, '["בדוק את $\\ker(T)$ עבור $p(x) = \\alpha + \\beta x + \\gamma x^2$ והראה שהפתרון יחיד ($0$).","השתמש בשוויון הממדים $\\dim(\\mathbb{R}_2[x]) = \\dim(\\mathbb{R}^3) = 3$ כדי להסיק ש-ח\"ע $\\iff$ על."]'::jsonb, '1. ליניאריות נובעת ישירות מליניאריות ההצבה והגזירה: $T(cp+q) = (cp(0)+q(0), cp''(0)+q''(0), cp(1)+q(1)) = cT(p)+T(q)$.
2. נסמן $p(x) = \alpha + \beta x + \gamma x^2$. אז $p(0)=\alpha,\; p''(0)=\beta,\; p(1)=\alpha+\beta+\gamma$.
אם $p \in \ker(T)$, אז $\alpha=0,\; \beta=0,\; \alpha+\beta+\gamma=0 \implies \gamma=0$, כלומר $\ker(T)=\{0\}$ ו-$T$ ח"ע.
מאחר ש-$\dim(\mathbb{R}_2[x]) = 3 = \dim(\mathbb{R}^3)$, $T$ היא גם על ולכן איזומורפיזם.
מתוך $\alpha=a,\; \beta=b,\; \gamma=c-a-b$ מקבלים: $T^{-1}(a,b,c) = a + bx + (c-a-b)x^2$.', 'הוכחת ליניאריות (20%), הוכחת $\ker(T)=\{0\}$ ושוויון ממדים להסקת איזומורפיזם (45%), מציאת $T^{-1}(a,b,c)$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-06-T1-01', 'ALG-06', 'ALG-06-U1', 1, 'math_calc', 'חימום: מציאת המטריצה המייצגת של העתקה בבסיס הסטנדרטי', 'תהי $T: \mathbb{R}^2 \to \mathbb{R}^3$ מוגדרת ע"י $T(x, y) = (2x - y,\; x + 3y,\; -4y)$.
מצא את המטריצה המייצגת $[T]_E^F$ ביחס לבסיסים הסטנדרטיים, וחשב את $[T(3, -1)]_F$ באמצעות כפל מטריצות.', NULL, '["עמודות המטריצה המייצגת הן $T(e_1) = T(1,0)$ ו-$T(e_2) = T(0,1)$."]'::jsonb, '$T(1,0) = (2, 1, 0)^T$ ו-$T(0,1) = (-1, 3, -4)^T$, לכן:
$$[T]_E^F = \begin{pmatrix} 2 & -1 \\ 1 & 3 \\ 0 & -4 \end{pmatrix}$$
כפל: $[T]_E^F \begin{pmatrix} 3 \\ -1 \end{pmatrix} = \begin{pmatrix} 7 \\ 0 \\ 4 \end{pmatrix}$.', 'חישוב תמונות וקטורי הבסיס ובניית מטריצה $3\times 2$ (60%), כפל מטריצות לקבלת $(7,0,4)^T$ (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-06-T2-01', 'ALG-06', 'ALG-06-U2', 2, 'math_calc', 'מטריצת מעבר ונוסחת דמיון $[T]_B = P^{-1}[T]_E P$', 'יהי $T: \mathbb{R}^2 \to \mathbb{R}^2$ אופרטור עם מטריצה בבסיס הסטנדרטי $E$: $[T]_E = \begin{pmatrix} 4 & -2 \\ 1 & 1 \end{pmatrix}$, ויהי הבסיס $B = \{(2, 1),\; (1, 1)\}$.
1. רשום את מטריצת המעבר $P = [I]_B^E$ ומצא את $P^{-1}$.
2. חשב את $[T]_B = P^{-1}[T]_E P$.', NULL, '["עמודות $P$ הן וקטורי הבסיס $B$: $P = \\begin{pmatrix} 2 & 1 \\\\ 1 & 1 \\end{pmatrix}$ עם $\\det(P)=1$.","בדוק שהמטריצה המתקבלת $[T]_B$ יוצאת אלכסונית!"]'::jsonb, '1. $P = \begin{pmatrix} 2 & 1 \\ 1 & 1 \end{pmatrix}$, $\det(P) = 2 - 1 = 1$, ולכן $P^{-1} = \begin{pmatrix} 1 & -1 \\ -1 & 2 \end{pmatrix}$.
2. $[T]_E P = \begin{pmatrix} 4 & -2 \\ 1 & 1 \end{pmatrix}\begin{pmatrix} 2 & 1 \\ 1 & 1 \end{pmatrix} = \begin{pmatrix} 6 & 2 \\ 3 & 2 \end{pmatrix}$.
כפל משמאל ב-$P^{-1}$: $[T]_B = \begin{pmatrix} 1 & -1 \\ -1 & 2 \end{pmatrix}\begin{pmatrix} 6 & 2 \\ 3 & 2 \end{pmatrix} = \begin{pmatrix} 3 & 0 \\ 0 & 2 \end{pmatrix}$.', 'בניית $P$ וחישוב $P^{-1}$ (40%), יישום נכון של $P^{-1}[T]_E P$ (30%), קבלת המטריצה האלכסונית $\text{diag}(3,2)$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-06-T3-01', 'ALG-06', 'ALG-06-U3', 3, 'math_proof', 'רמת מבחן: שמורות של מטריצות דומות ($\text{tr}, \det, \text{rank}$)', 'תהיינה $A, B \in M_n(\mathbb{R})$ מטריצות דומות, כלומר קיימת $P$ הפיכה כך ש-$B = P^{-1} A P$.
1. הוכח כי $\text{tr}(B) = \text{tr}(A)$ ו-$\det(B) = \det(A)$.
2. הוכח כי לכל פולינום $q(x) \in \mathbb{R}[x]$ מתקיים $q(B) = P^{-1} q(A) P$, והסק כי ל-$A$ ו-$B$ אותו פולינום אופייני.', NULL, '["השתמש בתכונת העקבה $\\text{tr}(XY) = \\text{tr}(YX)$ עבור $X = P^{-1}A$ ו-$Y = P$.","הראה באינדוקציה ש-$B^k = P^{-1} A^k P$, ובפולינום האופייני הוצא $P^{-1}$ ו-$P$ מתוך $\\lambda I - P^{-1}AP$."]'::jsonb, '1. $\text{tr}(B) = \text{tr}((P^{-1}A)P) = \text{tr}(P(P^{-1}A)) = \text{tr}(A)$.
$\det(B) = \det(P^{-1})\det(A)\det(P) = \det(P)^{-1}\det(A)\det(P) = \det(A)$.
2. באינדוקציה על $k$: $B^k = (P^{-1}AP)^k = P^{-1} A^k P$, ומליניאריות כפל מטריצות $q(B) = \sum c_k P^{-1}A^k P = P^{-1} q(A) P$.
פולינום אופייני: $p_B(\lambda) = \det(\lambda I - P^{-1}AP) = \det(P^{-1}(\lambda I - A)P) = \det(\lambda I - A) = p_A(\lambda)$.', 'הוכחת שוויון עקבה ודטרמיננטה (40%), הוכחת $q(B)=P^{-1}q(A)P$ (30%), הוכחת שוויון פולינום אופייני (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-07-T1-01', 'ALG-07', 'ALG-07-U1', 1, 'multiple_choice', 'חימום: ריבוי אלגברי מול ריבוי גיאומטרי ותנאי לכסון', 'למטריצה $A \in M_3(\mathbb{R})$ הפולינום האופייני הוא $p_A(\lambda) = (\lambda - 2)^2(\lambda + 1)$.
איזה תנאי הכרחי ומספיק כדי ש-$A$ תהיה **לכסינה** מעל $\mathbb{R}$?', '[{"id":"A","label":"$\\dim\\ker(A - 2I) = 2$ (הריבוי הגיאומטרי של $\\lambda = 2$ שווה לריבוי האלגברי $2$).","is_correct":true},{"id":"B","label":"$\\det(A) \\ne 0$, משום שכל מטריצה הפיכה היא לכסינה.","is_correct":false},{"id":"C","label":"$\\dim\\ker(A - 2I) = 1$, כדי שיהיו בדיוק שני וקטורים עצמיים.","is_correct":false},{"id":"D","label":"$A$ תמיד לכסינה משום שכל השורשים של $p_A(\\lambda)$ ממשיים.","is_correct":false}]'::jsonb, '["עבור $\\lambda = -1$ הריבוי האלגברי הוא $1$, ולכן הריבוי הגיאומטרי הוא אוטומטית $1$. מה קורה ב-$\\lambda = 2$?"]'::jsonb, 'התשובה הנכונה היא **A**. מטריצה לכסינה מעל $\mathbb{R}$ אם ורק אם $p_A(\lambda)$ מתפרק לגורמים ליניאריים מעל $\mathbb{R}$ ולכל ע"ע מתקיים $g_\lambda = a_\lambda$. ל-$-1$ מתקיים $1 \le g_{-1} \le 1$, לכן התנאי הוא $g_2 = \dim\ker(A-2I) = 2$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-07-T2-01', 'ALG-07', 'ALG-07-U2', 2, 'math_calc', 'לכסון מטריצה $3\times 3$ ובניית $P$ ו-$D$', 'נתונה המטריצה $A = \begin{pmatrix} 2 & 0 & 0 \\ 1 & 2 & 1 \\ -1 & 0 & 1 \end{pmatrix}$.
1. מצא את הפולינום האופייני ואת כל הערכים העצמיים של $A$.
2. בדוק האם $A$ לכסינה; אם כן, מצא מטריצה הפיכה $P$ ומטריצה אלכסונית $D$ כך ש-$P^{-1}AP = D$.', NULL, '["פתח את $\\det(\\lambda I - A)$ לפי השורה הראשונה.","מצא בסיס ל-$\\ker(A - 2I)$ — בדוק אם דרגת $A - 2I$ היא $1$ או $2$."]'::jsonb, '1. $p_A(\lambda) = (\lambda - 2)\det\begin{pmatrix} \lambda - 2 & -1 \\ 0 & \lambda - 1 \end{pmatrix} = (\lambda - 2)^2(\lambda - 1)$. ע"ע: $\lambda_1 = 2$ ($a=2$), $\lambda_2 = 1$ ($a=1$).
2. עבור $\lambda = 2$: $A - 2I = \begin{pmatrix} 0 & 0 & 0 \\ 1 & 0 & 1 \\ -1 & 0 & -1 \end{pmatrix}$, שדרגתה $1$, ולכן $\dim\ker(A-2I) = 3 - 1 = 2 = a_2$. המטריצה **לכסינה**!
וקטורים עצמיים ל-$\lambda = 2$: $(0,1,0)^T,\; (1,0,-1)^T$.
עבור $\lambda = 1$: $A - I = \begin{pmatrix} 1 & 0 & 0 \\ 1 & 1 & 1 \\ -1 & 0 & 0 \end{pmatrix} \implies v_3 = (0, -1, 1)^T$.
לכן $P = \begin{pmatrix} 0 & 1 & 0 \\ 1 & 0 & -1 \\ 0 & -1 & 1 \end{pmatrix}$ ו-$D = \text{diag}(2, 2, 1)$.', 'פולינום אופייני $(\lambda-2)^2(\lambda-1)$ (30%), חישוב מרחבים עצמיים ואימות לכסינות (40%), רישום $P$ ו-$D$ תואמים (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-07-T3-01', 'ALG-07', 'ALG-07-U4', 3, 'math_proof', '[השלמת פער] קיילי-המילטון: ביטוי A⁻¹ ו-A⁴ כפולינום ב-A', 'תהי $A = \begin{pmatrix} 2 & 1 \\ 1 & 3 \end{pmatrix}$.
1. חשב את הפולינום האופייני $p_A(\lambda)$.
2. השתמש **במשפט קיילי-המילטון בלבד** (ללא דירוג!) כדי לבטא את $A^{-1}$ ולחשב את $A^4 - 5A^3 + 5A^2 + A$.', NULL, '["למטריצה $2\\times 2$: $p_A(\\lambda) = \\lambda^2 - \\text{tr}(A)\\lambda + \\det(A)$.","הצב $p_A(A) = 0$, בודד את $I$ והכפל ב-$A^{-1}$.","הוצא גורם משותף $A^2$ משלושת האיברים הראשונים ב-$A^4 - 5A^3 + 5A^2 + A$."]'::jsonb, '1. $\text{tr}(A) = 5$, $\det(A) = 6 - 1 = 5$, לכן $p_A(\lambda) = \lambda^2 - 5\lambda + 5$.
2. לפי קיילי-המילטון: $A^2 - 5A + 5I = 0$.
- **מציאת $A^{-1}$:** $A(5I - A) = 5I \implies A^{-1} = \frac{1}{5}(5I - A) = I - \frac{1}{5}A = \frac{1}{5}\begin{pmatrix} 3 & -1 \\ -1 & 2 \end{pmatrix}$.
- **חישוב הביטוי:** $A^4 - 5A^3 + 5A^2 + A = A^2\underbrace{(A^2 - 5A + 5I)}_{0} + A = A = \begin{pmatrix} 2 & 1 \\ 1 & 3 \end{pmatrix}$.', 'פולינום אופייני (25%), מציאת $A^{-1}$ מקיילי-המילטון (40%), פישוט $A^4-5A^3+5A^2+A = A$ (35%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-07-T3-02', 'ALG-07', 'ALG-07-U4', 3, 'math_proof', '[השלמת פער] רמת מבחן: חישוב $A^{10}$ עם קיילי-המילטון והוכחת קשר ללכסון', 'נתונה המטריצה $A = \begin{pmatrix} 3 & -2 \\ 1 & 0 \end{pmatrix}$.
1. מצא את הפולינום האופייני $p_A(\lambda)$ והשתמש במשפט קיילי-המילטון ובחלוקת פולינומים עם שארית כדי למצוא ביטוי ליניארי $A^{10} = \alpha A + \beta I$.
2. חשב את המטריצה $A^{10}$ במפורש.', NULL, '["חלק את $x^{10}$ ב-$p_A(x) = (x-1)(x-2)$: $x^{10} = q(x)(x-1)(x-2) + \\alpha x + \\beta$.","הצב $x=1$ ו-$x=2$ למציאת $\\alpha$ ו-$\\beta$, ואז הצב את המטריצה $A$ לפי קיילי-המילטון ($p_A(A)=0$)."]'::jsonb, '1. $\text{tr}(A) = 3,\; \det(A) = 2 \implies p_A(\lambda) = \lambda^2 - 3\lambda + 2 = (\lambda - 1)(\lambda - 2)$.
נכתוב $x^{10} = q(x)p_A(x) + \alpha x + \beta$.
- הצבת $x=1$: $1 = \alpha + \beta$.
- הצבת $x=2$: $2^{10} = 1024 = 2\alpha + \beta$.
חיסור נותן $\alpha = 1023$ ו-$\beta = -1022$.
לפי קיילי-המילטון $p_A(A) = 0$, ולכן $A^{10} = 1023 A - 1022 I$.
2. הצבה: $A^{10} = \begin{pmatrix} 3069 - 1022 & -2046 \\ 1023 & -1022 \end{pmatrix} = \begin{pmatrix} 2047 & -2046 \\ 1023 & -1022 \end{pmatrix}$.', 'פולינום אופייני $(\lambda-1)(\lambda-2)$ (25%), חלוקת פולינומים ומציאת $\alpha=1023, \beta=-1022$ (40%), שימוש בקיילי-המילטון וחישוב המטריצה הסופית (35%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-01-T1-01', 'CALC-01', 'CALC-01-U1', 1, 'multiple_choice', 'חימום: חסם עליון (Supremum) מול מקסימום של קבוצה', 'תהי הקבוצה $A = \left\{ 2 - \frac{1}{n} : n \in \mathbb{N} \right\}$. מה נכון לגבי $\sup A$ ו-$\max A$?', '[{"id":"A","label":"$\\sup A = 2$, ואין לקבוצה מקסימום ($2 \\notin A$).","is_correct":true},{"id":"B","label":"$\\sup A = \\max A = 2$.","is_correct":false},{"id":"C","label":"$\\sup A = 1$, ו-$\\max A = 1$.","is_correct":false},{"id":"D","label":"הקבוצה אינה חסומה מלעיל.","is_correct":false}]'::jsonb, '["בדוק האם לכל $n \\in \\mathbb{N}$ מתקיים $2 - 1/n < 2$, והאם לכל $\\varepsilon > 0$ קיים $n$ עם $2 - 1/n > 2 - \\varepsilon$."]'::jsonb, 'התשובה הנכונה היא **A**. לכל $n \ge 1$, $2 - \frac{1}{n} < 2$ ולכן $2$ חסם מלעיל שאינו בקבוצה (אין מקסימום). מתכונת ארכימדס לכל $\varepsilon > 0$ קיים $n > 1/\varepsilon$ ולכן $2 - 1/n > 2 - \varepsilon$, מכאן $\sup A = 2$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-01-T2-01', 'CALC-01', 'CALC-01-U2', 2, 'math_proof', 'הוכחת $\inf$ ו-$\sup$ של קבוצה דו-פרמטרית דרך ארכימדס', 'תהי $S = \left\{ \frac{m}{m + n} : m, n \in \mathbb{N} \right\}$.
מצא והוכח מהם $\inf S$ ו-$\sup S$, וקבע האם קיימים $\min S$ או $\max S$.', NULL, '["הראה ראשית $0 < \\frac{m}{m+n} < 1$ לכל $m, n \\in \\mathbb{N}$.","לקבלת קרבה ל-$0$ בחר $m=1$ ו-$n$ גדול מאוד; לקרבה ל-$1$ בחר $n=1$ ו-$m$ גדול מאוד."]'::jsonb, 'לכל $m, n \in \mathbb{N}$ מתקיים $0 < m < m+n \implies 0 < \frac{m}{m+n} < 1$. לכן $0$ חסם מלרע ו-$1$ חסם מלעיל (ואינם ב-$S$, לכן אין min ואין max).
- **הוכחת $\inf S = 0$:** יהי $\varepsilon > 0$. מתכונת ארכימדס קיים $n \in \mathbb{N}$ כך ש-$n > \frac{1}{\varepsilon}$. נבחר $m=1$, ונקבל $\frac{1}{1+n} < \frac{1}{n} < \varepsilon = 0 + \varepsilon$.
- **הוכחת $\sup S = 1$:** יהי $\varepsilon > 0$. קיים $m > \frac{1}{\varepsilon}$. נבחר $n=1$: $\frac{m}{m+1} = 1 - \frac{1}{m+1} > 1 - \varepsilon$.', 'הוכחת חסמים $0 < x < 1$ ושלילת min/max (30%), הוכחת $\inf S = 0$ עם ארכימדס (35%), הוכחת $\sup S = 1$ עם ארכימדס (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-01-T3-01', 'CALC-01', 'CALC-01-U3', 3, 'math_proof', 'רמת מבחן: אקסיומת השלמות — $\sup(A + B) = \sup A + \sup B$', 'תהיינה $A, B \subseteq \mathbb{R}$ קבוצות לא ריקות וחסומות מלעיל, ונסמן $A + B = \{a + b : a \in A,\; b \in B\}$.
הוכח כי $A + B$ חסומה מלעיל וכי $\sup(A + B) = \sup A + \sup B$.', NULL, '["הוכח בשני כיוונים: ראשית ש-$\\sup A + \\sup B$ הוא חסם מלעיל של $A+B$ (ולכן $\\sup(A+B) \\le \\sup A + \\sup B$).","בכיוון ההפוך, לכל $\\varepsilon > 0$ בחר $a \\in A$ עם $a > \\sup A - \\varepsilon/2$ ו-$b \\in B$ עם $b > \\sup B - \\varepsilon/2$."]'::jsonb, 'נסמן $M_A = \sup A,\; M_B = \sup B$.
1. **חסם מלעיל:** לכל $a \in A$ ו-$b \in B$ מתקיים $a \le M_A$ ו-$b \le M_B$, לכן $a + b \le M_A + M_B$. לפיכך $A+B$ חסומה מלעיל (ולא ריקה) ולכן קיים $\sup(A+B) \le M_A + M_B$.
2. **החסם הקטן ביותר:** יהי $\varepsilon > 0$. מאפיון הסופרמום קיימים $a \in A$ עם $a > M_A - \frac{\varepsilon}{2}$ ו-$b \in B$ עם $b > M_B - \frac{\varepsilon}{2}$.
חיבור נותן $a + b > M_A + M_B - \varepsilon$, כאשר $a + b \in A+B$. לכן $M_A + M_B - \varepsilon$ אינו חסם מלעיל, ומכאן $\sup(A+B) = M_A + M_B$.', 'הוכחת $M_A+M_B$ כחסם מלעיל ואי-שוויון $\le$ (45%), שימוש ב-$\varepsilon/2$ למציאת $a\in A, b\in B$ (40%), סגירת השוויון (15%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-02-T1-01', 'CALC-02', 'CALC-02-U1', 1, 'math_calc', 'חימום: חישוב גבולות טריגונומטריים ואלגבריים בסיסיים', 'חשב את שני הגבולות הבאים:
1. $\lim_{x \to 0} \frac{\sin(5x)}{\tan(3x)}$
2. $\lim_{x \to 4} \frac{\sqrt{x} - 2}{x - 4}$', NULL, '["השתמש בגבול היסודי $\\lim_{u\\to 0}\\frac{\\sin u}{u} = 1$.","בחלק 2 פרק $x - 4 = (\\sqrt{x}-2)(\\sqrt{x}+2)$."]'::jsonb, '1. $\frac{\sin(5x)}{\tan(3x)} = \frac{\sin(5x)}{5x} \cdot \frac{3x}{\sin(3x)} \cdot \cos(3x) \cdot \frac{5}{3} \xrightarrow{x\to 0} 1 \cdot 1 \cdot 1 \cdot \frac{5}{3} = \frac{5}{3}$.
2. $\frac{\sqrt{x}-2}{x-4} = \frac{\sqrt{x}-2}{(\sqrt{x}-2)(\sqrt{x}+2)} = \frac{1}{\sqrt{x}+2} \xrightarrow{x\to 4} \frac{1}{4}$.', 'שימוש בגבול היסודי וקבלת $5/3$ (50%), פירוק לגורמים/צמוד וקבלת $1/4$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-02-T2-01', 'CALC-02', 'CALC-02-U2', 2, 'math_proof', 'הוכחת גבול לפי הגדרת ε-δ (פונקציה ריבועית)', 'הוכח ישירות לפי הגדרת קושי ($\varepsilon$-$\delta$) כי $$\lim_{x \to 3} (x^2 - 2x) = 3$$', NULL, '["פרק לגורמים: $|(x^2 - 2x) - 3| = |x - 3|\\cdot|x + 1|$.","דרוש תחילה $\\delta \\le 1$ כדי לחסום את $|x+1|$ מעל (מ-$|x-3|<1 \\implies 2<x<4 \\implies |x+1|<5$)."]'::jsonb, 'יהי $\varepsilon > 0$. נבחר $\delta = \min\left(1, \frac{\varepsilon}{5}\right) > 0$.
עבור כל $x$ המקיים $0 < |x - 3| < \delta$:
ראשית $|x - 3| < 1 \implies 2 < x < 4 \implies 3 < x + 1 < 5 \implies |x + 1| < 5$.
לכן:
$$|(x^2 - 2x) - 3| = |x - 3|\cdot|x + 1| < \frac{\varepsilon}{5} \cdot 5 = \varepsilon$$
מ.ש.ל.', 'פירוק לגורמים (25%), חסימת $|x+1|$ דרך $\delta \le 1$ (35%), בחירת $\delta = \min(1, \varepsilon/5)$ וסגירת האי-שוויון (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-02-T3-01', 'CALC-02', 'CALC-02-U4', 3, 'math_calc', 'רמת מבחן: גבול עם אי-וודאות $1^\infty$ ומשפט הסנדוויץ''', '1. חשב את הגבול $\lim_{x \to \infty} \left(\frac{x^2 + 3x + 1}{x^2 - x + 2}\right)^{2x - 1}$.
2. הוכח באמצעות משפט הסנדוויץ'' כי $\lim_{x \to 0} x^2 \cos\left(\frac{1}{x^3}\right) = 0$.', NULL, '["רשום $\\frac{x^2+3x+1}{x^2-x+2} = 1 + \\frac{4x-1}{x^2-x+2}$ והעבר לתבנית $(1 + u)^{1/u} \\to e$.","השתמש בחסם $-1 \\le \\cos(1/x^3) \\le 1$."]'::jsonb, '1. נכתוב $\frac{x^2+3x+1}{x^2-x+2} = 1 + \frac{4x-1}{x^2-x+2}$. נסמן $u(x) = \frac{4x-1}{x^2-x+2} \to 0$.
החזקה האפקטיבית היא $u(x)(2x-1) = \frac{(4x-1)(2x-1)}{x^2-x+2} = \frac{8x^2 - 6x + 1}{x^2 - x + 2} \xrightarrow{x\to\infty} 8$.
לכן הגבול הוא $e^8$.
2. לכל $x \ne 0$: $-x^2 \le x^2\cos(1/x^3) \le x^2$. מאחר ש-$\lim_{x\to 0}(-x^2) = \lim_{x\to 0} x^2 = 0$, ממשפט הסנדוויץ'' הגבול הוא $0$.', 'העברה לתבנית $1+u$ (30%), חישוב מעריך $8$ וקבלת $e^8$ (40%), חסמי סנדוויץ'' $-x^2 \le f(x) \le x^2$ ומסקנה (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-03-T1-01', 'CALC-03', 'CALC-03-U1', 1, 'multiple_choice', 'חימום: משפט בולצאנו-ויירשטראס וסדרות חסומות', 'איזו מהטענות הבאות **נכונה תמיד** עבור כל סדרה ממשית $(a_n)$?', '[{"id":"A","label":"אם $(a_n)$ חסומה, קיימת לה תת-סדרה מתכנסת.","is_correct":true},{"id":"B","label":"אם $(a_n)$ חסומה, אז היא בהכרח מתכנסת.","is_correct":false},{"id":"C","label":"אם $(a_n)$ מונוטונית, אז היא בהכרח מתכנסת לגבול סופי.","is_correct":false},{"id":"D","label":"אם $a_{n+1} - a_n \\to 0$, אז $(a_n)$ בהכרח סדרת קושי.","is_correct":false}]'::jsonb, '["זכור דוגמאות נגדיות: $(-1)^n$, $a_n = n$, ו-$a_n = \\ln n$."]'::jsonb, 'התשובה הנכונה היא **A** (זהו בדיוק משפט בולצאנו-ויירשטראס). B נפסלת ע"י $(-1)^n$, C נפסלת ע"י $a_n = n$, ו-D נפסלת ע"י $a_n = \ln n$ או $\sum_{k=1}^n \frac{1}{k}$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-03-T2-01', 'CALC-03', 'CALC-03-U2', 2, 'math_proof', 'סדרה רקורסיבית: הוכחת חסימות, מונוטוניות ומציאת הגבול', 'נתונה הסדרה $a_1 = 1,\; a_{n+1} = \sqrt{2 + a_n}$ לכל $n \ge 1$.
1. הוכח באינדוקציה כי $1 \le a_n < 2$ לכל $n \in \mathbb{N}$.
2. הוכח כי $(a_n)$ עולה מונוטונית, הסיק שהיא מתכנסת, ומצא את $\lim_{n\to\infty} a_n$.', NULL, '["בדוק את סימן $a_{n+1}^2 - a_n^2 = 2 + a_n - a_n^2 = (2 - a_n)(a_n + 1)$.","לאחר שהוכחת קיום גבול $L$, השווה $L = \\sqrt{2 + L}$ ופסול את השורש השלילי."]'::jsonb, '1. **חסימות באינדוקציה:** בסיס $n=1$: $1 \le a_1 = 1 < 2$. הנחה: $1 \le a_n < 2$. צעד: $3 \le 2 + a_n < 4 \implies 1 < \sqrt{3} \le a_{n+1} < 2$.
2. **מונוטוניות:** $a_{n+1}^2 - a_n^2 = 2 + a_n - a_n^2 = (2 - a_n)(a_n + 1) > 0$ כי $1 \le a_n < 2$. מאחר ש-$a_n > 0$, מתקיים $a_{n+1} > a_n$ (עולה).
סדרה עולה וחסומה מלעיל מתכנסת לגבול סופי $L \in [1, 2]$.
מעבר לגבול בנוסחת הנסיגה: $L = \sqrt{2 + L} \implies L^2 - L - 2 = 0 \implies (L-2)(L+1) = 0$. מאחר ש-$L \ge 1$, מתקיים $L = 2$.', 'הוכחת חסימות באינדוקציה (35%), הוכחת מונוטוניות עולה והסקת התכנסות (35%), פתרון $L=2$ ופסילת $-1$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-03-T3-01', 'CALC-03', 'CALC-03-U4', 3, 'math_proof', 'רמת מבחן: קריטריון קושי ודוגמה נגדית לסדרה מתבדרת', '1. תהי $S_n = \sum_{k=1}^n \frac{1}{k}$. הוכח ישירות בעזרת קריטריון קושי כי $(S_n)$ אינה מתכנסת.
2. תהי $(x_n)$ סדרה המקיימת $|x_{n+1} - x_n| \le \frac{1}{2^n}$ לכל $n \ge 1$. הוכח כי $(x_n)$ מתכנסת.', NULL, '["בחלק 1: הערך את ההפרש $|S_{2n} - S_n| = \\frac{1}{n+1} + \\dots + \\frac{1}{2n} \\ge n \\cdot \\frac{1}{2n} = \\frac{1}{2}$.","בחלק 2: השתמש באי-שוויון המשולש על $|x_m - x_n|$ וסכום טור הנדסי."]'::jsonb, '1. לכל $n \ge 1$: $S_{2n} - S_n = \sum_{k=n+1}^{2n} \frac{1}{k} \ge \sum_{k=n+1}^{2n} \frac{1}{2n} = n\cdot\frac{1}{2n} = \frac{1}{2}$.
לכן עבור $\varepsilon_0 = \frac{1}{2}$ לא קיים $N$ כך שלכל $m > n > N$ יתקיים $|S_m - S_n| < \frac{1}{2}$. לכן אינה סדרת קושי ואינה מתכנסת.
2. לכל $m > n \ge 1$, מאי-שוויון המשולש:
$|x_m - x_n| \le \sum_{k=n}^{m-1} |x_{k+1} - x_k| \le \sum_{k=n}^{m-1} \frac{1}{2^k} < \frac{1}{2^{n-1}} \xrightarrow{n\to\infty} 0$.
לכן $(x_n)$ סדרת קושי ב-$\mathbb{R}$, ומקריטריון קושי היא מתכנסת.', 'הוכחת $S_{2n}-S_n \ge 1/2$ ושלילת קושי (50%), אי-שוויון המשולש וטור הנדסי $1/2^{n-1}$ להוכחת התכנסות $(x_n)$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-04-T1-01', 'CALC-04', 'CALC-04-U1', 1, 'multiple_choice', 'חימום: מיון נקודות אי-רציפות', 'מהו סוג נקודת אי-הרציפות של $f(x) = \frac{\sin x}{x}$ ב-$x=0$, ושל $g(x) = \frac{|x|}{x}$ ב-$x=0$?', '[{"id":"A","label":"ב-$f$: סליקה; ב-$g$: קפיצה (מין ראשון).","is_correct":true},{"id":"B","label":"ב-$f$: מין שני; ב-$g$: סליקה.","is_correct":false},{"id":"C","label":"שתיהן נקודות אי-רציפות סליקות.","is_correct":false},{"id":"D","label":"ב-$f$: קפיצה; ב-$g$: אינסופית (מין שני).","is_correct":false}]'::jsonb, '["בדוק את הגבולות החד-צדדיים ב-$0^+$ וב-$0^-$."]'::jsonb, 'התשובה הנכונה היא **A**. ב-$f$, הגבול ב-$0$ קיים וסופי ($1$) ולכן זו אי-רציפות סליקה. ב-$g$, הגבול מימין $1$ ומשמאל $-1$ (שניהם סופיים אך שונים) ולכן זו אי-רציפות קפיצה (מין ראשון).', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-04-T2-01', 'CALC-04', 'CALC-04-U4', 2, 'math_proof', '[השלמת פער] רציפות במ"ש של √x ושלילת רציפות במ"ש של x²', '1. הוכח כי $f(x) = \sqrt{x}$ רציפה במ"ש בקטע $[0, \infty)$.
2. הוכח כי $g(x) = x^2$ **אינה** רציפה במ"ש ב-$[0, \infty)$.', NULL, '["לסעיף 1: השתמש ב-$|\\sqrt{x} - \\sqrt{y}| \\le \\sqrt{|x - y|}$ (או פרק ל-$[0,1]$ ע\"י קנטור ול-$[1,\\infty)$ ע\"י נגזרת חסומה!).","לסעיף 2: בחר שתי סדרות $x_n = n + \\frac{1}{n}$ ו-$y_n = n$."]'::jsonb, '1. **רציפות במ"ש של $\sqrt{x}$:** בקטע $[0, 1]$ הפונקציה רציפה בקטע סגור ולכן רציפה במ"ש (משפט קנטור). בקטע $[1, \infty)$ הנגזרת $|f''(x)| = \frac{1}{2\sqrt{x}} \le \frac{1}{2}$ חסומה ולכן היא ליפשיץ ורציפה במ"ש. מאיחוד שני קטעים חופפים (בנקודה $1$), $f$ רציפה במ"ש ב-$[0, \infty)$.
(לחלופין ישירות: $\delta = \varepsilon^2$, כי $|\sqrt{x}-\sqrt{y}|^2 \le |\sqrt{x}-\sqrt{y}|(\sqrt{x}+\sqrt{y}) = |x-y|$).

2. **שלילת רציפות במ"ש של $x^2$:** נבחר $x_n = n + \frac{1}{n}$ ו-$y_n = n$. מתקיים $|x_n - y_n| = \frac{1}{n} \to 0$, אולם:
$$|g(x_n) - g(y_n)| = \left(n + \frac{1}{n}\right)^2 - n^2 = 2 + \frac{1}{n^2} > 2 \not\to 0$$', 'הוכחה תקינה ל-$\sqrt{x}$ (50%), זוג סדרות תקין ושלילה מדויקת ל-$x^2$ (50%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-04-T3-01', 'CALC-04', 'CALC-04-U3', 3, 'math_proof', 'רמת מבחן: משפט ערך הביניים (נקודת שבת) ומשפט ויירשטראס', 'תהי $f: [0, 1] \to [0, 1]$ פונקציה רציפה.
1. הוכח כי קיימת נקודה $c \in [0, 1]$ כך ש-$f(c) = c$ (נקודת שבת).
2. נתון בנוסף ש-$f(x) > 0$ לכל $x \in [0, 1]$. הוכח כי קיים $\alpha > 0$ כך ש-$f(x) \ge \alpha$ לכל $x \in [0, 1]$.', NULL, '["הגדר פונקציית עזר $g(x) = f(x) - x$ ובדוק את סימנה בקצוות $0$ ו-$1$.","בחלק 2 הפעל את משפט ויירשטראס השני (קבלת מינימום) על הקטע הסגור $[0,1]$."]'::jsonb, '1. נגדיר $g(x) = f(x) - x$. כפונקציה הפרש של רציפות, $g$ רציפה ב-$[0,1]$.
מתקיים $g(0) = f(0) \ge 0$ (כי $f(0) \in [0,1]$) ו-$g(1) = f(1) - 1 \le 0$ (כי $f(1) \le 1$).
אם $g(0)=0$ או $g(1)=0$ מצאנו נקודת שבת; אחרת $g(0)>0>g(1)$ וממשפט ערך הביניים קיים $c \in (0,1)$ עם $g(c)=0 \implies f(c)=c$.
2. מאחר ש-$f$ רציפה בקטע סגור $[0,1]$, לפי משפט ויירשטראס $f$ מקבלת מינימום גלובלי בנקודה $x_0 \in [0,1]$. נבחר $\alpha = f(x_0) > 0$, ואז $f(x) \ge \alpha > 0$ לכל $x \in [0,1]$.', 'בניית $g(x)=f(x)-x$ ואימות תנאי ערך הביניים (55%), יישום משפט ויירשטראס לבחירת $\alpha = f(x_0) > 0$ (45%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-04-T3-02', 'CALC-04', 'CALC-04-U4', 3, 'math_proof', '[השלמת פער] רמת מבחן: רציפות במ"ש של $\frac{\sin x}{x}$ ושלילת רציפות במ"ש של $\sin(x^2)$', '1. הוכח כי $f(x) = \frac{\sin x}{x}$ רציפה במידה שווה ב-$(0, \infty)$.
2. הוכח כי $g(x) = \sin(x^2)$ **אינה** רציפה במידה שווה ב-$[0, \infty)$.', NULL, '["בחלק 1: הרחב את $f$ ברציפות ל-$x=0$ (גבול $1$), והשתמש בגבול $0$ ב-$\\infty$ (קנטור על $[0, M]$ + תכונת זנב קטן מ-$\\varepsilon/2$).","בחלק 2: בחר $x_n = \\sqrt{2\\pi n}$ ו-$y_n = \\sqrt{2\\pi n + \\pi/2}$."]'::jsonb, '1. נגדיר $\tilde{f}(0)=1$ ו-$\tilde{f}(x)=\frac{\sin x}{x}$ ל-$x>0$. אז $\tilde{f}$ רציפה ב-$[0,\infty)$ ומתקיים $\lim_{x\to\infty} \tilde{f}(x) = 0$.
יהי $\varepsilon > 0$. קיים $M > 0$ כך שלכל $x \ge M$, $|\tilde{f}(x)| < \frac{\varepsilon}{2}$, לכן לכל $x,y \ge M$ מתקיים $|\tilde{f}(x)-\tilde{f}(y)| < \varepsilon$.
בקטע הסגור $[0, M+1]$ הפונקציה רציפה במ"ש ממשפט קנטור, ולכן קיים $\delta_1 \in (0, 1)$ מתאים. בחירת $\delta = \min(\delta_1, 1)$ מבטיחה שכל זוג עם $|x-y|<\delta$ נופל במלואו ב-$[0, M+1]$ או ב-$[M,\infty)$, ומכאן רציפות במ"ש.
2. נבחר $x_n = \sqrt{2\pi n}$ ו-$y_n = \sqrt{2\pi n + \frac{\pi}{2}}$. אז $|y_n - x_n| = \frac{\pi/2}{\sqrt{2\pi n + \pi/2} + \sqrt{2\pi n}} \to 0$, אך $|g(y_n) - g(x_n)| = |1 - 0| = 1 \not\to 0$. לכן $g$ אינה רציפה במ"ש.', 'הרחבה ל-$0$ ופיצול $[0,M+1]$ מול $[M,\infty)$ עם קנטור (55%), זוג סדרות תקין עם $y_n-x_n\to 0$ ו-$|g(y_n)-g(x_n)|=1$ (45%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-05-T1-01', 'CALC-05', 'CALC-05-U1', 1, 'math_calc', 'חימום: גזירות בנקודה וגזירה לוגריתמית', '1. חשב את הנגזרת של $f(x) = x^{\sin x}$ עבור $x > 0$.
2. קבע האם $g(x) = x |x|$ גזירה ב-$x = 0$, ואם כן מצא את $g''(0)$.', NULL, '["רשום $x^{\\sin x} = e^{\\sin x \\cdot \\ln x}$ וגזור לפי כלל השרשרת.","בחלק 2 השתמש בהגדרת הנגזרת $\\lim_{h\\to 0}\\frac{g(h)-g(0)}{h}$."]'::jsonb, '1. $f(x) = e^{\sin x \ln x} \implies f''(x) = x^{\sin x}\left(\cos x \ln x + \frac{\sin x}{x}\right)$.
2. $\lim_{h\to 0}\frac{h|h| - 0}{h} = \lim_{h\to 0} |h| = 0$. לכן $g$ גזירה ב-$0$ ו-$g''(0) = 0$.', 'גזירה לוגריתמית נכונה (50%), שימוש בהגדרת הנגזרת וקבלת $g''(0)=0$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-05-T2-01', 'CALC-05', 'CALC-05-U2', 2, 'math_proof', 'הוכחת אי-שוויון באמצעות משפט הערך הממוצע של לגראנז''', 'הוכח באמצעות משפט הערך הממוצע של לגראנז'' כי לכל $x > 0$ מתקיים:
$$\frac{x}{1 + x} < \ln(1 + x) < x$$', NULL, '["הפעל את משפט לגראנז'' על $f(t) = \\ln(1+t)$ בקטע $[0, x]$ ובדוק חסמים על $f''(c) = \\frac{1}{1+c}$ עבור $c \\in (0, x)$."]'::jsonb, 'נגדיר $f(t) = \ln(1+t)$ בקטע $[0, x]$ ($x > 0$). הפונקציה רציפה ב-$[0, x]$ וגזירה ב-$(0, x)$ עם $f''(t) = \frac{1}{1+t}$.
ממשפט לגראנז'' קיימת $c \in (0, x)$ כך ש-:
$$\frac{\ln(1+x) - \ln(1)}{x - 0} = \frac{1}{1 + c}$$
מאחר ש-$0 < c < x$, מתקיים $\frac{1}{1+x} < \frac{1}{1+c} < 1$. הכפלה ב-$x > 0$ נותנת בדיוק $\frac{x}{1+x} < \ln(1+x) < x$.', 'אימות תנאי לגראנז'' על $[0,x]$ (25%), רישום $\frac{\ln(1+x)}{x} = \frac{1}{1+c}$ (40%), חסימת $c \in (0,x)$ וסגירת האי-שוויון (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-05-T3-01', 'CALC-05', 'CALC-05-U3', 3, 'math_calc', 'רמת מבחן: משפט רול (מספר שורשים) וכלל לופיטל תחת אימות תנאים', '1. הוכח כי למשוואה $x^5 + 5x + 1 = 0$ יש **בדיוק פתרון ממשי אחד**.
2. חשב את הגבול $\lim_{x \to 0^+} (\cos x)^{1/x^2}$ (בדוק תנאי לופיטל!).', NULL, '["לקיום פתרון השתמש בערך הביניים; ליחידות הראה $f''(x) > 0$ (או סתירה ממשפט רול).","בחלק 2 עבור ל-$\\exp\\left(\\frac{\\ln(\\cos x)}{x^2}\\right)$ והפעל לופיטל על אי-וודאות $0/0$."]'::jsonb, '1. נגדיר $f(x) = x^5 + 5x + 1$. $f$ רציפה וגזירה בכל $\mathbb{R}$, $f(-1) = -5 < 0$ ו-$f(0) = 1 > 0$, לכן מערך הביניים קיים לפחות שורש אחד.
יחידות: אילו היו שני שורשים $a < b$, ממשפט רול הייתה $c \in (a,b)$ עם $f''(c) = 0$. אך $f''(x) = 5x^4 + 5 \ge 5 > 0$ תמיד — סתירה! לכן יש בדיוק שורש אחד.
2. נחשב את גבול הלוגריתם: $\lim_{x\to 0^+} \frac{\ln(\cos x)}{x^2}$ (צורת $\frac{0}{0}$).
מכלל לופיטל: $\lim_{x\to 0^+} \frac{-\sin x / \cos x}{2x} = \lim_{x\to 0^+} \left(-\frac{\sin x}{x} \cdot \frac{1}{2\cos x}\right) = -\frac{1}{2}$.
מרציפות $e^u$ הגבול הוא $e^{-1/2} = \frac{1}{\sqrt{e}}$.', 'קיום שורש מערך הביניים (25%), יחידות מרול/$f''>0$ (25%), מעבר ל-$\ln$ ולופיטל תקין (35%), תוצאה סופית $e^{-1/2}$ (15%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-06-T1-01', 'CALC-06', 'CALC-06-U1', 1, 'math_calc', 'חימום: פיתוח מקלורן מסדר 3 וחישוב גבול מהיר', 'מצא את פולינום מקלורן מסדר 3 של $f(x) = \ln(1 + 2x)$ (עם שארית פאנו $o(x^3)$), וחשב בעזרתו את $\lim_{x\to 0} \frac{\ln(1+2x) - 2x + 2x^2}{x^3}$.', NULL, '["הצב $u = 2x$ בפיתוח $\\ln(1+u) = u - \\frac{u^2}{2} + \\frac{u^3}{3} + o(u^3)$."]'::jsonb, '$\ln(1+2x) = 2x - \frac{(2x)^2}{2} + \frac{(2x)^3}{3} + o(x^3) = 2x - 2x^2 + \frac{8}{3}x^3 + o(x^3)$.
לכן הגבול הוא $\lim_{x\to 0} \frac{\frac{8}{3}x^3 + o(x^3)}{x^3} = \frac{8}{3}$.', 'פיתוח מדויק $2x - 2x^2 + \frac{8}{3}x^3 + o(x^3)$ (60%), חישוב הגבול $8/3$ (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-06-T2-01', 'CALC-06', 'CALC-06-U3', 2, 'math_calc', '[השלמת פער] חקירת פונקציה מלאה ואסימפטוטה משופעת', 'חקור במלואה את הפונקציה $f(x) = \frac{x^2 + 1}{x - 1}$:
1. תחום הגדרה וכל האסימפטוטות (אנכיות ומשופעות).
2. תחומי עלייה/ירידה ונקודות קיצון מקומיות.
3. קמירות/קעירות ונקודות פיתול.', NULL, '["חלק פולינומים: $f(x) = x + 1 + \\frac{2}{x-1}$ — זה נותן מיד את האסימפטוטה המשופעת וגם מפשט גזירה!"]'::jsonb, 'נכתוב $f(x) = x + 1 + \frac{2}{x - 1}$.
1. **תחום:** $x \ne 1$. **אסימפטוטה אנכית:** $x = 1$ ($\lim_{x\to 1^\pm} f(x) = \pm\infty$). **אסימפטוטה משופעת:** $y = x + 1$ (ב-$\pm\infty$ כי $\frac{2}{x-1}\to 0$).
2. **נגזרת ראשונה:** $f''(x) = 1 - \frac{2}{(x-1)^2} = 0 \implies x = 1 \pm \sqrt{2}$.
- עולה ב-$(-\infty, 1-\sqrt{2})$ וב-$(1+\sqrt{2}, \infty)$, יורדת ב-$(1-\sqrt{2}, 1)$ וב-$(1, 1+\sqrt{2})$.
- מקסימום מקומי ב-$x = 1 - \sqrt{2}$, מינימום מקומי ב-$x = 1 + \sqrt{2}$.
3. **נגזרת שנייה:** $f''''(x) = \frac{4}{(x-1)^3}$ ← קעורה ב-$(-\infty, 1)$, קמורה ב-$(1, \infty)$, אין נקודות פיתול (כי $x=1$ מחוץ לתחום).', 'אסימפטוטות אנכית ומשופעת (35%), נגזרת ראשונה וקיצון (35%), קמירות והסבר שאין פיתול (30%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-06-T3-01', 'CALC-06', 'CALC-06-U2', 3, 'math_proof', 'רמת מבחן: חסימת שגיאה עם שארית לגראנז'' עבור $\sin(0.1)$', '1. רשום את נוסחת טיילור מסדר 3 של $\sin x$ סביב $x_0 = 0$ עם שארית לגראנז'' $R_3(x)$.
2. הוכח כי הקירוב $\sin(0.1) \approx 0.1 - \frac{(0.1)^3}{6}$ מדויק עד כדי שגיאה הקטנה מ-$10^{-7}$.', NULL, '["שים לב שהנגזרת הרביעית ב-$0$ מתאפסת! לכן ניתן להשתמש גם בשארית מסדר 4 (הנגזרת החמישית היא $\\cos c$ שחסומה ע\"י $1$)."]'::jsonb, '1. $P_3(x) = x - \frac{x^3}{6}$. מאחר ש-$f^{(4)}(0)=0$, למעשה $P_4(x)=P_3(x)$ והשארית מסדר 4 היא:
$$R_4(x) = \frac{f^{(5)}(c)}{5!}x^5 = \frac{\cos c}{120}x^5, \quad c \in (0, x)$$
2. עבור $x = 0.1$: $|R_4(0.1)| \le \frac{1}{120}(0.1)^5 = \frac{10^{-5}}{120} = \frac{1}{1.2}\cdot 10^{-7} < 10^{-7}$.', 'פיתוח $x - x^3/6$ וזיהוי $P_4=P_3$ (40%), רישום שארית לגראנז'' $\frac{\cos c}{120}x^5$ (35%), חסימת $|\cos c|\le 1$ ואי-שוויון $< 10^{-7}$ (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-06-T3-02', 'CALC-06', 'CALC-06-U3', 3, 'math_calc', '[השלמת פער] רמת מבחן: חקירה מלאה כולל קמירות ופיתול של $f(x) = x e^{-x^2/2}$', 'ערוך חקירה מלאה לפונקציה $f(x) = x e^{-x^2/2}$:
1. תחום הגדרה, זוגיות ואסימפטוטות ב-$\pm\infty$.
2. תחומי עלייה/ירידה ונקודות קיצון מוחלטות.
3. תחומי קמירות/קעירות וכל נקודות הפיתול.', NULL, '["גזור פעם ראשונה: $f''(x) = (1 - x^2)e^{-x^2/2}$.","גזור פעם שנייה: $f''''(x) = x(x^2 - 3)e^{-x^2/2}$ — שים לב ל-3 נקודות פיתול!"]'::jsonb, '1. תחום: $\mathbb{R}$, פונקציה אי-זוגית. אסימפטוטה אופקית $y = 0$ ב-$\pm\infty$ כי $\lim_{x\to\pm\infty} x e^{-x^2/2} = 0$.
2. $f''(x) = (1 - x^2)e^{-x^2/2} = 0 \iff x = \pm 1$. עולה ב-$(-1, 1)$, יורדת ב-$(-\infty, -1)$ וב-$(1, \infty)$. מינימום מוחלט ב-$(-1, -e^{-1/2})$, מקסימום מוחלט ב-$(1, e^{-1/2})$.
3. $f''''(x) = (-2x - x(1-x^2))e^{-x^2/2} = x(x^2 - 3)e^{-x^2/2} = 0 \iff x \in \{-\sqrt{3}, 0, \sqrt{3}\}$.
בכל 3 הנקודות $f''''$ משנה סימן, ולכן שלוש נקודות פיתול: $x = 0, \pm\sqrt{3}$.', 'אי-זוגיות ואסימפטוטה $y=0$ (25%), נגזרת ראשונה וקיצון $\pm 1$ (35%), נגזרת שנייה ו-3 נקודות פיתול $0, \pm\sqrt{3}$ (40%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-07-T1-01', 'CALC-07', 'CALC-07-U1', 1, 'math_calc', 'חימום: אינטגרציה בחלקים והצבה בסיסית', 'חשב את האינטגרל המסוים $\int_{1}^{e} x \ln x \, dx$.', NULL, '["בחר $u = \\ln x,\\; v'' = x$ לאינטגרציה בחלקים."]'::jsonb, 'אינטגרציה בחלקים עם $u = \ln x,\; v = \frac{x^2}{2}$:
$$\int_1^e x\ln x\,dx = \left[\frac{x^2}{2}\ln x\right]_1^e - \int_1^e \frac{x}{2}\,dx = \frac{e^2}{2} - \left[\frac{x^2}{4}\right]_1^e = \frac{e^2}{2} - \frac{e^2 - 1}{4} = \frac{e^2 + 1}{4}$$', 'בחירת $u=\ln x, v''=x$ ויישום חלקים (55%), הצבת גבולות וקבלת $(e^2+1)/4$ (45%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-07-T2-01', 'CALC-07', 'CALC-07-U2', 2, 'math_calc', 'גזירת אינטגרל עם גבולות משתנים (המשפט היסודי)', 'נתונה $F(x) = \int_{x^2}^{x^3} \frac{\sin(t)}{t}\,dt$ עבור $x > 0$. חשב את $F''(x)$ ואת הגבול $\lim_{x \to 0^+} F''(x)$.', NULL, '["לפי המשפט היסודי וכלל השרשרת: $\\frac{d}{dx}\\int_{a(x)}^{b(x)} g(t)\\,dt = g(b(x))b''(x) - g(a(x))a''(x)$."]'::jsonb, '1. גזירה לפי המשפט היסודי וכלל השרשרת:
$$F''(x) = \frac{\sin(x^3)}{x^3}\cdot 3x^2 - \frac{\sin(x^2)}{x^2}\cdot 2x = \frac{3\sin(x^3)}{x} - \frac{2\sin(x^2)}{x}$$
2. עבור $x \to 0^+$: $\frac{3\sin(x^3)}{x} = 3x^2\frac{\sin(x^3)}{x^3} \to 0$ ו-$\frac{2\sin(x^2)}{x} = 2x\frac{\sin(x^2)}{x^2} \to 0$, ולכן $\lim_{x\to 0^+} F''(x) = 0$.', 'יישום כלל השרשרת בשני הגבולות (70%), חישוב הגבול $0$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-07-T3-01', 'CALC-07', 'CALC-07-U4', 3, 'math_calc', 'רמת מבחן: גבול של סכום רימן ופירוק לשברים חלקיים', '1. חשב את הגבול $\lim_{n\to\infty} \sum_{k=1}^{n} \frac{n}{n^2 + k^2}$ ע"י זיהוי כסכום רימן.
2. חשב את האינטגרל $\int \frac{dx}{x^3 + x}$.', NULL, '["הוצא $n^2$ מהמכנה לקבלת $\\frac{1}{n}\\sum_{k=1}^n \\frac{1}{1+(k/n)^2}$.","בחלק 2 פרק $\\frac{1}{x(x^2+1)} = \\frac{A}{x} + \\frac{Bx+C}{x^2+1}$."]'::jsonb, '1. $\sum_{k=1}^n \frac{n}{n^2+k^2} = \frac{1}{n}\sum_{k=1}^n \frac{1}{1+(k/n)^2} \xrightarrow{n\to\infty} \int_0^1 \frac{dx}{1+x^2} = [\arctan x]_0^1 = \frac{\pi}{4}$.
2. $\frac{1}{x(x^2+1)} = \frac{1}{x} - \frac{x}{x^2+1}$, ולכן:
$$\int \frac{dx}{x^3+x} = \ln|x| - \frac{1}{2}\ln(x^2+1) + C$$', 'זיהוי סכום רימן וחישוב $\pi/4$ (50%), פירוק לשברים חלקיים ואינטגרציה מדויקת $+ C$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-08-T1-01', 'CALC-08', 'CALC-08-U1', 1, 'multiple_choice', 'חימום: התנאי ההכרחי להתכנסות טור מספרי', 'נתון הטור $\sum_{n=1}^{\infty} \frac{n}{2n + 1}$. מה ניתן לקבוע עליו מידית?', '[{"id":"A","label":"מתבדר, כי האיבר הכללי שואף ל-$\\frac{1}{2} \\ne 0$.","is_correct":true},{"id":"B","label":"מתכנס, כי האיבר הכללי חסום.","is_correct":false},{"id":"C","label":"מתכנס בתנאי לפי מבחן המנה.","is_correct":false},{"id":"D","label":"מתכנס כי $\\lim_{n\\to\\infty} a_n$ קיים וסופי.","is_correct":false}]'::jsonb, '["אם טור מתכנס, אז בהכרח $a_n \\to 0$."]'::jsonb, 'התשובה הנכונה היא **A**. $\lim_{n\to\infty} \frac{n}{2n+1} = \frac{1}{2} \ne 0$, ולכן הטור מתבדר מהפרת התנאי ההכרחי.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-08-T2-01', 'CALC-08', 'CALC-08-U2', 2, 'math_proof', 'מבחן ההשוואה הגבולי ומבחן המנה לטורים חיוביים', 'קבע (עם הוכחה מלאה) האם הטורים הבאים מתכנסים או מתבדרים:
1. $\sum_{n=1}^{\infty} \frac{\sqrt{n} + 1}{n^2 + 3n + 5}$
2. $\sum_{n=1}^{\infty} \frac{n!}{n^n}$', NULL, '["בחלק 1 השווה גבולית לטור $p$-הרמוני $\\sum \\frac{1}{n^{3/2}}$.","בחלק 2 הפעל מבחן המנה ושים לב לגבול $\\left(1 + \\frac{1}{n}\\right)^n \\to e$."]'::jsonb, '1. טור חיובי. נשווה גבולית ל-$b_n = \frac{1}{n^{3/2}}$: $\frac{a_n}{b_n} = \frac{n^2 + n^{3/2}}{n^2 + 3n + 5} \to 1 \in (0,\infty)$. מאחר ש-$\sum n^{-3/2}$ מתכנס ($p=3/2>1$), הטור **מתכנס**.
2. לפי מבחן המנה:
$\frac{a_{n+1}}{a_n} = \frac{(n+1)!}{(n+1)^{n+1}} \cdot \frac{n^n}{n!} = \left(\frac{n}{n+1}\right)^n = \frac{1}{(1+1/n)^n} \to \frac{1}{e} < 1$. לכן הטור **מתכנס**.', 'השוואה גבולית ל-$n^{-3/2}$ ונימוק $p=3/2>1$ (50%), חישוב מבחן המנה וקבלת $1/e < 1$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-08-T3-01', 'CALC-08', 'CALC-08-U3', 3, 'math_proof', 'רמת מבחן: התכנסות בהחלט מול התכנסות בתנאי (לייבניץ)', 'קבע האם הטור $\sum_{n=2}^{\infty} \frac{(-1)^n}{n \ln n}$ מתכנס בהחלט, מתכנס בתנאי, או מתבדר. נמק את כל תנאי המבחנים שבהם אתה משתמש.', NULL, '["לבדיקת התכנסות בהחלט השתמש במבחן האינטגרל (או מבחן העיבוי של קושי) על $\\sum \\frac{1}{n\\ln n}$.","לבדיקת התכנסות בתנאי בדוק את 3 תנאי מבחן לייבניץ."]'::jsonb, '1. **התכנסות בהחלט:** נבדוק $\sum_{n=2}^\infty \frac{1}{n\ln n}$. הפונקציה $f(x)=\frac{1}{x\ln x}$ חיובית, רציפה ויורדת ל-$x \ge 2$.
$\int_2^\infty \frac{dx}{x\ln x} = [\ln(\ln x)]_2^\infty = \infty$, ולכן ממבחן האינטגרל טור הערכים המוחלטים **מתבדר** (אין התכנסות בהחלט).
2. **התכנסות בתנאי (לייבניץ):** נסמן $b_n = \frac{1}{n\ln n}$. מתקיים $b_n > 0$, $b_{n+1} < b_n$ (מונוטונית יורדת), ו-$\lim_{n\to\infty} b_n = 0$.
לכן ממבחן לייבניץ הטור מתכנס — ומכאן הוא **מתכנס בתנאי**.', 'שלילת התכנסות בהחלט דרך מבחן האינטגרל/עיבוי (55%), בדיקת 3 תנאי לייבניץ והסקת התכנסות בתנאי (45%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-09-T1-01', 'CALC-09', 'CALC-09-U1', 1, 'math_calc', 'חימום: רדיוס התכנסות של טור חזקות', 'מצא את רדיוס ההתכנסות $R$ של טור החזקות $\sum_{n=0}^{\infty} \frac{2^n}{n!} (x - 1)^n$, וקבע היכן הוא מתכנס.', NULL, '["הפעל מבחן המנה על המקדמים $a_n = 2^n / n!$."]'::jsonb, '$R = \lim_{n\to\infty} \left|\frac{a_n}{a_{n+1}}\right| = \lim_{n\to\infty} \frac{2^n}{n!} \cdot \frac{(n+1)!}{2^{n+1}} = \lim_{n\to\infty} \frac{n+1}{2} = \infty$.
לכן הטור מתכנס בהחלט לכל $x \in \mathbb{R}$ (וסכומו הוא $e^{2(x-1)}$).', 'חישוב יחס מקדמים $\frac{n+1}{2} \to \infty$ (65%), מסקנת התכנסות לכל $x\in\mathbb{R}$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-09-T2-01', 'CALC-09', 'CALC-09-U3', 2, 'math_calc', 'גזירה ואינטגרציה איבר-איבר של טור חזקות לחישוב סכום טור', '1. פתח את $f(x) = \frac{1}{(1-x)^2}$ לטור מקלורן וציין את תחום ההתכנסות.
2. השתמש בכך לחישוב הסכום המדויק של הטור המספרי $\sum_{n=1}^{\infty} \frac{n}{3^n}$.', NULL, '["גזור איבר-איבר את הטור ההנדסי $\\frac{1}{1-x} = \\sum_{n=0}^\\infty x^n$ בתוך $(-1,1)$.","הכפל ב-$x$ והצב $x = \\frac{1}{3}$."]'::jsonb, '1. לכל $|x| < 1$: $\frac{1}{1-x} = \sum_{n=0}^\infty x^n$. גזירה איבר-איבר בתוך תחום ההתכנסות נותנת:
$$\frac{1}{(1-x)^2} = \sum_{n=1}^{\infty} n x^{n-1}, \quad |x| < 1$$
2. נכפול ב-$x$: $\sum_{n=1}^\infty n x^n = \frac{x}{(1-x)^2}$. נציב $x = \frac{1}{3} \in (-1,1)$:
$$\sum_{n=1}^{\infty} \frac{n}{3^n} = \frac{1/3}{(2/3)^2} = \frac{1/3}{4/9} = \frac{3}{4}$$', 'גזירה איבר-איבר של הטור ההנדסי וציון $|x|<1$ (50%), כפל ב-$x$ והצבת $x=1/3$ לקבלת $3/4$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-09-T3-01', 'CALC-09', 'CALC-09-U2', 3, 'math_calc', 'תחום התכנסות מלא של טור חזקות (כולל קצוות)', 'מצא את רדיוס ההתכנסות ואת **תחום ההתכנסות המדויק** (כולל בדיקת שתי נקודות הקצה!) של הטור: $$\sum_{n=1}^{\infty} \frac{(x - 2)^n}{n\cdot 3^n}$$', NULL, '["חשב $R = \\lim_{n\\to\\infty} \\left|\\frac{a_n}{a_{n+1}}\\right|$.","הצב בנפרד $x = 5$ ו-$x = -1$ ובדוק בעזרת הטור ההרמוני ולייבניץ."]'::jsonb, '1. **רדיוס התכנסות:** $\left|\frac{a_n}{a_{n+1}}\right| = \frac{(n+1)3^{n+1}}{n\cdot 3^n} = 3\left(1 + \frac{1}{n}\right) \to 3 \implies R = 3$.
לכן הטור מתכנס בהחלט עבור $|x - 2| < 3 \iff x \in (-1, 5)$.
2. **בדיקת קצוות:**
- ב-$x = 5$: הטור הוא $\sum_{n=1}^{\infty} \frac{1}{n}$ (הרמוני) ← **מתבדר**.
- ב-$x = -1$: הטור הוא $\sum_{n=1}^{\infty} \frac{(-1)^n}{n}$ ← **מתכנס בתנאי** לפי לייבניץ.
**תשובה סופית:** תחום ההתכנסות הוא $[-1, 5)$.', 'רדיוס $R=3$ (35%), בדיקת $x=5$ (30%), בדיקת $x=-1$ ורישום $[-1, 5)$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-10-T1-01', 'CALC-10', 'CALC-10-U1', 1, 'math_calc', 'חימום: חישוב אינטגרל מוכלל מסוג ראשון ושני', 'חשב (או הוכח התבדרות) עבור:
1. $\int_{1}^{\infty} \frac{dx}{x^3}$
2. $\int_{0}^{1} \frac{dx}{\sqrt{x}}$', NULL, '["רשום את האינטגרל המוכלל במפורש כגבול ($\\lim_{M\\to\\infty}$ ו-$\\lim_{\\varepsilon\\to 0^+}$)."]'::jsonb, '1. $\lim_{M\to\infty} \left[-\frac{1}{2x^2}\right]_1^M = \lim_{M\to\infty} \left(\frac{1}{2} - \frac{1}{2M^2}\right) = \frac{1}{2}$ (מתכנס).
2. $\lim_{\varepsilon\to 0^+} [2\sqrt{x}]_\varepsilon^1 = \lim_{\varepsilon\to 0^+} (2 - 2\sqrt{\varepsilon}) = 2$ (מתכנס).', 'כתיבה כגבול וחישוב $1/2$ לסוג ראשון (50%), כתיבה כגבול וחישוב $2$ לסוג שני (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-10-T2-01', 'CALC-10', 'CALC-10-U2', 2, 'math_proof', 'אינטגרל מוכלל מעורב (פיצול לנקודת $0$ ו-$\infty$) עם פרמטר $p$', 'מצא עבור אילו ערכי $p \in \mathbb{R}$ מתכנס האינטגרל המוכלל:
$$\int_{0}^{\infty} \frac{dx}{x^p (1 + x)}$$', NULL, '["פצל לשני אינטגרלים: $\\int_0^1$ (נקודת סינגולריות ב-$0$) ו-$\\int_1^\\infty$ (סוג ראשון).","האינטגרל כולו מתכנס אם ורק אם **שניהם** מתכנסים בו-זמנית!"]'::jsonb, 'נפצל ב-$x=1$: $I = \int_0^1 \frac{dx}{x^p(1+x)} + \int_1^\infty \frac{dx}{x^p(1+x)} = I_1 + I_2$.
- ב-$I_1$ ($x \to 0^+$): $\frac{1}{x^p(1+x)} \sim \frac{1}{x^p}$. ממבחן ההשוואה הגבולי $I_1$ מתכנס $\iff p < 1$.
- ב-$I_2$ ($x \to \infty$): $\frac{1}{x^p(1+x)} \sim \frac{1}{x^{p+1}}$. ממבחן ההשוואה הגבולי $I_2$ מתכנס $\iff p + 1 > 1 \iff p > 0$.
חיתוך שני התנאים: האינטגרל מתכנס אם ורק אם $0 < p < 1$.', 'פיצול תקין ל-$[0,1]$ ו-$[1,\infty)$ (25%), ניתוח $I_1$ וקבלת $p<1$ (35%), ניתוח $I_2$ וקבלת $p>0$ וחיתוך $(0,1)$ (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-10-T3-01', 'CALC-10', 'CALC-10-U3', 3, 'math_proof', 'רמת מבחן: התכנסות בתנאי של אינטגרל דיריכלה $\int_1^\infty \frac{\sin x}{x} dx$', 'הוכח כי האינטגרל $\int_{1}^{\infty} \frac{\sin x}{x} \, dx$ **מתכנס** (ע"י אינטגרציה בחלקים או דיריכלה), אך **אינו מתכנס בהחלט** (כלומר $\int_1^\infty \frac{|\sin x|}{x} dx = \infty$).', NULL, '["להתכנסות: בצע אינטגרציה בחלקים עם $u = 1/x,\\; v'' = \\sin x$ והראה ש-$\\int_1^\\infty \\frac{\\cos x}{x^2} dx$ מתכנס בהחלט.","לשלילת התכנסות בהחלט: השתמש ב-$|\\sin x| \\ge \\sin^2 x = \\frac{1 - \\cos(2x)}{2}$."]'::jsonb, '1. **התכנסות:** לכל $M > 1$, אינטגרציה בחלקים נותנת:
$\int_1^M \frac{\sin x}{x} dx = \left[-\frac{\cos x}{x}\right]_1^M - \int_1^M \frac{\cos x}{x^2} dx = \cos 1 - \frac{\cos M}{M} - \int_1^M \frac{\cos x}{x^2} dx$.
כש-$M \to \infty$, $\frac{\cos M}{M} \to 0$ ו-$\left|\frac{\cos x}{x^2}\right| \le \frac{1}{x^2}$ אינטגרבילי ב-$[1,\infty)$, ולכן הגבול קיים וסופי.
2. **אי-התכנסות בהחלט:** מאחר ש-$|\sin x| \le 1$, מתקיים $|\sin x| \ge \sin^2 x = \frac{1 - \cos(2x)}{2}$.
לכן $\int_1^M \frac{|\sin x|}{x} dx \ge \frac{1}{2}\int_1^M \frac{dx}{x} - \frac{1}{2}\int_1^M \frac{\cos(2x)}{x} dx$.
האינטגרל השני מתכנס (אותו טיעון חלקים), בעוד $\frac{1}{2}\ln M \to \infty$, לכן $\int_1^\infty \frac{|\sin x|}{x} dx = \infty$.', 'אינטגרציה בחלקים/דיריכלה והסקת התכנסות (50%), אי-שוויון $|\sin x|\ge \sin^2 x = \frac{1-\cos 2x}{2}$ והסקת התבדרות לוגריתמית (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-01-T1-01', 'CS-01', 'CS-01-U1', 1, 'multiple_choice', 'חימום: חילוק שלמים והמרת טיפוסים (Casting) בשפת C99', 'מה יודפס בקטע הקוד הבא בשפת C99?
```c
int a = 7, b = 2;
double r1 = a / b;
double r2 = (double)a / b;
printf("%.1f %.1f\n", r1, r2);
```', '[{"id":"A","label":"`3.0 3.5` — כי `a / b` הוא חילוק שלמים (`3`) המומר ל-`double` רק לאחר החישוב.","is_correct":true},{"id":"B","label":"`3.5 3.5` — כי המשתנה `r1` הוא מטיפוס `double`.","is_correct":false},{"id":"C","label":"`3.0 3.0` — כי `b` הוא `int`.","is_correct":false},{"id":"D","label":"שגיאת קומפילציה בגלל חוסר התאמת טיפוסים.","is_correct":false}]'::jsonb, '["בשפת C סוג הפעולה נקבע לפי טיפוסי האופרנדים משמאל ומימין ל-`/`, ולא לפי טיפוס משתנה היעד."]'::jsonb, 'התשובה הנכונה היא **A**. ב-`a / b` שני האופרנדים `int` ולכן מתבצע חילוק שלמים (`3`), ורק בהשמה הוא הופך ל-`3.0`. ב-`(double)a / b` מתבצע קידום אוטומטי של `b` ל-`double` ומתקבל `3.5`.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-01-T2-01', 'CS-01', 'CS-01-U2', 2, 'c_code', 'קוד C: המרת שניות לפורמט HH:MM:SS באמצעות חילוק ושארית', 'כתוב תוכנית C99 הקולטת מספר שלם לא-שלילי `total` (מספר שניות) ומדפיסה אותו בפורמט `HH:MM:SS` עם ריפוד אפסים (למשל `01:01:05`).', NULL, '["חשב `hours = total / 3600`, `mins = (total % 3600) / 60`, `secs = total % 60`.","השתמש ב-`printf(\"%02d:%02d:%02d\\n\", hours, mins, secs);`."]'::jsonb, 'שימוש ב-`/` ו-`%` ב-`3600` ו-`60`, והדפסה עם פורמט `%02d`.', 'קליטה תקינה, חישוב מדויק של שעות/דקות/שניות ופורמט ריפוד אפסים (100%).', '#include <stdio.h>

int main(void) {
    int total = 0;
    if (scanf("%d", &total) != 1) return 0;
    /* TODO: compute hours, mins, secs and print HH:MM:SS */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    int total = 0;
    if (scanf("%d", &total) != 1) return 0;
    int hours = total / 3600;
    int mins = (total % 3600) / 60;
    int secs = total % 60;
    printf("%02d:%02d:%02d\n", hours, mins, secs);
    return 0;
}
', '[{"input":"3665\n","expected_output":"01:01:05\n","is_hidden":false},{"input":"0\n","expected_output":"00:00:00\n","is_hidden":false},{"input":"59\n","expected_output":"00:00:59\n","is_hidden":false},{"input":"86399\n","expected_output":"23:59:59\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-01-T3-01', 'CS-01', 'CS-01-U3', 3, 'c_code', 'קוד C (רמת מבחן): המרת מספר עשרוני לייצוג בינארי (8 ביטים משלים ל-2)', 'כתוב תוכנית C99 הקולטת שלם `x` בתחום $[-128, 127]$ ומדפיסה את הייצוג הבינארי המדויק שלו ב-8 סיביות (שיטת המשלים ל-2 — Two''s Complement), מהסיבית המשמעותית (MSB) לפחות משמעותית (LSB).', NULL, '["המר את `x` ל-`unsigned char u = (unsigned char)x;` כדי להימנע מהזזת סיביות על מספר שלילי (UB).","בלולאה מ-`i = 7` עד `0`, הדפס `(u >> i) & 1U`."]'::jsonb, 'המרה ל-`unsigned char` משמרת את דפוס 8 הביטים בשיטת משלים ל-2 באופן מוגדר היטב בתקן C99.', 'המרה בטוחה ל-unsigned, לולאת 8 ביטים מ-MSB ל-LSB וטיפול במספרים שליליים (-1, -128) (100%).', '#include <stdio.h>

int main(void) {
    int x = 0;
    if (scanf("%d", &x) != 1) return 0;
    /* TODO: print 8-bit two''s complement representation */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    int x = 0;
    if (scanf("%d", &x) != 1) return 0;
    unsigned char u = (unsigned char)x;
    for (int i = 7; i >= 0; --i) {
        putchar(((u >> i) & 1U) ? ''1'' : ''0'');
    }
    putchar(''\n'');
    return 0;
}
', '[{"input":"5\n","expected_output":"00000101\n","is_hidden":false},{"input":"-1\n","expected_output":"11111111\n","is_hidden":false},{"input":"-128\n","expected_output":"10000000\n","is_hidden":false},{"input":"0\n","expected_output":"00000000\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-02-T1-01', 'CS-02', 'CS-02-U3', 1, 'c_code', 'קוד C: אלגוריתם אוקלידס לחישוב GCD', 'ממש תוכנית ב-C הקולטת שני מספרים שלמים חיוביים `a` ו-`b` ומדפיסה את המחלק המשותף הגדול ביותר `gcd(a, b)` באמצעות **אלגוריתם אוקלידס** (בזמן $O(\log(\min(a,b)))$).

**קלט:** שני שלמים חיוביים מופרדים ברווח.
**פלט:** מספר שלם יחיד וירידת שורה.', NULL, '["כל עוד `b != 0`, בצע `int r = a % b; a = b; b = r;`.","כאשר `b == 0`, התשובה נמצאת במשתנה `a`."]'::jsonb, 'האלגוריתם מחליף בכל צעד `(a, b)` ב-`(b, a % b)` עד ש-`b == 0`, ומחזיר `a` בסיבוכיות $O(\log(\min(a,b)))$.', 'קומפילציה נקייה תחת `-Wall -Werror`, מעבר כל מקרי הבדיקה כולל קלטים גדולים ($10^9$).', '#include <stdio.h>

int gcd(int a, int b) {
    // TODO: implement Euclid''s algorithm
    return 0;
}

int main(void) {
    int a, b;
    if (scanf("%d %d", &a, &b) != 2) return 1;
    printf("%d\n", gcd(a, b));
    return 0;
}
', '#include <stdio.h>

int gcd(int a, int b) {
    while (b != 0) {
        int r = a % b;
        a = b;
        b = r;
    }
    return a;
}

int main(void) {
    int a, b;
    if (scanf("%d %d", &a, &b) != 2) return 1;
    printf("%d\n", gcd(a, b));
    return 0;
}
', '[{"input":"48 18\n","expected_output":"6\n","is_hidden":false},{"input":"17 13\n","expected_output":"1\n","is_hidden":false},{"input":"100 100\n","expected_output":"100\n","is_hidden":false},{"input":"1071 462\n","expected_output":"21\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-02-T2-01', 'CS-02', 'CS-02-U2', 2, 'c_code', 'קוד C: בדיקת מספר פלינדרום ללא מערכים (לולאה + היפוך ספרות)', 'כתוב תוכנית C99 הקולטת שלם `n` ומדפיסה `YES` אם הוא פלינדרום (נקרא זהה משמאל לימין ומימין לשמאל) ו-`NO` אחרת. מספרים שליליים אינם פלינדרומים. אין להשתמש במחרוזות או במערכים.', NULL, '["שמור עותק `orig = n` ובנה `rev = rev * 10 + (n % 10)` (השתמש ב-`long long` למניעת גלישה).","החזר `NO` מידית אם `n < 0`."]'::jsonb, 'היפוך ספרות אריתמטי בלולאת `while (tmp > 0)` תוך שימוש ב-`long long` למניעת overflow.', 'טיפול בשליליים, 0, והיפוך ספרות תקין ללא מערכים (100%).', '#include <stdio.h>

int main(void) {
    long long n = 0;
    if (scanf("%lld", &n) != 1) return 0;
    /* TODO: print YES if palindrome, else NO */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    long long n = 0;
    if (scanf("%lld", &n) != 1) return 0;
    if (n < 0) {
        printf("NO\n");
        return 0;
    }
    long long orig = n, rev = 0;
    while (n > 0) {
        rev = rev * 10 + (n % 10);
        n /= 10;
    }
    printf("%s\n", (rev == orig) ? "YES" : "NO");
    return 0;
}
', '[{"input":"12321\n","expected_output":"YES\n","is_hidden":false},{"input":"1234\n","expected_output":"NO\n","is_hidden":false},{"input":"-121\n","expected_output":"NO\n","is_hidden":false},{"input":"0\n","expected_output":"YES\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-02-T3-01', 'CS-02', 'CS-02-U3', 3, 'c_code', 'קוד C (רמת מבחן): פירוק מספר לגורמים ראשוניים ב-$O(\sqrt{n})$', 'כתוב תוכנית C99 הקולטת שלם $n \ge 2$ ומדפיסה את כל גורמיו הראשוניים בסדר עולה (כולל ריבויים), מופרדים ברווח יחיד.', NULL, '["רוץ עם `d` מ-2 כל עוד `d * d <= n`, וכל עוד `n % d == 0` הדפס `d` וחלק את `n` ב-`d`.","אם בסיום הלולאה נותר `n > 1`, אז `n` עצמו הוא גורם ראשוני!"]'::jsonb, 'חלוקה חוזרת עד $\sqrt{n}$ מבטיחה שכל גורם שנמצא הוא ראשוני ושהשארית בסוף (אם גדולה מ-1) ראשונית אף היא.', 'סיבוכיות $O(\sqrt{n})$, טיפול בראשוני ובחזקות של 2, פורמט רווחים תקין (100%).', '#include <stdio.h>

int main(void) {
    long long n = 0;
    if (scanf("%lld", &n) != 1) return 0;
    /* TODO: print prime factors in non-decreasing order separated by single spaces */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    long long n = 0;
    if (scanf("%lld", &n) != 1) return 0;
    int first = 1;
    for (long long d = 2; d * d <= n; ++d) {
        while (n % d == 0) {
            if (!first) putchar('' '');
            printf("%lld", d);
            first = 0;
            n /= d;
        }
    }
    if (n > 1) {
        if (!first) putchar('' '');
        printf("%lld", n);
    }
    putchar(''\n'');
    return 0;
}
', '[{"input":"360\n","expected_output":"2 2 2 3 3 5\n","is_hidden":false},{"input":"97\n","expected_output":"97\n","is_hidden":false},{"input":"16\n","expected_output":"2 2 2 2\n","is_hidden":false},{"input":"1001\n","expected_output":"7 11 13\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-03-T1-01', 'CS-03', 'CS-03-U1', 1, 'multiple_choice', 'חימום: סידור מערך דו-ממדי בזיכרון (Row-Major) וגבולות מערך', 'נתונה מטריצה `int M[3][4]` בשפת C99. איזה ביטוי מתאר נכונה את סדר האיברים הרציף בזיכרון?', '[{"id":"A","label":"סדר שורות (Row-Major): `M[0][0], M[0][1], M[0][2], M[0][3], M[1][0], ...`","is_correct":true},{"id":"B","label":"סדר עמודות (Column-Major): `M[0][0], M[1][0], M[2][0], M[0][1], ...`","is_correct":false},{"id":"C","label":"גישה ל-`M[3][0]` מוגדרת ומחזירה `0`.","is_correct":false},{"id":"D","label":"כל שורה מוקצית בכתובת אקראית ב-Heap.","is_correct":false}]'::jsonb, '["בשפת C האינדקס הימני ביותר משתנה הכי מהר בזיכרון."]'::jsonb, 'התשובה הנכונה היא **A**. מערכים דו-ממדיים סטטיים ב-C מאוחסנים בבלוק רציף יחיד לפי Row-Major, ואינדקסים תקינים הם `0..2` ו-`0..3`.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-03-T2-01', 'CS-03', 'CS-03-U2', 2, 'c_code', 'קוד C: סכום תת-מערך רציף מקסימלי (אלגוריתם קדאנה $O(n)$)', 'כתוב תוכנית C99 הקולטת $n$ ($1 \le n \le 1000$) ולאחריו $n$ שלמים (ייתכנו גם שליליים), ומדפיסה את הסכום המקסימלי של תת-מערך רציף לא-ריק.', NULL, '["אתחל `cur = a[0]` ו-`best = a[0]` (לא 0! מה אם כל האיברים שליליים?).","בכל צעד `i >= 1`: `cur = (cur + a[i] > a[i]) ? cur + a[i] : a[i]`, ועדכן `best`."]'::jsonb, 'אלגוריתם קדאנה פועל בזמן $O(n)$ ובמקום $O(1)$ ומטפל נכונה גם במערך שכולו שלילי.', 'טיפול במערך שלילי לחלוטין, איבר יחיד וסיבוכיות ליניארית (100%).', '#include <stdio.h>

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int a[1000];
    for (int i = 0; i < n; ++i) {
        if (scanf("%d", &a[i]) != 1) return 0;
    }
    /* TODO: Kadane''s algorithm */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int a[1000];
    for (int i = 0; i < n; ++i) {
        if (scanf("%d", &a[i]) != 1) return 0;
    }
    int cur = a[0], best = a[0];
    for (int i = 1; i < n; ++i) {
        cur = (cur + a[i] > a[i]) ? (cur + a[i]) : a[i];
        if (cur > best) best = cur;
    }
    printf("%d\n", best);
    return 0;
}
', '[{"input":"9\n-2 1 -3 4 -1 2 1 -5 4\n","expected_output":"6\n","is_hidden":false},{"input":"4\n-5 -2 -9 -3\n","expected_output":"-2\n","is_hidden":false},{"input":"1\n42\n","expected_output":"42\n","is_hidden":false},{"input":"5\n5 -1 5 -1 5\n","expected_output":"13\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-03-T3-01', 'CS-03', 'CS-03-U3', 3, 'c_code', 'קוד C (רמת מבחן): סיבוב מטריצה ריבועית $n\times n$ ב-$90^\circ$ עם כיוון השעון במקום', 'כתוב תוכנית C99 הקולטת $n$ ($1 \le n \le 50$) ומטריצה $n \times n$ של שלמים, מסובבת אותה ב-$90^\circ$ עם כיוון השעון **במקום** (In-Place, ללא מטריצת עזר) ומדפיסה אותה.', NULL, '["סיבוב ב-$90^\\circ$ עם כיוון השעון שקול לשחלוף (Transpose: החלפת `m[i][j]` עם `m[j][i]` ל-`j > i`) ולאחריו היפוך כל שורה!"]'::jsonb, 'שחלוף במקום ואז היפוך שורות מעביר `(i, j) -> (j, i) -> (j, n-1-i)` שהוא בדיוק סיבוב $90^\circ$ עם כיוון השעון.', 'אלגוריתם In-Place תקין (שחלוף + היפוך שורות) ופורמט הדפסה נקי (100%).', '#include <stdio.h>

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    int m[50][50];
    for (int i = 0; i < n; ++i)
        for (int j = 0; j < n; ++j)
            if (scanf("%d", &m[i][j]) != 1) return 0;
    /* TODO: rotate 90 deg clockwise in-place and print */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    int m[50][50];
    for (int i = 0; i < n; ++i)
        for (int j = 0; j < n; ++j)
            if (scanf("%d", &m[i][j]) != 1) return 0;
    for (int i = 0; i < n; ++i) {
        for (int j = i + 1; j < n; ++j) {
            int tmp = m[i][j];
            m[i][j] = m[j][i];
            m[j][i] = tmp;
        }
    }
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < n / 2; ++j) {
            int tmp = m[i][j];
            m[i][j] = m[i][n - 1 - j];
            m[i][n - 1 - j] = tmp;
        }
    }
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < n; ++j) {
            printf("%d%s", m[i][j], (j + 1 == n) ? "" : " ");
        }
        putchar(''\n'');
    }
    return 0;
}
', '[{"input":"3\n1 2 3\n4 5 6\n7 8 9\n","expected_output":"7 4 1\n8 5 2\n9 6 3\n","is_hidden":false},{"input":"2\n1 2\n3 4\n","expected_output":"3 1\n4 2\n","is_hidden":false},{"input":"1\n9\n","expected_output":"9\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-04-T1-01', 'CS-04', 'CS-04-U1', 1, 'multiple_choice', 'חימום: העברה לפי ערך (Pass by Value) ומחסנית הקריאות', 'מה יודפס בקוד הבא?
```c
void inc(int x) { x += 10; }
int main(void) {
    int a = 5;
    inc(a);
    printf("%d\n", a);
    return 0;
}
```', '[{"id":"A","label":"`5` — כי ב-C פרמטרים מועברים לפי ערך (עותק מקומי במחסנית הקריאה של `inc`).","is_correct":true},{"id":"B","label":"`15` — כי `inc` משנה ישירות את המשתנה `a`.","is_correct":false},{"id":"C","label":"ערך זבל (Undefined Behavior).","is_correct":false},{"id":"D","label":"`10` — כי `a` מתאפס לפני הקריאה.","is_correct":false}]'::jsonb, '["כדי לשנות משתנה של הפונקציה הקוראת יש להעביר מצביע (`int *p`)."]'::jsonb, 'התשובה הנכונה היא **A**. ל-`inc` מוקצה Stack Frame משלו עם עותק `x=5`, ולכן `a` ב-`main` נותר `5`.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-04-T2-01', 'CS-04', 'CS-04-U2', 2, 'c_code', 'קוד C: פירוק מודולרי לפונקציות — ספירת ראשוניים בטווח $[L, R]$', 'ממש פונקציית עזר `int is_prime(int x)` וכתוב תוכנית C99 הקולטת שני שלמים `L R` ומדפיסה כמה מספרים ראשוניים קיימים בטווח הסגור $[L, R]$.', NULL, '["טפל נכונה ב-`x < 2` (אינו ראשוני) וב-`x == 2` (ראשוני).","בדוק מחלקים מ-`2` עד `d * d <= x`."]'::jsonb, 'הפרדת לוגיקת הבדיקה לפונקציה טהורה `is_prime(int x)` מאפשרת קוד קריא, נקי ובדיק.', 'פונקציית is_prime תקינה (כולל x<2), מעבר על [L,R] וספירה מדויקת (100%).', '#include <stdio.h>

int is_prime(int x) {
    /* TODO */
    (void)x;
    return 0;
}

int main(void) {
    int L = 0, R = 0;
    if (scanf("%d %d", &L, &R) != 2) return 0;
    /* TODO: count primes in [L, R] */
    return 0;
}
', '#include <stdio.h>

int is_prime(int x) {
    if (x < 2) return 0;
    for (int d = 2; d * d <= x; ++d) {
        if (x % d == 0) return 0;
    }
    return 1;
}

int main(void) {
    int L = 0, R = 0;
    if (scanf("%d %d", &L, &R) != 2) return 0;
    int cnt = 0;
    for (int x = L; x <= R; ++x) {
        if (is_prime(x)) ++cnt;
    }
    printf("%d\n", cnt);
    return 0;
}
', '[{"input":"1 10\n","expected_output":"4\n","is_hidden":false},{"input":"10 20\n","expected_output":"4\n","is_hidden":false},{"input":"-5 2\n","expected_output":"1\n","is_hidden":false},{"input":"14 16\n","expected_output":"0\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-04-T3-01', 'CS-04', 'CS-04-U3', 3, 'c_code', 'קוד C (רמת מבחן): העלאה מהירה בחזקה מודולרית $a^b \bmod m$ בפונקציה', 'ממש פונקציה `long long mod_pow(long long a, long long b, long long m)` המחשבת $a^b \bmod m$ בזמן $O(\log b)$ (Binary Exponentiation) עבור $a \ge 0,\; b \ge 0,\; m \ge 1$.', NULL, '["אתחל `res = 1 % m` ו-`base = a % m`.","כל עוד `b > 0`: אם `b % 2 == 1` עדכן `res = (res * base) % m`, ואז `base = (base * base) % m` ו-`b /= 2`."]'::jsonb, 'העלאה בחזקה בינארית פותרת מקרים עם $b \approx 10^9$ במילישנייה אחת (שים לב למקרה קצה `m == 1` שבו התשובה היא `0`).', 'מימוש $O(\log b)$, טיפול ב-$b=0$ וב-$m=1$ ללא overflow (100%).', '#include <stdio.h>

long long mod_pow(long long a, long long b, long long m) {
    /* TODO */
    (void)a; (void)b; (void)m;
    return 0;
}

int main(void) {
    long long a = 0, b = 0, m = 1;
    if (scanf("%lld %lld %lld", &a, &b, &m) != 3) return 0;
    printf("%lld\n", mod_pow(a, b, m));
    return 0;
}
', '#include <stdio.h>

long long mod_pow(long long a, long long b, long long m) {
    long long res = 1 % m;
    long long base = a % m;
    while (b > 0) {
        if (b & 1LL) res = (res * base) % m;
        base = (base * base) % m;
        b >>= 1;
    }
    return res;
}

int main(void) {
    long long a = 0, b = 0, m = 1;
    if (scanf("%lld %lld %lld", &a, &b, &m) != 3) return 0;
    printf("%lld\n", mod_pow(a, b, m));
    return 0;
}
', '[{"input":"2 10 1000\n","expected_output":"24\n","is_hidden":false},{"input":"3 1000000000 1000000007\n","expected_output":"235939645\n","is_hidden":false},{"input":"7 0 5\n","expected_output":"1\n","is_hidden":false},{"input":"5 3 1\n","expected_output":"0\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-05-T1-01', 'CS-05', 'CS-05-U1', 1, 'multiple_choice', 'חימום: אריתמטיקת מצביעים וגישה למערך', 'נתון `int a[] = {10, 20, 30, 40};` ו-`int *p = a + 1;`. מהו ערך הביטוי `*(p + 2) - p[-1]`?', '[{"id":"A","label":"`30`, כי `*(p + 2)` הוא `a[3] = 40` ו-`p[-1]` הוא `a[0] = 10`.","is_correct":true},{"id":"B","label":"`20`, כי `*(p + 2)` הוא `a[2] = 30`.","is_correct":false},{"id":"C","label":"שגיאת קומפילציה כי אינדקס שלילי אסור במצביעים.","is_correct":false},{"id":"D","label":"`10`, כי `p` מצביע לאיבר הראשון.","is_correct":false}]'::jsonb, '["ב-C, `p[k]` מוגדר בדיוק כ-`*(p + k)` — מותר `k < 0` כל עוד נשארים בתוך גבולות המערך!"]'::jsonb, 'התשובה הנכונה היא **A**. `p` מצביע אל `a[1]`, לכן `p + 2` מצביע אל `a[3] = 40` ו-`p[-1] = *(p - 1)` הוא `a[0] = 10`. ההפרש הוא `30`.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-05-T2-01', 'CS-05', 'CS-05-U2', 2, 'c_code', 'קוד C: מציאת מינימום ומקסימום ומחיקה במקום עם מצביעים', 'כתוב פונקציה `void reverse_range(int *arr, int l, int r)` שהופכת במקום (In-Place) את תת-המערך באינדקסים `[l..r]` באמצעות **אריתמטיקת מצביעים בלבד** (בלי סוגריים מרובעים `[]` בתוך הפונקציה!).
התוכנית תקלוט `n`, אחר כך `n` שלמים, ותדפיס את המערך הפוך כולו.', NULL, '["אתחל `int *p = arr + l;` ו-`int *q = arr + r;`.","כל עוד `p < q`, החלף `*p` ו-`*q` וקדם `p++`, `q--`."]'::jsonb, 'שני מצביעים נעים משני הקצוות למרכז בזמן $O(n)$ ובמקום עזר $O(1)$.', 'שימוש נקי במצביעים, עמידה ב-`n=1` ובמערכים זוגיים ואי-זוגיים.', '#include <stdio.h>
#include <stdlib.h>

void reverse_range(int *arr, int l, int r) {
    // TODO: reverse arr[l..r] using pointer arithmetic
}

int main(void) {
    int n;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int *a = malloc((size_t)n * sizeof(int));
    if (!a) return 1;
    for (int i = 0; i < n; i++) scanf("%d", a + i);
    reverse_range(a, 0, n - 1);
    for (int i = 0; i < n; i++) printf("%d%c", a[i], i + 1 == n ? ''\n'' : '' '');
    free(a);
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>

void reverse_range(int *arr, int l, int r) {
    int *p = arr + l;
    int *q = arr + r;
    while (p < q) {
        int tmp = *p;
        *p++ = *q;
        *q-- = tmp;
    }
}

int main(void) {
    int n;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int *a = malloc((size_t)n * sizeof(int));
    if (!a) return 1;
    for (int i = 0; i < n; i++) scanf("%d", a + i);
    reverse_range(a, 0, n - 1);
    for (int i = 0; i < n; i++) printf("%d%c", a[i], i + 1 == n ? ''\n'' : '' '');
    free(a);
    return 0;
}
', '[{"input":"5\n1 2 3 4 5\n","expected_output":"5 4 3 2 1\n","is_hidden":false},{"input":"4\n10 20 30 40\n","expected_output":"40 30 20 10\n","is_hidden":false},{"input":"1\n99\n","expected_output":"99\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-05-T3-01', 'CS-05', 'CS-05-U3', 3, 'c_code', 'קוד C (רמת מבחן): חלוקת מערך (Partition) סביב Pivot עם שני מצביעים', 'כתוב פונקציה המשתמשת במצביעים להזזת כל האיברים השליליים/זוגיים — ספציפית: קלוט $n$ ומערך שלמים, והעבר **במקום** את כל המספרים הזוגיים לתחילת המערך תוך שמירה על סדרם היחסי, ואת כל האי-זוגיים להמשך (או מימוש Stable Partition / Two-Pointer). ספציפית, שמור על סדרם היחסי של הזוגיים ושל האי-זוגיים והדפס את המערך.', NULL, '["כתוב פונקציה `void stable_even_odd(int *arr, int n)` שמשתמשת ב-`int *read` ו-`int *write` או הזזה מבוקרת.","זכור שמספר שלילי זוגי מקיים `(*p % 2 == 0)`!"]'::jsonb, 'הזזה מבוקרת בסגנון Insertion-shift עבור כל איבר זוגי שומרת על יציבות מלאה במקום ב-$O(1)$ זיכרון עזר.', 'שמירה על סדר יחסי של זוגיים ואי-זוגיים (כולל שליליים ואפס) באמצעות מצביעים (100%).', '#include <stdio.h>

void partition_even_odd(int *arr, int n) {
    /* TODO: stable in-place move all even numbers before odd numbers */
    (void)arr; (void)n;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    int a[1000];
    for (int i = 0; i < n; ++i) {
        if (scanf("%d", &a[i]) != 1) return 0;
    }
    partition_even_odd(a, n);
    for (int i = 0; i < n; ++i) {
        printf("%d%s", a[i], (i + 1 == n) ? "\n" : " ");
    }
    return 0;
}
', '#include <stdio.h>

void partition_even_odd(int *arr, int n) {
    int *write = arr;
    for (int *p = arr; p < arr + n; ++p) {
        if (*p % 2 == 0) {
            int val = *p;
            for (int *q = p; q > write; --q) {
                *q = *(q - 1);
            }
            *write = val;
            ++write;
        }
    }
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    int a[1000];
    for (int i = 0; i < n; ++i) {
        if (scanf("%d", &a[i]) != 1) return 0;
    }
    partition_even_odd(a, n);
    for (int i = 0; i < n; ++i) {
        printf("%d%s", a[i], (i + 1 == n) ? "\n" : " ");
    }
    return 0;
}
', '[{"input":"6\n3 2 5 4 7 8\n","expected_output":"2 4 8 3 5 7\n","is_hidden":false},{"input":"4\n1 3 5 7\n","expected_output":"1 3 5 7\n","is_hidden":false},{"input":"5\n-3 -4 0 5 -2\n","expected_output":"-4 0 -2 -3 5\n","is_hidden":false},{"input":"1\n2\n","expected_output":"2\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-06-T1-01', 'CS-06', 'CS-06-U1', 1, 'multiple_choice', 'חימום: מחרוזות ב-C ותו ה-Null Terminator (`''\0''`)', 'כמה בתים (מינימום) יש להקצות ב-`malloc` כדי להעתיק את המחרוזת `"Technion"` באמצעות `strcpy`?', '[{"id":"A","label":"9 בתים — 8 תווים + בית אחד עבור תו הסיום `''\\0''` (`strlen(s) + 1`).","is_correct":true},{"id":"B","label":"8 בתים — בדיוק ערך `strlen(\"Technion\")`.","is_correct":false},{"id":"C","label":"16 בתים — כי כל `char` הוא 2 בתים ב-C.","is_correct":false},{"id":"D","label":"4 בתים — גודל מצביע.","is_correct":false}]'::jsonb, '["`strlen` אינה כוללת את `''\\0''`, בעוד `strcpy` כן מעתיקה אותו!"]'::jsonb, 'התשובה הנכונה היא **A**. תמיד מקצים `strlen(s) + 1` בתים; הקצאה של 8 בתים בלבד גורמת ל-Heap Buffer Overflow.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-06-T2-01', 'CS-06', 'CS-06-U2', 2, 'c_code', 'קוד C: בדיקת אנגרמה (Anagram) לשתי מחרוזות אותיות קטנות ב-$O(n)$', 'כתוב תוכנית C99 הקולטת שתי מילים (אותיות אנגליות קטנות `a-z`, עד 1000 תווים כל אחת) ומדפיסה `YES` אם הן אנגרמות זו של זו ו-`NO` אחרת.', NULL, '["השתמש במערך מונים `int freq[26] = {0};` — הגדל עבור המחרוזת הראשונה והקטן עבור השנייה.","אם כל 26 התאים שווים ל-`0` בסיום — המילים אנגרמות!"]'::jsonb, 'מערך שכיחויות באורך 26 פותר את הבעיה בזמן $O(|s_1|+|s_2|)$ ובמקום $O(1)$.', 'מערך שכיחויות 26, בדיקת איפוס מלא וטיפול באורכים שונים (100%).', '#include <stdio.h>
#include <string.h>

int main(void) {
    char s1[1005], s2[1005];
    if (scanf("%1000s %1000s", s1, s2) != 2) return 0;
    /* TODO: print YES if anagrams, else NO */
    return 0;
}
', '#include <stdio.h>
#include <string.h>

int main(void) {
    char s1[1005], s2[1005];
    if (scanf("%1000s %1000s", s1, s2) != 2) return 0;
    int freq[26] = {0};
    for (size_t i = 0; s1[i] != ''\0''; ++i) freq[s1[i] - ''a'']++;
    for (size_t i = 0; s2[i] != ''\0''; ++i) freq[s2[i] - ''a'']--;
    for (int i = 0; i < 26; ++i) {
        if (freq[i] != 0) {
            printf("NO\n");
            return 0;
        }
    }
    printf("YES\n");
    return 0;
}
', '[{"input":"listen silent\n","expected_output":"YES\n","is_hidden":false},{"input":"hello world\n","expected_output":"NO\n","is_hidden":false},{"input":"aabb bbaa\n","expected_output":"YES\n","is_hidden":false},{"input":"ab aba\n","expected_output":"NO\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-06-T3-01', 'CS-06', 'CS-06-U3', 3, 'c_code', 'קוד C (רמת מבחן): הקצאה דינמית ב-Heap — שרשור $k$ מחרוזות עם מפריד ושחרור מלא', 'כתוב תוכנית C99 הקולטת שלם $k$ ($1 \le k \le 100$) ולאחריו $k$ מילים (ללא רווחים). הקצה דינמית ב-`malloc` מערך מצביעים `char **words` וכן מחרוזת תוצאה יחידה המאחדת את כל המילים עם המפריד `"-"`, הדפס אותה, ושחרר את **כל** הזיכרון הדינמי.', NULL, '["חשב את האורך הכולל: סכום `strlen(words[i])` + `(k - 1)` מפרידים + `1` עבור `''\\0''`.","הקפד לבדוק ש-`malloc` אינו מחזיר `NULL` ולשחרר כל `words[i]` לפני `free(words)`."]'::jsonb, 'חישוב מראש של הגודל המדויק מונע הקצאות מיותרות ומאפשר שחרור נקי ללא דליפות.', 'הקצאה דינמית מדויקת כולל `''\0''`, שרשור עם `-` ללא תו עודף, ושחרור כל הבלוקים (100%).', '#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(void) {
    int k = 0;
    if (scanf("%d", &k) != 1 || k <= 0) return 0;
    /* TODO: dynamically read k words, join with ''-'', print, and free all */
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(void) {
    int k = 0;
    if (scanf("%d", &k) != 1 || k <= 0) return 0;
    char **words = (char **)malloc((size_t)k * sizeof(char *));
    if (!words) return 1;
    char buf[256];
    size_t total_len = 0;
    for (int i = 0; i < k; ++i) {
        if (scanf("%255s", buf) != 1) return 1;
        size_t len = strlen(buf);
        words[i] = (char *)malloc(len + 1);
        if (!words[i]) return 1;
        memcpy(words[i], buf, len + 1);
        total_len += len;
    }
    size_t out_size = total_len + (size_t)(k - 1) + 1;
    char *joined = (char *)malloc(out_size);
    if (!joined) return 1;
    char *dst = joined;
    for (int i = 0; i < k; ++i) {
        size_t len = strlen(words[i]);
        memcpy(dst, words[i], len);
        dst += len;
        if (i + 1 < k) *dst++ = ''-'';
        free(words[i]);
    }
    *dst = ''\0'';
    printf("%s\n", joined);
    free(joined);
    free(words);
    return 0;
}
', '[{"input":"3\ntechnion ee viterbi\n","expected_output":"technion-ee-viterbi\n","is_hidden":false},{"input":"1\nsolo\n","expected_output":"solo\n","is_hidden":false},{"input":"4\na bb ccc d\n","expected_output":"a-bb-ccc-d\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-07-T1-01', 'CS-07', 'CS-07-U1', 1, 'multiple_choice', 'חימום: ניתוח סיבוכיות זמן של לולאה כפולה עם הכפלה', 'מהי סיבוכיות הזמן של הלולאה הבאה כפונקציה של $n$?
```c
for (int i = 1; i < n; i *= 2)
    for (int j = 0; j < n; ++j)
        sum += 1;
```', '[{"id":"A","label":"$O(n \\log n)$ — הלולאה החיצונית רצה $\\lceil \\log_2 n \\rceil$ פעמים והפנימית $n$ פעמים.","is_correct":true},{"id":"B","label":"$O(n^2)$ — כי יש שתי לולאות מקוננות.","is_correct":false},{"id":"C","label":"$O(n)$ — כי `i` מוכפל בכל איטרציה.","is_correct":false},{"id":"D","label":"$O(\\log n)$ — כי הלולאה החיצונית לוגריתמית.","is_correct":false}]'::jsonb, '["ספור כמה פעמים אפשר להכפיל 1 ב-2 לפני שמגיעים ל-$n$."]'::jsonb, 'התשובה הנכונה היא **A**. `i` מקבל ערכים $1, 2, 4, \dots, 2^k < n$ (כ-$\log_2 n$ איטרציות) וכל אחת מבצעת $n$ צעדים, סה"כ $\Theta(n \log n)$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-07-T2-01', 'CS-07', 'CS-07-U2', 2, 'c_code', 'קוד C: חיפוש בינארי — מופע ראשון במערך ממוין עם כפילויות', 'נתון מערך ממוין בסדר לא-יורד (ייתכנו כפילויות!) וערך `target`.
ממש `int first_occurrence(const int *a, int n, int target)` המחזירה את האינדקס **הראשון** שבו מופיע `target` (או `-1` אם אינו קיים) בזמן **$O(\log n)$**.', NULL, '["כשמוצאים `a[mid] == target`, לא עוצרים מיד! שומרים `ans = mid;` וממשיכים לחפש משמאל (`hi = mid - 1`)."]'::jsonb, 'שומרים את המופע השמאלי ביותר שנמצא וממשיכים לכווץ את הגבול העליון עד ש-`lo > hi`, בזמן $O(\log n)$ ובמקום $O(1)$.', 'זמן $O(\log n)$, טיפול נכון בכפילויות, ערך שלא קיים ומקרה קצה `n=1`.', '#include <stdio.h>
#include <stdlib.h>

int first_occurrence(const int *a, int n, int target) {
    // TODO: O(log n) binary search for first occurrence
    return -1;
}

int main(void) {
    int n, target;
    if (scanf("%d %d", &n, &target) != 2) return 1;
    int *a = malloc((size_t)(n > 0 ? n : 1) * sizeof(int));
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    printf("%d\n", first_occurrence(a, n, target));
    free(a);
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>

int first_occurrence(const int *a, int n, int target) {
    int lo = 0, hi = n - 1, ans = -1;
    while (lo <= hi) {
        int mid = lo + (hi - lo) / 2;
        if (a[mid] == target) {
            ans = mid;
            hi = mid - 1;
        } else if (a[mid] < target) {
            lo = mid + 1;
        } else {
            hi = mid - 1;
        }
    }
    return ans;
}

int main(void) {
    int n, target;
    if (scanf("%d %d", &n, &target) != 2) return 1;
    int *a = malloc((size_t)(n > 0 ? n : 1) * sizeof(int));
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    printf("%d\n", first_occurrence(a, n, target));
    free(a);
    return 0;
}
', '[{"input":"7 5\n1 2 5 5 5 8 9\n","expected_output":"2\n","is_hidden":false},{"input":"5 4\n1 2 3 5 6\n","expected_output":"-1\n","is_hidden":false},{"input":"4 7\n7 7 7 7\n","expected_output":"0\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-07-T3-01', 'CS-07', 'CS-07-U3', 3, 'c_code', 'קוד C (רמת מבחן): חיפוש בינארי במערך ממוין מסובב (Rotated Sorted Array)', 'מערך ממוין בסדר עולה חד (ללא כפילויות) סובב מעגלית במספר לא ידוע של צעדים (למשל `4 5 6 7 0 1 2`).
כתוב תוכנית C99 הקולטת `n target` ולאחר מכן `n` שלמים, ומוצאת את האינדקס של `target` בזמן $O(\log n)$ (או מדפיסה `-1` אם אינו קיים).', NULL, '["בכל חצייה ל-`mid`, לפחות אחד משני החצאים `[lo..mid]` או `[mid..hi]` הוא ממוין רגיל!","בדוק אם `a[lo] <= a[mid]` (חצי שמאל ממוין); אם כן, בדוק אם `target` נמצא בין `a[lo]` ל-`a[mid]`."]'::jsonb, 'זיהוי החצי הממוין בכל איטרציה מאפשר להשליך חצי מהמערך בכל צעד ולקבל סיבוכיות $O(\log n)$ מובטחת.', 'חיפוש בינארי $O(\log n)$ תקין במערך מסובב כולל מקרי קצה (לא נמצא, מערך לא מסובב, איבר 1) (100%).', '#include <stdio.h>

int search_rotated(const int *a, int n, int target) {
    /* TODO: O(log n) binary search in rotated sorted array */
    (void)a; (void)n; (void)target;
    return -1;
}

int main(void) {
    int n = 0, target = 0;
    if (scanf("%d %d", &n, &target) != 2) return 0;
    int a[1000];
    for (int i = 0; i < n; ++i)
        if (scanf("%d", &a[i]) != 1) return 0;
    printf("%d\n", search_rotated(a, n, target));
    return 0;
}
', '#include <stdio.h>

int search_rotated(const int *a, int n, int target) {
    int lo = 0, hi = n - 1;
    while (lo <= hi) {
        int mid = lo + (hi - lo) / 2;
        if (a[mid] == target) return mid;
        if (a[lo] <= a[mid]) {
            if (a[lo] <= target && target < a[mid]) hi = mid - 1;
            else lo = mid + 1;
        } else {
            if (a[mid] < target && target <= a[hi]) lo = mid + 1;
            else hi = mid - 1;
        }
    }
    return -1;
}

int main(void) {
    int n = 0, target = 0;
    if (scanf("%d %d", &n, &target) != 2) return 0;
    int a[1000];
    for (int i = 0; i < n; ++i)
        if (scanf("%d", &a[i]) != 1) return 0;
    printf("%d\n", search_rotated(a, n, target));
    return 0;
}
', '[{"input":"7 0\n4 5 6 7 0 1 2\n","expected_output":"4\n","is_hidden":false},{"input":"7 3\n4 5 6 7 0 1 2\n","expected_output":"-1\n","is_hidden":false},{"input":"5 5\n1 2 3 4 5\n","expected_output":"4\n","is_hidden":false},{"input":"1 7\n7\n","expected_output":"0\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-08-T1-01', 'CS-08', 'CS-08-U1', 1, 'multiple_choice', 'חימום: תנאי עצירה ועומק מחסנית ברקורסיה', 'מהו מספר הקריאות הרקורסיביות ועומק המחסנית המרבי של פיבונאצ''י נאיבי `fib(n) = fib(n-1) + fib(n-2)`?', '[{"id":"A","label":"זמן מעריכי $O(2^n)$ (ליתר דיוק $\\Theta(\\varphi^n)$), אך עומק מחסנית ליניארי $O(n)$.","is_correct":true},{"id":"B","label":"זמן $O(n)$ ועומק מחסנית $O(n)$.","is_correct":false},{"id":"C","label":"זמן מעריכי $O(2^n)$ וגם עומק מחסנית מעריכי $O(2^n)$.","is_correct":false},{"id":"D","label":"זמן $O(n^2)$ ועומק מחסנית $O(\\log n)$.","is_correct":false}]'::jsonb, '["זכור: מחסנית הקריאות מחזיקה בכל רגע רק **מסלול אחד** מהשורש לעלה בעץ הרקורסיה!"]'::jsonb, 'התשובה הנכונה היא **A**. עץ הקריאות מכיל $\Theta(\varphi^n)$ צמתים (חישובים כפולים), אך גובה העץ הוא $n$ ולכן סיבוכיות המקום במחסנית היא $O(n)$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-08-T2-01', 'CS-08', 'CS-08-U2', 2, 'c_code', 'קוד C: ספירת דרכים לטפס $n$ מדרגות (1 או 2 צעדים) עם Memoization רקורסיבי', 'כתוב פונקציה רקורסיבית עם מערך זיכרון (Memoization) המחשבת בכמה דרכים ניתן לעלות $n$ מדרגות ($0 \le n \le 50$) כאשר בכל צעד ניתן לעלות מדרגה 1 או 2 מדרגות.', NULL, '["תנאי בסיס: `ways(0) = 1`, `ways(1) = 1`; אחרת `ways(n) = ways(n-1) + ways(n-2)`.","שמור תוצאות ב-`long long memo[55]` (מאותחל ל-`-1`) כדי להימנע מזמן מעריכי!"]'::jsonb, 'Memoization מוריד את הסיבוכיות מ-$O(2^n)$ ל-$O(n)$ ומאפשר חישוב מידי גם עבור $n=50$.', 'רקורסיה + Memoization ב-long long, טיפול ב-n=0,1,50 ללא timeout (100%).', '#include <stdio.h>

long long climb(int n, long long *memo) {
    /* TODO: recursive solution with memoization */
    (void)n; (void)memo;
    return 0;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    long long memo[55];
    for (int i = 0; i < 55; ++i) memo[i] = -1;
    printf("%lld\n", climb(n, memo));
    return 0;
}
', '#include <stdio.h>

long long climb(int n, long long *memo) {
    if (n <= 1) return 1;
    if (memo[n] != -1) return memo[n];
    memo[n] = climb(n - 1, memo) + climb(n - 2, memo);
    return memo[n];
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    long long memo[55];
    for (int i = 0; i < 55; ++i) memo[i] = -1;
    printf("%lld\n", climb(n, memo));
    return 0;
}
', '[{"input":"5\n","expected_output":"8\n","is_hidden":false},{"input":"0\n","expected_output":"1\n","is_hidden":false},{"input":"45\n","expected_output":"1836311903\n","is_hidden":false},{"input":"50\n","expected_output":"20365011074\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-08-T3-01', 'CS-08', 'CS-08-U3', 3, 'c_code', 'קוד C (רמת מבחן): בדיקת פלינדרום רקורסיבית על מחרוזת (התעלמות מרווחים ורישיות)', 'כתוב פונקציה רקורסיבית `int is_pal_rec(const char *s, int l, int r)` הבודקת האם מחרוזת נתונה (שורה שלמה עד 500 תווים) היא פלינדרום תוך התעלמות מתווים שאינם אלפאנומריים ומהבדלי אות גדולה/קטנה. הדפס `YES` או `NO`.', NULL, '["השתמש ב-`<ctype.h>`: `isalnum((unsigned char)s[l])` ו-`tolower((unsigned char)s[l])`.","אם `l >= r` החזר `1`; אם `s[l]` לא אלפאנומרי החזר `is_pal_rec(s, l+1, r)` ובדומה ל-`r`."]'::jsonb, 'דילוג רקורסיבי משני הקצוות עם `isalnum` ו-`tolower` מטפל בכל סימני הפיסוק וההבדלים בין אותיות גדולות וקטנות.', 'רקורסיה תקינה על שני מצביעי קצה, טיפול בפיסוק/רישיות ומקרה קצה ריק (100%).', '#include <stdio.h>
#include <string.h>
#include <ctype.h>

int is_pal_rec(const char *s, int l, int r) {
    /* TODO */
    (void)s; (void)l; (void)r;
    return 0;
}

int main(void) {
    char line[512];
    if (!fgets(line, sizeof(line), stdin)) return 0;
    int len = (int)strlen(line);
    printf("%s\n", is_pal_rec(line, 0, len - 1) ? "YES" : "NO");
    return 0;
}
', '#include <stdio.h>
#include <string.h>
#include <ctype.h>

int is_pal_rec(const char *s, int l, int r) {
    if (l >= r) return 1;
    if (!isalnum((unsigned char)s[l])) return is_pal_rec(s, l + 1, r);
    if (!isalnum((unsigned char)s[r])) return is_pal_rec(s, l, r - 1);
    if (tolower((unsigned char)s[l]) != tolower((unsigned char)s[r])) return 0;
    return is_pal_rec(s, l + 1, r - 1);
}

int main(void) {
    char line[512];
    if (!fgets(line, sizeof(line), stdin)) return 0;
    int len = (int)strlen(line);
    printf("%s\n", is_pal_rec(line, 0, len - 1) ? "YES" : "NO");
    return 0;
}
', '[{"input":"A man, a plan, a canal: Panama!\n","expected_output":"YES\n","is_hidden":false},{"input":"Technion EE\n","expected_output":"NO\n","is_hidden":false},{"input":"RaceCar\n","expected_output":"YES\n","is_hidden":false},{"input":"   !!!\n","expected_output":"YES\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-09-T1-01', 'CS-09', 'CS-09-U1', 1, 'multiple_choice', 'חימום: השוואת Merge Sort מול Quick Sort במקרה הגרוע ובמקום', 'איזו מהטענות הבאות **נכונה** לגבי Merge Sort ו-Quick Sort (עם בחירת pivot קבועה של האיבר האחרון)?', '[{"id":"A","label":"Merge Sort מבטיח $O(n\\log n)$ גם במקרה הגרוע (ודורש $O(n)$ מקום עזר), בעוד Quick Sort עלול להידרדר ל-$O(n^2)$ על מערך ממוין.","is_correct":true},{"id":"B","label":"Merge Sort פועל במקום ב-$O(1)$ מקום עזר ו-Quick Sort יציב תמיד.","is_correct":false},{"id":"C","label":"שניהם פועלים ב-$O(n\\log n)$ מובטח במקרה הגרוע.","is_correct":false},{"id":"D","label":"Quick Sort איטי יותר מ-Insertion Sort בממוצע.","is_correct":false}]'::jsonb, '["בדוק מה קורה בעץ החלוקה של Quick Sort כאשר ה-pivot הוא תמיד המקסימום או המינימום."]'::jsonb, 'התשובה הנכונה היא **A**. Merge Sort יציב ומובטח $O(n\log n)$ במקרה הגרוע עם $O(n)$ מקום עזר, ואילו Quick Sort מהיר מאוד בממוצע ובמקום ($O(\log n)$ מחסנית) אך מגיע ל-$O(n^2)$ במערך ממוין עם pivot קבוע.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-09-T2-01', 'CS-09', 'CS-09-U2', 2, 'c_code', 'קוד C: מימוש Merge Sort מלא על מערך שלמים', 'ממש את אלגוריתם **Merge Sort** בשפת C99 (עם הקצאה דינמית של מערך העזר `tmp` ושחרורו). קלוט $n$ ($1 \le n \le 10000$) ולאחריו $n$ שלמים, מיין בסדר עולה והדפס.', NULL, '["הקצה `int *tmp = malloc(n * sizeof(int))` פעם אחת ב-`main` והעבר אותו ל-`merge_sort`.","מזג את `[l..mid]` ואת `[mid+1..r]` לתוך `tmp` והעתק חזרה."]'::jsonb, 'הקצאת מערך עזר יחיד לכל אורך הריצה מונעת קריאות `malloc`/`free` חוזרות בעומק הרקורסיה ומבטיחה $O(n\log n)$ נקי.', 'מימוש מיון מיזוג תקין, טיפול בכפילויות ובמספרים שליליים, שחרור זיכרון (100%).', '#include <stdio.h>
#include <stdlib.h>

void merge_sort(int *a, int *tmp, int l, int r) {
    /* TODO */
    (void)a; (void)tmp; (void)l; (void)r;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int *a = (int *)malloc((size_t)n * sizeof(int));
    int *tmp = (int *)malloc((size_t)n * sizeof(int));
    if (!a || !tmp) return 1;
    for (int i = 0; i < n; ++i)
        if (scanf("%d", &a[i]) != 1) return 1;
    merge_sort(a, tmp, 0, n - 1);
    for (int i = 0; i < n; ++i)
        printf("%d%s", a[i], (i + 1 == n) ? "\n" : " ");
    free(tmp);
    free(a);
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>

void merge_sort(int *a, int *tmp, int l, int r) {
    if (l >= r) return;
    int mid = l + (r - l) / 2;
    merge_sort(a, tmp, l, mid);
    merge_sort(a, tmp, mid + 1, r);
    int i = l, j = mid + 1, k = l;
    while (i <= mid && j <= r) {
        if (a[i] <= a[j]) tmp[k++] = a[i++];
        else tmp[k++] = a[j++];
    }
    while (i <= mid) tmp[k++] = a[i++];
    while (j <= r) tmp[k++] = a[j++];
    for (int idx = l; idx <= r; ++idx) a[idx] = tmp[idx];
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int *a = (int *)malloc((size_t)n * sizeof(int));
    int *tmp = (int *)malloc((size_t)n * sizeof(int));
    if (!a || !tmp) return 1;
    for (int i = 0; i < n; ++i)
        if (scanf("%d", &a[i]) != 1) return 1;
    merge_sort(a, tmp, 0, n - 1);
    for (int i = 0; i < n; ++i)
        printf("%d%s", a[i], (i + 1 == n) ? "\n" : " ");
    free(tmp);
    free(a);
    return 0;
}
', '[{"input":"6\n5 -1 3 3 0 -4\n","expected_output":"-4 -1 0 3 3 5\n","is_hidden":false},{"input":"1\n7\n","expected_output":"7\n","is_hidden":false},{"input":"5\n5 4 3 2 1\n","expected_output":"1 2 3 4 5\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-09-T3-01', 'CS-09', 'CS-09-U3', 3, 'c_code', 'קוד C (רמת מבחן): ספירת היפוכים (Inversions) במערך ב-$O(n \log n)$', 'זוג אינדקסים $(i, j)$ נקרא **היפוך** אם $i < j$ וגם $a[i] > a[j]$.
כתוב תוכנית C99 המרחיבה את Merge Sort לספירת מספר ההיפוכים הכולל במערך בזמן $O(n \log n)$.', NULL, '["בעת המיזוג, בכל פעם ש-`a[j] < a[i]` (לוקחים איבר מהחצי הימני), הוא קטן מכל האיברים שנותרו בחצי השמאלי (`mid - i + 1` היפוכים!).","השתמש ב-`long long` עבור מונה ההיפוכים (עד $n(n-1)/2$)."]'::jsonb, 'הרחבת שלב המיזוג של Merge Sort מוסיפה `mid - i + 1` לכל שליפה מהחצי הימני וסופרת את כל ההיפוכים ב-$O(n\log n)$.', 'ספירה נכונה של `mid - i + 1` במיזוג, שימוש ב-`long long` וטיפול במערך ממוין והפוך (100%).', '#include <stdio.h>
#include <stdlib.h>

long long count_inversions(int *a, int *tmp, int l, int r) {
    /* TODO */
    (void)a; (void)tmp; (void)l; (void)r;
    return 0;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int *a = (int *)malloc((size_t)n * sizeof(int));
    int *tmp = (int *)malloc((size_t)n * sizeof(int));
    if (!a || !tmp) return 1;
    for (int i = 0; i < n; ++i)
        if (scanf("%d", &a[i]) != 1) return 1;
    printf("%lld\n", count_inversions(a, tmp, 0, n - 1));
    free(tmp);
    free(a);
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>

long long count_inversions(int *a, int *tmp, int l, int r) {
    if (l >= r) return 0;
    int mid = l + (r - l) / 2;
    long long inv = count_inversions(a, tmp, l, mid) + count_inversions(a, tmp, mid + 1, r);
    int i = l, j = mid + 1, k = l;
    while (i <= mid && j <= r) {
        if (a[i] <= a[j]) {
            tmp[k++] = a[i++];
        } else {
            tmp[k++] = a[j++];
            inv += (long long)(mid - i + 1);
        }
    }
    while (i <= mid) tmp[k++] = a[i++];
    while (j <= r) tmp[k++] = a[j++];
    for (int idx = l; idx <= r; ++idx) a[idx] = tmp[idx];
    return inv;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int *a = (int *)malloc((size_t)n * sizeof(int));
    int *tmp = (int *)malloc((size_t)n * sizeof(int));
    if (!a || !tmp) return 1;
    for (int i = 0; i < n; ++i)
        if (scanf("%d", &a[i]) != 1) return 1;
    printf("%lld\n", count_inversions(a, tmp, 0, n - 1));
    free(tmp);
    free(a);
    return 0;
}
', '[{"input":"4\n2 4 1 3\n","expected_output":"3\n","is_hidden":false},{"input":"5\n5 4 3 2 1\n","expected_output":"10\n","is_hidden":false},{"input":"4\n1 2 3 4\n","expected_output":"0\n","is_hidden":false},{"input":"4\n2 2 1 1\n","expected_output":"4\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-10-T1-01', 'CS-10', 'CS-10-U1', 1, 'multiple_choice', 'חימום: עקרון Choose → Explore → Unchoose ב-Backtracking', 'מדוע בבעיות Backtracking (כגון מבוך או N-Queens) חובה לבצע **Unchoose** (שחזור מצב) מיד לאחר חזרת הקריאה הרקורסיבית?', '[{"id":"A","label":"כדי שבחירות של ענף אחד בעץ החיפוש לא יזהמו את המצב המשותף עבור הענפים האחים.","is_correct":true},{"id":"B","label":"כדי לשחרר זיכרון מה-Heap.","is_correct":false},{"id":"C","label":"כי ב-C אי אפשר להעביר מערכים לפונקציה רקורסיבית.","is_correct":false},{"id":"D","label":"כדי להפוך את הסיבוכיות לפולינומית $O(n^2)$.","is_correct":false}]'::jsonb, '["חשוב על מערך `visited[][]` משותף במעבר על שני מסלולים שונים במבוך."]'::jsonb, 'התשובה הנכונה היא **A**. מאחר שמשתנה המצב (לוח / מערך `used`) מועבר כמצביע משותף, יש לבטל את הסימון בחזרה מהרקורסיה כדי לבחון חלופות נקיות.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-10-T2-01', 'CS-10', 'CS-10-U2', 2, 'c_code', 'קוד C: בעיית N-Queens — ספירת כל הפתרונות החוקיים ב-Backtracking', 'כתוב תוכנית C99 הקולטת שלם $N$ ($1 \le N \le 12$) ומדפיסה את מספר הדרכים להציב $N$ מלכות על לוח שחמט $N \times N$ כך שאף שתי מלכות אינן מאיימות זו על זו (שורה, עמודה ואלכסונים).', NULL, '["הצב מלכה אחת בכל שורה `row = 0..N-1` והחזק 3 מערכים בוליאניים: `col[c]`, `diag1[row + c]`, `diag2[row - c + N]`.","הקפד על Choose → Recurse → Unchoose!"]'::jsonb, 'מעקב $O(1)$ אחר עמודות ושני האלכסונים הופך את ה-Backtracking למהיר ביותר (גם עבור $N=12$).', 'בדיקת עמודות ואלכסונים ב-$O(1)$, שחזור מצב (Unchoose) וספירה מדויקת (100%).', '#include <stdio.h>

int solve_queens(int row, int n, int *col, int *d1, int *d2) {
    /* TODO */
    (void)row; (void)n; (void)col; (void)d1; (void)d2;
    return 0;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    int col[15] = {0}, d1[30] = {0}, d2[30] = {0};
    printf("%d\n", solve_queens(0, n, col, d1, d2));
    return 0;
}
', '#include <stdio.h>

int solve_queens(int row, int n, int *col, int *d1, int *d2) {
    if (row == n) return 1;
    int ways = 0;
    for (int c = 0; c < n; ++c) {
        if (!col[c] && !d1[row + c] && !d2[row - c + n]) {
            col[c] = d1[row + c] = d2[row - c + n] = 1;
            ways += solve_queens(row + 1, n, col, d1, d2);
            col[c] = d1[row + c] = d2[row - c + n] = 0;
        }
    }
    return ways;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    int col[15] = {0}, d1[30] = {0}, d2[30] = {0};
    printf("%d\n", solve_queens(0, n, col, d1, d2));
    return 0;
}
', '[{"input":"4\n","expected_output":"2\n","is_hidden":false},{"input":"8\n","expected_output":"92\n","is_hidden":false},{"input":"3\n","expected_output":"0\n","is_hidden":false},{"input":"1\n","expected_output":"1\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-10-T3-01', 'CS-10', 'CS-10-U1', 3, 'c_code', 'קוד C (רמת מבחן): Subset Sum רקורסיבי עם Backtracking', 'נתון מערך של `n` מספרים חיוביים ומספר מטרה `target`.
ממש פונקציה רקורסיבית `int count_subsets(const int *a, int n, int target)` המחזירה את **מספר תתי-הקבוצות** שסכום איבריהן שווה בדיוק ל-`target`.', NULL, '["בסיס 1: אם `target == 0` מצאנו תת-קבוצה חוקית אחת → החזר `1`.","בסיס 2 (כולל גיזום): אם `n == 0 || target < 0` → החזר `0`.","בצעד הרקורסיבי: סכום האפשרויות לקחת את `a[0]` + האפשרויות לדלג עליו."]'::jsonb, 'עץ החלטות בינארי עם גיזום כשהסכום הנותר שלילי.', 'רקורסיה נקייה ללא משתנים גלובליים, תנאי עצירה תקינים ומעבר כל מקרי הבדיקה.', '#include <stdio.h>

int count_subsets(const int *a, int n, int target) {
    // TODO: recursive backtracking
    return 0;
}

int main(void) {
    int n, target, a[32];
    if (scanf("%d %d", &n, &target) != 2) return 1;
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    printf("%d\n", count_subsets(a, n, target));
    return 0;
}
', '#include <stdio.h>

int count_subsets(const int *a, int n, int target) {
    if (target == 0) return 1;
    if (n == 0 || target < 0) return 0;
    return count_subsets(a + 1, n - 1, target - a[0])
         + count_subsets(a + 1, n - 1, target);
}

int main(void) {
    int n, target, a[32];
    if (scanf("%d %d", &n, &target) != 2) return 1;
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    printf("%d\n", count_subsets(a, n, target));
    return 0;
}
', '[{"input":"4 5\n1 2 3 4\n","expected_output":"2\n","is_hidden":false},{"input":"5 10\n2 3 5 6 8\n","expected_output":"2\n","is_hidden":false},{"input":"6 10\n2 3 4 5 6 8\n","expected_output":"3\n","is_hidden":true},{"input":"3 0\n1 2 3\n","expected_output":"1\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-11-T1-01', 'CS-11', 'CS-11-U1', 1, 'c_code', '[השלמת פער] קוד C: מבנים (`struct`), `typedef` ומצביע למבנה (`->`) לחישוב מרחק אוקלידי', 'הגדר `typedef struct { double x; double y; } Point;` וממש פונקציה `double dist(const Point *a, const Point *b)` המחשבת מרחק אוקלידי בין שתי נקודות תוך שימוש באופרטור `->` וב-`sqrt` מ-`<math.h>`. קלוט `x1 y1 x2 y2` והדפס את המרחק בדיוק של 2 ספרות אחרי הנקודה.', NULL, '["חשב `double dx = a->x - b->x; double dy = a->y - b->y;` והחזר `sqrt(dx*dx + dy*dy)`.","הדפס עם `printf(\"%.2f\\n\", dist(&p1, &p2));`."]'::jsonb, 'העברת `const Point *` מונעת העתקה מיותרת של המבנה ושומרת על תאימות ל-C99 ו-`-lm`.', 'הגדרת typedef struct, גישה באמצעות `->` ושימוש ב-`sqrt` (100%).', '#include <stdio.h>
#include <math.h>

typedef struct {
    double x;
    double y;
} Point;

double dist(const Point *a, const Point *b) {
    /* TODO: use -> and sqrt */
    (void)a; (void)b;
    return 0.0;
}

int main(void) {
    Point p1, p2;
    if (scanf("%lf %lf %lf %lf", &p1.x, &p1.y, &p2.x, &p2.y) != 4) return 0;
    printf("%.2f\n", dist(&p1, &p2));
    return 0;
}
', '#include <stdio.h>
#include <math.h>

typedef struct {
    double x;
    double y;
} Point;

double dist(const Point *a, const Point *b) {
    double dx = a->x - b->x;
    double dy = a->y - b->y;
    return sqrt(dx * dx + dy * dy);
}

int main(void) {
    Point p1, p2;
    if (scanf("%lf %lf %lf %lf", &p1.x, &p1.y, &p2.x, &p2.y) != 4) return 0;
    printf("%.2f\n", dist(&p1, &p2));
    return 0;
}
', '[{"input":"0 0 3 4\n","expected_output":"5.00\n","is_hidden":false},{"input":"1.5 2.5 1.5 2.5\n","expected_output":"0.00\n","is_hidden":false},{"input":"-1 -1 2 3\n","expected_output":"5.00\n","is_hidden":true}]'::jsonb, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-11-T2-01', 'CS-11', 'CS-11-U2', 2, 'c_code', '[השלמת פער] רשימה מקושרת: בנייה, סכימה ושחרור ללא דליפות', 'הגדר `typedef struct Node { int val; struct Node *next; } Node;`.
ממש `push_front`, `sum_list` ו-`free_list`, קלוט `n` שלמים לתוך הרשימה, הדפס את סכומם ושחרר את כל הצמתים ללא דליפת זיכרון.', NULL, '["ב-`free_list`: שמור `Node *next = head->next;` לפני `free(head);`."]'::jsonb, 'מימוש סטנדרטי של צומת רשימה מקושרת עם הקצאה דינמית ושחרור סדרתי בטוח.', 'אין דליפות זיכרון, טיפול תקין ב-`n=0` ובערכים שליליים.', '#include <stdio.h>
#include <stdlib.h>

typedef struct Node {
    int val;
    struct Node *next;
} Node;

Node *push_front(Node *head, int val) {
    // TODO
    return head;
}

int sum_list(const Node *head) {
    // TODO
    return 0;
}

void free_list(Node *head) {
    // TODO
}

int main(void) {
    int n, x;
    if (scanf("%d", &n) != 1) return 1;
    Node *head = NULL;
    for (int i = 0; i < n; i++) {
        scanf("%d", &x);
        head = push_front(head, x);
    }
    printf("%d\n", sum_list(head));
    free_list(head);
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>

typedef struct Node {
    int val;
    struct Node *next;
} Node;

Node *push_front(Node *head, int val) {
    Node *node = malloc(sizeof(Node));
    if (!node) return head;
    node->val = val;
    node->next = head;
    return node;
}

int sum_list(const Node *head) {
    int sum = 0;
    for (const Node *p = head; p != NULL; p = p->next) sum += p->val;
    return sum;
}

void free_list(Node *head) {
    while (head) {
        Node *next = head->next;
        free(head);
        head = next;
    }
}

int main(void) {
    int n, x;
    if (scanf("%d", &n) != 1) return 1;
    Node *head = NULL;
    for (int i = 0; i < n; i++) {
        scanf("%d", &x);
        head = push_front(head, x);
    }
    printf("%d\n", sum_list(head));
    free_list(head);
    return 0;
}
', '[{"input":"4\n10 -3 5 8\n","expected_output":"20\n","is_hidden":false},{"input":"0\n","expected_output":"0\n","is_hidden":false},{"input":"1\n-42\n","expected_output":"-42\n","is_hidden":false},{"input":"5\n100 200 -50 -25 75\n","expected_output":"300\n","is_hidden":true}]'::jsonb, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-11-T3-01', 'CS-11', 'CS-11-U3', 3, 'c_code', '[השלמת פער] קוד C (רמת מבחן): היפוך רשימה מקושרת במקום + הסרת איברים שליליים ללא דליפות', 'קלוט שלם $n$ ולאחריו $n$ שלמים, בנה מהם רשימה מקושרת חד-כיוונית בסדר הקלט.
1. הסר מהרשימה את כל הצמתים שערכם **שלילי** תוך שחרור הזיכרון שלהם ב-`free`.
2. הפוך את סדר הרשימה הנותרת **במקום** (שינוי מצביעי `next` בלבד).
3. הדפס את ערכי הרשימה מופרדים ברווח (או `EMPTY` אם הרשימה ריקה) ושחרר את כל הצמתים.', NULL, '["להסרה נקייה (גם מהראש!) השתמש ב-`Node **curr = &head;` או ב-Dummy Head.","להיפוך במקום החזק 3 מצביעים: `prev = NULL`, `cur = head`, `next = cur->next`."]'::jsonb, 'שילוב הסרה מותנית עם `free` מיידי והיפוך איטרטיבי ב-3 מצביעים הוא שאלת קלאסיקה בטכניון ב-CS ובהכנה למבני נתונים.', 'בניית רשימה בסדר קלט, מחיקת שליליים כולל ראש הרשימה ללא דליפות, היפוך במקום וטיפול ב-EMPTY (100%).', '#include <stdio.h>
#include <stdlib.h>

typedef struct Node {
    int val;
    struct Node *next;
} Node;

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    /* TODO: build list, remove negatives (free them), reverse in-place, print or EMPTY, free all */
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>

typedef struct Node {
    int val;
    struct Node *next;
} Node;

static Node *remove_negatives(Node *head) {
    Node **pp = &head;
    while (*pp) {
        if ((*pp)->val < 0) {
            Node *dead = *pp;
            *pp = dead->next;
            free(dead);
        } else {
            pp = &((*pp)->next);
        }
    }
    return head;
}

static Node *reverse_list(Node *head) {
    Node *prev = NULL;
    while (head) {
        Node *nxt = head->next;
        head->next = prev;
        prev = head;
        head = nxt;
    }
    return prev;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    Node *head = NULL, *tail = NULL;
    for (int i = 0; i < n; ++i) {
        int v = 0;
        if (scanf("%d", &v) != 1) break;
        Node *node = (Node *)malloc(sizeof(Node));
        if (!node) return 1;
        node->val = v;
        node->next = NULL;
        if (!head) head = tail = node;
        else { tail->next = node; tail = node; }
    }
    head = remove_negatives(head);
    head = reverse_list(head);
    if (!head) {
        printf("EMPTY\n");
    } else {
        for (Node *p = head; p != NULL; p = p->next) {
            printf("%d%s", p->val, p->next ? " " : "\n");
        }
    }
    while (head) {
        Node *nxt = head->next;
        free(head);
        head = nxt;
    }
    return 0;
}
', '[{"input":"5\n-2 4 -1 0 7\n","expected_output":"7 0 4\n","is_hidden":false},{"input":"3\n-5 -1 -9\n","expected_output":"EMPTY\n","is_hidden":false},{"input":"4\n1 2 3 4\n","expected_output":"4 3 2 1\n","is_hidden":false},{"input":"0\n","expected_output":"EMPTY\n","is_hidden":true}]'::jsonb, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-01-T1-01', 'PHYS-01', 'PHYS-01-U1', 1, 'multiple_choice', 'חימום: שטח מקבילית ומכפלה מעורבת של וקטורים', 'נתונים שני וקטורים $\vec{A}$ ו-$\vec{B}$ במישור $xy$ שאורכיהם $4$ ו-$5$ והזווית ביניהם $30^\circ$. מהו גודל המכפלה הווקטורית $|\vec{A}\times\vec{B}|$?', '[{"id":"A","label":"$10$, כי $|\\vec{A}\\times\\vec{B}| = AB\\sin 30^\\circ = 20 \\cdot \\frac{1}{2} = 10$.","is_correct":true},{"id":"B","label":"$10\\sqrt{3}$, כי משתמשים ב-$\\cos 30^\\circ$.","is_correct":false},{"id":"C","label":"$20$, כי שניהם במישור $xy$.","is_correct":false},{"id":"D","label":"$0$, כי וקטורים באותו מישור מקבילים.","is_correct":false}]'::jsonb, '["זכור: במכפלה סקלרית $\\cos\\theta$, ובמכפלה וקטורית $\\sin\\theta$."]'::jsonb, 'התשובה הנכונה היא **A**. $|\vec{A}\times\vec{B}| = 4 \cdot 5 \cdot \sin(30^\circ) = 10$ (בכיוון $\pm\hat{z}$).', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-01-T2-01', 'PHYS-01', 'PHYS-01-U2', 2, 'physics_problem', 'פירוק וקטור לרכיב מקביל וניצב ונפח מקבילון', 'נתונים הווקטורים $\vec{a} = (3, 1, 2)$, $\vec{b} = (1, 0, -1)$, $\vec{c} = (0, 2, 1)$.
1. פרק את $\vec{a}$ ל-$\vec{a}_{\parallel} + \vec{a}_{\perp}$ ביחס לכיוון $\vec{b}$.
2. חשב את נפח המקבילון הנפרש ע"י $\vec{a}, \vec{b}, \vec{c}$ באמצעות המכפלה המעורבת $|\vec{a}\cdot(\vec{b}\times\vec{c})|$.', NULL, '["הרכיב המקביל הוא $\\vec{a}_{\\parallel} = \\frac{\\vec{a}\\cdot\\vec{b}}{|\\vec{b}|^2}\\vec{b}$, והניצב הוא $\\vec{a} - \\vec{a}_{\\parallel}$.","בדוק ש-$\\vec{a}_{\\perp} \\cdot \\vec{b} = 0$ כאימות עצמי!"]'::jsonb, '1. $\vec{a}\cdot\vec{b} = 3 - 2 = 1$, $|\vec{b}|^2 = 1 + 1 = 2$. לכן $\vec{a}_{\parallel} = \frac{1}{2}(1, 0, -1) = (0.5, 0, -0.5)$.
$\vec{a}_{\perp} = \vec{a} - \vec{a}_{\parallel} = (2.5, 1, 2.5)$ (אימות: $2.5\cdot 1 + 2.5(-1) = 0$).
2. $\vec{b}\times\vec{c} = (0 - (-2),\; -(1 - 0),\; 2 - 0) = (2, -1, 2)$.
נפח: $V = |\vec{a}\cdot(\vec{b}\times\vec{c})| = |3\cdot 2 + 1(-1) + 2\cdot 2| = |6 - 1 + 4| = 9$.', 'חישוב $\vec{a}_{\parallel}=(0.5,0,-0.5)$ (35%), חישוב $\vec{a}_{\perp}=(2.5,1,2.5)$ (25%), חישוב $\vec{b}\times\vec{c}$ ונפח $V=9$ (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-01-T3-01', 'PHYS-01', 'PHYS-01-U3', 3, 'physics_problem', 'רמת מבחן: וקטורים אמיתיים מול פסבדו-וקטורים (היפוך מרחב $\vec{r} \to -\vec{r}$)', 'תחת שיקוף מרחבי (Parity) $\vec{r} \to -\vec{r}$:
1. קבע והסבר כיצד משתנים הווקטורים: מהירות $\vec{v}$, תאוצה $\vec{a}$, תנע זוויתי $\vec{L} = \vec{r}\times\vec{p}$, ומומנט כוח $\vec{\tau} = \vec{r}\times\vec{F}$.
2. קבע האם הגודל הסקלרי $H = \vec{v}\cdot\vec{\omega}$ (הליקיות) הוא סקלר אמיתי או פסבדו-סקלר, ונמק.', NULL, '["וקטור קוטבי (אמיתי) הופך סימן תחת Parity; מכפלה וקטורית של שני וקטורים אמיתיים אינה הופכת סימן (פסבדו-וקטור).","בדוק מה קורה למכפלה סקלרית בין וקטור אמיתי לפסבדו-וקטור."]'::jsonb, '1. מאחר שהזמן אינו משתנה בשיקוף מרחבי: $\vec{v} = \frac{d\vec{r}}{dt} \to -\vec{v}$ ו-$\vec{a} \to -\vec{a}$ (וקטורים אמיתיים/קוטביים), וכך גם $\vec{p}$ ו-$\vec{F}$.
עבור $\vec{L} = \vec{r}\times\vec{p} \to (-\vec{r})\times(-\vec{p}) = +\vec{L}$ ו-$\vec{\tau} = \vec{r}\times\vec{F} \to +\vec{\tau}$ — שניהם **פסבדו-וקטורים** (וקטורים ציריים).
2. מאחר ש-$\vec{v} \to -\vec{v}$ (וקטור אמיתי) ואילו $\vec{\omega} \to +\vec{\omega}$ (פסבדו-וקטור), מתקיים $H = \vec{v}\cdot\vec{\omega} \to (-\vec{v})\cdot(+\vec{\omega}) = -H$. לכן $H$ הוא **פסבדו-סקלר**.', 'סיווג $\vec{v},\vec{a}$ כווקטורים אמיתיים (25%), הוכחת $\vec{L},\vec{\tau}$ כפסבדו-וקטורים דרך $(-\vec{r})\times(-\vec{p})$ (40%), הוכחת $H$ כפסבדו-סקלר (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-02-T1-01', 'PHYS-02', 'PHYS-02-U1', 1, 'physics_problem', 'חימום: תנועה בליסטית — טווח מקסימלי וגובה שיא', 'פגז נורה מראש הקרקע במהירות $v_0 = 20\text{ m/s}$ בזווית $\theta = 30^\circ$ מעל האופק ($g = 10\text{ m/s}^2$). מצא את זמן השהייה באוויר $T$, גובה השיא $H$ והטווח האופקי $R$.', NULL, '["$v_{0x} = v_0\\cos\\theta,\\; v_{0y} = v_0\\sin\\theta$; $T = \\frac{2v_{0y}}{g}$, $H = \\frac{v_{0y}^2}{2g}$, $R = v_{0x}T$."]'::jsonb, '$v_{0y} = 20\sin 30^\circ = 10\text{ m/s}$, $v_{0x} = 20\cos 30^\circ = 10\sqrt{3}\text{ m/s}$.
- $T = \frac{2\cdot 10}{10} = 2\text{ s}$.
- $H = \frac{10^2}{2\cdot 10} = 5\text{ m}$.
- $R = 10\sqrt{3} \cdot 2 = 20\sqrt{3} \approx 34.64\text{ m}$.', 'רכיבי מהירות (25%), זמן שהייה $T=2\text{ s}$ (25%), גובה $H=5\text{ m}$ (25%), טווח $20\sqrt{3}\text{ m}$ (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-02-T2-01', 'PHYS-02', 'PHYS-02-U2', 2, 'physics_problem', 'קינמטיקה פולרית מלאה של ספירלה אקספוננציאלית', 'חלקיק נע במסלול פולרי הנתון ע"י $r(t) = r_0 e^{\alpha t}$ ו-$\theta(t) = \omega t$ ($r_0, \alpha, \omega > 0$ קבועים).
1. חשב את וקטור המהירות $\vec{v}(t)$ ואת וקטור התאוצה $\vec{a}(t)$ בבסיס $(\hat{r}, \hat{\theta})$.
2. מצא את הזווית בין $\vec{v}$ ל-$\hat{r}$ והראה שהיא קבועה בזמן.', NULL, '["השתמש ב-$\\vec{v} = \\dot{r}\\hat{r} + r\\dot{\\theta}\\hat{\\theta}$ וב-$\\vec{a} = (\\ddot{r} - r\\dot{\\theta}^2)\\hat{r} + (r\\ddot{\\theta} + 2\\dot{r}\\dot{\\theta})\\hat{\\theta}$.","חשב $\\tan\\phi = \\frac{v_\\theta}{v_r}$."]'::jsonb, '1. $\dot{r} = \alpha r,\; \ddot{r} = \alpha^2 r,\; \dot{\theta} = \omega,\; \ddot{\theta} = 0$.
- $\vec{v}(t) = r_0 e^{\alpha t}(\alpha\hat{r} + \omega\hat{\theta})$.
- $\vec{a}(t) = r_0 e^{\alpha t}[(\alpha^2 - \omega^2)\hat{r} + 2\alpha\omega\hat{\theta}]$.
2. $\tan\phi = \frac{v_\theta}{v_r} = \frac{\omega r}{\alpha r} = \frac{\omega}{\alpha} = \text{const}$, לכן הזווית קבועה בזמן.', 'וקטור מהירות פולרי (35%), וקטור תאוצה כולל $-r\omega^2$ ו-$2\alpha\omega r$ (45%), הוכחת זווית קבועה $\tan\phi=\omega/\alpha$ (20%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-02-T3-01', 'PHYS-02', 'PHYS-02-U3', 3, 'physics_problem', 'רמת מבחן: אילוץ קינמטי של חוט על גלגלת נעה (תאוצות יחסיות)', 'שתי מסות $m_1, m_2$ מחוברות בחוט באורך קבוע $L$ דרך גלגלת חסרת מסה שנמשכת כלפי מעלה בתאוצה $a_p$ (יחסית למעבדה). רשום את משוואת האילוץ הגיאומטרי ומצא את הקשר המדויק בין תאוצות המעבדה $a_1, a_2$ לבין $a_p$.', NULL, '["סמן קואורדינטות גובה $y_1, y_2, y_p$ ביחס לקרקע; אורך החוט הוא $(y_p - y_1) + (y_p - y_2) = L$.","גזור פעמיים לפי הזמן!"]'::jsonb, 'מאחר שאורך החוט קבוע (עד כדי חצי היקף הגלגלת הקבוע):
$$(y_p - y_1) + (y_p - y_2) = L \implies 2y_p - y_1 - y_2 = L$$
גזירה ראשונה: $2\dot{y}_p = \dot{y}_1 + \dot{y}_2$.
גזירה שנייה: $2a_p = a_1 + a_2 \implies a_p = \frac{a_1 + a_2}{2}$ (תאוצת הגלגלת היא ממוצע תאוצות שתי המסות).', 'הגדרת קואורדינטות במערכת המעבדה (30%), משוואת אורך חוט $2y_p - y_1 - y_2 = L$ (40%), גזירה פעמיים וקבלת $a_p = (a_1+a_2)/2$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-03-T1-01', 'PHYS-03', 'PHYS-03-U1', 1, 'multiple_choice', 'חימום: החוק השלישי של ניוטון וזוגות פעולה-תגובה', 'ספר מונח במנוחה על שולחן אופקי. מהו כוח התגובה (לפי החוק השלישי של ניוטון) לכוח הכובד $m\vec{g}$ שכדור הארץ מפעיל על הספר?', '[{"id":"A","label":"כוח המשיכה הכבידתי שהספר מפעיל כלפי מעלה על כדור הארץ.","is_correct":true},{"id":"B","label":"הכוח הנורמלי $\\vec{N}$ שהשולחן מפעיל על הספר.","is_correct":false},{"id":"C","label":"כוח החיכוך הסטטי בין הספר לשולחן.","is_correct":false},{"id":"D","label":"הכוח הנורמלי שהספר מפעיל על השולחן.","is_correct":false}]'::jsonb, '["זוג פעולה-תגובה תמיד פועל על **שני גופים שונים** והוא מאותו סוג אינטראקציה פיזיקלית."]'::jsonb, 'התשובה הנכונה היא **A**. $\vec{N}$ ו-$m\vec{g}$ פועלים שניהם על הספר ומתאזנים מהחוק השני ($\vec{a}=0$), אך אינם זוג חוק שלישי.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-03-T2-01', 'PHYS-03', 'PHYS-03-U2', 2, 'physics_problem', 'מישור משופע עם שתי מסות, גלגלת וחיכוך קינטי', 'מסה $m_1$ על מישור משופע בזווית $\theta$ (מקדם חיכוך קינטי $\mu_k$) קשורה בחוט העובר מעל גלגלת אידיאלית למסה תלויה $m_2$. בהנחה ש-$m_2$ יורדת ומאיצה את $m_1$ במעלה המדרון, מצא את התאוצה $a$ ואת מתיחות החוט $T$.', NULL, '["שרטט דג\"ח לכל מסה: על $m_1$ פועל חיכוך $f_k = \\mu_k m_1 g\\cos\\theta$ במורד המדרון (נגד כיוון התנועה!).","חבר את שתי משוואות ניוטון כדי לבטל את $T$."]'::jsonb, 'משוואות תנועה (כיוון חיובי עם התנועה):
- על $m_1$: $N = m_1 g\cos\theta$, $T - m_1 g\sin\theta - \mu_k m_1 g\cos\theta = m_1 a$.
- על $m_2$: $m_2 g - T = m_2 a$.
חיבור נותן: $a = g\frac{m_2 - m_1(\sin\theta + \mu_k\cos\theta)}{m_1 + m_2}$, ומתיחות: $T = m_2(g - a)$.', 'דג"ח וכיוון חיכוך קינטי נכון (35%), שתי משוואות ניוטון (35%), ביטויים סופיים ל-$a$ ו-$T$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-03-T3-01', 'PHYS-03', 'PHYS-03-U3', 3, 'physics_problem', 'רמת מבחן: טריז חופשי להחלקה (Wedge) עם בלוק מחליק ללא חיכוך', 'בלוק במסה $m$ מחליק ללא חיכוך על טריז במסה $M$ וזווית $\theta$, המונח על רצפה חלקה לחלוטין.
1. רשום את משוואות ניוטון והאילוץ הקינמטי בין תאוצת הטריז $A$ לתאוצת הבלוק.
2. מצא את תאוצת הטריז האופקית $A$.', NULL, '["עבור למערכת המאיצה של הטריז (כוח מדומה $mA$ אופקי) או רשום אילוץ $a_{y} = (a_x + A)\\tan\\theta$ (בהתאם לכיוון הצירים).","כוח $N\\sin\\theta$ דוחף את הטריז: $MA = N\\sin\\theta$."]'::jsonb, 'נבחר מערכת ייחוס של הטריז המאיץ ימינה ב-$A$ (כוח מדומה $mA$ שמאלה על הבלוק, היורד שמאלה במדרון):
- ניצב למדרון (אין ניתוק): $N + mA\sin\theta = mg\cos\theta \implies N = mg\cos\theta - mA\sin\theta$.
- על הטריז בציר האופקי (מעבדה): $MA = N\sin\theta$.
הצבת $N$: $MA = (mg\cos\theta - mA\sin\theta)\sin\theta \implies A(M + m\sin^2\theta) = mg\sin\theta\cos\theta$.
לכן: $A = \frac{mg\sin\theta\cos\theta}{M + m\sin^2\theta}$.', 'משוואת הטריז $MA = N\sin\theta$ (30%), משוואה ניצבת למדרון/אילוץ $N = mg\cos\theta - mA\sin\theta$ (40%), פתרון סופי $A$ ובדיקת גבול $M\to\infty$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-04-T1-01', 'PHYS-04', 'PHYS-04-U1', 1, 'physics_problem', 'חימום: משקל מדומה במעלית מאיצה וטרנספורמציית גליליי', 'אדם במסה $m = 70\text{ kg}$ עומד על משקל במעלית המאיצה כלפי מעלה ב-$a = 2\text{ m/s}^2$ ($g = 10\text{ m/s}^2$). מה מורה המשקל (בניוטון), ומה יורה אם המעלית תאיץ כלפי מטה ב-$2\text{ m/s}^2$?', NULL, '["המשקל מודד את הכוח הנורמלי $N$; במערכת המעלית פועל כוח מדומה $-m\\vec{a}$."]'::jsonb, '- בתאוצה מעלה: $N - mg = ma \implies N = m(g+a) = 70\cdot 12 = 840\text{ N}$.
- בתאוצה מטה: $mg - N = ma \implies N = m(g-a) = 70\cdot 8 = 560\text{ N}$.', 'זיהוי קריאת המשקל כ-$N$ ורישום משוואה (40%), תוצאות $840\text{ N}$ ו-$560\text{ N}$ (60%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-04-T2-01', 'PHYS-04', 'PHYS-04-U2', 2, 'physics_problem', 'מערכת מסתובבת (1מ''): חרוז על חישוק מסתובב', 'חישוק אנכי חלק ברדיוס $R$ מסתובב סביב קוטרו האנכי במהירות זוויתית קבועה $\omega$. חרוז שמסתו $m$ מושחל על החישוק (זווית $\theta$ נמדדת מהתחתית).
1. מצא את זווית שיווי המשקל $\theta_0 \in (0, \pi/2)$ בתלות ב-$\omega$, ואת המהירות הזוויתית הקריטית $\omega_c$ שמתחת לה $\theta_0 = 0$ היא היחידה.
2. הסבר מדוע כוח קוריוליס מתאפס בשיווי משקל.', NULL, '["במערכת המסתובבת, רדיוס הסיבוב של החרוז הוא $r_\\perp = R\\sin\\theta$, ולכן $F_{\\text{cf}} = m\\omega^2 R\\sin\\theta$ אופקית החוצה.","הטל כוחות בכיוון משיקי לחישוק: $m\\omega^2 R\\sin\\theta\\cos\\theta = mg\\sin\\theta$."]'::jsonb, '1. במערכת המסתובבת, בשיווי משקל $\vec{v}'' = 0$ ולכן $\vec{F}_{\text{cor}} = -2m\vec{\omega}\times\vec{v}'' = 0$.
שקול כוחות בכיוון המשיק לחישוק: $m\omega^2 (R\sin\theta)\cos\theta - mg\sin\theta = 0$.
- פתרון טריוויאלי: $\sin\theta = 0 \implies \theta = 0$ (או $\pi$).
- פתרון לא טריוויאלי: $\cos\theta_0 = \frac{g}{\omega^2 R}$, שקיים רק כאשר $\omega > \omega_c = \sqrt{\frac{g}{R}}$!
2. כוח קוריוליס פרופורציוני ל-$\vec{v}''$ ולכן במנוחה יחסית לחישוק הוא אפס.', 'רדיוס $R\sin\theta$ וכוח צנטריפוגלי (30%), משוואה משיקית ומציאת $\cos\theta_0$ (40%), $\omega_c = \sqrt{g/R}$ ונימוק קוריוליס (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-04-T3-01', 'PHYS-04', 'PHYS-04-U3', 3, 'physics_problem', 'רמת מבחן (דדו #17): חיכוך סטטי על כביש משופע בסיבוב מעגלי', 'מכונית במסה $m$ נוסעת במהירות $v$ בסיבוב אופקי ברדיוס $R$ על כביש מוטה בזווית $\theta$ (מקדם חיכוך סטטי $\mu_s$, עם $\mu_s \tan\theta < 1$).
מצא את המהירות המקסימלית $v_{\max}$ שבה המכונית אינה מחליקה החוצה במעלה השיפוע.', NULL, '["כאשר המכונית על סף החלקה **החוצה**, החיכוך הסטטי פועל **במורד** השיפוע ומגיע לערכו המרבי $f_s = \\mu_s N$.","התאוצה הצנטריפטלית $v^2/R$ היא **אופקית** (למרכז המעגל, לאורך ציר $x$), לא לאורך המדרון!"]'::jsonb, 'נבחר ציר $x$ אופקי למרכז הסיבוב וציר $y$ אנכי מעלה. בסף החלקה החוצה $f_s = \mu_s N$ במורד השיפוע:
- בציר $y$: $N\cos\theta - \mu_s N\sin\theta = mg \implies N = \frac{mg}{\cos\theta - \mu_s\sin\theta}$.
- בציר $x$: $N\sin\theta + \mu_s N\cos\theta = m\frac{v_{\max}^2}{R}$.
חלוקת המשוואות (ובחלוקה ב-$\cos\theta$) נותנת:
$$v_{\max} = \sqrt{gR\frac{\sin\theta + \mu_s\cos\theta}{\cos\theta - \mu_s\sin\theta}} = \sqrt{gR\frac{\tan\theta + \mu_s}{1 - \mu_s\tan\theta}}$$', 'בחירת ציר צנטריפטלי אופקי וכיוון חיכוך נכון במורד השיפוע (35%), משוואות ציר $x$ ו-$y$ (35%), ביטוי סופי מדויק ל-$v_{\max}$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-05-T1-01', 'PHYS-05', 'PHYS-05-U1', 1, 'multiple_choice', 'חימום: זיהוי כוח משמר באמצעות רוטור ($\nabla \times \vec{F} = \vec{0}$)', 'נתון שדה כוח דו-ממדי $\vec{F}(x, y) = (2xy + y^2)\hat{i} + (x^2 + \alpha xy)\hat{j}$. עבור איזה ערך של $\alpha$ הכוח הוא **משמר**?', '[{"id":"A","label":"$\\alpha = 2$, כי אז $\\frac{\\partial F_x}{\\partial y} = 2x + 2y = \\frac{\\partial F_y}{\\partial x}$.","is_correct":true},{"id":"B","label":"$\\alpha = 1$, כי אז המקדמים שווים.","is_correct":false},{"id":"C","label":"$\\alpha = 0$, כדי ש-$F_y$ לא יהיה תלוי ב-$y$.","is_correct":false},{"id":"D","label":"אף ערך של $\\alpha$ אינו הופך את הכוח למשמר.","is_correct":false}]'::jsonb, '["בדוק את התנאי $\\frac{\\partial F_y}{\\partial x} = \\frac{\\partial F_x}{\\partial y}$."]'::jsonb, 'התשובה הנכונה היא **A**. $\frac{\partial F_x}{\partial y} = 2x + 2y$ ו-$\frac{\partial F_y}{\partial x} = 2x + \alpha y$, לכן $\alpha = 2$ (והפוטנציאל הוא $U(x,y) = -x^2y - xy^2$).', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-05-T2-01', 'PHYS-05', 'PHYS-05-U2', 2, 'physics_problem', 'פוטנציאל חד-ממדי, נקודות שיווי משקל ותנודות קטנות', 'חלקיק במסה $m$ נע בפוטנציאל $U(x) = U_0\left(\frac{x^4}{4a^4} - \frac{x^2}{2a^2}\right)$ ($U_0, a > 0$).
1. מצא את הכוח $F(x) = -\frac{dU}{dx}$ ואת כל נקודות שיווי המשקל, וסווג אותן ליציב / לא יציב.
2. מצא את תדירות התנודות הקטנות $\omega$ סביב נקודת שיווי משקל יציב.', NULL, '["בדוק את סימן הנגזרת השנייה $U''''(x_0)$: חיובי $\\implies$ יציב, שלילי $\\implies$ לא יציב.","סביב מינימום, הקבוע האפקטיבי הוא $k_{\\text{eff}} = U''''(x_0)$ ולכן $\\omega = \\sqrt{U''''(x_0)/m}$."]'::jsonb, '1. $F(x) = -U''(x) = -U_0\left(\frac{x^3}{a^4} - \frac{x}{a^2}\right) = 0 \iff x = 0,\; x = \pm a$.
$U''''(x) = U_0\left(\frac{3x^2}{a^4} - \frac{1}{a^2}\right)$: ב-$x=0$, $U''''(0) = -\frac{U_0}{a^2} < 0$ (לא יציב); ב-$x = \pm a$, $U''''(\pm a) = \frac{2U_0}{a^2} > 0$ (יציב).
2. $k_{\text{eff}} = \frac{2U_0}{a^2} \implies \omega = \sqrt{\frac{2U_0}{ma^2}}$.', 'חישוב כוח ו-3 נקודות שיווי משקל $0, \pm a$ (35%), סיווג יציבות לפי $U''''$ (35%), תדירות $\omega = \sqrt{2U_0/(ma^2)}$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-05-T3-01', 'PHYS-05', 'PHYS-05-U3', 3, 'physics_problem', 'רמת מבחן: גוף מחליק על כיפה חצי-כדורית חלקה — זווית ההתנתקות', 'חלקיק במסה $m$ מתחיל ממנוחה בראש כיפה חצי-כדורית חלקה ברדיוס $R$ ומחליק מטה.
1. השתמש בשימור אנרגיה ובמשוואת הכוח הרדיאלי כדי למצוא את הכוח הנורמלי $N(\theta)$ כפונקציה של הזווית $\theta$ מהאנך.
2. מצא את זווית ההתנתקות $\theta_c$ (כאשר $N=0$) ואת מהירות החלקיק ברגע ההתנתקות.', NULL, '["שימור אנרגיה: $mgR = mgR\\cos\\theta + \\frac{1}{2}mv^2$.","רדיאלית פנימה: $mg\\cos\\theta - N = \\frac{mv^2}{R}$."]'::jsonb, '1. משימור אנרגיה: $\frac{1}{2}mv^2 = mgR(1 - \cos\theta) \implies \frac{mv^2}{R} = 2mg(1 - \cos\theta)$.
מהחוק השני בכיוון הרדיאלי פנימה: $mg\cos\theta - N = \frac{mv^2}{R} \implies N(\theta) = mg(3\cos\theta - 2)$.
2. התנתקות כאשר $N(\theta_c) = 0 \implies \cos\theta_c = \frac{2}{3} \implies \theta_c = \arccos\left(\frac{2}{3}\right) \approx 48.2^\circ$.
מהירות ההתנתקות: $v_c = \sqrt{2gR(1 - 2/3)} = \sqrt{\frac{2}{3}gR}$.', 'משוואת שימור אנרגיה (35%), ביטוי $N(\theta) = mg(3\cos\theta - 2)$ (35%), זווית $\cos\theta_c = 2/3$ ומהירות $\sqrt{2gR/3}$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-06-T1-01', 'PHYS-06', 'PHYS-06-U1', 1, 'physics_problem', 'חימום: התנגשות פלסטית ואלסטית חד-ממדית — אובדן אנרגיה', 'גוף במסה $m$ הנע במהירות $v_0$ מתנגש פלסטית (נדבק) בגוף זהה במסה $m$ הנמצא במנוחה. מצא את המהירות המשותפת $v_f$ ואת אחוז האנרגיה הקינטית שאבד בהתנגשות.', NULL, '["שמור תנע קווי $mv_0 = 2m v_f$, והשווה $E_f = \\frac{1}{2}(2m)v_f^2$ ל-$E_i = \\frac{1}{2}mv_0^2$."]'::jsonb, 'משימור תנע: $mv_0 = 2mv_f \implies v_f = \frac{v_0}{2}$.
אנרגיה התחלתית $E_i = \frac{1}{2}mv_0^2$, סופית $E_f = \frac{1}{2}(2m)(v_0/2)^2 = \frac{1}{4}mv_0^2 = \frac{1}{2}E_i$.
אבדו **50%** מהאנרגיה הקינטית (הומרו לחום/דפורמציה).', 'שימור תנע וקבלת $v_f=v_0/2$ (50%), חישוב אנרגיה ואובדן 50% (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-06-T2-01', 'PHYS-06', 'PHYS-06-U3', 2, 'physics_problem', 'מסה משתנה (1מ''): שרשרת נופלת על משקל', 'שרשרת אחידה במסה $M$ ובאורך $L$ מוחזקת אנכית כך שקצה התחתון נוגע במשטח מאזניים, ומשוחררת ממנוחה ב-$t=0$.
הראה כי ברגע שבו אורך $x$ מהשרשרת כבר נח על המאזניים, הכוח שמורים המאזניים הוא **$3\frac{M}{L}gx$** (פי 3 ממשקל החלק שנח!).', NULL, '["המאזניים מפעילים כוח משני מקורות: (1) משקל החלק שנח $\\lambda x g$, ו-(2) בלימת המסה הפוגעת $\\dot{m}v$ כאשר $\\dot{m} = \\lambda v$ ו-$v^2 = 2gx$."]'::jsonb, 'נסמן $\lambda = \frac{M}{L}$. חלק השרשרת שטרם פגע נופל נפילה חופשית, ולכן ברגע שפוגע חלק שירד מרחק $x$, מהירותו $v = \sqrt{2gx}$.
- קצב הגעת המסה למשטח: $\dot{m} = \lambda v$.
- הכוח הנדרש לעצירת המסה הפוגעת: $F_{\text{impact}} = \dot{m}v = \lambda v^2 = \lambda(2gx) = 2\lambda g x$.
- משקל החלק שכבר נח על המאזניים: $W_{\text{rest}} = \lambda x g$.
סך הקריאה של המאזניים: $N = W_{\text{rest}} + F_{\text{impact}} = \lambda gx + 2\lambda gx = 3\frac{M}{L}gx$.', 'מהירות פגיעה $\sqrt{2gx}$ (25%), חישוב $\dot{m}v = 2\lambda gx$ (45%), סכימה עם משקל נח לקבלת $3\lambda gx$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-06-T3-01', 'PHYS-06', 'PHYS-06-U3', 3, 'physics_problem', 'רמת מבחן: משוואת הטיל של ציאולקובסקי בחלל ריק ובשדה כבידה אחיד', 'טיל שמסתו ההתחלתית $M_0$ פולט גז במהירות קבועה $u$ ביחס לטיל ובקצב קבוע $\alpha = -\frac{dm}{dt} > 0$, וממריא אנכית ממנוחה בשדה כבידה אחיד $g$.
1. פתח את משוואת התנועה $m\frac{dv}{dt} = -mg + u\alpha$ (מערכות מסה משתנה).
2. בצע אינטגרציה למציאת $v(t)$ כפונקציה של המסה הנותרת $m(t) = M_0 - \alpha t$.', NULL, '["חלק את המשוואה ב-$m(t) = M_0 - \\alpha t$ ובצע אינטגרציה מ-$0$ עד $t$.","היזכר כי $\\int_0^t \\frac{\\alpha}{M_0 - \\alpha t''} dt'' = \\ln\\left(\\frac{M_0}{m(t)}\\right)$."]'::jsonb, '1. משימור תנע בפרק זמן $dt$: $dP = (m-dm)(v+dv) + dm(v-u) - mv = -mg\,dt \implies m\,dv - u\,dm_{\text{ej}} = -mg\,dt$, כלומר $m\frac{dv}{dt} = u\alpha - mg$ (כי $\frac{dm}{dt} = -\alpha$).
2. נחלק ב-$m(t)$: $\frac{dv}{dt} = \frac{u\alpha}{M_0 - \alpha t} - g$.
אינטגרציה עם $v(0) = 0$: $v(t) = u\ln\left(\frac{M_0}{M_0 - \alpha t}\right) - gt = u\ln\left(\frac{M_0}{m(t)}\right) - gt$.', 'פיתוח משוואת הטיל עם כבידה $m\dot{v} = u\alpha - mg$ (45%), אינטגרציה מדויקת לקבלת $u\ln(M_0/m) - gt$ (55%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-07-T1-01', 'PHYS-07', 'PHYS-07-U2', 1, 'physics_problem', 'חימום: משפט הצירים המקבילים (שטיינר) למוט אחיד', 'מוט דק ואחיד במסה $M$ ואורך $L$ הוא בעל מומנט התמד $I_{\text{CM}} = \frac{1}{12}ML^2$ סביב מרכזו. חשב בעזרת משפט שטיינר את מומנט ההתמד סביב קצהו, וסביב נקודה במרחק $L/4$ ממרכזו.', NULL, '["משפט שטיינר: $I = I_{\\text{CM}} + Md^2$."]'::jsonb, '- סביב הקצה ($d = L/2$): $I_{\text{end}} = \frac{1}{12}ML^2 + M\left(\frac{L}{2}\right)^2 = \frac{1}{3}ML^2$.
- במרחק $d = L/4$: $I = \frac{1}{12}ML^2 + \frac{1}{16}ML^2 = \frac{7}{48}ML^2$.', 'שימוש במשפט שטיינר (30%), תוצאת הקצה $\frac{1}{3}ML^2$ (35%), תוצאת $L/4$: $\frac{7}{48}ML^2$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-07-T2-01', 'PHYS-07', 'PHYS-07-U3', 2, 'physics_problem', 'גלגול ללא החלקה של גליל מלא במורד מישור משופע (דדו #29)', 'גליל אחיד מלא במסה $M$ ורדיוס $R$ ($I_{\text{CM}} = \frac{1}{2}MR^2$) מתגלגל ללא החלקה במורד מישור משופע בזווית $\theta$.
1. מצא את תאוצת מרכז המסה $a$ ואת כוח החיכוך הסטטי $f_s$.
2. מצא את מקדם החיכוך הסטטי המינימלי $\mu_{s,\min}$ הדרוש כדי למנוע החלקה.', NULL, '["רשום $Mg\\sin\\theta - f_s = Ma$, $f_s R = I_{\\text{CM}}\\alpha$ ואילוץ $a = \\alpha R$.","דרוש $f_s \\le \\mu_s N = \\mu_s Mg\\cos\\theta$."]'::jsonb, '1. מהמומנטים והאילוץ: $f_s R = \frac{1}{2}MR^2\cdot\frac{a}{R} \implies f_s = \frac{1}{2}Ma$.
הצבה במשוואת הכוחות: $Mg\sin\theta = \frac{3}{2}Ma \implies a = \frac{2}{3}g\sin\theta$, ולכן $f_s = \frac{1}{3}Mg\sin\theta$.
2. תנאי אי-החלקה: $f_s \le \mu_s Mg\cos\theta \implies \frac{1}{3}Mg\sin\theta \le \mu_s Mg\cos\theta \implies \mu_{s,\min} = \frac{1}{3}\tan\theta$.', 'משוואות תנועה, מומנטים ואילוץ (40%), קבלת $a=\frac{2}{3}g\sin\theta$ ו-$f_s=\frac{1}{3}Mg\sin\theta$ (35%), מציאת $\mu_{s,\min}=\frac{1}{3}\tan\theta$ (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-07-T3-01', 'PHYS-07', 'PHYS-07-U4', 3, 'physics_problem', 'גוף צפיד (1מ''): יו-יו נופל עם חוט כרוך', 'דסקה אחידה $(M, R, I_{\text{cm}} = \frac{1}{2}MR^2)$ משוחררת ממנוחה כשחוט חסר מסה כרוך סביב היקפה וקשור לתקרה.
1. מצא את תאוצת מרכז המסה $a$ ואת המתיחות בחוט $T$.
2. מצא את מהירות מרכז המסה לאחר ירידה של גובה $h$ גם באמצעות שימור אנרגיה, וודא התאמה.', NULL, '["תנאי אי-החלקה של החוט: $a = \\alpha R$.","רשום משוואת כוחות ($Mg - T = Ma$) ומשוואת מומנטים סביב CM ($TR = I_{\\text{cm}}\\alpha$)."]'::jsonb, '1. משוואת כוחות: $Mg - T = Ma$. משוואת מומנטים סביב CM: $TR = \frac{1}{2}MR^2 \cdot \frac{a}{R} \implies T = \frac{1}{2}Ma$.
הצבה: $Mg = \frac{3}{2}Ma \implies a = \frac{2}{3}g$, $T = \frac{1}{3}Mg$.
2. משימור אנרגיה: $Mgh = \frac{1}{2}Mv^2 + \frac{1}{2}\left(\frac{1}{2}MR^2\right)\left(\frac{v}{R}\right)^2 = \frac{3}{4}Mv^2 \implies v = \sqrt{\frac{4}{3}gh}$.
בדיקה מקינמטיקה: $v^2 = 2ah = 2\left(\frac{2}{3}g\right)h = \frac{4}{3}gh$ ✓.', 'משוואות כוחות ומומנטים + אילוץ (50%), תוצאות $a, T$ (25%), אימות אנרגטי (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-08-T1-01', 'PHYS-08', 'PHYS-08-U1', 1, 'physics_problem', 'חימום: מהירות מסלולית מעגלית ומהירות מילוט מכוכב לכת', 'לוויין מקיף כוכב לכת במסה $M$ במסלול מעגלי ברדיוס $R$. בטא את מהירותו המסלולית $v_{\text{orb}}$ ואת מהירות המילוט $v_{\text{esc}}$ מאותו רדיוס, ומצא את היחס $v_{\text{esc}} / v_{\text{orb}}$.', NULL, '["במעגל $\\frac{mv^2}{R} = \\frac{GMm}{R^2}$; למילוט $E = \\frac{1}{2}mv_{\\text{esc}}^2 - \\frac{GMm}{R} = 0$."]'::jsonb, '- מהירות מעגלית: $v_{\text{orb}} = \sqrt{\frac{GM}{R}}$.
- מהירות מילוט: $v_{\text{esc}} = \sqrt{\frac{2GM}{R}}$.
- היחס: $\frac{v_{\text{esc}}}{v_{\text{orb}}} = \sqrt{2}$.', 'פיתוח $v_{\text{orb}}$ (35%), פיתוח $v_{\text{esc}}$ מ-$E=0$ (35%), יחס $\sqrt{2}$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-08-T2-01', 'PHYS-08', 'PHYS-08-U3', 2, 'physics_problem', 'כבידה וקפלר: מעבר הוהמן (Hohmann Transfer) ממסלול מעגלי לאליפטי', 'לוויין במסה $m$ נע במסלול מעגלי ברדיוס $R$ סביב כוכב לכת $(M)$. בנקודה $P$ מופעל דחף רגעי המגדיל את מהירותו כך שמגיע לאפוגיאה במרחק $3R$.
1. מהו חצי הציר הגדול $a$ של המסלול האליפטי?
2. מצא את מהירות הלוויין $v_P$ מיד לאחר הדחף ואת מהירותו $v_A$ באפוגיאה.', NULL, '["הציר הגדול הוא $2a = r_p + r_a = R + 3R$.","השתמש ב-$E = -\\frac{GMm}{2a} = \\frac{1}{2}mv_P^2 - \\frac{GMm}{R}$ ובשימור $L$: $R v_P = 3R v_A$."]'::jsonb, '1. $2a = R + 3R = 4R \implies a = 2R$.
2. אנרגיית המסלול האליפטי: $E = -\frac{GMm}{2a} = -\frac{GMm}{4R}$.
בנקודה $P$: $\frac{1}{2}mv_P^2 - \frac{GMm}{R} = -\frac{GMm}{4R} \implies \frac{1}{2}v_P^2 = \frac{3GM}{4R} \implies v_P = \sqrt{\frac{3GM}{2R}}$.
משימור תנע זוויתי: $v_A = \frac{R}{3R}v_P = \frac{1}{3}\sqrt{\frac{3GM}{2R}} = \sqrt{\frac{GM}{6R}}$.', 'חישוב $a = 2R$ (20%), אנרגיה ומציאת $v_P$ (50%), שימור $L$ ומציאת $v_A$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-08-T3-01', 'PHYS-08', 'PHYS-08-U2', 3, 'physics_problem', 'רמת מבחן (ליביו): פוטנציאל אפקטיבי $U_{\text{eff}}(r)$, יציבות מסלול מעגלי ותדירות תנודות רדיאליות', 'חלקיק במסה $m$ ותנע זוויתי $L$ נע תחת כוח כבידה מרכזי $U(r) = -\frac{GMm}{r}$.
1. רשום את הפוטנציאל האפקטיבי $U_{\text{eff}}(r)$ ומצא את רדיוס המסלול המעגלי היציב $r_0$.
2. הוכח כי תדירות התנודות הרדיאליות הקטנות $\omega_r$ סביב $r_0$ שווה בדיוק לתדירות הזוויתית המסלולית $\omega_\theta$ (ולכן המסלולים המופרעים סגורים — אליפסות!).', NULL, '["$U_{\\text{eff}}(r) = -\\frac{GMm}{r} + \\frac{L^2}{2mr^2}$.","חשב $U_{\\text{eff}}''''(r_0)$ והשתמש ב-$r_0 = \\frac{L^2}{GMm^2}$ וב-$\\omega_\\theta = \\frac{L}{mr_0^2}$."]'::jsonb, '1. $U_{\text{eff}}(r) = -\frac{GMm}{r} + \frac{L^2}{2mr^2}$. נגזרת ראשונה: $U_{\text{eff}}''(r) = \frac{GMm}{r^2} - \frac{L^2}{mr^3} = 0 \implies r_0 = \frac{L^2}{GMm^2}$.
2. נגזרת שנייה: $U_{\text{eff}}''''(r) = -\frac{2GMm}{r^3} + \frac{3L^2}{mr^4}$.
נציב $GMm = \frac{L^2}{mr_0}$: $U_{\text{eff}}''''(r_0) = \frac{-2L^2 + 3L^2}{mr_0^4} = \frac{L^2}{mr_0^4} > 0$ (מינימום יציב).
לכן $\omega_r = \sqrt{\frac{U_{\text{eff}}''''(r_0)}{m}} = \frac{L}{mr_0^2} = \omega_\theta$!', 'רישום $U_{\text{eff}}(r)$ ומציאת $r_0 = L^2/(GMm^2)$ (40%), חישוב $U_{\text{eff}}''''(r_0) = L^2/(mr_0^4)$ (35%), הוכחת $\omega_r = \omega_\theta$ (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-09-T1-01', 'PHYS-09', 'PHYS-09-U1', 1, 'physics_problem', 'חימום: מתנד הרמוני פשוט — תנאי התחלה, אמפליטודה ופאזה', 'מסה $m = 0.5\text{ kg}$ על קפיץ $k = 50\text{ N/m}$ משוחררת ב-$t=0$ ממיקום $x(0) = 0.03\text{ m}$ במהירות $v(0) = 0.4\text{ m/s}$. מצא את $\omega_0$, האמפליטודה $A$ והאנרגיה הכוללת $E$.', NULL, '["$\\omega_0 = \\sqrt{k/m}$, והשתמש ב-$A = \\sqrt{x(0)^2 + (v(0)/\\omega_0)^2}$."]'::jsonb, '$\omega_0 = \sqrt{50/0.5} = 10\text{ rad/s}$.
$A = \sqrt{0.03^2 + (0.4/10)^2} = \sqrt{0.03^2 + 0.04^2} = 0.05\text{ m}$.
$E = \frac{1}{2}kA^2 = \frac{1}{2}\cdot 50 \cdot 0.0025 = 0.0625\text{ J}$.', 'חישוב $\omega_0=10\text{ rad/s}$ (30%), חישוב $A=0.05\text{ m}$ (40%), חישוב אנרגיה $E=0.0625\text{ J}$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-09-T2-01', 'PHYS-09', 'PHYS-09-U3', 2, 'physics_problem', '[השלמת פער] מתנד מאולץ מרוסן: תהודה וגורם איכות Q', 'מתנד הרמוני בעל $m = 2\text{ kg}$, $k = 200\text{ N/m}$ ומקדם ריסון $b = 4\text{ N}\cdot\text{s/m}$ מאולץ ע"י כוח חיצוני $F(t) = 40\cos(\omega t)\text{ N}$.
1. חשב את $\omega_0$, $\gamma$ וגורם האיכות $Q$.
2. מצא את אמפליטודת המצב המתמיד ב-$\omega = \omega_0$ ואת ההספק הממוצע המושקע בתהודה.', NULL, '["$\\omega_0 = \\sqrt{k/m}$, $2\\gamma = b/m$, $Q = \\frac{\\omega_0}{2\\gamma}$.","בתהודה $\\omega = \\omega_0$, הפרש הפאזה הוא $\\pi/2$ (המהירות בפאזה עם הכוח!) ו-$A(\\omega_0) = \\frac{F_0/m}{2\\gamma\\omega_0}$."]'::jsonb, '1. $\omega_0 = \sqrt{\frac{200}{2}} = 10\text{ rad/s}$, $\gamma = \frac{b}{2m} = \frac{4}{4} = 1\text{ s}^{-1}$, ו-$Q = \frac{\omega_0}{2\gamma} = 5$.
2. ב-$\omega = \omega_0$: $A(\omega_0) = \frac{F_0/m}{2\gamma\omega_0} = \frac{40/2}{2\cdot 1\cdot 10} = 1\text{ m}$ (פי $Q=5$ מההסטה הסטטית $F_0/k = 0.2\text{ m}$!).
הספק ממוצע בתהודה: $\langle P \rangle = \frac{1}{2} F_0 v_{\max} = \frac{1}{2} F_0 (\omega_0 A) = \frac{1}{2} \cdot 40 \cdot 10 \cdot 1 = 200\text{ W}$.', 'חישוב $\omega_0, \gamma, Q$ (40%), אמפליטודה בתהודה (35%), הספק ממוצע (25%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-09-T3-01', 'PHYS-09', 'PHYS-09-U3', 3, 'physics_problem', '[השלמת פער] רמת מבחן: מתנד מאולץ מרוסן — תדירות תהודת אמפליטודה, פאזה ב-$ω = ω_0$ ורוחב סרט (FWHM)', 'נתון מתנד הרמוני מרוסן ומאולץ המקיים $\ddot{x} + 2\gamma\dot{x} + \omega_0^2 x = \frac{F_0}{m}\cos(\omega t)$ (בריסון חלש $\gamma \ll \omega_0$).
1. בעזרת פאזור מרוכב $x(t) = \text{Re}(Ae^{i(\omega t - \delta)})$, הוכח כי:
$$A(\omega) = \frac{F_0/m}{\sqrt{(\omega_0^2 - \omega^2)^2 + (2\gamma\omega)^2}}, \quad \tan\delta = \frac{2\gamma\omega}{\omega_0^2 - \omega^2}$$
2. מצא במדויק את התדירות $\omega_{\text{res}}$ שבה $A(\omega)$ מקסימלית (ע"י גזירת המכנה), ואת הפרש הפאזה $\delta$ ב-$\omega = \omega_0$.', NULL, '["הצב $z(t) = \\tilde{A} e^{i\\omega t}$ במשוואה המרוכבת $\\ddot{z} + 2\\gamma\\dot{z} + \\omega_0^2 z = \\frac{F_0}{m}e^{i\\omega t}$ ומצא $|\\tilde{A}|$ וארגומנט.","גזור את $g(\\omega^2) = (\\omega_0^2 - \\omega^2)^2 + 4\\gamma^2\\omega^2$ לפי $\\omega^2$ והשווה ל-0."]'::jsonb, '1. הצבת $z(t) = \tilde{A}e^{i\omega t}$ נותנת: $(-\omega^2 + 2i\gamma\omega + \omega_0^2)\tilde{A} = \frac{F_0}{m}$.
לכן $A(\omega) = |\tilde{A}| = \frac{F_0/m}{\sqrt{(\omega_0^2-\omega^2)^2 + 4\gamma^2\omega^2}}$ והפיגור בפאזה מקיים $\tan\delta = \frac{2\gamma\omega}{\omega_0^2 - \omega^2}$.
2. נסמן $u = \omega^2$ ונגזור את המכנה בריבוע: $\frac{d}{du}[(\omega_0^2 - u)^2 + 4\gamma^2 u] = -2(\omega_0^2 - u) + 4\gamma^2 = 0 \implies u = \omega_0^2 - 2\gamma^2$.
לכן תדירות תהודת האמפליטודה היא $\omega_{\text{res}} = \sqrt{\omega_0^2 - 2\gamma^2}$ (מעט נמוכה מ-$\omega_0$!).
ב-$\omega = \omega_0$ המכנה של $\tan\delta$ מתאפס ולכן הפאזה היא $\delta = \frac{\pi}{2}$ (פיגור של $90^\circ$, שיא ההספק).', 'שימוש בפאזור מרוכב ופיתוח $A(\omega), \tan\delta$ (45%), גזירת המכנה ומציאת $\omega_{\text{res}} = \sqrt{\omega_0^2 - 2\gamma^2}$ (35%), זיהוי פאזה $\delta = \pi/2$ בתהודה (20%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-10-T1-01', 'PHYS-10', 'PHYS-10-U2', 1, 'multiple_choice', 'יחסות פרטית: אינווריאנט המרחב-זמן וסיבתיות', 'במערכת $S$, מאורע $A$ מתרחש ב-$(x=0, t=0)$ ומאורע $B$ ב-$(x = 5\text{ ls}, t = 3\text{ s})$ (כאשר $\text{ls}$ היא שניית-אור).
האם קיימת מערכת אינרציאלית $S''$ שבה מאורע $B$ קודם למאורע $A$ ($t''_B < t''_A$)?', '[{"id":"A","label":"כן — המרווח הוא דמוי-מרחב ($(\\Delta s)^2 < 0$), ולכן אין קשר סיבתי וסדר הזמנים תלוי במערכת","is_correct":true},{"id":"B","label":"לא — מאחר ש-$t_B > t_A$ במערכת $S$, סדר הזמנים נשמר בכל מערכת אינרציאלית","is_correct":false},{"id":"C","label":"כן — אך רק במערכת הנעה במהירות גבוהה מ-$c$","is_correct":false},{"id":"D","label":"לא — ניתן להפוך אותם לבו-זמניים אך לא להפוך את הסדר","is_correct":false}]'::jsonb, '["חשב $(\\Delta s)^2 = (c\\Delta t)^2 - (\\Delta x)^2 = 3^2 - 5^2 = -16 < 0$.","הצב בטרנספורמציית לורנץ $t''_B = \\gamma(3 - 5\\beta)$ — עבור $\\beta > 0.6$ מתקבל $t''_B < 0$!"]'::jsonb, 'התשובה הנכונה היא **A**.
$(\Delta s)^2 = (c\Delta t)^2 - (\Delta x)^2 = 9 - 25 = -16 < 0$ (מרווח **דמוי-מרחב** — אפילו אור לא מספיק לעבור מ-$A$ ל-$B$).
עבור כל מערכת הנעה בכיוון $+x$ במהירות $v > \frac{3}{5}c = 0.6c$ מתקבל $t''_B = \gamma(t_B - v x_B/c^2) < 0 = t''_A$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-10-T2-01', 'PHYS-10', 'PHYS-10-U3', 2, 'physics_problem', 'דעיכת מיואונים (התארכות זמן והתקצרות אורך) וחיבור מהירויות יחסותי', '1. מיואון בעל זמן חיים במנוחה $\tau_0 = 2.2\,\mu\text{s}$ נע כלפי כדור הארץ במהירות $v = 0.99c$ ($\gamma \approx 7.09$).
חשב את המרחק שהוא עובר במערכת כדור הארץ לפני הדעיכה, ואת עובי האטמוספירה הזהה כפי שהוא נמדד במערכת המיואון.
2. שתי חלליות מתקרבות זו לזו חזיתית במהירויות $0.8c$ ו-$-0.8c$ ביחס לכדור הארץ. מהי מהירותן היחסית?', NULL, '["במעבדה $\\Delta t = \\gamma\\tau_0$, $L = v\\Delta t$; במערכת המיואון האורך מתקצר ל-$L'' = L/\\gamma = v\\tau_0$.","חיבור מהירויות יחסותי: $u'' = \\frac{u_1 + u_2}{1 + u_1 u_2 / c^2}$."]'::jsonb, '1. $\gamma = \frac{1}{\sqrt{1-0.99^2}} \approx 7.09$. במערכת כדור הארץ: $\Delta t = \gamma\tau_0 \approx 15.6\,\mu\text{s}$, והמרחק $L = 0.99c \cdot 15.6\,\mu\text{s} \approx 4633\text{ m}$.
במערכת המיואון, המרחק התקצר בפקטור $\gamma$: $L'' = L/\gamma = 0.99c\tau_0 \approx 653\text{ m}$.
2. מהירות יחסית: $v_{\text{rel}} = \frac{0.8c + 0.8c}{1 + (0.8)(0.8)} = \frac{1.6c}{1.64} = \frac{40}{41}c \approx 0.976c < c$.', 'חישוב $\gamma \approx 7.09$ והתארכות זמן/התקצרות אורך (50%), נוסחת חיבור מהירויות יחסותית וקבלת $\frac{40}{41}c$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-10-T3-01', 'PHYS-10', 'PHYS-10-U4', 3, 'physics_problem', 'רמת מבחן: אפקט דופלר היחסותי ואי-בו-זמניות בטרנספורמציית לורנץ', '1. מוט באורך מנוחה $L_0$ נע במהירות $v$ בציר $+x$ של מערכת המעבדה $S$. במערכת $S$, שני ברקים פוגעים בו-זמנית ($t_1 = t_2 = 0$) בשני קצותיו ($x_1 = 0,\; x_2 = L_0/\gamma$).
מצא באמצעות טרנספורמציית לורנץ איזה קצה נפגע קודם במערכת המוט $S''$ ומהו הפרש הזמנים $\Delta t'' = t_2'' - t_1''$.
2. מקור אור מתרחק מצופה במהירות $v = 0.6c$. פי כמה משתנה תדירות האור הנקלט ($f_{\text{obs}} / f_0$)?', NULL, '["הצב $t_1=t_2=0$ ב-$t'' = \\gamma(t - vx/c^2)$.","דופלר יחסותי להתרחקות: $f_{\\text{obs}} = f_0 \\sqrt{\\frac{1 - \\beta}{1 + \\beta}}$."]'::jsonb, '1. מטרנספורמציית לורנץ: $t_1'' = 0$ ו-$t_2'' = \gamma\left(0 - \frac{v(L_0/\gamma)}{c^2}\right) = -\frac{vL_0}{c^2} < 0$.
מכיוון ש-$t_2'' < t_1''$, הקצה הקדמי ($x_2$) נפגע **קודם** במערכת המוט, בהפרש $|\Delta t''| = \frac{vL_0}{c^2}$.
2. עבור $\beta = 0.6$: $\frac{f_{\text{obs}}}{f_0} = \sqrt{\frac{1 - 0.6}{1 + 0.6}} = \sqrt{\frac{0.4}{1.6}} = \sqrt{\frac{1}{4}} = \frac{1}{2}$.', 'שימוש נכון בלורנץ וקבלת $\Delta t'' = -vL_0/c^2$ + זיהוי קצה קדמי קודם (60%), אפקט דופלר וקבלת יחס $1/2$ (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-11-T1-01', 'PHYS-11', 'PHYS-11-U1', 1, 'physics_problem', 'חימום: אנרגיה קינטית יחסותית, תנע ואינווריאנט $E^2 - (pc)^2 = (mc^2)^2$', 'אלקטרון (אנרגיית מנוחה $mc^2 = 0.511\text{ MeV}$) מואץ עד שהאנרגיה הקינטית שלו שווה בדיוק לאנרגיית המנוחה שלו ($K = mc^2$). מצא את פקטור $\gamma$, את מהירותו $v/c$, ואת התנע שלו $pc$ ביחידות $\text{MeV}$.', NULL, '["$E = \\gamma mc^2 = mc^2 + K = 2mc^2 \\implies \\gamma = 2$.","השתמש ב-$(pc)^2 = E^2 - (mc^2)^2$."]'::jsonb, '$E = mc^2 + K = 2mc^2 \implies \gamma = 2$.
- מהירות: $1 - \beta^2 = \frac{1}{\gamma^2} = \frac{1}{4} \implies \beta = \frac{\sqrt{3}}{2} \approx 0.866$, כלומר $v = \frac{\sqrt{3}}{2}c$.
- תנע: $pc = \sqrt{(2mc^2)^2 - (mc^2)^2} = \sqrt{3}\,mc^2 \approx 0.885\text{ MeV}$.', 'מציאת $\gamma=2$ (30%), מהירות $\frac{\sqrt{3}}{2}c$ (35%), תנע $\sqrt{3}mc^2 \approx 0.885\text{ MeV}$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-11-T2-01', 'PHYS-11', 'PHYS-11-U3', 2, 'physics_problem', 'התפרקות חלקיק במנוחה לשני חלקיקים + פיזור קומפטון', 'חלקיק במסת מנוחה $M$ הנמצא במנוחה מתפרק לשני חלקיקים: פוטון (חסר מסה) וחלקיק במסת מנוחה $m < M$.
מצא בעזרת שימור 4-תנע (או שימור $E$ ו-$\vec{p}$) את אנרגיית הפוטון $E_\gamma$ ואת האנרגיה הכוללת $E_m$ של החלקיק הנותר.', NULL, '["שימור תנע במנוחה: $p_m = p_\\gamma = E_\\gamma / c$.","הצב $E_m = Mc^2 - E_\\gamma$ בזהות $E_m^2 - (p_m c)^2 = m^2 c^4$ (או השתמש ב-$(P_M - P_\\gamma)^2 = m^2c^2$)."]'::jsonb, 'משימור אנרגיה ותנע: $E_m = Mc^2 - E_\gamma$ ו-$p_m c = E_\gamma$.
נציב באינווריאנט החלקיק הנותר: $(Mc^2 - E_\gamma)^2 - E_\gamma^2 = m^2 c^4$.
נפתח סוגריים ($E_\gamma^2$ מצטמצם!): $M^2 c^4 - 2Mc^2 E_\gamma = m^2 c^4 \implies E_\gamma = \frac{M^2 - m^2}{2M}c^2$.
והאנרגיה הכוללת של החלקיק: $E_m = Mc^2 - E_\gamma = \frac{M^2 + m^2}{2M}c^2$.', 'משוואות שימור אנרגיה ותנע (30%), הצבה באינווריאנט וצמצום $E_\gamma^2$ (35%), ביטויים סופיים ל-$E_\gamma$ ו-$E_m$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-11-T3-01', 'PHYS-11', 'PHYS-11-U4', 3, 'physics_problem', 'דינמיקה יחסותית (1מ''): אנרגיית סף ליצירת פאיון ניטרלי (π⁰)', 'פוטון בעל אנרגיה $E_\gamma$ פוגע בפרוטון במנוחה (מסה $M$) ויוצר פאיון ניטרלי (מסה $m$): $$\gamma + p \to p + \pi^0$$
הוכח באמצעות **אינווריאנטיות המסה** כי אנרגיית הסף של הפוטון היא: $$E_{\gamma,\text{th}} = mc^2\left(1 + \frac{m}{2M}\right)$$', NULL, '["לפני ההתנגשות במעבדה: $E_{\\text{tot}} = E_\\gamma + Mc^2$ ו-$P_{\\text{tot}}c = E_\\gamma$ (כי לפוטון $pc = E_\\gamma$).","בסף במערכת CM: $E^*_{\\text{tot}} = (M + m)c^2$ ו-$P^*_{\\text{tot}} = 0$."]'::jsonb, 'נשווה את האינווריאנט $E_{\text{tot}}^2 - (P_{\text{tot}}c)^2$ בין מערכת המעבדה (לפני) ל-CM (אחרי, בסף):
$$(E_\gamma + Mc^2)^2 - E_\gamma^2 = (M + m)^2 c^4$$
נפתח סוגריים ($E_\gamma^2$ מצטמצם!):
$$2 E_\gamma Mc^2 + M^2 c^4 = M^2 c^4 + 2Mm c^4 + m^2 c^4$$
נחלק ב-$2Mc^2$:
$$E_{\gamma,\text{th}} = mc^2 + \frac{m^2 c^2}{2M} = mc^2\left(1 + \frac{m}{2M}\right)$$ מ.ש.ל.', 'רישום $E_{\text{tot}}, P_{\text{tot}}$ במעבדה (35%), רישום אינווריאנט סף ב-CM (35%), פיתוח אלגברי מלא (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;

-- Seed: default ee_user_state
INSERT INTO public.ee_user_state (user_key, last_course_id, last_module_id, last_atomic_unit_id, last_active_tab, video_id, video_timestamp_seconds, draft_answer_md, draft_c_code, learning_mode) VALUES ('default_learner', '00000001', 'BRG-01', 'BRG-01-U1', 'theory', NULL, 0, '', '', 'guided_queue') ON CONFLICT (user_key) DO NOTHING;
