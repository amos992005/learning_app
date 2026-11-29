"""Starter 3-tier exercise bank (25 exercises across all 5 active courses, 5 types & gap fillers) + initial user state."""

STARTER_EXERCISES = [
    # =========================================================================
    # Layer 0 — Academic Bridge (00000001)
    # =========================================================================
    {
        "id": "EX-BRG-01-T1-01",
        "module_id": "BRG-01",
        "atomic_unit_id": "BRG-01-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "שלילת טענה עם כמתים (ε-δ)",
        "prompt_md": (
            "נתונה הטענה: $$\\forall \\varepsilon > 0 \\; \\exists \\delta > 0 \\; \\forall x : (0 < |x - x_0| < \\delta \\implies |f(x) - L| < \\varepsilon)$$\n"
            "מהי **השלילה הלוגית המדויקת** של הטענה?"
        ),
        "options_json": [
            {"id": "A", "label": "$\\exists \\varepsilon > 0 \\; \\forall \\delta > 0 \\; \\exists x : (0 < |x - x_0| < \\delta \\land |f(x) - L| \\ge \\varepsilon)$", "is_correct": True},
            {"id": "B", "label": "$\\exists \\varepsilon > 0 \\; \\forall \\delta > 0 \\; \\exists x : (0 < |x - x_0| < \\delta \\implies |f(x) - L| \\ge \\varepsilon)$", "is_correct": False},
            {"id": "C", "label": "$\\forall \\varepsilon > 0 \\; \\exists \\delta > 0 \\; \\exists x : (0 < |x - x_0| < \\delta \\land |f(x) - L| \\ge \\varepsilon)$", "is_correct": False},
            {"id": "D", "label": "$\\exists \\varepsilon \\le 0 \\; \\forall \\delta \\le 0 \\; \\exists x : (|f(x) - L| \\ge \\varepsilon)$", "is_correct": False},
        ],
        "hints_json": [
            "בשלילת כמתים: $\\forall$ הופך ל-$\\exists$ ו-$\\exists$ הופך ל-$\\forall$, אך **תחום הכמת ($>0$) אינו מתהפך**.",
            "שלילת גרירה $\\neg(P \\implies Q)$ שקולה ל-$P \\land \\neg Q$ (ולא לגרירה!).",
        ],
        "official_solution_md": (
            "התשובה הנכונה היא **A**.\n"
            "1. הופכים כל כמת: $\\forall\\varepsilon>0 \\mapsto \\exists\\varepsilon>0$, $\\exists\\delta>0 \\mapsto \\forall\\delta>0$, $\\forall x \\mapsto \\exists x$.\n"
            "2. שוללים את הגרירה הפנימית: $\\neg(P \\implies Q) \\equiv P \\land \\neg Q$, וכך מקבלים $0 < |x - x_0| < \\delta \\land |f(x) - L| \\ge \\varepsilon$."
        ),
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-01-T2-02",
        "module_id": "BRG-01",
        "atomic_unit_id": "BRG-01-U4",
        "tier": 2,
        "exercise_type": "math_proof",
        "title": "אינדוקציה: אי-שוויון ברנולי",
        "prompt_md": "הוכח באינדוקציה מתמטית כי לכל מספר ממשי $x > -1$ ולכל $n \\in \\mathbb{N}$ מתקיים **אי-שוויון ברנולי**: $$(1 + x)^n \\ge 1 + nx$$",
        "options_json": None,
        "hints_json": [
            "בדוק את הבסיס $n=1$ (מתקיים שוויון).",
            "בצעד האינדוקציה הכפל את הנחת האינדוקציה ב-$(1+x)$ — הסבר מדוע מותר לשמור על כיוון האי-שוויון!",
            "פתח סוגריים ושים לב שהאיבר $nx^2 \\ge 0$.",
        ],
        "official_solution_md": (
            "**בסיס ($n=1$):** $(1+x)^1 = 1 + 1\\cdot x$, מתקיים שוויון.\n\n"
            "**הנחת אינדוקציה:** נניח של-$n \\ge 1$ מתקיים $(1+x)^n \\ge 1 + nx$.\n\n"
            "**צעד האינדוקציה ($n+1$):** מאחר ש-$x > -1$, מתקיים $1+x > 0$, ולכן כפל ב-$(1+x)$ שומר על כיוון האי-שוויון:\n"
            "$$(1+x)^{n+1} = (1+x)^n(1+x) \\ge (1+nx)(1+x) = 1 + (n+1)x + nx^2 \\ge 1 + (n+1)x$$\n"
            "(כי $n \\ge 1$ ו-$x^2 \\ge 0$). מ.ש.ל."
        ),
        "grading_rubric": "בסיס (15%), ניסוח הנחה (15%), ציון מפורש ש-$1+x>0$ (30%), אלגברה והשמטת $nx^2 \\ge 0$ (40%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-02-T1-01",
        "module_id": "BRG-02",
        "atomic_unit_id": "BRG-02-U2",
        "tier": 1,
        "exercise_type": "math_calc",
        "title": "חישוב מדויק של sin(arctan(x))",
        "prompt_md": "בטא באופן אלגברי סגור (ללא פונקציות טריגונומטריות) את $\\sin(\\arctan(x))$ לכל $x \\in \\mathbb{R}$, וחשב את הערך עבור $x = -\\frac{3}{4}$.",
        "options_json": None,
        "hints_json": [
            "סמן $\\theta = \\arctan(x) \\in (-\\frac{\\pi}{2}, \\frac{\\pi}{2})$, ואז $\\tan\\theta = x$ ו-$\\cos\\theta > 0$.",
            "השתמש ב-$1 + \\tan^2\\theta = \\frac{1}{\\cos^2\\theta}$ ובכך שסימן $\\sin\\theta$ כסימן $x$.",
        ],
        "official_solution_md": (
            "נסמן $\\theta = \\arctan(x) \\in (-\\frac{\\pi}{2}, \\frac{\\pi}{2})$. אז $\\cos\\theta > 0$ ו-$\\tan\\theta = x$.\n"
            "מ-$\\cos\\theta = \\frac{1}{\\sqrt{1+x^2}}$ מקבלים:\n"
            "$$\\sin(\\arctan(x)) = \\tan\\theta\\cos\\theta = \\frac{x}{\\sqrt{1 + x^2}}$$\n"
            "עבור $x = -\\frac{3}{4}$: $\\frac{-3/4}{\\sqrt{1 + 9/16}} = \\frac{-3/4}{5/4} = -\\frac{3}{5}$."
        ),
        "grading_rubric": "קביעת תחום $\\theta$ וחיוביות $\\cos\\theta$ (35%), נוסחה כללית (40%), הצבה מדויקת $-3/5$ (25%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-03-T2-01",
        "module_id": "BRG-03",
        "atomic_unit_id": "BRG-03-U3",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "גשר לפיזיקה: גזירת וקטור מיקום בקואורדינטות קוטביות",
        "prompt_md": (
            "חלקיק נע במסלול מעגלי ברדיוס קבוע $R$ אך בזווית משתנה $\\theta(t) = \\frac{1}{2}\\alpha t^2$ ($\\alpha > 0$ קבוע).\n"
            "1. בטא את $\\vec{v}(t)$ ואת $\\vec{a}(t)$ בבסיס הקוטבי $(\\hat{r}, \\hat{\\theta})$.\n"
            "2. באיזה רגע $t^*$ יהיו גדלי התאוצה הרדיאלית והמשיקית שווים?"
        ),
        "options_json": None,
        "hints_json": [
            "השתמש ב-$\\dot{\\hat{r}} = \\dot{\\theta}\\hat{\\theta}$ ו-$\\dot{\\hat{\\theta}} = -\\dot{\\theta}\\hat{r}$ כש-$r=R$ קבוע.",
            "השווה $|a_r| = R\\dot{\\theta}^2$ ל-$|a_\\theta| = R\\ddot{\\theta}$.",
        ],
        "official_solution_md": (
            "נתון $r = R$ (לכן $\\dot{r}=\\ddot{r}=0$), $\\dot{\\theta} = \\alpha t$, $\\ddot{\\theta} = \\alpha$.\n"
            "1. $\\vec{v}(t) = R\\dot{\\theta}\\hat{\\theta} = R\\alpha t\\,\\hat{\\theta}$.\n"
            "גזירה שנייה: $\\vec{a}(t) = R\\ddot{\\theta}\\hat{\\theta} + R\\dot{\\theta}(-\\dot{\\theta}\\hat{r}) = (-R\\alpha^2 t^2)\\hat{r} + (R\\alpha)\\hat{\\theta}$.\n"
            "2. שוויון גדלים: $R\\alpha^2 (t^*)^2 = R\\alpha \\implies t^* = \\frac{1}{\\sqrt{\\alpha}}$."
        ),
        "grading_rubric": "ביטוי מהירות (25%), ביטוי תאוצה קוטבי (45%), מציאת $t^* = 1/\\sqrt{\\alpha}$ (30%).",
        "is_gap_filler": False,
    },

    # =========================================================================
    # Course 1 — Algebra 1m1 (01040064)
    # =========================================================================
    {
        "id": "EX-ALG-01-T2-01",
        "module_id": "ALG-01",
        "atomic_unit_id": "ALG-01-U3",
        "tier": 2,
        "exercise_type": "math_calc",
        "title": "שורשי יחידה ומשוואה מרוכבת",
        "prompt_md": "מצא את כל הפתרונות ב-$\\mathbb{C}$ של המשוואה $z^4 + 16 = 0$, וכתוב אותם הן בהצגה קוטבית והן בהצגה אלגברית $a + bi$.",
        "options_json": None,
        "hints_json": [
            "כתוב $-16 = 16\\,\\text{cis}(\\pi + 2\\pi k)$.",
            "הוצא שורש רביעי למודול ולזווית עבור $k = 0, 1, 2, 3$.",
        ],
        "official_solution_md": (
            "$z^4 = 16\\,\\text{cis}(\\pi + 2\\pi k) \\implies z_k = 2\\,\\text{cis}\\left(\\frac{\\pi}{4} + \\frac{\\pi k}{2}\\right)$ לכל $k \\in \\{0,1,2,3\\}$.\n"
            "בהצגה אלגברית (מאחר ש-$\\cos(\\pm\\pi/4) = \\frac{\\sqrt{2}}{2}$):\n"
            "$$z \\in \\{\\sqrt{2} + i\\sqrt{2},\\; -\\sqrt{2} + i\\sqrt{2},\\; -\\sqrt{2} - i\\sqrt{2},\\; \\sqrt{2} - i\\sqrt{2}\\}$$"
        ),
        "grading_rubric": "הצגה קוטבית של $-16$ (25%), כל 4 השורשים הקוטביים (40%), המרה מדויקת ל-$\\pm\\sqrt{2} \\pm i\\sqrt{2}$ (35%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-ALG-03-T2-01",
        "module_id": "ALG-03",
        "atomic_unit_id": "ALG-03-U4",
        "tier": 2,
        "exercise_type": "math_proof",
        "title": "משפט הממדים לסכום תת-מרחבים (גראסמן)",
        "prompt_md": (
            "יהיו $U, W \\subseteq \\mathbb{R}^5$ תת-מרחבים המקיימים $\\dim U = 3$ ו-$\\dim W = 4$.\n"
            "1. מהם הערכים האפשריים של $\\dim(U \\cap W)$?\n"
            "2. האם ייתכן כי $\\mathbb{R}^5 = U \\oplus W$? נמק."
        ),
        "options_json": None,
        "hints_json": [
            "השתמש ב-$\\dim(U+W) = \\dim U + \\dim W - \\dim(U\\cap W)$ ובחסמים $\\dim W \\le \\dim(U+W) \\le 5$.",
        ],
        "official_solution_md": (
            "1. מאחר ש-$W \\subseteq U+W \\subseteq \\mathbb{R}^5$, מתקיים $4 \\le \\dim(U+W) \\le 5$.\n"
            "ממשפט גראסמן: $\\dim(U\\cap W) = \\dim U + \\dim W - \\dim(U+W) = 7 - \\dim(U+W)$.\n"
            "לכן $\\dim(U\\cap W) \\in \\{2, 3\\}$.\n"
            "2. **לא ייתכן**, שכן לסכום ישר נדרש $\\dim(U\\cap W) = 0$, ואילו כאן $\\dim(U\\cap W) \\ge 2$."
        ),
        "grading_rubric": "חסמי $\\dim(U+W)$ (35%), שימוש בגראסמן לקבלת $\\{2,3\\}$ (40%), שלילת סכום ישר (25%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-ALG-05-T2-01",
        "module_id": "ALG-05",
        "atomic_unit_id": "ALG-05-U2",
        "tier": 2,
        "exercise_type": "math_proof",
        "title": "גרעין, תמונה ומשפט הממדים בהעתקה ליניארית",
        "prompt_md": (
            "תהי $T: V \\to V$ העתקה ליניארית ממרחב ממימד סופי $V$ לעצמו המקיימת $T^2 = T$ (הטלה).\n"
            "הוכח כי $V = \\ker(T) \\oplus \\text{Im}(T)$."
        ),
        "options_json": None,
        "hints_json": [
            "כדי להראות $\\ker(T) \\cap \\text{Im}(T) = \\{0\\}$, קח $w = T(u)$ המקיים $T(w)=0$ והפעל $T^2=T$.",
            "הוכח ש-$V = \\ker(T) + \\text{Im}(T)$ בעזרת פירוק מפורש $v = (v - T(v)) + T(v)$ (או בעזרת משפט הממדים!).",
        ],
        "official_solution_md": (
            "**חיתוך טריוויאלי:** יהי $w \\in \\ker(T) \\cap \\text{Im}(T)$. אז $w = T(u)$ עבור $u\\in V$ וכן $T(w) = 0$.\n"
            "לכן $0 = T(w) = T(T(u)) = T^2(u) = T(u) = w$, כלומר $\\ker(T) \\cap \\text{Im}(T) = \\{0\\}$.\n\n"
            "**סכום מלא:** לכל $v \\in V$ נכתוב $v = (v - T(v)) + T(v)$. אכן $T(v) \\in \\text{Im}(T)$, ו-$T(v - T(v)) = T(v) - T^2(v) = 0 \\implies v - T(v) \\in \\ker(T)$.\n"
            "(לחלופין, ממשפט הממדים $\\dim(\\ker T + \\text{Im} T) = \\dim\\ker T + \\dim\\text{Im} T - 0 = \\dim V$). מ.ש.ל."
        ),
        "grading_rubric": "הוכחת חיתוך אפס (50%), הוכחת פרישה/שוויון ממדים (50%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-ALG-07-T3-01",
        "module_id": "ALG-07",
        "atomic_unit_id": "ALG-07-U4",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "[השלמת פער] קיילי-המילטון: ביטוי A⁻¹ ו-A⁴ כפולינום ב-A",
        "prompt_md": (
            "תהי $A = \\begin{pmatrix} 2 & 1 \\\\ 1 & 3 \\end{pmatrix}$.\n"
            "1. חשב את הפולינום האופייני $p_A(\\lambda)$.\n"
            "2. השתמש **במשפט קיילי-המילטון בלבד** (ללא דירוג!) כדי לבטא את $A^{-1}$ ולחשב את $A^4 - 5A^3 + 5A^2 + A$."
        ),
        "options_json": None,
        "hints_json": [
            "למטריצה $2\\times 2$: $p_A(\\lambda) = \\lambda^2 - \\text{tr}(A)\\lambda + \\det(A)$.",
            "הצב $p_A(A) = 0$, בודד את $I$ והכפל ב-$A^{-1}$.",
            "הוצא גורם משותף $A^2$ משלושת האיברים הראשונים ב-$A^4 - 5A^3 + 5A^2 + A$.",
        ],
        "official_solution_md": (
            "1. $\\text{tr}(A) = 5$, $\\det(A) = 6 - 1 = 5$, לכן $p_A(\\lambda) = \\lambda^2 - 5\\lambda + 5$.\n"
            "2. לפי קיילי-המילטון: $A^2 - 5A + 5I = 0$.\n"
            "- **מציאת $A^{-1}$:** $A(5I - A) = 5I \\implies A^{-1} = \\frac{1}{5}(5I - A) = I - \\frac{1}{5}A = \\frac{1}{5}\\begin{pmatrix} 3 & -1 \\\\ -1 & 2 \\end{pmatrix}$.\n"
            "- **חישוב הביטוי:** $A^4 - 5A^3 + 5A^2 + A = A^2\\underbrace{(A^2 - 5A + 5I)}_{0} + A = A = \\begin{pmatrix} 2 & 1 \\\\ 1 & 3 \\end{pmatrix}$."
        ),
        "grading_rubric": "פולינום אופייני (25%), מציאת $A^{-1}$ מקיילי-המילטון (40%), פישוט $A^4-5A^3+5A^2+A = A$ (35%).",
        "is_gap_filler": True,
    },

    # =========================================================================
    # Course 2 — Calculus 1t (01040012)
    # =========================================================================
    {
        "id": "EX-CALC-02-T2-01",
        "module_id": "CALC-02",
        "atomic_unit_id": "CALC-02-U2",
        "tier": 2,
        "exercise_type": "math_proof",
        "title": "הוכחת גבול לפי הגדרת ε-δ (פונקציה ריבועית)",
        "prompt_md": "הוכח ישירות לפי הגדרת קושי ($\\varepsilon$-$\\delta$) כי $$\\lim_{x \\to 3} (x^2 - 2x) = 3$$",
        "options_json": None,
        "hints_json": [
            "פרק לגורמים: $|(x^2 - 2x) - 3| = |x - 3|\\cdot|x + 1|$.",
            "דרוש תחילה $\\delta \\le 1$ כדי לחסום את $|x+1|$ מעל (מ-$|x-3|<1 \\implies 2<x<4 \\implies |x+1|<5$).",
        ],
        "official_solution_md": (
            "יהי $\\varepsilon > 0$. נבחר $\\delta = \\min\\left(1, \\frac{\\varepsilon}{5}\\right) > 0$.\n"
            "עבור כל $x$ המקיים $0 < |x - 3| < \\delta$:\n"
            "ראשית $|x - 3| < 1 \\implies 2 < x < 4 \\implies 3 < x + 1 < 5 \\implies |x + 1| < 5$.\n"
            "לכן:\n"
            "$$|(x^2 - 2x) - 3| = |x - 3|\\cdot|x + 1| < \\frac{\\varepsilon}{5} \\cdot 5 = \\varepsilon$$\n"
            "מ.ש.ל."
        ),
        "grading_rubric": "פירוק לגורמים (25%), חסימת $|x+1|$ דרך $\\delta \\le 1$ (35%), בחירת $\\delta = \\min(1, \\varepsilon/5)$ וסגירת האי-שוויון (40%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-04-T2-01",
        "module_id": "CALC-04",
        "atomic_unit_id": "CALC-04-U4",
        "tier": 2,
        "exercise_type": "math_proof",
        "title": "[השלמת פער] רציפות במ\"ש של √x ושלילת רציפות במ\"ש של x²",
        "prompt_md": (
            "1. הוכח כי $f(x) = \\sqrt{x}$ רציפה במ\"ש בקטע $[0, \\infty)$.\n"
            "2. הוכח כי $g(x) = x^2$ **אינה** רציפה במ\"ש ב-$[0, \\infty)$."
        ),
        "options_json": None,
        "hints_json": [
            "לסעיף 1: השתמש ב-$|\\sqrt{x} - \\sqrt{y}| \\le \\sqrt{|x - y|}$ (או פרק ל-$[0,1]$ ע\"י קנטור ול-$[1,\\infty)$ ע\"י נגזרת חסומה!).",
            "לסעיף 2: בחר שתי סדרות $x_n = n + \\frac{1}{n}$ ו-$y_n = n$.",
        ],
        "official_solution_md": (
            "1. **רציפות במ\"ש של $\\sqrt{x}$:** בקטע $[0, 1]$ הפונקציה רציפה בקטע סגור ולכן רציפה במ\"ש (משפט קנטור). בקטע $[1, \\infty)$ הנגזרת $|f'(x)| = \\frac{1}{2\\sqrt{x}} \\le \\frac{1}{2}$ חסומה ולכן היא ליפשיץ ורציפה במ\"ש. מאיחוד שני קטעים חופפים (בנקודה $1$), $f$ רציפה במ\"ש ב-$[0, \\infty)$.\n"
            "(לחלופין ישירות: $\\delta = \\varepsilon^2$, כי $|\\sqrt{x}-\\sqrt{y}|^2 \\le |\\sqrt{x}-\\sqrt{y}|(\\sqrt{x}+\\sqrt{y}) = |x-y|$).\n\n"
            "2. **שלילת רציפות במ\"ש של $x^2$:** נבחר $x_n = n + \\frac{1}{n}$ ו-$y_n = n$. מתקיים $|x_n - y_n| = \\frac{1}{n} \\to 0$, אולם:\n"
            "$$|g(x_n) - g(y_n)| = \\left(n + \\frac{1}{n}\\right)^2 - n^2 = 2 + \\frac{1}{n^2} > 2 \\not\\to 0$$"
        ),
        "grading_rubric": "הוכחה תקינה ל-$\\sqrt{x}$ (50%), זוג סדרות תקין ושלילה מדויקת ל-$x^2$ (50%).",
        "is_gap_filler": True,
    },
    {
        "id": "EX-CALC-06-T2-01",
        "module_id": "CALC-06",
        "atomic_unit_id": "CALC-06-U3",
        "tier": 2,
        "exercise_type": "math_calc",
        "title": "[השלמת פער] חקירת פונקציה מלאה ואסימפטוטה משופעת",
        "prompt_md": (
            "חקור במלואה את הפונקציה $f(x) = \\frac{x^2 + 1}{x - 1}$:\n"
            "1. תחום הגדרה וכל האסימפטוטות (אנכיות ומשופעות).\n"
            "2. תחומי עלייה/ירידה ונקודות קיצון מקומיות.\n"
            "3. קמירות/קעירות ונקודות פיתול."
        ),
        "options_json": None,
        "hints_json": [
            "חלק פולינומים: $f(x) = x + 1 + \\frac{2}{x-1}$ — זה נותן מיד את האסימפטוטה המשופעת וגם מפשט גזירה!",
        ],
        "official_solution_md": (
            "נכתוב $f(x) = x + 1 + \\frac{2}{x - 1}$.\n"
            "1. **תחום:** $x \\ne 1$. **אסימפטוטה אנכית:** $x = 1$ ($\\lim_{x\\to 1^\\pm} f(x) = \\pm\\infty$). **אסימפטוטה משופעת:** $y = x + 1$ (ב-$\\pm\\infty$ כי $\\frac{2}{x-1}\\to 0$).\n"
            "2. **נגזרת ראשונה:** $f'(x) = 1 - \\frac{2}{(x-1)^2} = 0 \\implies x = 1 \\pm \\sqrt{2}$.\n"
            "- עולה ב-$(-\\infty, 1-\\sqrt{2})$ וב-$(1+\\sqrt{2}, \\infty)$, יורדת ב-$(1-\\sqrt{2}, 1)$ וב-$(1, 1+\\sqrt{2})$.\n"
            "- מקסימום מקומי ב-$x = 1 - \\sqrt{2}$, מינימום מקומי ב-$x = 1 + \\sqrt{2}$.\n"
            "3. **נגזרת שנייה:** $f''(x) = \\frac{4}{(x-1)^3}$ ← קעורה ב-$(-\\infty, 1)$, קמורה ב-$(1, \\infty)$, אין נקודות פיתול (כי $x=1$ מחוץ לתחום)."
        ),
        "grading_rubric": "אסימפטוטות אנכית ומשופעת (35%), נגזרת ראשונה וקיצון (35%), קמירות והסבר שאין פיתול (30%).",
        "is_gap_filler": True,
    },
    {
        "id": "EX-CALC-07-T2-01",
        "module_id": "CALC-07",
        "atomic_unit_id": "CALC-07-U2",
        "tier": 2,
        "exercise_type": "math_calc",
        "title": "גזירת אינטגרל עם גבולות משתנים (המשפט היסודי)",
        "prompt_md": "נתונה $F(x) = \\int_{x^2}^{x^3} \\frac{\\sin(t)}{t}\\,dt$ עבור $x > 0$. חשב את $F'(x)$ ואת הגבול $\\lim_{x \\to 0^+} F'(x)$.",
        "options_json": None,
        "hints_json": [
            "לפי המשפט היסודי וכלל השרשרת: $\\frac{d}{dx}\\int_{a(x)}^{b(x)} g(t)\\,dt = g(b(x))b'(x) - g(a(x))a'(x)$.",
        ],
        "official_solution_md": (
            "1. גזירה לפי המשפט היסודי וכלל השרשרת:\n"
            "$$F'(x) = \\frac{\\sin(x^3)}{x^3}\\cdot 3x^2 - \\frac{\\sin(x^2)}{x^2}\\cdot 2x = \\frac{3\\sin(x^3)}{x} - \\frac{2\\sin(x^2)}{x}$$\n"
            "2. עבור $x \\to 0^+$: $\\frac{3\\sin(x^3)}{x} = 3x^2\\frac{\\sin(x^3)}{x^3} \\to 0$ ו-$\\frac{2\\sin(x^2)}{x} = 2x\\frac{\\sin(x^2)}{x^2} \\to 0$, ולכן $\\lim_{x\\to 0^+} F'(x) = 0$."
        ),
        "grading_rubric": "יישום כלל השרשרת בשני הגבולות (70%), חישוב הגבול $0$ (30%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-09-T3-01",
        "module_id": "CALC-09",
        "atomic_unit_id": "CALC-09-U2",
        "tier": 3,
        "exercise_type": "math_calc",
        "title": "תחום התכנסות מלא של טור חזקות (כולל קצוות)",
        "prompt_md": "מצא את רדיוס ההתכנסות ואת **תחום ההתכנסות המדויק** (כולל בדיקת שתי נקודות הקצה!) של הטור: $$\\sum_{n=1}^{\\infty} \\frac{(x - 2)^n}{n\\cdot 3^n}$$",
        "options_json": None,
        "hints_json": [
            "חשב $R = \\lim_{n\\to\\infty} \\left|\\frac{a_n}{a_{n+1}}\\right|$.",
            "הצב בנפרד $x = 5$ ו-$x = -1$ ובדוק בעזרת הטור ההרמוני ולייבניץ.",
        ],
        "official_solution_md": (
            "1. **רדיוס התכנסות:** $\\left|\\frac{a_n}{a_{n+1}}\\right| = \\frac{(n+1)3^{n+1}}{n\\cdot 3^n} = 3\\left(1 + \\frac{1}{n}\\right) \\to 3 \\implies R = 3$.\n"
            "לכן הטור מתכנס בהחלט עבור $|x - 2| < 3 \\iff x \\in (-1, 5)$.\n"
            "2. **בדיקת קצוות:**\n"
            "- ב-$x = 5$: הטור הוא $\\sum_{n=1}^{\\infty} \\frac{1}{n}$ (הרמוני) ← **מתבדר**.\n"
            "- ב-$x = -1$: הטור הוא $\\sum_{n=1}^{\\infty} \\frac{(-1)^n}{n}$ ← **מתכנס בתנאי** לפי לייבניץ.\n"
            "**תשובה סופית:** תחום ההתכנסות הוא $[-1, 5)$."
        ),
        "grading_rubric": "רדיוס $R=3$ (35%), בדיקת $x=5$ (30%), בדיקת $x=-1$ ורישום $[-1, 5)$ (35%).",
        "is_gap_filler": False,
    },

    # =========================================================================
    # Course 3 — Intro CS C (02340117)
    # =========================================================================
    {
        "id": "EX-CS-02-T1-01",
        "module_id": "CS-02",
        "atomic_unit_id": "CS-02-U3",
        "tier": 1,
        "exercise_type": "c_code",
        "title": "קוד C: אלגוריתם אוקלידס לחישוב GCD",
        "prompt_md": (
            "ממש תוכנית ב-C הקולטת שני מספרים שלמים חיוביים `a` ו-`b` ומדפיסה את המחלק המשותף הגדול ביותר `gcd(a, b)` באמצעות **אלגוריתם אוקלידס** (בזמן $O(\\log(\\min(a,b)))$).\n\n"
            "**קלט:** שני שלמים חיוביים מופרדים ברווח.\n"
            "**פלט:** מספר שלם יחיד וירידת שורה."
        ),
        "options_json": None,
        "hints_json": [
            "כל עוד `b != 0`, בצע `int r = a % b; a = b; b = r;`.",
            "כאשר `b == 0`, התשובה נמצאת במשתנה `a`.",
        ],
        "official_solution_md": "האלגוריתם מחליף בכל צעד `(a, b)` ב-`(b, a % b)` עד ש-`b == 0`, ומחזיר `a` בסיבוכיות $O(\\log(\\min(a,b)))$.",
        "grading_rubric": "קומפילציה נקייה תחת `-Wall -Werror`, מעבר כל מקרי הבדיקה כולל קלטים גדולים ($10^9$).",
        "starter_code": (
            "#include <stdio.h>\n\n"
            "int gcd(int a, int b) {\n"
            "    // TODO: implement Euclid's algorithm\n"
            "    return 0;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int a, b;\n"
            "    if (scanf(\"%d %d\", &a, &b) != 2) return 1;\n"
            "    printf(\"%d\\n\", gcd(a, b));\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n\n"
            "int gcd(int a, int b) {\n"
            "    while (b != 0) {\n"
            "        int r = a % b;\n"
            "        a = b;\n"
            "        b = r;\n"
            "    }\n"
            "    return a;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int a, b;\n"
            "    if (scanf(\"%d %d\", &a, &b) != 2) return 1;\n"
            "    printf(\"%d\\n\", gcd(a, b));\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "48 18\n", "expected_output": "6\n", "is_hidden": False},
            {"input": "17 13\n", "expected_output": "1\n", "is_hidden": False},
            {"input": "100 100\n", "expected_output": "100\n", "is_hidden": False},
            {"input": "1071 462\n", "expected_output": "21\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-05-T2-01",
        "module_id": "CS-05",
        "atomic_unit_id": "CS-05-U2",
        "tier": 2,
        "exercise_type": "c_code",
        "title": "קוד C: מציאת מינימום ומקסימום ומחיקה במקום עם מצביעים",
        "prompt_md": (
            "כתוב פונקציה `void reverse_range(int *arr, int l, int r)` שהופכת במקום (In-Place) את תת-המערך באינדקסים `[l..r]` באמצעות **אריתמטיקת מצביעים בלבד** (בלי סוגריים מרובעים `[]` בתוך הפונקציה!).\n"
            "התוכנית תקלוט `n`, אחר כך `n` שלמים, ותדפיס את המערך הפוך כולו."
        ),
        "options_json": None,
        "hints_json": [
            "אתחל `int *p = arr + l;` ו-`int *q = arr + r;`.",
            "כל עוד `p < q`, החלף `*p` ו-`*q` וקדם `p++`, `q--`.",
        ],
        "official_solution_md": "שני מצביעים נעים משני הקצוות למרכז בזמן $O(n)$ ובמקום עזר $O(1)$.",
        "grading_rubric": "שימוש נקי במצביעים, עמידה ב-`n=1` ובמערכים זוגיים ואי-זוגיים.",
        "starter_code": (
            "#include <stdio.h>\n"
            "#include <stdlib.h>\n\n"
            "void reverse_range(int *arr, int l, int r) {\n"
            "    // TODO: reverse arr[l..r] using pointer arithmetic\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n;\n"
            "    if (scanf(\"%d\", &n) != 1 || n <= 0) return 0;\n"
            "    int *a = malloc((size_t)n * sizeof(int));\n"
            "    if (!a) return 1;\n"
            "    for (int i = 0; i < n; i++) scanf(\"%d\", a + i);\n"
            "    reverse_range(a, 0, n - 1);\n"
            "    for (int i = 0; i < n; i++) printf(\"%d%c\", a[i], i + 1 == n ? '\\n' : ' ');\n"
            "    free(a);\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n"
            "#include <stdlib.h>\n\n"
            "void reverse_range(int *arr, int l, int r) {\n"
            "    int *p = arr + l;\n"
            "    int *q = arr + r;\n"
            "    while (p < q) {\n"
            "        int tmp = *p;\n"
            "        *p++ = *q;\n"
            "        *q-- = tmp;\n"
            "    }\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n;\n"
            "    if (scanf(\"%d\", &n) != 1 || n <= 0) return 0;\n"
            "    int *a = malloc((size_t)n * sizeof(int));\n"
            "    if (!a) return 1;\n"
            "    for (int i = 0; i < n; i++) scanf(\"%d\", a + i);\n"
            "    reverse_range(a, 0, n - 1);\n"
            "    for (int i = 0; i < n; i++) printf(\"%d%c\", a[i], i + 1 == n ? '\\n' : ' ');\n"
            "    free(a);\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "5\n1 2 3 4 5\n", "expected_output": "5 4 3 2 1\n", "is_hidden": False},
            {"input": "4\n10 20 30 40\n", "expected_output": "40 30 20 10\n", "is_hidden": False},
            {"input": "1\n99\n", "expected_output": "99\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-07-T2-01",
        "module_id": "CS-07",
        "atomic_unit_id": "CS-07-U2",
        "tier": 2,
        "exercise_type": "c_code",
        "title": "קוד C: חיפוש בינארי — מופע ראשון במערך ממוין עם כפילויות",
        "prompt_md": (
            "נתון מערך ממוין בסדר לא-יורד (ייתכנו כפילויות!) וערך `target`.\n"
            "ממש `int first_occurrence(const int *a, int n, int target)` המחזירה את האינדקס **הראשון** שבו מופיע `target` (או `-1` אם אינו קיים) בזמן **$O(\\log n)$**."
        ),
        "options_json": None,
        "hints_json": [
            "כשמוצאים `a[mid] == target`, לא עוצרים מיד! שומרים `ans = mid;` וממשיכים לחפש משמאל (`hi = mid - 1`).",
        ],
        "official_solution_md": "שומרים את המופע השמאלי ביותר שנמצא וממשיכים לכווץ את הגבול העליון עד ש-`lo > hi`, בזמן $O(\\log n)$ ובמקום $O(1)$.",
        "grading_rubric": "זמן $O(\\log n)$, טיפול נכון בכפילויות, ערך שלא קיים ומקרה קצה `n=1`.",
        "starter_code": (
            "#include <stdio.h>\n"
            "#include <stdlib.h>\n\n"
            "int first_occurrence(const int *a, int n, int target) {\n"
            "    // TODO: O(log n) binary search for first occurrence\n"
            "    return -1;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n, target;\n"
            "    if (scanf(\"%d %d\", &n, &target) != 2) return 1;\n"
            "    int *a = malloc((size_t)(n > 0 ? n : 1) * sizeof(int));\n"
            "    for (int i = 0; i < n; i++) scanf(\"%d\", &a[i]);\n"
            "    printf(\"%d\\n\", first_occurrence(a, n, target));\n"
            "    free(a);\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n"
            "#include <stdlib.h>\n\n"
            "int first_occurrence(const int *a, int n, int target) {\n"
            "    int lo = 0, hi = n - 1, ans = -1;\n"
            "    while (lo <= hi) {\n"
            "        int mid = lo + (hi - lo) / 2;\n"
            "        if (a[mid] == target) {\n"
            "            ans = mid;\n"
            "            hi = mid - 1;\n"
            "        } else if (a[mid] < target) {\n"
            "            lo = mid + 1;\n"
            "        } else {\n"
            "            hi = mid - 1;\n"
            "        }\n"
            "    }\n"
            "    return ans;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n, target;\n"
            "    if (scanf(\"%d %d\", &n, &target) != 2) return 1;\n"
            "    int *a = malloc((size_t)(n > 0 ? n : 1) * sizeof(int));\n"
            "    for (int i = 0; i < n; i++) scanf(\"%d\", &a[i]);\n"
            "    printf(\"%d\\n\", first_occurrence(a, n, target));\n"
            "    free(a);\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "7 5\n1 2 5 5 5 8 9\n", "expected_output": "2\n", "is_hidden": False},
            {"input": "5 4\n1 2 3 5 6\n", "expected_output": "-1\n", "is_hidden": False},
            {"input": "4 7\n7 7 7 7\n", "expected_output": "0\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-10-T3-01",
        "module_id": "CS-10",
        "atomic_unit_id": "CS-10-U1",
        "tier": 3,
        "exercise_type": "c_code",
        "title": "קוד C (רמת מבחן): Subset Sum רקורסיבי עם Backtracking",
        "prompt_md": (
            "נתון מערך של `n` מספרים חיוביים ומספר מטרה `target`.\n"
            "ממש פונקציה רקורסיבית `int count_subsets(const int *a, int n, int target)` המחזירה את **מספר תתי-הקבוצות** שסכום איבריהן שווה בדיוק ל-`target`."
        ),
        "options_json": None,
        "hints_json": [
            "בסיס 1: אם `target == 0` מצאנו תת-קבוצה חוקית אחת → החזר `1`.",
            "בסיס 2 (כולל גיזום): אם `n == 0 || target < 0` → החזר `0`.",
            "בצעד הרקורסיבי: סכום האפשרויות לקחת את `a[0]` + האפשרויות לדלג עליו.",
        ],
        "official_solution_md": "עץ החלטות בינארי עם גיזום כשהסכום הנותר שלילי.",
        "grading_rubric": "רקורסיה נקייה ללא משתנים גלובליים, תנאי עצירה תקינים ומעבר כל מקרי הבדיקה.",
        "starter_code": (
            "#include <stdio.h>\n\n"
            "int count_subsets(const int *a, int n, int target) {\n"
            "    // TODO: recursive backtracking\n"
            "    return 0;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n, target, a[32];\n"
            "    if (scanf(\"%d %d\", &n, &target) != 2) return 1;\n"
            "    for (int i = 0; i < n; i++) scanf(\"%d\", &a[i]);\n"
            "    printf(\"%d\\n\", count_subsets(a, n, target));\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n\n"
            "int count_subsets(const int *a, int n, int target) {\n"
            "    if (target == 0) return 1;\n"
            "    if (n == 0 || target < 0) return 0;\n"
            "    return count_subsets(a + 1, n - 1, target - a[0])\n"
            "         + count_subsets(a + 1, n - 1, target);\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n, target, a[32];\n"
            "    if (scanf(\"%d %d\", &n, &target) != 2) return 1;\n"
            "    for (int i = 0; i < n; i++) scanf(\"%d\", &a[i]);\n"
            "    printf(\"%d\\n\", count_subsets(a, n, target));\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "4 5\n1 2 3 4\n", "expected_output": "2\n", "is_hidden": False},
            {"input": "5 10\n2 3 5 6 8\n", "expected_output": "2\n", "is_hidden": False},
            {"input": "6 10\n2 3 4 5 6 8\n", "expected_output": "3\n", "is_hidden": True},
            {"input": "3 0\n1 2 3\n", "expected_output": "1\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-11-T2-01",
        "module_id": "CS-11",
        "atomic_unit_id": "CS-11-U2",
        "tier": 2,
        "exercise_type": "c_code",
        "title": "[השלמת פער] רשימה מקושרת: בנייה, סכימה ושחרור ללא דליפות",
        "prompt_md": (
            "הגדר `typedef struct Node { int val; struct Node *next; } Node;`.\n"
            "ממש `push_front`, `sum_list` ו-`free_list`, קלוט `n` שלמים לתוך הרשימה, הדפס את סכומם ושחרר את כל הצמתים ללא דליפת זיכרון."
        ),
        "options_json": None,
        "hints_json": [
            "ב-`free_list`: שמור `Node *next = head->next;` לפני `free(head);`.",
        ],
        "official_solution_md": "מימוש סטנדרטי של צומת רשימה מקושרת עם הקצאה דינמית ושחרור סדרתי בטוח.",
        "grading_rubric": "אין דליפות זיכרון, טיפול תקין ב-`n=0` ובערכים שליליים.",
        "starter_code": (
            "#include <stdio.h>\n"
            "#include <stdlib.h>\n\n"
            "typedef struct Node {\n"
            "    int val;\n"
            "    struct Node *next;\n"
            "} Node;\n\n"
            "Node *push_front(Node *head, int val) {\n"
            "    // TODO\n"
            "    return head;\n"
            "}\n\n"
            "int sum_list(const Node *head) {\n"
            "    // TODO\n"
            "    return 0;\n"
            "}\n\n"
            "void free_list(Node *head) {\n"
            "    // TODO\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n, x;\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    Node *head = NULL;\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        scanf(\"%d\", &x);\n"
            "        head = push_front(head, x);\n"
            "    }\n"
            "    printf(\"%d\\n\", sum_list(head));\n"
            "    free_list(head);\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n"
            "#include <stdlib.h>\n\n"
            "typedef struct Node {\n"
            "    int val;\n"
            "    struct Node *next;\n"
            "} Node;\n\n"
            "Node *push_front(Node *head, int val) {\n"
            "    Node *node = malloc(sizeof(Node));\n"
            "    if (!node) return head;\n"
            "    node->val = val;\n"
            "    node->next = head;\n"
            "    return node;\n"
            "}\n\n"
            "int sum_list(const Node *head) {\n"
            "    int sum = 0;\n"
            "    for (const Node *p = head; p != NULL; p = p->next) sum += p->val;\n"
            "    return sum;\n"
            "}\n\n"
            "void free_list(Node *head) {\n"
            "    while (head) {\n"
            "        Node *next = head->next;\n"
            "        free(head);\n"
            "        head = next;\n"
            "    }\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n, x;\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    Node *head = NULL;\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        scanf(\"%d\", &x);\n"
            "        head = push_front(head, x);\n"
            "    }\n"
            "    printf(\"%d\\n\", sum_list(head));\n"
            "    free_list(head);\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "4\n10 -3 5 8\n", "expected_output": "20\n", "is_hidden": False},
            {"input": "0\n", "expected_output": "0\n", "is_hidden": False},
            {"input": "1\n-42\n", "expected_output": "-42\n", "is_hidden": False},
            {"input": "5\n100 200 -50 -25 75\n", "expected_output": "300\n", "is_hidden": True},
        ],
        "is_gap_filler": True,
    },

    # =========================================================================
    # Course 4 — Physics 1m (01140071)
    # =========================================================================
    {
        "id": "EX-PHYS-04-T2-01",
        "module_id": "PHYS-04",
        "atomic_unit_id": "PHYS-04-U2",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "מערכת מסתובבת (1מ'): חרוז על חישוק מסתובב",
        "prompt_md": (
            "חישוק אנכי חלק ברדיוס $R$ מסתובב סביב קוטרו האנכי במהירות זוויתית קבועה $\\omega$. חרוז שמסתו $m$ מושחל על החישוק (זווית $\\theta$ נמדדת מהתחתית).\n"
            "1. מצא את זווית שיווי המשקל $\\theta_0 \\in (0, \\pi/2)$ בתלות ב-$\\omega$, ואת המהירות הזוויתית הקריטית $\\omega_c$ שמתחת לה $\\theta_0 = 0$ היא היחידה.\n"
            "2. הסבר מדוע כוח קוריוליס מתאפס בשיווי משקל."
        ),
        "options_json": None,
        "hints_json": [
            "במערכת המסתובבת, רדיוס הסיבוב של החרוז הוא $r_\\perp = R\\sin\\theta$, ולכן $F_{\\text{cf}} = m\\omega^2 R\\sin\\theta$ אופקית החוצה.",
            "הטל כוחות בכיוון משיקי לחישוק: $m\\omega^2 R\\sin\\theta\\cos\\theta = mg\\sin\\theta$.",
        ],
        "official_solution_md": (
            "1. במערכת המסתובבת, בשיווי משקל $\\vec{v}' = 0$ ולכן $\\vec{F}_{\\text{cor}} = -2m\\vec{\\omega}\\times\\vec{v}' = 0$.\n"
            "שקול כוחות בכיוון המשיק לחישוק: $m\\omega^2 (R\\sin\\theta)\\cos\\theta - mg\\sin\\theta = 0$.\n"
            "- פתרון טריוויאלי: $\\sin\\theta = 0 \\implies \\theta = 0$ (או $\\pi$).\n"
            "- פתרון לא טריוויאלי: $\\cos\\theta_0 = \\frac{g}{\\omega^2 R}$, שקיים רק כאשר $\\omega > \\omega_c = \\sqrt{\\frac{g}{R}}$!\n"
            "2. כוח קוריוליס פרופורציוני ל-$\\vec{v}'$ ולכן במנוחה יחסית לחישוק הוא אפס."
        ),
        "grading_rubric": "רדיוס $R\\sin\\theta$ וכוח צנטריפוגלי (30%), משוואה משיקית ומציאת $\\cos\\theta_0$ (40%), $\\omega_c = \\sqrt{g/R}$ ונימוק קוריוליס (30%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-06-T2-01",
        "module_id": "PHYS-06",
        "atomic_unit_id": "PHYS-06-U3",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "מסה משתנה (1מ'): שרשרת נופלת על משקל",
        "prompt_md": (
            "שרשרת אחידה במסה $M$ ובאורך $L$ מוחזקת אנכית כך שקצה התחתון נוגע במשטח מאזניים, ומשוחררת ממנוחה ב-$t=0$.\n"
            "הראה כי ברגע שבו אורך $x$ מהשרשרת כבר נח על המאזניים, הכוח שמורים המאזניים הוא **$3\\frac{M}{L}gx$** (פי 3 ממשקל החלק שנח!)."
        ),
        "options_json": None,
        "hints_json": [
            "המאזניים מפעילים כוח משני מקורות: (1) משקל החלק שנח $\\lambda x g$, ו-(2) בלימת המסה הפוגעת $\\dot{m}v$ כאשר $\\dot{m} = \\lambda v$ ו-$v^2 = 2gx$.",
        ],
        "official_solution_md": (
            "נסמן $\\lambda = \\frac{M}{L}$. חלק השרשרת שטרם פגע נופל נפילה חופשית, ולכן ברגע שפוגע חלק שירד מרחק $x$, מהירותו $v = \\sqrt{2gx}$.\n"
            "- קצב הגעת המסה למשטח: $\\dot{m} = \\lambda v$.\n"
            "- הכוח הנדרש לעצירת המסה הפוגעת: $F_{\\text{impact}} = \\dot{m}v = \\lambda v^2 = \\lambda(2gx) = 2\\lambda g x$.\n"
            "- משקל החלק שכבר נח על המאזניים: $W_{\\text{rest}} = \\lambda x g$.\n"
            "סך הקריאה של המאזניים: $N = W_{\\text{rest}} + F_{\\text{impact}} = \\lambda gx + 2\\lambda gx = 3\\frac{M}{L}gx$."
        ),
        "grading_rubric": "מהירות פגיעה $\\sqrt{2gx}$ (25%), חישוב $\\dot{m}v = 2\\lambda gx$ (45%), סכימה עם משקל נח לקבלת $3\\lambda gx$ (30%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-07-T3-01",
        "module_id": "PHYS-07",
        "atomic_unit_id": "PHYS-07-U4",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "גוף צפיד (1מ'): יו-יו נופל עם חוט כרוך",
        "prompt_md": (
            "דסקה אחידה $(M, R, I_{\\text{cm}} = \\frac{1}{2}MR^2)$ משוחררת ממנוחה כשחוט חסר מסה כרוך סביב היקפה וקשור לתקרה.\n"
            "1. מצא את תאוצת מרכז המסה $a$ ואת המתיחות בחוט $T$.\n"
            "2. מצא את מהירות מרכז המסה לאחר ירידה של גובה $h$ גם באמצעות שימור אנרגיה, וודא התאמה."
        ),
        "options_json": None,
        "hints_json": [
            "תנאי אי-החלקה של החוט: $a = \\alpha R$.",
            "רשום משוואת כוחות ($Mg - T = Ma$) ומשוואת מומנטים סביב CM ($TR = I_{\\text{cm}}\\alpha$).",
        ],
        "official_solution_md": (
            "1. משוואת כוחות: $Mg - T = Ma$. משוואת מומנטים סביב CM: $TR = \\frac{1}{2}MR^2 \\cdot \\frac{a}{R} \\implies T = \\frac{1}{2}Ma$.\n"
            "הצבה: $Mg = \\frac{3}{2}Ma \\implies a = \\frac{2}{3}g$, $T = \\frac{1}{3}Mg$.\n"
            "2. משימור אנרגיה: $Mgh = \\frac{1}{2}Mv^2 + \\frac{1}{2}\\left(\\frac{1}{2}MR^2\\right)\\left(\\frac{v}{R}\\right)^2 = \\frac{3}{4}Mv^2 \\implies v = \\sqrt{\\frac{4}{3}gh}$.\n"
            "בדיקה מקינמטיקה: $v^2 = 2ah = 2\\left(\\frac{2}{3}g\\right)h = \\frac{4}{3}gh$ ✓."
        ),
        "grading_rubric": "משוואות כוחות ומומנטים + אילוץ (50%), תוצאות $a, T$ (25%), אימות אנרגטי (25%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-08-T2-01",
        "module_id": "PHYS-08",
        "atomic_unit_id": "PHYS-08-U3",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "כבידה וקפלר: מעבר הוהמן (Hohmann Transfer) ממסלול מעגלי לאליפטי",
        "prompt_md": (
            "לוויין במסה $m$ נע במסלול מעגלי ברדיוס $R$ סביב כוכב לכת $(M)$. בנקודה $P$ מופעל דחף רגעי המגדיל את מהירותו כך שמגיע לאפוגיאה במרחק $3R$.\n"
            "1. מהו חצי הציר הגדול $a$ של המסלול האליפטי?\n"
            "2. מצא את מהירות הלוויין $v_P$ מיד לאחר הדחף ואת מהירותו $v_A$ באפוגיאה."
        ),
        "options_json": None,
        "hints_json": [
            "הציר הגדול הוא $2a = r_p + r_a = R + 3R$.",
            "השתמש ב-$E = -\\frac{GMm}{2a} = \\frac{1}{2}mv_P^2 - \\frac{GMm}{R}$ ובשימור $L$: $R v_P = 3R v_A$.",
        ],
        "official_solution_md": (
            "1. $2a = R + 3R = 4R \\implies a = 2R$.\n"
            "2. אנרגיית המסלול האליפטי: $E = -\\frac{GMm}{2a} = -\\frac{GMm}{4R}$.\n"
            "בנקודה $P$: $\\frac{1}{2}mv_P^2 - \\frac{GMm}{R} = -\\frac{GMm}{4R} \\implies \\frac{1}{2}v_P^2 = \\frac{3GM}{4R} \\implies v_P = \\sqrt{\\frac{3GM}{2R}}$.\n"
            "משימור תנע זוויתי: $v_A = \\frac{R}{3R}v_P = \\frac{1}{3}\\sqrt{\\frac{3GM}{2R}} = \\sqrt{\\frac{GM}{6R}}$."
        ),
        "grading_rubric": "חישוב $a = 2R$ (20%), אנרגיה ומציאת $v_P$ (50%), שימור $L$ ומציאת $v_A$ (30%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-09-T2-01",
        "module_id": "PHYS-09",
        "atomic_unit_id": "PHYS-09-U3",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "[השלמת פער] מתנד מאולץ מרוסן: תהודה וגורם איכות Q",
        "prompt_md": (
            "מתנד הרמוני בעל $m = 2\\text{ kg}$, $k = 200\\text{ N/m}$ ומקדם ריסון $b = 4\\text{ N}\\cdot\\text{s/m}$ מאולץ ע\"י כוח חיצוני $F(t) = 40\\cos(\\omega t)\\text{ N}$.\n"
            "1. חשב את $\\omega_0$, $\\gamma$ וגורם האיכות $Q$.\n"
            "2. מצא את אמפליטודת המצב המתמיד ב-$\\omega = \\omega_0$ ואת ההספק הממוצע המושקע בתהודה."
        ),
        "options_json": None,
        "hints_json": [
            "$\\omega_0 = \\sqrt{k/m}$, $2\\gamma = b/m$, $Q = \\frac{\\omega_0}{2\\gamma}$.",
            "בתהודה $\\omega = \\omega_0$, הפרש הפאזה הוא $\\pi/2$ (המהירות בפאזה עם הכוח!) ו-$A(\\omega_0) = \\frac{F_0/m}{2\\gamma\\omega_0}$.",
        ],
        "official_solution_md": (
            "1. $\\omega_0 = \\sqrt{\\frac{200}{2}} = 10\\text{ rad/s}$, $\\gamma = \\frac{b}{2m} = \\frac{4}{4} = 1\\text{ s}^{-1}$, ו-$Q = \\frac{\\omega_0}{2\\gamma} = 5$.\n"
            "2. ב-$\\omega = \\omega_0$: $A(\\omega_0) = \\frac{F_0/m}{2\\gamma\\omega_0} = \\frac{40/2}{2\\cdot 1\\cdot 10} = 1\\text{ m}$ (פי $Q=5$ מההסטה הסטטית $F_0/k = 0.2\\text{ m}$!).\n"
            "הספק ממוצע בתהודה: $\\langle P \\rangle = \\frac{1}{2} F_0 v_{\\max} = \\frac{1}{2} F_0 (\\omega_0 A) = \\frac{1}{2} \\cdot 40 \\cdot 10 \\cdot 1 = 200\\text{ W}$."
        ),
        "grading_rubric": "חישוב $\\omega_0, \\gamma, Q$ (40%), אמפליטודה בתהודה (35%), הספק ממוצע (25%).",
        "is_gap_filler": True,
    },
    {
        "id": "EX-PHYS-10-T1-01",
        "module_id": "PHYS-10",
        "atomic_unit_id": "PHYS-10-U2",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "יחסות פרטית: אינווריאנט המרחב-זמן וסיבתיות",
        "prompt_md": (
            "במערכת $S$, מאורע $A$ מתרחש ב-$(x=0, t=0)$ ומאורע $B$ ב-$(x = 5\\text{ ls}, t = 3\\text{ s})$ (כאשר $\\text{ls}$ היא שניית-אור).\n"
            "האם קיימת מערכת אינרציאלית $S'$ שבה מאורע $B$ קודם למאורע $A$ ($t'_B < t'_A$)?"
        ),
        "options_json": [
            {"id": "A", "label": "כן — המרווח הוא דמוי-מרחב ($(\\Delta s)^2 < 0$), ולכן אין קשר סיבתי וסדר הזמנים תלוי במערכת", "is_correct": True},
            {"id": "B", "label": "לא — מאחר ש-$t_B > t_A$ במערכת $S$, סדר הזמנים נשמר בכל מערכת אינרציאלית", "is_correct": False},
            {"id": "C", "label": "כן — אך רק במערכת הנעה במהירות גבוהה מ-$c$", "is_correct": False},
            {"id": "D", "label": "לא — ניתן להפוך אותם לבו-זמניים אך לא להפוך את הסדר", "is_correct": False},
        ],
        "hints_json": [
            "חשב $(\\Delta s)^2 = (c\\Delta t)^2 - (\\Delta x)^2 = 3^2 - 5^2 = -16 < 0$.",
            "הצב בטרנספורמציית לורנץ $t'_B = \\gamma(3 - 5\\beta)$ — עבור $\\beta > 0.6$ מתקבל $t'_B < 0$!",
        ],
        "official_solution_md": (
            "התשובה הנכונה היא **A**.\n"
            "$(\\Delta s)^2 = (c\\Delta t)^2 - (\\Delta x)^2 = 9 - 25 = -16 < 0$ (מרווח **דמוי-מרחב** — אפילו אור לא מספיק לעבור מ-$A$ ל-$B$).\n"
            "עבור כל מערכת הנעה בכיוון $+x$ במהירות $v > \\frac{3}{5}c = 0.6c$ מתקבל $t'_B = \\gamma(t_B - v x_B/c^2) < 0 = t'_A$."
        ),
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-11-T3-01",
        "module_id": "PHYS-11",
        "atomic_unit_id": "PHYS-11-U4",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "דינמיקה יחסותית (1מ'): אנרגיית סף ליצירת פאיון ניטרלי (π⁰)",
        "prompt_md": (
            "פוטון בעל אנרגיה $E_\\gamma$ פוגע בפרוטון במנוחה (מסה $M$) ויוצר פאיון ניטרלי (מסה $m$): $$\\gamma + p \\to p + \\pi^0$$\n"
            "הוכח באמצעות **אינווריאנטיות המסה** כי אנרגיית הסף של הפוטון היא: $$E_{\\gamma,\\text{th}} = mc^2\\left(1 + \\frac{m}{2M}\\right)$$"
        ),
        "options_json": None,
        "hints_json": [
            "לפני ההתנגשות במעבדה: $E_{\\text{tot}} = E_\\gamma + Mc^2$ ו-$P_{\\text{tot}}c = E_\\gamma$ (כי לפוטון $pc = E_\\gamma$).",
            "בסף במערכת CM: $E^*_{\\text{tot}} = (M + m)c^2$ ו-$P^*_{\\text{tot}} = 0$.",
        ],
        "official_solution_md": (
            "נשווה את האינווריאנט $E_{\\text{tot}}^2 - (P_{\\text{tot}}c)^2$ בין מערכת המעבדה (לפני) ל-CM (אחרי, בסף):\n"
            "$$(E_\\gamma + Mc^2)^2 - E_\\gamma^2 = (M + m)^2 c^4$$\n"
            "נפתח סוגריים ($E_\\gamma^2$ מצטמצם!):\n"
            "$$2 E_\\gamma Mc^2 + M^2 c^4 = M^2 c^4 + 2Mm c^4 + m^2 c^4$$\n"
            "נחלק ב-$2Mc^2$:\n"
            "$$E_{\\gamma,\\text{th}} = mc^2 + \\frac{m^2 c^2}{2M} = mc^2\\left(1 + \\frac{m}{2M}\\right)$$ מ.ש.ל."
        ),
        "grading_rubric": "רישום $E_{\\text{tot}}, P_{\\text{tot}}$ במעבדה (35%), רישום אינווריאנט סף ב-CM (35%), פיתוח אלגברי מלא (30%).",
        "is_gap_filler": False,
    },
]

DEFAULT_USER_STATE = {
    "user_key": "default_learner",
    "last_course_id": "00000001",
    "last_module_id": "BRG-01",
    "last_atomic_unit_id": "BRG-01-U1",
    "last_active_tab": "theory",
    "video_id": None,
    "video_timestamp_seconds": 0,
    "draft_answer_md": "",
    "draft_c_code": "",
    "learning_mode": "guided_queue",
}
