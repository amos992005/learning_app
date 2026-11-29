"""
Sprint 4 Exercise Expansion — Layer 0 Bridge (BRG-01..03) & Algebra 1M1 (ALG-01..07).
Completes 100% Tier 1 / Tier 2 / Tier 3 coverage across all 10 modules (with extra depth
on gap-filler ALG-07-U4 Cayley-Hamilton & diagonalization).
Existing starter IDs in starter_exercises.py are preserved intact.
"""

EXERCISES_BRG_ALG = [
    # =========================================================================
    # BRG-01 (existing: T1-01, T2-02) -> add T3-01
    # =========================================================================
    {
        "id": "EX-BRG-01-T3-01",
        "module_id": "BRG-01",
        "atomic_unit_id": "BRG-01-U3",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: הוכחה בשלילה לאי-רציונליות של $\\sqrt{3}$ ושימוש באינדוקציה שלמה",
        "prompt_md": (
            "1. הוכח בדרך השלילה כי $\\sqrt{3} \\notin \\mathbb{Q}$.\n"
            "2. נתונה סדרה המקיימת $a_1 = 1,\\; a_2 = 3$ ו-$a_n = 2a_{n-1} - a_{n-2}$ לכל $n \\ge 3$. "
            "הוכח באינדוקציה שלמה (חזקה) כי $a_n = 2n - 1$ לכל $n \\in \\mathbb{N}$."
        ),
        "hints_json": [
            "בחלק 1: הנח $\\sqrt{3} = p/q$ בשבר מצומצם ($\\gcd(p,q)=1$) והראה שאם $3 \\mid p^2$ אז $3 \\mid p$.",
            "בחלק 2: בדוק שני מקרי בסיס ($n=1, n=2$) משום שנוסחת הנסיגה תלויה בשני איברים קודמים.",
        ],
        "official_solution_md": (
            "**חלק 1 (שלילה):** נניח בשלילה כי $\\sqrt{3} = \\frac{p}{q}$ כאשר $p,q \\in \\mathbb{Z},\\; q \\ne 0$ ו-$\\gcd(p,q) = 1$. "
            "נעלה בריבוע: $p^2 = 3q^2$, ולכן $3 \\mid p^2$. מאחר ש-$3$ ראשוני, $3 \\mid p$, כלומר $p = 3k$. "
            "הצבה נותנת $9k^2 = 3q^2 \\implies q^2 = 3k^2 \\implies 3 \\mid q$. זו סתירה להנחת הצמצום $\\gcd(p,q)=1$. לכן $\\sqrt{3} \\notin \\mathbb{Q}$.\n\n"
            "**חלק 2 (אינדוקציה שלמה):**\n"
            "- **בסיס:** עבור $n=1$: $2(1)-1=1=a_1$; עבור $n=2$: $2(2)-1=3=a_2$.\n"
            "- **הנחת אינדוקציה שלמה:** נניח כי לכל $1 \\le k < n$ (עבור $n \\ge 3$) מתקיים $a_k = 2k - 1$.\n"
            "- **צעד:** $a_n = 2a_{n-1} - a_{n-2} = 2(2(n-1)-1) - (2(n-2)-1) = (4n-6) - (2n-5) = 2n - 1$. מש\"ל."
        ),
        "grading_rubric": "הנחת שבר מצומצם וסתירת התחלקות ב-3 (50%), שני מקרי בסיס n=1,2 (20%), הנחת אינדוקציה שלמה וצעד אלגברי מדויק (30%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # BRG-02 (existing: T1-01) -> add T2-01, T3-01
    # =========================================================================
    {
        "id": "EX-BRG-02-T2-01",
        "module_id": "BRG-02",
        "atomic_unit_id": "BRG-02-U1",
        "tier": 2,
        "exercise_type": "math_calc",
        "title": "פתרון אי-שוויון עם ערכים מוחלטים ושורש ממשי",
        "prompt_md": (
            "מצא את כל ערכי $x \\in \\mathbb{R}$ המקיימים את האי-שוויון:\n"
            "$$|2x - 1| - |x + 2| < 3$$\n"
            "הצג את הפתרון כאיחוד של קטעים."
        ),
        "hints_json": [
            "חלק את הישר הממשי ל-3 תחומים לפי נקודות האיפוס $x = -2$ ו-$x = \\frac{1}{2}$.",
            "בדוק את החיתוך של תנאי כל תחום עם הפתרון שהתקבל באותו תחום.",
        ],
        "official_solution_md": (
            "נקודות איפוס: $x = -2,\\; x = \\frac{1}{2}$.\n"
            "1. **תחום $x < -2$:** $-(2x-1) - (-(x+2)) = -x + 3 < 3 \\implies x > 0$. אין חיתוך עם $x < -2$ ($\\emptyset$).\n"
            "2. **תחום $-2 \\le x < \\frac{1}{2}$:** $-(2x-1) - (x+2) = -3x - 1 < 3 \\implies -3x < 4 \\implies x > -\\frac{4}{3}$. חיתוך: $(-\\frac{4}{3}, \\frac{1}{2})$.\n"
            "3. **תחום $x \\ge \\frac{1}{2}$:** $(2x-1) - (x+2) = x - 3 < 3 \\implies x < 6$. חיתוך: $[\\frac{1}{2}, 6)$.\n\n"
            "**איחוד התחומים:** $x \\in \\left(-\\frac{4}{3}, 6\\right)$."
        ),
        "grading_rubric": "חלוקה ל-3 תחומים לפי נקודות איפוס (30%), פתרון וחיתוך נכון בכל תחום (45%), איחוד סופי $(-4/3, 6)$ (25%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-02-T3-01",
        "module_id": "BRG-02",
        "atomic_unit_id": "BRG-02-U3",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: זהות טריגונומטרית ומעבר לייצוג פרמטרי $t = \\tan(\\theta/2)$",
        "prompt_md": (
            "יהי $\\theta \\in (-\\pi, \\pi)$ ונסמן $t = \\tan\\left(\\frac{\\theta}{2}\\right)$.\n"
            "1. הוכח את זהויות ויירשטראס: $\\sin\\theta = \\frac{2t}{1+t^2}$ ו-$\\cos\\theta = \\frac{1-t^2}{1+t^2}$.\n"
            "2. השתמש בהן לפתרון המשוואה $3\\sin\\theta + 4\\cos\\theta = 5$ בקטע $(-\\pi, \\pi)$."
        ),
        "hints_json": [
            "השתמש ב-$\\sin\\theta = 2\\sin(\\theta/2)\\cos(\\theta/2)$ וחלק ב-$1 = \\sin^2(\\theta/2) + \\cos^2(\\theta/2)$.",
            "הצב את הביטויים במשוואה וראה שמתקבלת משוואה ריבועית עם שורש כפול ב-$t$.",
        ],
        "official_solution_md": (
            "1. נכתוב $\\sin\\theta = \\frac{2\\sin(\\theta/2)\\cos(\\theta/2)}{\\cos^2(\\theta/2)+\\sin^2(\\theta/2)}$. חלוקת מונה ומכנה ב-$\\cos^2(\\theta/2) \\ne 0$ נותנת $\\sin\\theta = \\frac{2t}{1+t^2}$.\n"
            "בדומה, $\\cos\\theta = \\frac{\\cos^2(\\theta/2)-\\sin^2(\\theta/2)}{\\cos^2(\\theta/2)+\\sin^2(\\theta/2)} = \\frac{1-t^2}{1+t^2}$.\n"
            "2. הצבה במשוואה: $3\\cdot\\frac{2t}{1+t^2} + 4\\cdot\\frac{1-t^2}{1+t^2} = 5 \\implies 6t + 4 - 4t^2 = 5 + 5t^2 \\implies 9t^2 - 6t + 1 = 0 \\implies (3t - 1)^2 = 0$.\n"
            "לכן $t = \\frac{1}{3} \\implies \\theta = 2\\arctan\\left(\\frac{1}{3}\\right)$."
        ),
        "grading_rubric": "הוכחת זהויות sin ו-cos דרך חלוקה ב-cos^2 (50%), הצבה וקבלת $(3t-1)^2=0$ (30%), מציאת $\\theta = 2\\arctan(1/3)$ (20%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # BRG-03 (existing: T2-01) -> add T1-01, T3-01
    # =========================================================================
    {
        "id": "EX-BRG-03-T1-01",
        "module_id": "BRG-03",
        "atomic_unit_id": "BRG-03-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: היטל וקטור ומכפלה וקטורית ב-$\\mathbb{R}^3$",
        "prompt_md": (
            "נתונים הווקטורים $\\vec{u} = (1, 2, -1)$ ו-$\\vec{v} = (2, -1, 0)$.\n"
            "מהו ערך המכפלה הסקלרית $\\vec{u}\\cdot\\vec{v}$ ומהו כיוון המכפלה הווקטורית $\\vec{u}\\times\\vec{v}$?"
        ),
        "options_json": [
            {"id": "A", "label": "$\\vec{u}\\cdot\\vec{v} = 0$, והווקטור $\\vec{u}\\times\\vec{v} = (-1, -2, -5)$ ניצב לשניהם.", "is_correct": True},
            {"id": "B", "label": "$\\vec{u}\\cdot\\vec{v} = 4$, והווקטור $\\vec{u}\\times\\vec{v} = (1, 2, 5)$.", "is_correct": False},
            {"id": "C", "label": "$\\vec{u}\\cdot\\vec{v} = 0$, ולכן $\\vec{u}\\times\\vec{v} = \\vec{0}$.", "is_correct": False},
            {"id": "D", "label": "$\\vec{u}\\cdot\\vec{v} = -1$, והווקטור $\\vec{u}\\times\\vec{v} = (-1, 2, -5)$.", "is_correct": False},
        ],
        "hints_json": [
            "חשב $1\\cdot 2 + 2\\cdot(-1) + (-1)\\cdot 0$.",
            "השתמש בדטרמיננטה עם $\\hat{i},\\hat{j},\\hat{k}$ עבור $\\vec{u}\\times\\vec{v}$.",
        ],
        "official_solution_md": (
            "התשובה הנכונה היא **A**.\n"
            "1. $\\vec{u}\\cdot\\vec{v} = 1\\cdot 2 + 2(-1) + (-1)\\cdot 0 = 0$ (ניצבים, אך לא מקבילים ולכן המכפלה הווקטורית אינה אפס).\n"
            "2. $\\vec{u}\\times\\vec{v} = (2\\cdot 0 - (-1)(-1),\\; (-1)\\cdot 2 - 1\\cdot 0,\\; 1(-1) - 2\\cdot 2) = (-1, -2, -5)$."
        ),
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-03-T3-01",
        "module_id": "BRG-03",
        "atomic_unit_id": "BRG-03-U4",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "רמת מבחן: מד\"ר מופרדת משתנים לגוף נופל עם גרר ליניארי",
        "prompt_md": (
            "גוף במסה $m$ משוחרר ממנוחה ($v(0)=0$) בנפילה חופשית תחת כבידה $g$ והתנגדות אוויר ליניארית $f = -bv$ ($b > 0$).\n"
            "1. רשום את משוואת התנועה ופתור את המד\"ר למציאת $v(t)$.\n"
            "2. מצא את המהירות הטרמינלית $v_\\infty = \\lim_{t\\to\\infty} v(t)$ וחשב את $v(t)$ בקירוב טיילור מסדר ראשון ל-$t \\ll m/b$."
        ),
        "hints_json": [
            "הפרד משתנים: $\\frac{dv}{g - (b/m)v} = dt$ ובצע אינטגרציה מ-$0$ עד $t$.",
            "השתמש בפיתוח $e^{-u} \\approx 1 - u$ עבור $u = bt/m \\ll 1$.",
        ],
        "official_solution_md": (
            "1. $m\\frac{dv}{dt} = mg - bv \\implies \\frac{dv}{g - \\frac{b}{m}v} = dt$.\n"
            "אינטגרציה עם $v(0)=0$: $-\\frac{m}{b}\\ln\\left(1 - \\frac{b}{mg}v\\right) = t \\implies v(t) = \\frac{mg}{b}\\left(1 - e^{-\\frac{b}{m}t}\\right)$.\n"
            "2. עבור $t \\to \\infty$: $e^{-\\frac{b}{m}t} \\to 0 \\implies v_\\infty = \\frac{mg}{b}$.\n"
            "עבור $t \\ll \\frac{m}{b}$: $1 - e^{-\\frac{b}{m}t} \\approx \\frac{b}{m}t \\implies v(t) \\approx \\frac{mg}{b}\\cdot\\frac{b}{m}t = gt$ (נפילה חופשית ללא גרר)."
        ),
        "grading_rubric": "רישום והפרדת משתנים (30%), פתרון מדויק $v(t)=\\frac{mg}{b}(1-e^{-bt/m})$ עם תנאי התחלה (40%), מהירות טרמינלית וקירוב $gt$ (30%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # ALG-01 (existing: T2-01) -> add T1-01, T3-01
    # =========================================================================
    {
        "id": "EX-ALG-01-T1-01",
        "module_id": "ALG-01",
        "atomic_unit_id": "ALG-01-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: שדה סופי $\\mathbb{Z}_p$ והופכי כפלי",
        "prompt_md": "בשדה $\\mathbb{Z}_7$ (חיבור וכפל מודולו $7$), מהו האיבר ההופכי הכפלי של $5$, כלומר $5^{-1}$?",
        "options_json": [
            {"id": "A", "label": "$3$, משום ש-$5 \\cdot 3 = 15 \\equiv 1 \\pmod{7}$.", "is_correct": True},
            {"id": "B", "label": "$2$, משום ש-$5 + 2 = 7 \\equiv 0 \\pmod{7}$.", "is_correct": False},
            {"id": "C", "label": "$4$, משום ש-$5 \\cdot 4 = 20 \\equiv 6 \\pmod{7}$.", "is_correct": False},
            {"id": "D", "label": "לא קיים הופכי ל-$5$ ב-$\\mathbb{Z}_7$.", "is_correct": False},
        ],
        "hints_json": ["חפש $x \\in \\{1,\\dots,6\\}$ כך ש-$5x$ משאיר שארית $1$ בחלוקה ב-$7$."],
        "official_solution_md": "התשובה הנכונה היא **A**. מאחר ש-$7$ ראשוני, $\\mathbb{Z}_7$ שדה ולכל איבר שונה מאפס קיים הופכי יחיד: $5 \\cdot 3 = 15 = 2\\cdot 7 + 1 \\equiv 1 \\pmod{7}$.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-ALG-01-T3-01",
        "module_id": "ALG-01",
        "atomic_unit_id": "ALG-01-U4",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: שורשים מרוכבים של פולינום ממשי ופירוק מעל $\\mathbb{R}$ ו-$\\mathbb{C}$",
        "prompt_md": (
            "נתון הפולינום $p(z) = z^4 - 4z^3 + 9z^2 - 16z + 20 \\in \\mathbb{R}[z]$.\n"
            "1. הוכח כי אם $z_0 \\in \\mathbb{C}$ שורש של פולינום עם מקדמים ממשיים, אז גם הצמוד $\\overline{z_0}$ הוא שורש.\n"
            "2. נתון כי $z_1 = 2i$ הוא שורש של $p(z)$. מצא את כל שורשי $p(z)$ ופרק אותו לגורמים אי-פריקים מעל $\\mathbb{C}$ ומעל $\\mathbb{R}$."
        ),
        "hints_json": [
            "השתמש בתכונות ההצמדה $\\overline{u+v}=\\bar{u}+\\bar{v}$, $\\overline{uv}=\\bar{u}\\bar{v}$ ו-$\\bar{a}=a$ לכל $a\\in\\mathbb{R}$.",
            "חלק את $p(z)$ בגורם $(z-2i)(z+2i) = z^2 + 4$.",
        ],
        "official_solution_md": (
            "1. יהי $p(z)=\\sum_{k=0}^n a_k z^k$ עם $a_k \\in \\mathbb{R}$. אם $p(z_0)=0$, אז:\n"
            "$p(\\overline{z_0}) = \\sum_{k=0}^n a_k (\\overline{z_0})^k = \\sum_{k=0}^n \\overline{a_k} \\overline{z_0^k} = \\overline{\\sum_{k=0}^n a_k z_0^k} = \\overline{p(z_0)} = \\overline{0} = 0$.\n"
            "2. מאחר ש-$2i$ שורש והמקדמים ממשיים, גם $-2i$ שורש, ולכן $(z-2i)(z+2i) = z^2+4$ מחלק את $p(z)$.\n"
            "חילוק פולינומים נותן: $p(z) = (z^2 + 4)(z^2 - 4z + 5)$.\n"
            "שורשי $z^2 - 4z + 5 = 0$ הם $z = \\frac{4 \\pm \\sqrt{-4}}{2} = 2 \\pm i$.\n"
            "- מעל $\\mathbb{R}$: $p(z) = (z^2 + 4)(z^2 - 4z + 5)$.\n"
            "- מעל $\\mathbb{C}$: $p(z) = (z-2i)(z+2i)(z-2-i)(z-2+i)$."
        ),
        "grading_rubric": "הוכחת שורש צמוד באמצעות תכונות הצמדה (35%), חילוק ב-$z^2+4$ וקבלת $z^2-4z+5$ (35%), שורשים $2\\pm i$ ופירוק מלא מעל R ו-C (30%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # ALG-02 (existing: none) -> add T1-01, T2-01, T3-01
    # =========================================================================
    {
        "id": "EX-ALG-02-T1-01",
        "module_id": "ALG-02",
        "atomic_unit_id": "ALG-02-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: מספר פתרונות של מערכת ליניארית מדורגת",
        "prompt_md": (
            "למערכת משוואות $Ax = b$ עם $A \\in M_{3\\times 4}(\\mathbb{R})$ מתקיים $\\text{rank}(A) = \\text{rank}(A|b) = 3$.\n"
            "מה ניתן להסיק על קבוצת הפתרונות של המערכת?"
        ),
        "options_json": [
            {"id": "A", "label": "קיימים אינסוף פתרונות התלויים במשתנה חופשי יחיד.", "is_correct": True},
            {"id": "B", "label": "קיים פתרון יחיד משום ש-$\\text{rank}(A) = 3$.", "is_correct": False},
            {"id": "C", "label": "אין פתרון משום ש-$A$ אינה ריבועית.", "is_correct": False},
            {"id": "D", "label": "קיימים אינסוף פתרונות התלויים בשני משתנים חופשיים.", "is_correct": False},
        ],
        "hints_json": ["מספר המשתנים החופשיים במערכת עקבית הוא $n - \\text{rank}(A)$."],
        "official_solution_md": "התשובה הנכונה היא **A**. מאחר ש-$\\text{rank}(A)=\\text{rank}(A|b)$, המערכת עקבית (יש פתרון), ומספר המשתנים החופשיים הוא $n - r = 4 - 3 = 1$, לכן אינסוף פתרונות בדרגת חופש 1.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-ALG-02-T2-01",
        "module_id": "ALG-02",
        "atomic_unit_id": "ALG-02-U2",
        "tier": 2,
        "exercise_type": "math_calc",
        "title": "דירוג גאוס עם פרמטר $a$: סיווג פתרונות",
        "prompt_md": (
            "נתונה מערכת המשוואות מעל $\\mathbb{R}$:\n"
            "$$\\begin{cases} x + y + z = 2 \\\\ 2x + 3y + 2z = 5 \\\\ x + y + (a^2 - 3)z = a \\end{cases}$$\n"
            "קבע עבור אילו ערכי $a \\in \\mathbb{R}$ למערכת יש פתרון יחיד, אינסוף פתרונות, או אף פתרון."
        ),
        "hints_json": [
            "החסר את השורה הראשונה מהשלישית ($R_3 \\leftarrow R_3 - R_1$) ופעמיים הראשונה מהשנייה.",
            "שים לב לפירוק $a^2 - 4 = (a-2)(a+2)$.",
        ],
        "official_solution_md": (
            "נדרג את המטריצה המורחבת: $R_2 \\leftarrow R_2 - 2R_1,\\; R_3 \\leftarrow R_3 - R_1$:\n"
            "$$\\left(\\begin{array}{ccc|c} 1 & 1 & 1 & 2 \\\\ 0 & 1 & 0 & 1 \\\\ 0 & 0 & a^2 - 4 & a - 2 \\end{array}\\right)$$\n"
            "- **פתרון יחיד:** $a^2 - 4 \\ne 0 \\iff a \\ne 2$ וגם $a \\ne -2$.\n"
            "- **אינסוף פתרונות:** $a = 2$ (השורה השלישית הופכת ל-$0 = 0$).\n"
            "- **אין פתרון:** $a = -2$ (השורה השלישית הופכת ל-$0 = -4$, סתירה)."
        ),
        "grading_rubric": "דירוג נכון לשורה $(0,0,a^2-4|a-2)$ (40%), תנאי פתרון יחיד $a\\ne \\pm 2$ (20%), הבחנה מדויקת בין $a=2$ לאינסוף ו-$a=-2$ לאין פתרון (40%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-ALG-02-T3-01",
        "module_id": "ALG-02",
        "atomic_unit_id": "ALG-02-U3",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: מטריצה הפיכה מתוך משוואה מטריציונית והפיכות של $I - A$",
        "prompt_md": (
            "תהי $A \\in M_n(\\mathbb{R})$ מטריצה המקיימת $A^3 = 0$ (נילפוטנטית מסדר 3).\n"
            "1. הוכח כי $I - A$ הפיכה ומצא ביטוי מפורש ל-$(I - A)^{-1}$ כפולינום ב-$A$.\n"
            "2. הוכח כי $A$ עצמה אינה יכולה להיות הפיכה."
        ),
        "hints_json": [
            "היזכר בנוסחת הסכום ההנדסי $(I - A)(I + A + A^2) = I - A^3$.",
            "בחלק 2: הנח בשלילה ש-$A^{-1}$ קיימת והכפל את $A^3 = 0$ ב-$(A^{-1})^3$.",
        ],
        "official_solution_md": (
            "1. נחשב ישירות:\n"
            "$$(I - A)(I + A + A^2) = I + A + A^2 - A - A^2 - A^3 = I - A^3 = I - 0 = I$$\n"
            "ובדומה $(I + A + A^2)(I - A) = I$. לכן $I - A$ הפיכה והופכיתה היא $(I - A)^{-1} = I + A + A^2$.\n"
            "2. נניח בשלילה כי $A$ הפיכה. נכפול את $A^3 = 0$ שלוש פעמים משמאל ב-$A^{-1}$ ונקבל $I = 0$, סתירה (כי במטריצות מעל שדה $1 \\ne 0$). לכן $A$ אינה הפיכה."
        ),
        "grading_rubric": "בדיקת מכפלה $(I-A)(I+A+A^2)=I$ וציון $A^3=0$ (55%), מציאת ההופכית המפורשת (15%), הוכחת אי-הפיכות A בשלילה (30%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # ALG-03 (existing: T2-01) -> add T1-01, T3-01
    # =========================================================================
    {
        "id": "EX-ALG-03-T1-01",
        "module_id": "ALG-03",
        "atomic_unit_id": "ALG-03-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: זיהוי תת-מרחב וקטורי ב-$\\mathbb{R}^3$",
        "prompt_md": "איזו מבין הקבוצות הבאות היא **תת-מרחב וקטורי** של $\\mathbb{R}^3$?",
        "options_json": [
            {"id": "A", "label": "$W_1 = \\{(x,y,z) \\in \\mathbb{R}^3 : 2x - y + 5z = 0\\}$", "is_correct": True},
            {"id": "B", "label": "$W_2 = \\{(x,y,z) \\in \\mathbb{R}^3 : x + y + z = 1\\}$", "is_correct": False},
            {"id": "C", "label": "$W_3 = \\{(x,y,z) \\in \\mathbb{R}^3 : x^2 + y^2 = z\\}$", "is_correct": False},
            {"id": "D", "label": "$W_4 = \\{(x,y,z) \\in \\mathbb{R}^3 : xyz = 0\\}$", "is_correct": False},
        ],
        "hints_json": ["בדוק הכלה של וקטור האפס $(0,0,0)$ וסגירות לחיבור ולכפל בסקלר."],
        "official_solution_md": "התשובה הנכונה היא **A**. $W_1$ הוא מרחב הפתרונות של משוואה ליניארית הומוגנית (כולל $0$ וסגור לצירופים ליניאריים). $W_2$ לא כולל את $0$, $W_3$ לא סגור לכפל בסקלר, ו-$W_4$ לא סגור לחיבור (למשל $(1,1,0)+(0,0,1)=(1,1,1)\\notin W_4$).",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-ALG-03-T3-01",
        "module_id": "ALG-03",
        "atomic_unit_id": "ALG-03-U3",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: בסיס לסכום וחיתוך תת-מרחבים ב-$\\mathbb{R}^4$",
        "prompt_md": (
            "ב-$\\mathbb{R}^4$ נתונים תת-המרחבים:\n"
            "$U = \\text{Span}\\{(1, 1, 0, 1),\\; (1, 0, 1, 0)\\}$ ו-$W = \\{(x,y,z,w) \\in \\mathbb{R}^4 : x - y - z = 0,\\; x - w = 0\\}$.\n"
            "1. מצא בסיס וממד ל-$U \\cap W$.\n"
            "2. השתמש במשפט גראסמן לחישוב $\\dim(U + W)$ ומצא בסיס ל-$U + W$."
        ),
        "hints_json": [
            "וקטור כללי ב-$U$ הוא $a(1,1,0,1) + b(1,0,1,0) = (a+b, a, b, a)$. הצב אותו במשוואות $W$.",
            "מצא תחילה בסיס וממד ל-$W$ מפתרון המערכת ההומוגנית.",
        ],
        "official_solution_md": (
            "1. וקטור ב-$U$ הוא $(a+b, a, b, a)$. נדרוש שיקיים את משוואות $W$:\n"
            "- $x - y - z = (a+b) - a - b = 0$ (מתקיים תמיד!).\n"
            "- $x - w = (a+b) - a = b = 0 \\implies b = 0$.\n"
            "לכן $U \\cap W = \\text{Span}\\{(1, 1, 0, 1)\\}$, ו-$\\dim(U \\cap W) = 1$.\n"
            "2. ב-$W$: $x=w$ ו-$z = x - y$, לכן פתרון כללי $(x, y, x-y, x) = x(1,0,1,1) + y(0,1,-1,0)$, כלומר $\\dim W = 2$.\n"
            "מאחר ששני הווקטורים הפורשים את $U$ בת\"ל, $\\dim U = 2$.\n"
            "לפי גראסמן: $\\dim(U + W) = \\dim U + \\dim W - \\dim(U \\cap W) = 2 + 2 - 1 = 3$.\n"
            "בסיס ל-$U+W$: נרחיב בסיס של $U \\cap W$ — למשל $\\{(1,1,0,1), (1,0,1,0), (0,1,-1,0)\\}$."
        ),
        "grading_rubric": "הצבת וקטור כללי מ-U במשוואות W ומציאת בסיס $U\\cap W$ (40%), חישוב $\\dim W = 2$ ו-$\\dim(U+W) = 3$ מגראסמן (35%), בניית בסיס תקין ל-$U+W$ (25%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # ALG-04 (existing: none) -> add T1-01, T2-01, T3-01
    # =========================================================================
    {
        "id": "EX-ALG-04-T1-01",
        "module_id": "ALG-04",
        "atomic_unit_id": "ALG-04-U1",
        "tier": 1,
        "exercise_type": "math_calc",
        "title": "חימום: תכונות הדטרמיננטה על מכפלות וכפל בסקלר",
        "prompt_md": (
            "תהיינה $A, B \\in M_3(\\mathbb{R})$ מטריצות המקיימות $\\det(A) = 2$ ו-$\\det(B) = -3$.\n"
            "חשב את $\\det(2 A^T B^{-1} A^2)$."
        ),
        "hints_json": [
            "זכור כי עבור מטריצה מסדר $n \\times n$ מתקיים $\\det(cM) = c^n \\det(M)$!",
            "השתמש בכפליות הדטרמיננטה וב-$\\det(A^T) = \\det(A)$, $\\det(B^{-1}) = 1/\\det(B)$.",
        ],
        "official_solution_md": (
            "מאחר שהסדר הוא $n = 3$, מוציאים $2^3 = 8$:\n"
            "$$\\det(2 A^T B^{-1} A^2) = 2^3 \\cdot \\det(A^T) \\cdot \\det(B^{-1}) \\cdot (\\det A)^2 = 8 \\cdot 2 \\cdot \\left(-\\frac{1}{3}\\right) \\cdot 2^2 = -\\frac{64}{3}$$"
        ),
        "grading_rubric": "הוצאת $2^3=8$ (35%), שימוש בכפליות, שחלוף והופכית (35%), חישוב סופי $-64/3$ (30%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-ALG-04-T2-01",
        "module_id": "ALG-04",
        "atomic_unit_id": "ALG-04-U2",
        "tier": 2,
        "exercise_type": "math_calc",
        "title": "חישוב דטרמיננטה $4 \\times 4$ באמצעות פעולות שורה ופיתוח לפי עמודה",
        "prompt_md": (
            "חשב את הדטרמיננטה של המטריצה:\n"
            "$$A = \\begin{pmatrix} 1 & 2 & 0 & 3 \\\\ 2 & 5 & 1 & 6 \\\\ 0 & 1 & 2 & 1 \\\\ 1 & 3 & 0 & 4 \\end{pmatrix}$$"
        ),
        "hints_json": [
            "אפס מתחת לאיבר הפיבוט בעמודה הראשונה ($R_2 \\leftarrow R_2 - 2R_1,\\; R_4 \\leftarrow R_4 - R_1$).",
            "לאחר מכן פתח לפי העמודה הראשונה וקבל דטרמיננטה $3 \\times 3$ פשוטה.",
        ],
        "official_solution_md": (
            "נבצע $R_2 \\leftarrow R_2 - 2R_1$ ו-$R_4 \\leftarrow R_4 - R_1$ (אינן משנות דטרמיננטה):\n"
            "$$\\det(A) = \\det\\begin{pmatrix} 1 & 2 & 0 & 3 \\\\ 0 & 1 & 1 & 0 \\\\ 0 & 1 & 2 & 1 \\\\ 0 & 1 & 0 & 1 \\end{pmatrix} = 1\\cdot \\det\\begin{pmatrix} 1 & 1 & 0 \\\\ 1 & 2 & 1 \\\\ 1 & 0 & 1 \\end{pmatrix}$$\n"
            "נחסר שורה 1 משורות 2 ו-3: $\\det\\begin{pmatrix} 1 & 1 & 0 \\\\ 0 & 1 & 1 \\\\ 0 & -1 & 1 \\end{pmatrix} = 1 \\cdot (1\\cdot 1 - 1(-1)) = 2$."
        ),
        "grading_rubric": "פעולות שורה משמרות דטרמיננטה (40%), צמצום למטריצה $3\\times 3$ (30%), תוצאה סופית $\\det(A)=2$ (30%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-ALG-04-T3-01",
        "module_id": "ALG-04",
        "atomic_unit_id": "ALG-04-U3",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: דטרמיננטה של מטריצה אנטי-סימטרית מסדר אי-זוגי ונוסחת $\\text{adj}(A)$",
        "prompt_md": (
            "1. תהי $A \\in M_n(\\mathbb{R})$ מטריצה אנטי-סימטרית ($A^T = -A$) כאשר $n$ **אי-זוגי**. הוכח כי $A$ אינה הפיכה.\n"
            "2. תהי $B \\in M_n(\\mathbb{R})$ הפיכה ($n \\ge 2$). הוכח כי $\\det(\\text{adj}(B)) = (\\det B)^{n-1}$."
        ),
        "hints_json": [
            "בחלק 1: קח דטרמיננטה משני אגפי $A^T = -A$ והשתמש ב-$(-1)^n = -1$.",
            "בחלק 2: קח דטרמיננטה משני אגפי הזהות $B \\cdot \\text{adj}(B) = \\det(B) \\cdot I_n$.",
        ],
        "official_solution_md": (
            "1. $\\det(A) = \\det(A^T) = \\det(-A) = (-1)^n \\det(A)$. מאחר ש-$n$ אי-זוגי, $(-1)^n = -1$, ולכן $\\det(A) = -\\det(A) \\implies 2\\det(A) = 0 \\implies \\det(A) = 0$. מכאן $A$ אינה הפיכה.\n"
            "2. ידוע כי $B \\cdot \\text{adj}(B) = \\det(B) I_n$. ניקח דטרמיננטה משני האגפים:\n"
            "$\\det(B) \\cdot \\det(\\text{adj}(B)) = \\det(\\det(B) I_n) = (\\det B)^n$.\n"
            "מאחר ש-$B$ הפיכה, $\\det(B) \\ne 0$, ונחלק ב-$\\det(B)$ לקבלת $\\det(\\text{adj}(B)) = (\\det B)^{n-1}$."
        ),
        "grading_rubric": "שימוש ב-$\\det(A^T)=\\det(-A)=(-1)^n\\det(A)$ והסקת $\\det(A)=0$ (50%), זהות $B\\cdot\\text{adj}(B)=\\det(B)I_n$ והסקת $(\\det B)^{n-1}$ (50%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # ALG-05 (existing: T2-01) -> add T1-01, T3-01
    # =========================================================================
    {
        "id": "EX-ALG-05-T1-01",
        "module_id": "ALG-05",
        "atomic_unit_id": "ALG-05-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: משפט הממדים להעתקות ליניאריות (Rank-Nullity)",
        "prompt_md": (
            "תהי $T: \\mathbb{R}^5 \\to \\mathbb{R}^3$ העתקה ליניארית שהיא **על** (Surjective).\n"
            "מהו ממד הגרעין $\\dim(\\ker T)$?"
        ),
        "options_json": [
            {"id": "A", "label": "$2$, כי $\\dim(\\ker T) = 5 - \\dim(\\text{Im} T) = 5 - 3 = 2$.", "is_correct": True},
            {"id": "B", "label": "$0$, כי כל העתקה על היא גם חד-חד-ערכית.", "is_correct": False},
            {"id": "C", "label": "$3$, כי ממד הטווח הוא $3$.", "is_correct": False},
            {"id": "D", "label": "אי אפשר לדעת בלי נוסחת $T$ המפורשת.", "is_correct": False},
        ],
        "hints_json": ["אם $T$ על $\\mathbb{R}^3$, אז $\\text{Im}(T) = \\mathbb{R}^3$ ולכן $\\dim(\\text{Im} T) = 3$."],
        "official_solution_md": "התשובה הנכונה היא **A**. לפי משפט הממדים $\\dim(\\ker T) + \\dim(\\text{Im} T) = \\dim(\\mathbb{R}^5) = 5$. מכיוון ש-$T$ על, $\\dim(\\text{Im} T) = 3$ ולכן $\\dim(\\ker T) = 2$.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-ALG-05-T3-01",
        "module_id": "ALG-05",
        "atomic_unit_id": "ALG-05-U3",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: בניית העתקה ליניארית מאופיינים של גרעין ותמונה (איזומורפיזם)",
        "prompt_md": (
            "יהי $V = \\mathbb{R}_2[x]$ מרחב הפולינומים ממעלה $\\le 2$, ותוגדר $T: \\mathbb{R}_2[x] \\to \\mathbb{R}^3$ ע\"י:\n"
            "$$T(p) = (p(0),\\; p'(0),\\; p(1))$$\n"
            "1. הוכח כי $T$ ליניארית.\n"
            "2. הוכח כי $T$ איזומורפיזם (ח\"ע ועל) ומצא את $T^{-1}(a, b, c)$."
        ),
        "hints_json": [
            "בדוק את $\\ker(T)$ עבור $p(x) = \\alpha + \\beta x + \\gamma x^2$ והראה שהפתרון יחיד ($0$).",
            "השתמש בשוויון הממדים $\\dim(\\mathbb{R}_2[x]) = \\dim(\\mathbb{R}^3) = 3$ כדי להסיק ש-ח\"ע $\\iff$ על.",
        ],
        "official_solution_md": (
            "1. ליניאריות נובעת ישירות מליניאריות ההצבה והגזירה: $T(cp+q) = (cp(0)+q(0), cp'(0)+q'(0), cp(1)+q(1)) = cT(p)+T(q)$.\n"
            "2. נסמן $p(x) = \\alpha + \\beta x + \\gamma x^2$. אז $p(0)=\\alpha,\\; p'(0)=\\beta,\\; p(1)=\\alpha+\\beta+\\gamma$.\n"
            "אם $p \\in \\ker(T)$, אז $\\alpha=0,\\; \\beta=0,\\; \\alpha+\\beta+\\gamma=0 \\implies \\gamma=0$, כלומר $\\ker(T)=\\{0\\}$ ו-$T$ ח\"ע.\n"
            "מאחר ש-$\\dim(\\mathbb{R}_2[x]) = 3 = \\dim(\\mathbb{R}^3)$, $T$ היא גם על ולכן איזומורפיזם.\n"
            "מתוך $\\alpha=a,\\; \\beta=b,\\; \\gamma=c-a-b$ מקבלים: $T^{-1}(a,b,c) = a + bx + (c-a-b)x^2$."
        ),
        "grading_rubric": "הוכחת ליניאריות (20%), הוכחת $\\ker(T)=\\{0\\}$ ושוויון ממדים להסקת איזומורפיזם (45%), מציאת $T^{-1}(a,b,c)$ (35%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # ALG-06 (existing: none) -> add T1-01, T2-01, T3-01
    # =========================================================================
    {
        "id": "EX-ALG-06-T1-01",
        "module_id": "ALG-06",
        "atomic_unit_id": "ALG-06-U1",
        "tier": 1,
        "exercise_type": "math_calc",
        "title": "חימום: מציאת המטריצה המייצגת של העתקה בבסיס הסטנדרטי",
        "prompt_md": (
            "תהי $T: \\mathbb{R}^2 \\to \\mathbb{R}^3$ מוגדרת ע\"י $T(x, y) = (2x - y,\\; x + 3y,\\; -4y)$.\n"
            "מצא את המטריצה המייצגת $[T]_E^F$ ביחס לבסיסים הסטנדרטיים, וחשב את $[T(3, -1)]_F$ באמצעות כפל מטריצות."
        ),
        "hints_json": ["עמודות המטריצה המייצגת הן $T(e_1) = T(1,0)$ ו-$T(e_2) = T(0,1)$."],
        "official_solution_md": (
            "$T(1,0) = (2, 1, 0)^T$ ו-$T(0,1) = (-1, 3, -4)^T$, לכן:\n"
            "$$[T]_E^F = \\begin{pmatrix} 2 & -1 \\\\ 1 & 3 \\\\ 0 & -4 \\end{pmatrix}$$\n"
            "כפל: $[T]_E^F \\begin{pmatrix} 3 \\\\ -1 \\end{pmatrix} = \\begin{pmatrix} 7 \\\\ 0 \\\\ 4 \\end{pmatrix}$."
        ),
        "grading_rubric": "חישוב תמונות וקטורי הבסיס ובניית מטריצה $3\\times 2$ (60%), כפל מטריצות לקבלת $(7,0,4)^T$ (40%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-ALG-06-T2-01",
        "module_id": "ALG-06",
        "atomic_unit_id": "ALG-06-U2",
        "tier": 2,
        "exercise_type": "math_calc",
        "title": "מטריצת מעבר ונוסחת דמיון $[T]_B = P^{-1}[T]_E P$",
        "prompt_md": (
            "יהי $T: \\mathbb{R}^2 \\to \\mathbb{R}^2$ אופרטור עם מטריצה בבסיס הסטנדרטי $E$: "
            "$[T]_E = \\begin{pmatrix} 4 & -2 \\\\ 1 & 1 \\end{pmatrix}$, ויהי הבסיס $B = \\{(2, 1),\\; (1, 1)\\}$.\n"
            "1. רשום את מטריצת המעבר $P = [I]_B^E$ ומצא את $P^{-1}$.\n"
            "2. חשב את $[T]_B = P^{-1}[T]_E P$."
        ),
        "hints_json": [
            "עמודות $P$ הן וקטורי הבסיס $B$: $P = \\begin{pmatrix} 2 & 1 \\\\ 1 & 1 \\end{pmatrix}$ עם $\\det(P)=1$.",
            "בדוק שהמטריצה המתקבלת $[T]_B$ יוצאת אלכסונית!",
        ],
        "official_solution_md": (
            "1. $P = \\begin{pmatrix} 2 & 1 \\\\ 1 & 1 \\end{pmatrix}$, $\\det(P) = 2 - 1 = 1$, ולכן $P^{-1} = \\begin{pmatrix} 1 & -1 \\\\ -1 & 2 \\end{pmatrix}$.\n"
            "2. $[T]_E P = \\begin{pmatrix} 4 & -2 \\\\ 1 & 1 \\end{pmatrix}\\begin{pmatrix} 2 & 1 \\\\ 1 & 1 \\end{pmatrix} = \\begin{pmatrix} 6 & 2 \\\\ 3 & 2 \\end{pmatrix}$.\n"
            "כפל משמאל ב-$P^{-1}$: $[T]_B = \\begin{pmatrix} 1 & -1 \\\\ -1 & 2 \\end{pmatrix}\\begin{pmatrix} 6 & 2 \\\\ 3 & 2 \\end{pmatrix} = \\begin{pmatrix} 3 & 0 \\\\ 0 & 2 \\end{pmatrix}$."
        ),
        "grading_rubric": "בניית $P$ וחישוב $P^{-1}$ (40%), יישום נכון של $P^{-1}[T]_E P$ (30%), קבלת המטריצה האלכסונית $\\text{diag}(3,2)$ (30%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-ALG-06-T3-01",
        "module_id": "ALG-06",
        "atomic_unit_id": "ALG-06-U3",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: שמורות של מטריצות דומות ($\\text{tr}, \\det, \\text{rank}$)",
        "prompt_md": (
            "תהיינה $A, B \\in M_n(\\mathbb{R})$ מטריצות דומות, כלומר קיימת $P$ הפיכה כך ש-$B = P^{-1} A P$.\n"
            "1. הוכח כי $\\text{tr}(B) = \\text{tr}(A)$ ו-$\\det(B) = \\det(A)$.\n"
            "2. הוכח כי לכל פולינום $q(x) \\in \\mathbb{R}[x]$ מתקיים $q(B) = P^{-1} q(A) P$, והסק כי ל-$A$ ו-$B$ אותו פולינום אופייני."
        ),
        "hints_json": [
            "השתמש בתכונת העקבה $\\text{tr}(XY) = \\text{tr}(YX)$ עבור $X = P^{-1}A$ ו-$Y = P$.",
            "הראה באינדוקציה ש-$B^k = P^{-1} A^k P$, ובפולינום האופייני הוצא $P^{-1}$ ו-$P$ מתוך $\\lambda I - P^{-1}AP$.",
        ],
        "official_solution_md": (
            "1. $\\text{tr}(B) = \\text{tr}((P^{-1}A)P) = \\text{tr}(P(P^{-1}A)) = \\text{tr}(A)$.\n"
            "$\\det(B) = \\det(P^{-1})\\det(A)\\det(P) = \\det(P)^{-1}\\det(A)\\det(P) = \\det(A)$.\n"
            "2. באינדוקציה על $k$: $B^k = (P^{-1}AP)^k = P^{-1} A^k P$, ומליניאריות כפל מטריצות $q(B) = \\sum c_k P^{-1}A^k P = P^{-1} q(A) P$.\n"
            "פולינום אופייני: $p_B(\\lambda) = \\det(\\lambda I - P^{-1}AP) = \\det(P^{-1}(\\lambda I - A)P) = \\det(\\lambda I - A) = p_A(\\lambda)$."
        ),
        "grading_rubric": "הוכחת שוויון עקבה ודטרמיננטה (40%), הוכחת $q(B)=P^{-1}q(A)P$ (30%), הוכחת שוויון פולינום אופייני (30%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # ALG-07 (existing: T3-01 gap_filler) -> add T1-01, T2-01, T3-02 (gap_filler)
    # =========================================================================
    {
        "id": "EX-ALG-07-T1-01",
        "module_id": "ALG-07",
        "atomic_unit_id": "ALG-07-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: ריבוי אלגברי מול ריבוי גיאומטרי ותנאי לכסון",
        "prompt_md": (
            "למטריצה $A \\in M_3(\\mathbb{R})$ הפולינום האופייני הוא $p_A(\\lambda) = (\\lambda - 2)^2(\\lambda + 1)$.\n"
            "איזה תנאי הכרחי ומספיק כדי ש-$A$ תהיה **לכסינה** מעל $\\mathbb{R}$?"
        ),
        "options_json": [
            {"id": "A", "label": "$\\dim\\ker(A - 2I) = 2$ (הריבוי הגיאומטרי של $\\lambda = 2$ שווה לריבוי האלגברי $2$).", "is_correct": True},
            {"id": "B", "label": "$\\det(A) \\ne 0$, משום שכל מטריצה הפיכה היא לכסינה.", "is_correct": False},
            {"id": "C", "label": "$\\dim\\ker(A - 2I) = 1$, כדי שיהיו בדיוק שני וקטורים עצמיים.", "is_correct": False},
            {"id": "D", "label": "$A$ תמיד לכסינה משום שכל השורשים של $p_A(\\lambda)$ ממשיים.", "is_correct": False},
        ],
        "hints_json": ["עבור $\\lambda = -1$ הריבוי האלגברי הוא $1$, ולכן הריבוי הגיאומטרי הוא אוטומטית $1$. מה קורה ב-$\\lambda = 2$?"],
        "official_solution_md": "התשובה הנכונה היא **A**. מטריצה לכסינה מעל $\\mathbb{R}$ אם ורק אם $p_A(\\lambda)$ מתפרק לגורמים ליניאריים מעל $\\mathbb{R}$ ולכל ע\"ע מתקיים $g_\\lambda = a_\\lambda$. ל-$-1$ מתקיים $1 \\le g_{-1} \\le 1$, לכן התנאי הוא $g_2 = \\dim\\ker(A-2I) = 2$.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-ALG-07-T2-01",
        "module_id": "ALG-07",
        "atomic_unit_id": "ALG-07-U2",
        "tier": 2,
        "exercise_type": "math_calc",
        "title": "לכסון מטריצה $3\\times 3$ ובניית $P$ ו-$D$",
        "prompt_md": (
            "נתונה המטריצה $A = \\begin{pmatrix} 2 & 0 & 0 \\\\ 1 & 2 & 1 \\\\ -1 & 0 & 1 \\end{pmatrix}$.\n"
            "1. מצא את הפולינום האופייני ואת כל הערכים העצמיים של $A$.\n"
            "2. בדוק האם $A$ לכסינה; אם כן, מצא מטריצה הפיכה $P$ ומטריצה אלכסונית $D$ כך ש-$P^{-1}AP = D$."
        ),
        "hints_json": [
            "פתח את $\\det(\\lambda I - A)$ לפי השורה הראשונה.",
            "מצא בסיס ל-$\\ker(A - 2I)$ — בדוק אם דרגת $A - 2I$ היא $1$ או $2$.",
        ],
        "official_solution_md": (
            "1. $p_A(\\lambda) = (\\lambda - 2)\\det\\begin{pmatrix} \\lambda - 2 & -1 \\\\ 0 & \\lambda - 1 \\end{pmatrix} = (\\lambda - 2)^2(\\lambda - 1)$. ע\"ע: $\\lambda_1 = 2$ ($a=2$), $\\lambda_2 = 1$ ($a=1$).\n"
            "2. עבור $\\lambda = 2$: $A - 2I = \\begin{pmatrix} 0 & 0 & 0 \\\\ 1 & 0 & 1 \\\\ -1 & 0 & -1 \\end{pmatrix}$, שדרגתה $1$, ולכן $\\dim\\ker(A-2I) = 3 - 1 = 2 = a_2$. המטריצה **לכסינה**!\n"
            "וקטורים עצמיים ל-$\\lambda = 2$: $(0,1,0)^T,\\; (1,0,-1)^T$.\n"
            "עבור $\\lambda = 1$: $A - I = \\begin{pmatrix} 1 & 0 & 0 \\\\ 1 & 1 & 1 \\\\ -1 & 0 & 0 \\end{pmatrix} \\implies v_3 = (0, -1, 1)^T$.\n"
            "לכן $P = \\begin{pmatrix} 0 & 1 & 0 \\\\ 1 & 0 & -1 \\\\ 0 & -1 & 1 \\end{pmatrix}$ ו-$D = \\text{diag}(2, 2, 1)$."
        ),
        "grading_rubric": "פולינום אופייני $(\\lambda-2)^2(\\lambda-1)$ (30%), חישוב מרחבים עצמיים ואימות לכסינות (40%), רישום $P$ ו-$D$ תואמים (30%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-ALG-07-T3-02",
        "module_id": "ALG-07",
        "atomic_unit_id": "ALG-07-U4",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "[השלמת פער] רמת מבחן: חישוב $A^{10}$ עם קיילי-המילטון והוכחת קשר ללכסון",
        "prompt_md": (
            "נתונה המטריצה $A = \\begin{pmatrix} 3 & -2 \\\\ 1 & 0 \\end{pmatrix}$.\n"
            "1. מצא את הפולינום האופייני $p_A(\\lambda)$ והשתמש במשפט קיילי-המילטון ובחלוקת פולינומים עם שארית כדי למצוא ביטוי ליניארי $A^{10} = \\alpha A + \\beta I$.\n"
            "2. חשב את המטריצה $A^{10}$ במפורש."
        ),
        "hints_json": [
            "חלק את $x^{10}$ ב-$p_A(x) = (x-1)(x-2)$: $x^{10} = q(x)(x-1)(x-2) + \\alpha x + \\beta$.",
            "הצב $x=1$ ו-$x=2$ למציאת $\\alpha$ ו-$\\beta$, ואז הצב את המטריצה $A$ לפי קיילי-המילטון ($p_A(A)=0$).",
        ],
        "official_solution_md": (
            "1. $\\text{tr}(A) = 3,\\; \\det(A) = 2 \\implies p_A(\\lambda) = \\lambda^2 - 3\\lambda + 2 = (\\lambda - 1)(\\lambda - 2)$.\n"
            "נכתוב $x^{10} = q(x)p_A(x) + \\alpha x + \\beta$.\n"
            "- הצבת $x=1$: $1 = \\alpha + \\beta$.\n"
            "- הצבת $x=2$: $2^{10} = 1024 = 2\\alpha + \\beta$.\n"
            "חיסור נותן $\\alpha = 1023$ ו-$\\beta = -1022$.\n"
            "לפי קיילי-המילטון $p_A(A) = 0$, ולכן $A^{10} = 1023 A - 1022 I$.\n"
            "2. הצבה: $A^{10} = \\begin{pmatrix} 3069 - 1022 & -2046 \\\\ 1023 & -1022 \\end{pmatrix} = \\begin{pmatrix} 2047 & -2046 \\\\ 1023 & -1022 \\end{pmatrix}$."
        ),
        "grading_rubric": "פולינום אופייני $(\\lambda-1)(\\lambda-2)$ (25%), חלוקת פולינומים ומציאת $\\alpha=1023, \\beta=-1022$ (40%), שימוש בקיילי-המילטון וחישוב המטריצה הסופית (35%).",
        "is_gap_filler": True,
    },
]
