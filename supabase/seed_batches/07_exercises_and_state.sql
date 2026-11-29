-- ============================================================================
-- Technion EE Prep OS — Idempotent Curriculum Seed (ee_* tables ONLY)
-- Strictly UPSERT (ON CONFLICT DO UPDATE / DO NOTHING). Zero destructive SQL.
-- ============================================================================

-- Seed: ee_exercises (25 starter exercises) + default ee_user_state
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-01-T1-01', 'BRG-01', 'BRG-01-U1', 1, 'multiple_choice', 'שלילת טענה עם כמתים (ε-δ)', 'נתונה הטענה: $$\forall \varepsilon > 0 \; \exists \delta > 0 \; \forall x : (0 < |x - x_0| < \delta \implies |f(x) - L| < \varepsilon)$$
מהי **השלילה הלוגית המדויקת** של הטענה?', '[{"id":"A","label":"$\\exists \\varepsilon > 0 \\; \\forall \\delta > 0 \\; \\exists x : (0 < |x - x_0| < \\delta \\land |f(x) - L| \\ge \\varepsilon)$","is_correct":true},{"id":"B","label":"$\\exists \\varepsilon > 0 \\; \\forall \\delta > 0 \\; \\exists x : (0 < |x - x_0| < \\delta \\implies |f(x) - L| \\ge \\varepsilon)$","is_correct":false},{"id":"C","label":"$\\forall \\varepsilon > 0 \\; \\exists \\delta > 0 \\; \\exists x : (0 < |x - x_0| < \\delta \\land |f(x) - L| \\ge \\varepsilon)$","is_correct":false},{"id":"D","label":"$\\exists \\varepsilon \\le 0 \\; \\forall \\delta \\le 0 \\; \\exists x : (|f(x) - L| \\ge \\varepsilon)$","is_correct":false}]'::jsonb, '["בשלילת כמתים: $\\forall$ הופך ל-$\\exists$ ו-$\\exists$ הופך ל-$\\forall$, אך **תחום הכמת ($>0$) אינו מתהפך**.","שלילת גרירה $\\neg(P \\implies Q)$ שקולה ל-$P \\land \\neg Q$ (ולא לגרירה!)."]'::jsonb, 'התשובה הנכונה היא **A**.
1. הופכים כל כמת: $\forall\varepsilon>0 \mapsto \exists\varepsilon>0$, $\exists\delta>0 \mapsto \forall\delta>0$, $\forall x \mapsto \exists x$.
2. שוללים את הגרירה הפנימית: $\neg(P \implies Q) \equiv P \land \neg Q$, וכך מקבלים $0 < |x - x_0| < \delta \land |f(x) - L| \ge \varepsilon$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-01-T2-02', 'BRG-01', 'BRG-01-U4', 2, 'math_proof', 'אינדוקציה: אי-שוויון ברנולי', 'הוכח באינדוקציה מתמטית כי לכל מספר ממשי $x > -1$ ולכל $n \in \mathbb{N}$ מתקיים **אי-שוויון ברנולי**: $$(1 + x)^n \ge 1 + nx$$', NULL, '["בדוק את הבסיס $n=1$ (מתקיים שוויון).","בצעד האינדוקציה הכפל את הנחת האינדוקציה ב-$(1+x)$ — הסבר מדוע מותר לשמור על כיוון האי-שוויון!","פתח סוגריים ושים לב שהאיבר $nx^2 \\ge 0$."]'::jsonb, '**בסיס ($n=1$):** $(1+x)^1 = 1 + 1\cdot x$, מתקיים שוויון.

**הנחת אינדוקציה:** נניח של-$n \ge 1$ מתקיים $(1+x)^n \ge 1 + nx$.

**צעד האינדוקציה ($n+1$):** מאחר ש-$x > -1$, מתקיים $1+x > 0$, ולכן כפל ב-$(1+x)$ שומר על כיוון האי-שוויון:
$$(1+x)^{n+1} = (1+x)^n(1+x) \ge (1+nx)(1+x) = 1 + (n+1)x + nx^2 \ge 1 + (n+1)x$$
(כי $n \ge 1$ ו-$x^2 \ge 0$). מ.ש.ל.', 'בסיס (15%), ניסוח הנחה (15%), ציון מפורש ש-$1+x>0$ (30%), אלגברה והשמטת $nx^2 \ge 0$ (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-02-T1-01', 'BRG-02', 'BRG-02-U2', 1, 'math_calc', 'חישוב מדויק של sin(arctan(x))', 'בטא באופן אלגברי סגור (ללא פונקציות טריגונומטריות) את $\sin(\arctan(x))$ לכל $x \in \mathbb{R}$, וחשב את הערך עבור $x = -\frac{3}{4}$.', NULL, '["סמן $\\theta = \\arctan(x) \\in (-\\frac{\\pi}{2}, \\frac{\\pi}{2})$, ואז $\\tan\\theta = x$ ו-$\\cos\\theta > 0$.","השתמש ב-$1 + \\tan^2\\theta = \\frac{1}{\\cos^2\\theta}$ ובכך שסימן $\\sin\\theta$ כסימן $x$."]'::jsonb, 'נסמן $\theta = \arctan(x) \in (-\frac{\pi}{2}, \frac{\pi}{2})$. אז $\cos\theta > 0$ ו-$\tan\theta = x$.
מ-$\cos\theta = \frac{1}{\sqrt{1+x^2}}$ מקבלים:
$$\sin(\arctan(x)) = \tan\theta\cos\theta = \frac{x}{\sqrt{1 + x^2}}$$
עבור $x = -\frac{3}{4}$: $\frac{-3/4}{\sqrt{1 + 9/16}} = \frac{-3/4}{5/4} = -\frac{3}{5}$.', 'קביעת תחום $\theta$ וחיוביות $\cos\theta$ (35%), נוסחה כללית (40%), הצבה מדויקת $-3/5$ (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-03-T2-01', 'BRG-03', 'BRG-03-U3', 2, 'physics_problem', 'גשר לפיזיקה: גזירת וקטור מיקום בקואורדינטות קוטביות', 'חלקיק נע במסלול מעגלי ברדיוס קבוע $R$ אך בזווית משתנה $\theta(t) = \frac{1}{2}\alpha t^2$ ($\alpha > 0$ קבוע).
1. בטא את $\vec{v}(t)$ ואת $\vec{a}(t)$ בבסיס הקוטבי $(\hat{r}, \hat{\theta})$.
2. באיזה רגע $t^*$ יהיו גדלי התאוצה הרדיאלית והמשיקית שווים?', NULL, '["השתמש ב-$\\dot{\\hat{r}} = \\dot{\\theta}\\hat{\\theta}$ ו-$\\dot{\\hat{\\theta}} = -\\dot{\\theta}\\hat{r}$ כש-$r=R$ קבוע.","השווה $|a_r| = R\\dot{\\theta}^2$ ל-$|a_\\theta| = R\\ddot{\\theta}$."]'::jsonb, 'נתון $r = R$ (לכן $\dot{r}=\ddot{r}=0$), $\dot{\theta} = \alpha t$, $\ddot{\theta} = \alpha$.
1. $\vec{v}(t) = R\dot{\theta}\hat{\theta} = R\alpha t\,\hat{\theta}$.
גזירה שנייה: $\vec{a}(t) = R\ddot{\theta}\hat{\theta} + R\dot{\theta}(-\dot{\theta}\hat{r}) = (-R\alpha^2 t^2)\hat{r} + (R\alpha)\hat{\theta}$.
2. שוויון גדלים: $R\alpha^2 (t^*)^2 = R\alpha \implies t^* = \frac{1}{\sqrt{\alpha}}$.', 'ביטוי מהירות (25%), ביטוי תאוצה קוטבי (45%), מציאת $t^* = 1/\sqrt{\alpha}$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-01-T2-01', 'ALG-01', 'ALG-01-U3', 2, 'math_calc', 'שורשי יחידה ומשוואה מרוכבת', 'מצא את כל הפתרונות ב-$\mathbb{C}$ של המשוואה $z^4 + 16 = 0$, וכתוב אותם הן בהצגה קוטבית והן בהצגה אלגברית $a + bi$.', NULL, '["כתוב $-16 = 16\\,\\text{cis}(\\pi + 2\\pi k)$.","הוצא שורש רביעי למודול ולזווית עבור $k = 0, 1, 2, 3$."]'::jsonb, '$z^4 = 16\,\text{cis}(\pi + 2\pi k) \implies z_k = 2\,\text{cis}\left(\frac{\pi}{4} + \frac{\pi k}{2}\right)$ לכל $k \in \{0,1,2,3\}$.
בהצגה אלגברית (מאחר ש-$\cos(\pm\pi/4) = \frac{\sqrt{2}}{2}$):
$$z \in \{\sqrt{2} + i\sqrt{2},\; -\sqrt{2} + i\sqrt{2},\; -\sqrt{2} - i\sqrt{2},\; \sqrt{2} - i\sqrt{2}\}$$', 'הצגה קוטבית של $-16$ (25%), כל 4 השורשים הקוטביים (40%), המרה מדויקת ל-$\pm\sqrt{2} \pm i\sqrt{2}$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-03-T2-01', 'ALG-03', 'ALG-03-U4', 2, 'math_proof', 'משפט הממדים לסכום תת-מרחבים (גראסמן)', 'יהיו $U, W \subseteq \mathbb{R}^5$ תת-מרחבים המקיימים $\dim U = 3$ ו-$\dim W = 4$.
1. מהם הערכים האפשריים של $\dim(U \cap W)$?
2. האם ייתכן כי $\mathbb{R}^5 = U \oplus W$? נמק.', NULL, '["השתמש ב-$\\dim(U+W) = \\dim U + \\dim W - \\dim(U\\cap W)$ ובחסמים $\\dim W \\le \\dim(U+W) \\le 5$."]'::jsonb, '1. מאחר ש-$W \subseteq U+W \subseteq \mathbb{R}^5$, מתקיים $4 \le \dim(U+W) \le 5$.
ממשפט גראסמן: $\dim(U\cap W) = \dim U + \dim W - \dim(U+W) = 7 - \dim(U+W)$.
לכן $\dim(U\cap W) \in \{2, 3\}$.
2. **לא ייתכן**, שכן לסכום ישר נדרש $\dim(U\cap W) = 0$, ואילו כאן $\dim(U\cap W) \ge 2$.', 'חסמי $\dim(U+W)$ (35%), שימוש בגראסמן לקבלת $\{2,3\}$ (40%), שלילת סכום ישר (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-05-T2-01', 'ALG-05', 'ALG-05-U2', 2, 'math_proof', 'גרעין, תמונה ומשפט הממדים בהעתקה ליניארית', 'תהי $T: V \to V$ העתקה ליניארית ממרחב ממימד סופי $V$ לעצמו המקיימת $T^2 = T$ (הטלה).
הוכח כי $V = \ker(T) \oplus \text{Im}(T)$.', NULL, '["כדי להראות $\\ker(T) \\cap \\text{Im}(T) = \\{0\\}$, קח $w = T(u)$ המקיים $T(w)=0$ והפעל $T^2=T$.","הוכח ש-$V = \\ker(T) + \\text{Im}(T)$ בעזרת פירוק מפורש $v = (v - T(v)) + T(v)$ (או בעזרת משפט הממדים!)."]'::jsonb, '**חיתוך טריוויאלי:** יהי $w \in \ker(T) \cap \text{Im}(T)$. אז $w = T(u)$ עבור $u\in V$ וכן $T(w) = 0$.
לכן $0 = T(w) = T(T(u)) = T^2(u) = T(u) = w$, כלומר $\ker(T) \cap \text{Im}(T) = \{0\}$.

**סכום מלא:** לכל $v \in V$ נכתוב $v = (v - T(v)) + T(v)$. אכן $T(v) \in \text{Im}(T)$, ו-$T(v - T(v)) = T(v) - T^2(v) = 0 \implies v - T(v) \in \ker(T)$.
(לחלופין, ממשפט הממדים $\dim(\ker T + \text{Im} T) = \dim\ker T + \dim\text{Im} T - 0 = \dim V$). מ.ש.ל.', 'הוכחת חיתוך אפס (50%), הוכחת פרישה/שוויון ממדים (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-07-T3-01', 'ALG-07', 'ALG-07-U4', 3, 'math_proof', '[השלמת פער] קיילי-המילטון: ביטוי A⁻¹ ו-A⁴ כפולינום ב-A', 'תהי $A = \begin{pmatrix} 2 & 1 \\ 1 & 3 \end{pmatrix}$.
1. חשב את הפולינום האופייני $p_A(\lambda)$.
2. השתמש **במשפט קיילי-המילטון בלבד** (ללא דירוג!) כדי לבטא את $A^{-1}$ ולחשב את $A^4 - 5A^3 + 5A^2 + A$.', NULL, '["למטריצה $2\\times 2$: $p_A(\\lambda) = \\lambda^2 - \\text{tr}(A)\\lambda + \\det(A)$.","הצב $p_A(A) = 0$, בודד את $I$ והכפל ב-$A^{-1}$.","הוצא גורם משותף $A^2$ משלושת האיברים הראשונים ב-$A^4 - 5A^3 + 5A^2 + A$."]'::jsonb, '1. $\text{tr}(A) = 5$, $\det(A) = 6 - 1 = 5$, לכן $p_A(\lambda) = \lambda^2 - 5\lambda + 5$.
2. לפי קיילי-המילטון: $A^2 - 5A + 5I = 0$.
- **מציאת $A^{-1}$:** $A(5I - A) = 5I \implies A^{-1} = \frac{1}{5}(5I - A) = I - \frac{1}{5}A = \frac{1}{5}\begin{pmatrix} 3 & -1 \\ -1 & 2 \end{pmatrix}$.
- **חישוב הביטוי:** $A^4 - 5A^3 + 5A^2 + A = A^2\underbrace{(A^2 - 5A + 5I)}_{0} + A = A = \begin{pmatrix} 2 & 1 \\ 1 & 3 \end{pmatrix}$.', 'פולינום אופייני (25%), מציאת $A^{-1}$ מקיילי-המילטון (40%), פישוט $A^4-5A^3+5A^2+A = A$ (35%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-02-T2-01', 'CALC-02', 'CALC-02-U2', 2, 'math_proof', 'הוכחת גבול לפי הגדרת ε-δ (פונקציה ריבועית)', 'הוכח ישירות לפי הגדרת קושי ($\varepsilon$-$\delta$) כי $$\lim_{x \to 3} (x^2 - 2x) = 3$$', NULL, '["פרק לגורמים: $|(x^2 - 2x) - 3| = |x - 3|\\cdot|x + 1|$.","דרוש תחילה $\\delta \\le 1$ כדי לחסום את $|x+1|$ מעל (מ-$|x-3|<1 \\implies 2<x<4 \\implies |x+1|<5$)."]'::jsonb, 'יהי $\varepsilon > 0$. נבחר $\delta = \min\left(1, \frac{\varepsilon}{5}\right) > 0$.
עבור כל $x$ המקיים $0 < |x - 3| < \delta$:
ראשית $|x - 3| < 1 \implies 2 < x < 4 \implies 3 < x + 1 < 5 \implies |x + 1| < 5$.
לכן:
$$|(x^2 - 2x) - 3| = |x - 3|\cdot|x + 1| < \frac{\varepsilon}{5} \cdot 5 = \varepsilon$$
מ.ש.ל.', 'פירוק לגורמים (25%), חסימת $|x+1|$ דרך $\delta \le 1$ (35%), בחירת $\delta = \min(1, \varepsilon/5)$ וסגירת האי-שוויון (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-04-T2-01', 'CALC-04', 'CALC-04-U4', 2, 'math_proof', '[השלמת פער] רציפות במ"ש של √x ושלילת רציפות במ"ש של x²', '1. הוכח כי $f(x) = \sqrt{x}$ רציפה במ"ש בקטע $[0, \infty)$.
2. הוכח כי $g(x) = x^2$ **אינה** רציפה במ"ש ב-$[0, \infty)$.', NULL, '["לסעיף 1: השתמש ב-$|\\sqrt{x} - \\sqrt{y}| \\le \\sqrt{|x - y|}$ (או פרק ל-$[0,1]$ ע\"י קנטור ול-$[1,\\infty)$ ע\"י נגזרת חסומה!).","לסעיף 2: בחר שתי סדרות $x_n = n + \\frac{1}{n}$ ו-$y_n = n$."]'::jsonb, '1. **רציפות במ"ש של $\sqrt{x}$:** בקטע $[0, 1]$ הפונקציה רציפה בקטע סגור ולכן רציפה במ"ש (משפט קנטור). בקטע $[1, \infty)$ הנגזרת $|f''(x)| = \frac{1}{2\sqrt{x}} \le \frac{1}{2}$ חסומה ולכן היא ליפשיץ ורציפה במ"ש. מאיחוד שני קטעים חופפים (בנקודה $1$), $f$ רציפה במ"ש ב-$[0, \infty)$.
(לחלופין ישירות: $\delta = \varepsilon^2$, כי $|\sqrt{x}-\sqrt{y}|^2 \le |\sqrt{x}-\sqrt{y}|(\sqrt{x}+\sqrt{y}) = |x-y|$).

2. **שלילת רציפות במ"ש של $x^2$:** נבחר $x_n = n + \frac{1}{n}$ ו-$y_n = n$. מתקיים $|x_n - y_n| = \frac{1}{n} \to 0$, אולם:
$$|g(x_n) - g(y_n)| = \left(n + \frac{1}{n}\right)^2 - n^2 = 2 + \frac{1}{n^2} > 2 \not\to 0$$', 'הוכחה תקינה ל-$\sqrt{x}$ (50%), זוג סדרות תקין ושלילה מדויקת ל-$x^2$ (50%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-06-T2-01', 'CALC-06', 'CALC-06-U3', 2, 'math_calc', '[השלמת פער] חקירת פונקציה מלאה ואסימפטוטה משופעת', 'חקור במלואה את הפונקציה $f(x) = \frac{x^2 + 1}{x - 1}$:
1. תחום הגדרה וכל האסימפטוטות (אנכיות ומשופעות).
2. תחומי עלייה/ירידה ונקודות קיצון מקומיות.
3. קמירות/קעירות ונקודות פיתול.', NULL, '["חלק פולינומים: $f(x) = x + 1 + \\frac{2}{x-1}$ — זה נותן מיד את האסימפטוטה המשופעת וגם מפשט גזירה!"]'::jsonb, 'נכתוב $f(x) = x + 1 + \frac{2}{x - 1}$.
1. **תחום:** $x \ne 1$. **אסימפטוטה אנכית:** $x = 1$ ($\lim_{x\to 1^\pm} f(x) = \pm\infty$). **אסימפטוטה משופעת:** $y = x + 1$ (ב-$\pm\infty$ כי $\frac{2}{x-1}\to 0$).
2. **נגזרת ראשונה:** $f''(x) = 1 - \frac{2}{(x-1)^2} = 0 \implies x = 1 \pm \sqrt{2}$.
- עולה ב-$(-\infty, 1-\sqrt{2})$ וב-$(1+\sqrt{2}, \infty)$, יורדת ב-$(1-\sqrt{2}, 1)$ וב-$(1, 1+\sqrt{2})$.
- מקסימום מקומי ב-$x = 1 - \sqrt{2}$, מינימום מקומי ב-$x = 1 + \sqrt{2}$.
3. **נגזרת שנייה:** $f''''(x) = \frac{4}{(x-1)^3}$ ← קעורה ב-$(-\infty, 1)$, קמורה ב-$(1, \infty)$, אין נקודות פיתול (כי $x=1$ מחוץ לתחום).', 'אסימפטוטות אנכית ומשופעת (35%), נגזרת ראשונה וקיצון (35%), קמירות והסבר שאין פיתול (30%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-07-T2-01', 'CALC-07', 'CALC-07-U2', 2, 'math_calc', 'גזירת אינטגרל עם גבולות משתנים (המשפט היסודי)', 'נתונה $F(x) = \int_{x^2}^{x^3} \frac{\sin(t)}{t}\,dt$ עבור $x > 0$. חשב את $F''(x)$ ואת הגבול $\lim_{x \to 0^+} F''(x)$.', NULL, '["לפי המשפט היסודי וכלל השרשרת: $\\frac{d}{dx}\\int_{a(x)}^{b(x)} g(t)\\,dt = g(b(x))b''(x) - g(a(x))a''(x)$."]'::jsonb, '1. גזירה לפי המשפט היסודי וכלל השרשרת:
$$F''(x) = \frac{\sin(x^3)}{x^3}\cdot 3x^2 - \frac{\sin(x^2)}{x^2}\cdot 2x = \frac{3\sin(x^3)}{x} - \frac{2\sin(x^2)}{x}$$
2. עבור $x \to 0^+$: $\frac{3\sin(x^3)}{x} = 3x^2\frac{\sin(x^3)}{x^3} \to 0$ ו-$\frac{2\sin(x^2)}{x} = 2x\frac{\sin(x^2)}{x^2} \to 0$, ולכן $\lim_{x\to 0^+} F''(x) = 0$.', 'יישום כלל השרשרת בשני הגבולות (70%), חישוב הגבול $0$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-09-T3-01', 'CALC-09', 'CALC-09-U2', 3, 'math_calc', 'תחום התכנסות מלא של טור חזקות (כולל קצוות)', 'מצא את רדיוס ההתכנסות ואת **תחום ההתכנסות המדויק** (כולל בדיקת שתי נקודות הקצה!) של הטור: $$\sum_{n=1}^{\infty} \frac{(x - 2)^n}{n\cdot 3^n}$$', NULL, '["חשב $R = \\lim_{n\\to\\infty} \\left|\\frac{a_n}{a_{n+1}}\\right|$.","הצב בנפרד $x = 5$ ו-$x = -1$ ובדוק בעזרת הטור ההרמוני ולייבניץ."]'::jsonb, '1. **רדיוס התכנסות:** $\left|\frac{a_n}{a_{n+1}}\right| = \frac{(n+1)3^{n+1}}{n\cdot 3^n} = 3\left(1 + \frac{1}{n}\right) \to 3 \implies R = 3$.
לכן הטור מתכנס בהחלט עבור $|x - 2| < 3 \iff x \in (-1, 5)$.
2. **בדיקת קצוות:**
- ב-$x = 5$: הטור הוא $\sum_{n=1}^{\infty} \frac{1}{n}$ (הרמוני) ← **מתבדר**.
- ב-$x = -1$: הטור הוא $\sum_{n=1}^{\infty} \frac{(-1)^n}{n}$ ← **מתכנס בתנאי** לפי לייבניץ.
**תשובה סופית:** תחום ההתכנסות הוא $[-1, 5)$.', 'רדיוס $R=3$ (35%), בדיקת $x=5$ (30%), בדיקת $x=-1$ ורישום $[-1, 5)$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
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
', '[{"input":"4\n10 -3 5 8\n","expected_output":"20\n","is_hidden":false},{"input":"0\n","expected_output":"0\n","is_hidden":false}]'::jsonb, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-04-T2-01', 'PHYS-04', 'PHYS-04-U2', 2, 'physics_problem', 'מערכת מסתובבת (1מ''): חרוז על חישוק מסתובב', 'חישוק אנכי חלק ברדיוס $R$ מסתובב סביב קוטרו האנכי במהירות זוויתית קבועה $\omega$. חרוז שמסתו $m$ מושחל על החישוק (זווית $\theta$ נמדדת מהתחתית).
1. מצא את זווית שיווי המשקל $\theta_0 \in (0, \pi/2)$ בתלות ב-$\omega$, ואת המהירות הזוויתית הקריטית $\omega_c$ שמתחת לה $\theta_0 = 0$ היא היחידה.
2. הסבר מדוע כוח קוריוליס מתאפס בשיווי משקל.', NULL, '["במערכת המסתובבת, רדיוס הסיבוב של החרוז הוא $r_\\perp = R\\sin\\theta$, ולכן $F_{\\text{cf}} = m\\omega^2 R\\sin\\theta$ אופקית החוצה.","הטל כוחות בכיוון משיקי לחישוק: $m\\omega^2 R\\sin\\theta\\cos\\theta = mg\\sin\\theta$."]'::jsonb, '1. במערכת המסתובבת, בשיווי משקל $\vec{v}'' = 0$ ולכן $\vec{F}_{\text{cor}} = -2m\vec{\omega}\times\vec{v}'' = 0$.
שקול כוחות בכיוון המשיק לחישוק: $m\omega^2 (R\sin\theta)\cos\theta - mg\sin\theta = 0$.
- פתרון טריוויאלי: $\sin\theta = 0 \implies \theta = 0$ (או $\pi$).
- פתרון לא טריוויאלי: $\cos\theta_0 = \frac{g}{\omega^2 R}$, שקיים רק כאשר $\omega > \omega_c = \sqrt{\frac{g}{R}}$!
2. כוח קוריוליס פרופורציוני ל-$\vec{v}''$ ולכן במנוחה יחסית לחישוק הוא אפס.', 'רדיוס $R\sin\theta$ וכוח צנטריפוגלי (30%), משוואה משיקית ומציאת $\cos\theta_0$ (40%), $\omega_c = \sqrt{g/R}$ ונימוק קוריוליס (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-06-T2-01', 'PHYS-06', 'PHYS-06-U3', 2, 'physics_problem', 'מסה משתנה (1מ''): שרשרת נופלת על משקל', 'שרשרת אחידה במסה $M$ ובאורך $L$ מוחזקת אנכית כך שקצה התחתון נוגע במשטח מאזניים, ומשוחררת ממנוחה ב-$t=0$.
הראה כי ברגע שבו אורך $x$ מהשרשרת כבר נח על המאזניים, הכוח שמורים המאזניים הוא **$3\frac{M}{L}gx$** (פי 3 ממשקל החלק שנח!).', NULL, '["המאזניים מפעילים כוח משני מקורות: (1) משקל החלק שנח $\\lambda x g$, ו-(2) בלימת המסה הפוגעת $\\dot{m}v$ כאשר $\\dot{m} = \\lambda v$ ו-$v^2 = 2gx$."]'::jsonb, 'נסמן $\lambda = \frac{M}{L}$. חלק השרשרת שטרם פגע נופל נפילה חופשית, ולכן ברגע שפוגע חלק שירד מרחק $x$, מהירותו $v = \sqrt{2gx}$.
- קצב הגעת המסה למשטח: $\dot{m} = \lambda v$.
- הכוח הנדרש לעצירת המסה הפוגעת: $F_{\text{impact}} = \dot{m}v = \lambda v^2 = \lambda(2gx) = 2\lambda g x$.
- משקל החלק שכבר נח על המאזניים: $W_{\text{rest}} = \lambda x g$.
סך הקריאה של המאזניים: $N = W_{\text{rest}} + F_{\text{impact}} = \lambda gx + 2\lambda gx = 3\frac{M}{L}gx$.', 'מהירות פגיעה $\sqrt{2gx}$ (25%), חישוב $\dot{m}v = 2\lambda gx$ (45%), סכימה עם משקל נח לקבלת $3\lambda gx$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-07-T3-01', 'PHYS-07', 'PHYS-07-U4', 3, 'physics_problem', 'גוף צפיד (1מ''): יו-יו נופל עם חוט כרוך', 'דסקה אחידה $(M, R, I_{\text{cm}} = \frac{1}{2}MR^2)$ משוחררת ממנוחה כשחוט חסר מסה כרוך סביב היקפה וקשור לתקרה.
1. מצא את תאוצת מרכז המסה $a$ ואת המתיחות בחוט $T$.
2. מצא את מהירות מרכז המסה לאחר ירידה של גובה $h$ גם באמצעות שימור אנרגיה, וודא התאמה.', NULL, '["תנאי אי-החלקה של החוט: $a = \\alpha R$.","רשום משוואת כוחות ($Mg - T = Ma$) ומשוואת מומנטים סביב CM ($TR = I_{\\text{cm}}\\alpha$)."]'::jsonb, '1. משוואת כוחות: $Mg - T = Ma$. משוואת מומנטים סביב CM: $TR = \frac{1}{2}MR^2 \cdot \frac{a}{R} \implies T = \frac{1}{2}Ma$.
הצבה: $Mg = \frac{3}{2}Ma \implies a = \frac{2}{3}g$, $T = \frac{1}{3}Mg$.
2. משימור אנרגיה: $Mgh = \frac{1}{2}Mv^2 + \frac{1}{2}\left(\frac{1}{2}MR^2\right)\left(\frac{v}{R}\right)^2 = \frac{3}{4}Mv^2 \implies v = \sqrt{\frac{4}{3}gh}$.
בדיקה מקינמטיקה: $v^2 = 2ah = 2\left(\frac{2}{3}g\right)h = \frac{4}{3}gh$ ✓.', 'משוואות כוחות ומומנטים + אילוץ (50%), תוצאות $a, T$ (25%), אימות אנרגטי (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-08-T2-01', 'PHYS-08', 'PHYS-08-U3', 2, 'physics_problem', 'כבידה וקפלר: מעבר הוהמן (Hohmann Transfer) ממסלול מעגלי לאליפטי', 'לוויין במסה $m$ נע במסלול מעגלי ברדיוס $R$ סביב כוכב לכת $(M)$. בנקודה $P$ מופעל דחף רגעי המגדיל את מהירותו כך שמגיע לאפוגיאה במרחק $3R$.
1. מהו חצי הציר הגדול $a$ של המסלול האליפטי?
2. מצא את מהירות הלוויין $v_P$ מיד לאחר הדחף ואת מהירותו $v_A$ באפוגיאה.', NULL, '["הציר הגדול הוא $2a = r_p + r_a = R + 3R$.","השתמש ב-$E = -\\frac{GMm}{2a} = \\frac{1}{2}mv_P^2 - \\frac{GMm}{R}$ ובשימור $L$: $R v_P = 3R v_A$."]'::jsonb, '1. $2a = R + 3R = 4R \implies a = 2R$.
2. אנרגיית המסלול האליפטי: $E = -\frac{GMm}{2a} = -\frac{GMm}{4R}$.
בנקודה $P$: $\frac{1}{2}mv_P^2 - \frac{GMm}{R} = -\frac{GMm}{4R} \implies \frac{1}{2}v_P^2 = \frac{3GM}{4R} \implies v_P = \sqrt{\frac{3GM}{2R}}$.
משימור תנע זוויתי: $v_A = \frac{R}{3R}v_P = \frac{1}{3}\sqrt{\frac{3GM}{2R}} = \sqrt{\frac{GM}{6R}}$.', 'חישוב $a = 2R$ (20%), אנרגיה ומציאת $v_P$ (50%), שימור $L$ ומציאת $v_A$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-09-T2-01', 'PHYS-09', 'PHYS-09-U3', 2, 'physics_problem', '[השלמת פער] מתנד מאולץ מרוסן: תהודה וגורם איכות Q', 'מתנד הרמוני בעל $m = 2\text{ kg}$, $k = 200\text{ N/m}$ ומקדם ריסון $b = 4\text{ N}\cdot\text{s/m}$ מאולץ ע"י כוח חיצוני $F(t) = 40\cos(\omega t)\text{ N}$.
1. חשב את $\omega_0$, $\gamma$ וגורם האיכות $Q$.
2. מצא את אמפליטודת המצב המתמיד ב-$\omega = \omega_0$ ואת ההספק הממוצע המושקע בתהודה.', NULL, '["$\\omega_0 = \\sqrt{k/m}$, $2\\gamma = b/m$, $Q = \\frac{\\omega_0}{2\\gamma}$.","בתהודה $\\omega = \\omega_0$, הפרש הפאזה הוא $\\pi/2$ (המהירות בפאזה עם הכוח!) ו-$A(\\omega_0) = \\frac{F_0/m}{2\\gamma\\omega_0}$."]'::jsonb, '1. $\omega_0 = \sqrt{\frac{200}{2}} = 10\text{ rad/s}$, $\gamma = \frac{b}{2m} = \frac{4}{4} = 1\text{ s}^{-1}$, ו-$Q = \frac{\omega_0}{2\gamma} = 5$.
2. ב-$\omega = \omega_0$: $A(\omega_0) = \frac{F_0/m}{2\gamma\omega_0} = \frac{40/2}{2\cdot 1\cdot 10} = 1\text{ m}$ (פי $Q=5$ מההסטה הסטטית $F_0/k = 0.2\text{ m}$!).
הספק ממוצע בתהודה: $\langle P \rangle = \frac{1}{2} F_0 v_{\max} = \frac{1}{2} F_0 (\omega_0 A) = \frac{1}{2} \cdot 40 \cdot 10 \cdot 1 = 200\text{ W}$.', 'חישוב $\omega_0, \gamma, Q$ (40%), אמפליטודה בתהודה (35%), הספק ממוצע (25%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-10-T1-01', 'PHYS-10', 'PHYS-10-U2', 1, 'multiple_choice', 'יחסות פרטית: אינווריאנט המרחב-זמן וסיבתיות', 'במערכת $S$, מאורע $A$ מתרחש ב-$(x=0, t=0)$ ומאורע $B$ ב-$(x = 5\text{ ls}, t = 3\text{ s})$ (כאשר $\text{ls}$ היא שניית-אור).
האם קיימת מערכת אינרציאלית $S''$ שבה מאורע $B$ קודם למאורע $A$ ($t''_B < t''_A$)?', '[{"id":"A","label":"כן — המרווח הוא דמוי-מרחב ($(\\Delta s)^2 < 0$), ולכן אין קשר סיבתי וסדר הזמנים תלוי במערכת","is_correct":true},{"id":"B","label":"לא — מאחר ש-$t_B > t_A$ במערכת $S$, סדר הזמנים נשמר בכל מערכת אינרציאלית","is_correct":false},{"id":"C","label":"כן — אך רק במערכת הנעה במהירות גבוהה מ-$c$","is_correct":false},{"id":"D","label":"לא — ניתן להפוך אותם לבו-זמניים אך לא להפוך את הסדר","is_correct":false}]'::jsonb, '["חשב $(\\Delta s)^2 = (c\\Delta t)^2 - (\\Delta x)^2 = 3^2 - 5^2 = -16 < 0$.","הצב בטרנספורמציית לורנץ $t''_B = \\gamma(3 - 5\\beta)$ — עבור $\\beta > 0.6$ מתקבל $t''_B < 0$!"]'::jsonb, 'התשובה הנכונה היא **A**.
$(\Delta s)^2 = (c\Delta t)^2 - (\Delta x)^2 = 9 - 25 = -16 < 0$ (מרווח **דמוי-מרחב** — אפילו אור לא מספיק לעבור מ-$A$ ל-$B$).
עבור כל מערכת הנעה בכיוון $+x$ במהירות $v > \frac{3}{5}c = 0.6c$ מתקבל $t''_B = \gamma(t_B - v x_B/c^2) < 0 = t''_A$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-11-T3-01', 'PHYS-11', 'PHYS-11-U4', 3, 'physics_problem', 'דינמיקה יחסותית (1מ''): אנרגיית סף ליצירת פאיון ניטרלי (π⁰)', 'פוטון בעל אנרגיה $E_\gamma$ פוגע בפרוטון במנוחה (מסה $M$) ויוצר פאיון ניטרלי (מסה $m$): $$\gamma + p \to p + \pi^0$$
הוכח באמצעות **אינווריאנטיות המסה** כי אנרגיית הסף של הפוטון היא: $$E_{\gamma,\text{th}} = mc^2\left(1 + \frac{m}{2M}\right)$$', NULL, '["לפני ההתנגשות במעבדה: $E_{\\text{tot}} = E_\\gamma + Mc^2$ ו-$P_{\\text{tot}}c = E_\\gamma$ (כי לפוטון $pc = E_\\gamma$).","בסף במערכת CM: $E^*_{\\text{tot}} = (M + m)c^2$ ו-$P^*_{\\text{tot}} = 0$."]'::jsonb, 'נשווה את האינווריאנט $E_{\text{tot}}^2 - (P_{\text{tot}}c)^2$ בין מערכת המעבדה (לפני) ל-CM (אחרי, בסף):
$$(E_\gamma + Mc^2)^2 - E_\gamma^2 = (M + m)^2 c^4$$
נפתח סוגריים ($E_\gamma^2$ מצטמצם!):
$$2 E_\gamma Mc^2 + M^2 c^4 = M^2 c^4 + 2Mm c^4 + m^2 c^4$$
נחלק ב-$2Mc^2$:
$$E_{\gamma,\text{th}} = mc^2 + \frac{m^2 c^2}{2M} = mc^2\left(1 + \frac{m}{2M}\right)$$ מ.ש.ל.', 'רישום $E_{\text{tot}}, P_{\text{tot}}$ במעבדה (35%), רישום אינווריאנט סף ב-CM (35%), פיתוח אלגברי מלא (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_user_state (user_key, last_course_id, last_module_id, last_atomic_unit_id, last_active_tab, video_id, video_timestamp_seconds, draft_answer_md, draft_c_code, learning_mode) VALUES ('default_learner', '00000001', 'BRG-01', 'BRG-01-U1', 'theory', NULL, 0, '', '', 'guided_queue') ON CONFLICT (user_key) DO NOTHING;
