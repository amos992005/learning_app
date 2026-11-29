"""
Sprint 4 Exercise Expansion — Calculus 1T (CALC-01..10).
Completes 100% Tier 1 / Tier 2 / Tier 3 coverage across all 10 Calculus modules
(with deep gap-filler coverage for CALC-04-U4 uniform continuity & CALC-06-U3 curve sketching).
"""

EXERCISES_CALC = [
    # =========================================================================
    # CALC-01 -> T1, T2, T3
    # =========================================================================
    {
        "id": "EX-CALC-01-T1-01",
        "module_id": "CALC-01",
        "atomic_unit_id": "CALC-01-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: חסם עליון (Supremum) מול מקסימום של קבוצה",
        "prompt_md": "תהי הקבוצה $A = \\left\\{ 2 - \\frac{1}{n} : n \\in \\mathbb{N} \\right\\}$. מה נכון לגבי $\\sup A$ ו-$\\max A$?",
        "options_json": [
            {"id": "A", "label": "$\\sup A = 2$, ואין לקבוצה מקסימום ($2 \\notin A$).", "is_correct": True},
            {"id": "B", "label": "$\\sup A = \\max A = 2$.", "is_correct": False},
            {"id": "C", "label": "$\\sup A = 1$, ו-$\\max A = 1$.", "is_correct": False},
            {"id": "D", "label": "הקבוצה אינה חסומה מלעיל.", "is_correct": False},
        ],
        "hints_json": ["בדוק האם לכל $n \\in \\mathbb{N}$ מתקיים $2 - 1/n < 2$, והאם לכל $\\varepsilon > 0$ קיים $n$ עם $2 - 1/n > 2 - \\varepsilon$."],
        "official_solution_md": "התשובה הנכונה היא **A**. לכל $n \\ge 1$, $2 - \\frac{1}{n} < 2$ ולכן $2$ חסם מלעיל שאינו בקבוצה (אין מקסימום). מתכונת ארכימדס לכל $\\varepsilon > 0$ קיים $n > 1/\\varepsilon$ ולכן $2 - 1/n > 2 - \\varepsilon$, מכאן $\\sup A = 2$.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-01-T2-01",
        "module_id": "CALC-01",
        "atomic_unit_id": "CALC-01-U2",
        "tier": 2,
        "exercise_type": "math_proof",
        "title": "הוכחת $\\inf$ ו-$\\sup$ של קבוצה דו-פרמטרית דרך ארכימדס",
        "prompt_md": (
            "תהי $S = \\left\\{ \\frac{m}{m + n} : m, n \\in \\mathbb{N} \\right\\}$.\n"
            "מצא והוכח מהם $\\inf S$ ו-$\\sup S$, וקבע האם קיימים $\\min S$ או $\\max S$."
        ),
        "hints_json": [
            "הראה ראשית $0 < \\frac{m}{m+n} < 1$ לכל $m, n \\in \\mathbb{N}$.",
            "לקבלת קרבה ל-$0$ בחר $m=1$ ו-$n$ גדול מאוד; לקרבה ל-$1$ בחר $n=1$ ו-$m$ גדול מאוד.",
        ],
        "official_solution_md": (
            "לכל $m, n \\in \\mathbb{N}$ מתקיים $0 < m < m+n \\implies 0 < \\frac{m}{m+n} < 1$. לכן $0$ חסם מלרע ו-$1$ חסם מלעיל (ואינם ב-$S$, לכן אין min ואין max).\n"
            "- **הוכחת $\\inf S = 0$:** יהי $\\varepsilon > 0$. מתכונת ארכימדס קיים $n \\in \\mathbb{N}$ כך ש-$n > \\frac{1}{\\varepsilon}$. נבחר $m=1$, ונקבל $\\frac{1}{1+n} < \\frac{1}{n} < \\varepsilon = 0 + \\varepsilon$.\n"
            "- **הוכחת $\\sup S = 1$:** יהי $\\varepsilon > 0$. קיים $m > \\frac{1}{\\varepsilon}$. נבחר $n=1$: $\\frac{m}{m+1} = 1 - \\frac{1}{m+1} > 1 - \\varepsilon$."
        ),
        "grading_rubric": "הוכחת חסמים $0 < x < 1$ ושלילת min/max (30%), הוכחת $\\inf S = 0$ עם ארכימדס (35%), הוכחת $\\sup S = 1$ עם ארכימדס (35%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-01-T3-01",
        "module_id": "CALC-01",
        "atomic_unit_id": "CALC-01-U3",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: אקסיומת השלמות — $\\sup(A + B) = \\sup A + \\sup B$",
        "prompt_md": (
            "תהיינה $A, B \\subseteq \\mathbb{R}$ קבוצות לא ריקות וחסומות מלעיל, ונסמן $A + B = \\{a + b : a \\in A,\\; b \\in B\\}$.\n"
            "הוכח כי $A + B$ חסומה מלעיל וכי $\\sup(A + B) = \\sup A + \\sup B$."
        ),
        "hints_json": [
            "הוכח בשני כיוונים: ראשית ש-$\\sup A + \\sup B$ הוא חסם מלעיל של $A+B$ (ולכן $\\sup(A+B) \\le \\sup A + \\sup B$).",
            "בכיוון ההפוך, לכל $\\varepsilon > 0$ בחר $a \\in A$ עם $a > \\sup A - \\varepsilon/2$ ו-$b \\in B$ עם $b > \\sup B - \\varepsilon/2$.",
        ],
        "official_solution_md": (
            "נסמן $M_A = \\sup A,\\; M_B = \\sup B$.\n"
            "1. **חסם מלעיל:** לכל $a \\in A$ ו-$b \\in B$ מתקיים $a \\le M_A$ ו-$b \\le M_B$, לכן $a + b \\le M_A + M_B$. "
            "לפיכך $A+B$ חסומה מלעיל (ולא ריקה) ולכן קיים $\\sup(A+B) \\le M_A + M_B$.\n"
            "2. **החסם הקטן ביותר:** יהי $\\varepsilon > 0$. מאפיון הסופרמום קיימים $a \\in A$ עם $a > M_A - \\frac{\\varepsilon}{2}$ ו-$b \\in B$ עם $b > M_B - \\frac{\\varepsilon}{2}$.\n"
            "חיבור נותן $a + b > M_A + M_B - \\varepsilon$, כאשר $a + b \\in A+B$. לכן $M_A + M_B - \\varepsilon$ אינו חסם מלעיל, ומכאן $\\sup(A+B) = M_A + M_B$."
        ),
        "grading_rubric": "הוכחת $M_A+M_B$ כחסם מלעיל ואי-שוויון $\\le$ (45%), שימוש ב-$\\varepsilon/2$ למציאת $a\\in A, b\\in B$ (40%), סגירת השוויון (15%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # CALC-02 (existing: T2-01) -> add T1-01, T3-01
    # =========================================================================
    {
        "id": "EX-CALC-02-T1-01",
        "module_id": "CALC-02",
        "atomic_unit_id": "CALC-02-U1",
        "tier": 1,
        "exercise_type": "math_calc",
        "title": "חימום: חישוב גבולות טריגונומטריים ואלגבריים בסיסיים",
        "prompt_md": (
            "חשב את שני הגבולות הבאים:\n"
            "1. $\\lim_{x \\to 0} \\frac{\\sin(5x)}{\\tan(3x)}$\n"
            "2. $\\lim_{x \\to 4} \\frac{\\sqrt{x} - 2}{x - 4}$"
        ),
        "hints_json": [
            "השתמש בגבול היסודי $\\lim_{u\\to 0}\\frac{\\sin u}{u} = 1$.",
            "בחלק 2 פרק $x - 4 = (\\sqrt{x}-2)(\\sqrt{x}+2)$.",
        ],
        "official_solution_md": (
            "1. $\\frac{\\sin(5x)}{\\tan(3x)} = \\frac{\\sin(5x)}{5x} \\cdot \\frac{3x}{\\sin(3x)} \\cdot \\cos(3x) \\cdot \\frac{5}{3} \\xrightarrow{x\\to 0} 1 \\cdot 1 \\cdot 1 \\cdot \\frac{5}{3} = \\frac{5}{3}$.\n"
            "2. $\\frac{\\sqrt{x}-2}{x-4} = \\frac{\\sqrt{x}-2}{(\\sqrt{x}-2)(\\sqrt{x}+2)} = \\frac{1}{\\sqrt{x}+2} \\xrightarrow{x\\to 4} \\frac{1}{4}$."
        ),
        "grading_rubric": "שימוש בגבול היסודי וקבלת $5/3$ (50%), פירוק לגורמים/צמוד וקבלת $1/4$ (50%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-02-T3-01",
        "module_id": "CALC-02",
        "atomic_unit_id": "CALC-02-U4",
        "tier": 3,
        "exercise_type": "math_calc",
        "title": "רמת מבחן: גבול עם אי-וודאות $1^\\infty$ ומשפט הסנדוויץ'",
        "prompt_md": (
            "1. חשב את הגבול $\\lim_{x \\to \\infty} \\left(\\frac{x^2 + 3x + 1}{x^2 - x + 2}\\right)^{2x - 1}$.\n"
            "2. הוכח באמצעות משפט הסנדוויץ' כי $\\lim_{x \\to 0} x^2 \\cos\\left(\\frac{1}{x^3}\\right) = 0$."
        ),
        "hints_json": [
            "רשום $\\frac{x^2+3x+1}{x^2-x+2} = 1 + \\frac{4x-1}{x^2-x+2}$ והעבר לתבנית $(1 + u)^{1/u} \\to e$.",
            "השתמש בחסם $-1 \\le \\cos(1/x^3) \\le 1$.",
        ],
        "official_solution_md": (
            "1. נכתוב $\\frac{x^2+3x+1}{x^2-x+2} = 1 + \\frac{4x-1}{x^2-x+2}$. נסמן $u(x) = \\frac{4x-1}{x^2-x+2} \\to 0$.\n"
            "החזקה האפקטיבית היא $u(x)(2x-1) = \\frac{(4x-1)(2x-1)}{x^2-x+2} = \\frac{8x^2 - 6x + 1}{x^2 - x + 2} \\xrightarrow{x\\to\\infty} 8$.\n"
            "לכן הגבול הוא $e^8$.\n"
            "2. לכל $x \\ne 0$: $-x^2 \\le x^2\\cos(1/x^3) \\le x^2$. מאחר ש-$\\lim_{x\\to 0}(-x^2) = \\lim_{x\\to 0} x^2 = 0$, ממשפט הסנדוויץ' הגבול הוא $0$."
        ),
        "grading_rubric": "העברה לתבנית $1+u$ (30%), חישוב מעריך $8$ וקבלת $e^8$ (40%), חסמי סנדוויץ' $-x^2 \\le f(x) \\le x^2$ ומסקנה (30%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # CALC-03 -> T1, T2, T3
    # =========================================================================
    {
        "id": "EX-CALC-03-T1-01",
        "module_id": "CALC-03",
        "atomic_unit_id": "CALC-03-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: משפט בולצאנו-ויירשטראס וסדרות חסומות",
        "prompt_md": "איזו מהטענות הבאות **נכונה תמיד** עבור כל סדרה ממשית $(a_n)$?",
        "options_json": [
            {"id": "A", "label": "אם $(a_n)$ חסומה, קיימת לה תת-סדרה מתכנסת.", "is_correct": True},
            {"id": "B", "label": "אם $(a_n)$ חסומה, אז היא בהכרח מתכנסת.", "is_correct": False},
            {"id": "C", "label": "אם $(a_n)$ מונוטונית, אז היא בהכרח מתכנסת לגבול סופי.", "is_correct": False},
            {"id": "D", "label": "אם $a_{n+1} - a_n \\to 0$, אז $(a_n)$ בהכרח סדרת קושי.", "is_correct": False},
        ],
        "hints_json": ["זכור דוגמאות נגדיות: $(-1)^n$, $a_n = n$, ו-$a_n = \\ln n$."],
        "official_solution_md": "התשובה הנכונה היא **A** (זהו בדיוק משפט בולצאנו-ויירשטראס). B נפסלת ע\"י $(-1)^n$, C נפסלת ע\"י $a_n = n$, ו-D נפסלת ע\"י $a_n = \\ln n$ או $\\sum_{k=1}^n \\frac{1}{k}$.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-03-T2-01",
        "module_id": "CALC-03",
        "atomic_unit_id": "CALC-03-U2",
        "tier": 2,
        "exercise_type": "math_proof",
        "title": "סדרה רקורסיבית: הוכחת חסימות, מונוטוניות ומציאת הגבול",
        "prompt_md": (
            "נתונה הסדרה $a_1 = 1,\\; a_{n+1} = \\sqrt{2 + a_n}$ לכל $n \\ge 1$.\n"
            "1. הוכח באינדוקציה כי $1 \\le a_n < 2$ לכל $n \\in \\mathbb{N}$.\n"
            "2. הוכח כי $(a_n)$ עולה מונוטונית, הסיק שהיא מתכנסת, ומצא את $\\lim_{n\\to\\infty} a_n$."
        ),
        "hints_json": [
            "בדוק את סימן $a_{n+1}^2 - a_n^2 = 2 + a_n - a_n^2 = (2 - a_n)(a_n + 1)$.",
            "לאחר שהוכחת קיום גבול $L$, השווה $L = \\sqrt{2 + L}$ ופסול את השורש השלילי.",
        ],
        "official_solution_md": (
            "1. **חסימות באינדוקציה:** בסיס $n=1$: $1 \\le a_1 = 1 < 2$. הנחה: $1 \\le a_n < 2$. צעד: $3 \\le 2 + a_n < 4 \\implies 1 < \\sqrt{3} \\le a_{n+1} < 2$.\n"
            "2. **מונוטוניות:** $a_{n+1}^2 - a_n^2 = 2 + a_n - a_n^2 = (2 - a_n)(a_n + 1) > 0$ כי $1 \\le a_n < 2$. מאחר ש-$a_n > 0$, מתקיים $a_{n+1} > a_n$ (עולה).\n"
            "סדרה עולה וחסומה מלעיל מתכנסת לגבול סופי $L \\in [1, 2]$.\n"
            "מעבר לגבול בנוסחת הנסיגה: $L = \\sqrt{2 + L} \\implies L^2 - L - 2 = 0 \\implies (L-2)(L+1) = 0$. מאחר ש-$L \\ge 1$, מתקיים $L = 2$."
        ),
        "grading_rubric": "הוכחת חסימות באינדוקציה (35%), הוכחת מונוטוניות עולה והסקת התכנסות (35%), פתרון $L=2$ ופסילת $-1$ (30%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-03-T3-01",
        "module_id": "CALC-03",
        "atomic_unit_id": "CALC-03-U4",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: קריטריון קושי ודוגמה נגדית לסדרה מתבדרת",
        "prompt_md": (
            "1. תהי $S_n = \\sum_{k=1}^n \\frac{1}{k}$. הוכח ישירות בעזרת קריטריון קושי כי $(S_n)$ אינה מתכנסת.\n"
            "2. תהי $(x_n)$ סדרה המקיימת $|x_{n+1} - x_n| \\le \\frac{1}{2^n}$ לכל $n \\ge 1$. הוכח כי $(x_n)$ מתכנסת."
        ),
        "hints_json": [
            "בחלק 1: הערך את ההפרש $|S_{2n} - S_n| = \\frac{1}{n+1} + \\dots + \\frac{1}{2n} \\ge n \\cdot \\frac{1}{2n} = \\frac{1}{2}$.",
            "בחלק 2: השתמש באי-שוויון המשולש על $|x_m - x_n|$ וסכום טור הנדסי.",
        ],
        "official_solution_md": (
            "1. לכל $n \\ge 1$: $S_{2n} - S_n = \\sum_{k=n+1}^{2n} \\frac{1}{k} \\ge \\sum_{k=n+1}^{2n} \\frac{1}{2n} = n\\cdot\\frac{1}{2n} = \\frac{1}{2}$.\n"
            "לכן עבור $\\varepsilon_0 = \\frac{1}{2}$ לא קיים $N$ כך שלכל $m > n > N$ יתקיים $|S_m - S_n| < \\frac{1}{2}$. לכן אינה סדרת קושי ואינה מתכנסת.\n"
            "2. לכל $m > n \\ge 1$, מאי-שוויון המשולש:\n"
            "$|x_m - x_n| \\le \\sum_{k=n}^{m-1} |x_{k+1} - x_k| \\le \\sum_{k=n}^{m-1} \\frac{1}{2^k} < \\frac{1}{2^{n-1}} \\xrightarrow{n\\to\\infty} 0$.\n"
            "לכן $(x_n)$ סדרת קושי ב-$\\mathbb{R}$, ומקריטריון קושי היא מתכנסת."
        ),
        "grading_rubric": "הוכחת $S_{2n}-S_n \\ge 1/2$ ושלילת קושי (50%), אי-שוויון המשולש וטור הנדסי $1/2^{n-1}$ להוכחת התכנסות $(x_n)$ (50%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # CALC-04 (existing: T2-01 gap_filler) -> add T1-01, T3-01, T3-02 (gap_filler)
    # =========================================================================
    {
        "id": "EX-CALC-04-T1-01",
        "module_id": "CALC-04",
        "atomic_unit_id": "CALC-04-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: מיון נקודות אי-רציפות",
        "prompt_md": "מהו סוג נקודת אי-הרציפות של $f(x) = \\frac{\\sin x}{x}$ ב-$x=0$, ושל $g(x) = \\frac{|x|}{x}$ ב-$x=0$?",
        "options_json": [
            {"id": "A", "label": "ב-$f$: סליקה; ב-$g$: קפיצה (מין ראשון).", "is_correct": True},
            {"id": "B", "label": "ב-$f$: מין שני; ב-$g$: סליקה.", "is_correct": False},
            {"id": "C", "label": "שתיהן נקודות אי-רציפות סליקות.", "is_correct": False},
            {"id": "D", "label": "ב-$f$: קפיצה; ב-$g$: אינסופית (מין שני).", "is_correct": False},
        ],
        "hints_json": ["בדוק את הגבולות החד-צדדיים ב-$0^+$ וב-$0^-$."],
        "official_solution_md": "התשובה הנכונה היא **A**. ב-$f$, הגבול ב-$0$ קיים וסופי ($1$) ולכן זו אי-רציפות סליקה. ב-$g$, הגבול מימין $1$ ומשמאל $-1$ (שניהם סופיים אך שונים) ולכן זו אי-רציפות קפיצה (מין ראשון).",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-04-T3-01",
        "module_id": "CALC-04",
        "atomic_unit_id": "CALC-04-U3",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: משפט ערך הביניים (נקודת שבת) ומשפט ויירשטראס",
        "prompt_md": (
            "תהי $f: [0, 1] \\to [0, 1]$ פונקציה רציפה.\n"
            "1. הוכח כי קיימת נקודה $c \\in [0, 1]$ כך ש-$f(c) = c$ (נקודת שבת).\n"
            "2. נתון בנוסף ש-$f(x) > 0$ לכל $x \\in [0, 1]$. הוכח כי קיים $\\alpha > 0$ כך ש-$f(x) \\ge \\alpha$ לכל $x \\in [0, 1]$."
        ),
        "hints_json": [
            "הגדר פונקציית עזר $g(x) = f(x) - x$ ובדוק את סימנה בקצוות $0$ ו-$1$.",
            "בחלק 2 הפעל את משפט ויירשטראס השני (קבלת מינימום) על הקטע הסגור $[0,1]$.",
        ],
        "official_solution_md": (
            "1. נגדיר $g(x) = f(x) - x$. כפונקציה הפרש של רציפות, $g$ רציפה ב-$[0,1]$.\n"
            "מתקיים $g(0) = f(0) \\ge 0$ (כי $f(0) \\in [0,1]$) ו-$g(1) = f(1) - 1 \\le 0$ (כי $f(1) \\le 1$).\n"
            "אם $g(0)=0$ או $g(1)=0$ מצאנו נקודת שבת; אחרת $g(0)>0>g(1)$ וממשפט ערך הביניים קיים $c \\in (0,1)$ עם $g(c)=0 \\implies f(c)=c$.\n"
            "2. מאחר ש-$f$ רציפה בקטע סגור $[0,1]$, לפי משפט ויירשטראס $f$ מקבלת מינימום גלובלי בנקודה $x_0 \\in [0,1]$. נבחר $\\alpha = f(x_0) > 0$, ואז $f(x) \\ge \\alpha > 0$ לכל $x \\in [0,1]$."
        ),
        "grading_rubric": "בניית $g(x)=f(x)-x$ ואימות תנאי ערך הביניים (55%), יישום משפט ויירשטראס לבחירת $\\alpha = f(x_0) > 0$ (45%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-04-T3-02",
        "module_id": "CALC-04",
        "atomic_unit_id": "CALC-04-U4",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "[השלמת פער] רמת מבחן: רציפות במ\"ש של $\\frac{\\sin x}{x}$ ושלילת רציפות במ\"ש של $\\sin(x^2)$",
        "prompt_md": (
            "1. הוכח כי $f(x) = \\frac{\\sin x}{x}$ רציפה במידה שווה ב-$(0, \\infty)$.\n"
            "2. הוכח כי $g(x) = \\sin(x^2)$ **אינה** רציפה במידה שווה ב-$[0, \\infty)$."
        ),
        "hints_json": [
            "בחלק 1: הרחב את $f$ ברציפות ל-$x=0$ (גבול $1$), והשתמש בגבול $0$ ב-$\\infty$ (קנטור על $[0, M]$ + תכונת זנב קטן מ-$\\varepsilon/2$).",
            "בחלק 2: בחר $x_n = \\sqrt{2\\pi n}$ ו-$y_n = \\sqrt{2\\pi n + \\pi/2}$.",
        ],
        "official_solution_md": (
            "1. נגדיר $\\tilde{f}(0)=1$ ו-$\\tilde{f}(x)=\\frac{\\sin x}{x}$ ל-$x>0$. אז $\\tilde{f}$ רציפה ב-$[0,\\infty)$ ומתקיים $\\lim_{x\\to\\infty} \\tilde{f}(x) = 0$.\n"
            "יהי $\\varepsilon > 0$. קיים $M > 0$ כך שלכל $x \\ge M$, $|\\tilde{f}(x)| < \\frac{\\varepsilon}{2}$, לכן לכל $x,y \\ge M$ מתקיים $|\\tilde{f}(x)-\\tilde{f}(y)| < \\varepsilon$.\n"
            "בקטע הסגור $[0, M+1]$ הפונקציה רציפה במ\"ש ממשפט קנטור, ולכן קיים $\\delta_1 \\in (0, 1)$ מתאים. בחירת $\\delta = \\min(\\delta_1, 1)$ מבטיחה שכל זוג עם $|x-y|<\\delta$ נופל במלואו ב-$[0, M+1]$ או ב-$[M,\\infty)$, ומכאן רציפות במ\"ש.\n"
            "2. נבחר $x_n = \\sqrt{2\\pi n}$ ו-$y_n = \\sqrt{2\\pi n + \\frac{\\pi}{2}}$. אז $|y_n - x_n| = \\frac{\\pi/2}{\\sqrt{2\\pi n + \\pi/2} + \\sqrt{2\\pi n}} \\to 0$, "
            "אך $|g(y_n) - g(x_n)| = |1 - 0| = 1 \\not\\to 0$. לכן $g$ אינה רציפה במ\"ש."
        ),
        "grading_rubric": "הרחבה ל-$0$ ופיצול $[0,M+1]$ מול $[M,\\infty)$ עם קנטור (55%), זוג סדרות תקין עם $y_n-x_n\\to 0$ ו-$|g(y_n)-g(x_n)|=1$ (45%).",
        "is_gap_filler": True,
    },
    # =========================================================================
    # CALC-05 -> T1, T2, T3
    # =========================================================================
    {
        "id": "EX-CALC-05-T1-01",
        "module_id": "CALC-05",
        "atomic_unit_id": "CALC-05-U1",
        "tier": 1,
        "exercise_type": "math_calc",
        "title": "חימום: גזירות בנקודה וגזירה לוגריתמית",
        "prompt_md": (
            "1. חשב את הנגזרת של $f(x) = x^{\\sin x}$ עבור $x > 0$.\n"
            "2. קבע האם $g(x) = x |x|$ גזירה ב-$x = 0$, ואם כן מצא את $g'(0)$."
        ),
        "hints_json": [
            "רשום $x^{\\sin x} = e^{\\sin x \\cdot \\ln x}$ וגזור לפי כלל השרשרת.",
            "בחלק 2 השתמש בהגדרת הנגזרת $\\lim_{h\\to 0}\\frac{g(h)-g(0)}{h}$.",
        ],
        "official_solution_md": (
            "1. $f(x) = e^{\\sin x \\ln x} \\implies f'(x) = x^{\\sin x}\\left(\\cos x \\ln x + \\frac{\\sin x}{x}\\right)$.\n"
            "2. $\\lim_{h\\to 0}\\frac{h|h| - 0}{h} = \\lim_{h\\to 0} |h| = 0$. לכן $g$ גזירה ב-$0$ ו-$g'(0) = 0$."
        ),
        "grading_rubric": "גזירה לוגריתמית נכונה (50%), שימוש בהגדרת הנגזרת וקבלת $g'(0)=0$ (50%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-05-T2-01",
        "module_id": "CALC-05",
        "atomic_unit_id": "CALC-05-U2",
        "tier": 2,
        "exercise_type": "math_proof",
        "title": "הוכחת אי-שוויון באמצעות משפט הערך הממוצע של לגראנז'",
        "prompt_md": (
            "הוכח באמצעות משפט הערך הממוצע של לגראנז' כי לכל $x > 0$ מתקיים:\n"
            "$$\\frac{x}{1 + x} < \\ln(1 + x) < x$$"
        ),
        "hints_json": ["הפעל את משפט לגראנז' על $f(t) = \\ln(1+t)$ בקטע $[0, x]$ ובדוק חסמים על $f'(c) = \\frac{1}{1+c}$ עבור $c \\in (0, x)$."],
        "official_solution_md": (
            "נגדיר $f(t) = \\ln(1+t)$ בקטע $[0, x]$ ($x > 0$). הפונקציה רציפה ב-$[0, x]$ וגזירה ב-$(0, x)$ עם $f'(t) = \\frac{1}{1+t}$.\n"
            "ממשפט לגראנז' קיימת $c \\in (0, x)$ כך ש-:\n"
            "$$\\frac{\\ln(1+x) - \\ln(1)}{x - 0} = \\frac{1}{1 + c}$$\n"
            "מאחר ש-$0 < c < x$, מתקיים $\\frac{1}{1+x} < \\frac{1}{1+c} < 1$. הכפלה ב-$x > 0$ נותנת בדיוק $\\frac{x}{1+x} < \\ln(1+x) < x$."
        ),
        "grading_rubric": "אימות תנאי לגראנז' על $[0,x]$ (25%), רישום $\\frac{\\ln(1+x)}{x} = \\frac{1}{1+c}$ (40%), חסימת $c \\in (0,x)$ וסגירת האי-שוויון (35%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-05-T3-01",
        "module_id": "CALC-05",
        "atomic_unit_id": "CALC-05-U3",
        "tier": 3,
        "exercise_type": "math_calc",
        "title": "רמת מבחן: משפט רול (מספר שורשים) וכלל לופיטל תחת אימות תנאים",
        "prompt_md": (
            "1. הוכח כי למשוואה $x^5 + 5x + 1 = 0$ יש **בדיוק פתרון ממשי אחד**.\n"
            "2. חשב את הגבול $\\lim_{x \\to 0^+} (\\cos x)^{1/x^2}$ (בדוק תנאי לופיטל!)."
        ),
        "hints_json": [
            "לקיום פתרון השתמש בערך הביניים; ליחידות הראה $f'(x) > 0$ (או סתירה ממשפט רול).",
            "בחלק 2 עבור ל-$\\exp\\left(\\frac{\\ln(\\cos x)}{x^2}\\right)$ והפעל לופיטל על אי-וודאות $0/0$.",
        ],
        "official_solution_md": (
            "1. נגדיר $f(x) = x^5 + 5x + 1$. $f$ רציפה וגזירה בכל $\\mathbb{R}$, $f(-1) = -5 < 0$ ו-$f(0) = 1 > 0$, לכן מערך הביניים קיים לפחות שורש אחד.\n"
            "יחידות: אילו היו שני שורשים $a < b$, ממשפט רול הייתה $c \\in (a,b)$ עם $f'(c) = 0$. אך $f'(x) = 5x^4 + 5 \\ge 5 > 0$ תמיד — סתירה! לכן יש בדיוק שורש אחד.\n"
            "2. נחשב את גבול הלוגריתם: $\\lim_{x\\to 0^+} \\frac{\\ln(\\cos x)}{x^2}$ (צורת $\\frac{0}{0}$).\n"
            "מכלל לופיטל: $\\lim_{x\\to 0^+} \\frac{-\\sin x / \\cos x}{2x} = \\lim_{x\\to 0^+} \\left(-\\frac{\\sin x}{x} \\cdot \\frac{1}{2\\cos x}\\right) = -\\frac{1}{2}$.\n"
            "מרציפות $e^u$ הגבול הוא $e^{-1/2} = \\frac{1}{\\sqrt{e}}$."
        ),
        "grading_rubric": "קיום שורש מערך הביניים (25%), יחידות מרול/$f'>0$ (25%), מעבר ל-$\\ln$ ולופיטל תקין (35%), תוצאה סופית $e^{-1/2}$ (15%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # CALC-06 (existing: T2-01 gap_filler) -> add T1-01, T3-01, T3-02 (gap_filler)
    # =========================================================================
    {
        "id": "EX-CALC-06-T1-01",
        "module_id": "CALC-06",
        "atomic_unit_id": "CALC-06-U1",
        "tier": 1,
        "exercise_type": "math_calc",
        "title": "חימום: פיתוח מקלורן מסדר 3 וחישוב גבול מהיר",
        "prompt_md": (
            "מצא את פולינום מקלורן מסדר 3 של $f(x) = \\ln(1 + 2x)$ (עם שארית פאנו $o(x^3)$), "
            "וחשב בעזרתו את $\\lim_{x\\to 0} \\frac{\\ln(1+2x) - 2x + 2x^2}{x^3}$."
        ),
        "hints_json": ["הצב $u = 2x$ בפיתוח $\\ln(1+u) = u - \\frac{u^2}{2} + \\frac{u^3}{3} + o(u^3)$."],
        "official_solution_md": (
            "$\\ln(1+2x) = 2x - \\frac{(2x)^2}{2} + \\frac{(2x)^3}{3} + o(x^3) = 2x - 2x^2 + \\frac{8}{3}x^3 + o(x^3)$.\n"
            "לכן הגבול הוא $\\lim_{x\\to 0} \\frac{\\frac{8}{3}x^3 + o(x^3)}{x^3} = \\frac{8}{3}$."
        ),
        "grading_rubric": "פיתוח מדויק $2x - 2x^2 + \\frac{8}{3}x^3 + o(x^3)$ (60%), חישוב הגבול $8/3$ (40%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-06-T3-01",
        "module_id": "CALC-06",
        "atomic_unit_id": "CALC-06-U2",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: חסימת שגיאה עם שארית לגראנז' עבור $\\sin(0.1)$",
        "prompt_md": (
            "1. רשום את נוסחת טיילור מסדר 3 של $\\sin x$ סביב $x_0 = 0$ עם שארית לגראנז' $R_3(x)$.\n"
            "2. הוכח כי הקירוב $\\sin(0.1) \\approx 0.1 - \\frac{(0.1)^3}{6}$ מדויק עד כדי שגיאה הקטנה מ-$10^{-7}$."
        ),
        "hints_json": ["שים לב שהנגזרת הרביעית ב-$0$ מתאפסת! לכן ניתן להשתמש גם בשארית מסדר 4 (הנגזרת החמישית היא $\\cos c$ שחסומה ע\"י $1$)."],
        "official_solution_md": (
            "1. $P_3(x) = x - \\frac{x^3}{6}$. מאחר ש-$f^{(4)}(0)=0$, למעשה $P_4(x)=P_3(x)$ והשארית מסדר 4 היא:\n"
            "$$R_4(x) = \\frac{f^{(5)}(c)}{5!}x^5 = \\frac{\\cos c}{120}x^5, \\quad c \\in (0, x)$$\n"
            "2. עבור $x = 0.1$: $|R_4(0.1)| \\le \\frac{1}{120}(0.1)^5 = \\frac{10^{-5}}{120} = \\frac{1}{1.2}\\cdot 10^{-7} < 10^{-7}$."
        ),
        "grading_rubric": "פיתוח $x - x^3/6$ וזיהוי $P_4=P_3$ (40%), רישום שארית לגראנז' $\\frac{\\cos c}{120}x^5$ (35%), חסימת $|\\cos c|\\le 1$ ואי-שוויון $< 10^{-7}$ (25%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-06-T3-02",
        "module_id": "CALC-06",
        "atomic_unit_id": "CALC-06-U3",
        "tier": 3,
        "exercise_type": "math_calc",
        "title": "[השלמת פער] רמת מבחן: חקירה מלאה כולל קמירות ופיתול של $f(x) = x e^{-x^2/2}$",
        "prompt_md": (
            "ערוך חקירה מלאה לפונקציה $f(x) = x e^{-x^2/2}$:\n"
            "1. תחום הגדרה, זוגיות ואסימפטוטות ב-$\\pm\\infty$.\n"
            "2. תחומי עלייה/ירידה ונקודות קיצון מוחלטות.\n"
            "3. תחומי קמירות/קעירות וכל נקודות הפיתול."
        ),
        "hints_json": [
            "גזור פעם ראשונה: $f'(x) = (1 - x^2)e^{-x^2/2}$.",
            "גזור פעם שנייה: $f''(x) = x(x^2 - 3)e^{-x^2/2}$ — שים לב ל-3 נקודות פיתול!",
        ],
        "official_solution_md": (
            "1. תחום: $\\mathbb{R}$, פונקציה אי-זוגית. אסימפטוטה אופקית $y = 0$ ב-$\\pm\\infty$ כי $\\lim_{x\\to\\pm\\infty} x e^{-x^2/2} = 0$.\n"
            "2. $f'(x) = (1 - x^2)e^{-x^2/2} = 0 \\iff x = \\pm 1$. עולה ב-$(-1, 1)$, יורדת ב-$(-\\infty, -1)$ וב-$(1, \\infty)$. "
            "מינימום מוחלט ב-$(-1, -e^{-1/2})$, מקסימום מוחלט ב-$(1, e^{-1/2})$.\n"
            "3. $f''(x) = (-2x - x(1-x^2))e^{-x^2/2} = x(x^2 - 3)e^{-x^2/2} = 0 \\iff x \\in \\{-\\sqrt{3}, 0, \\sqrt{3}\\}$.\n"
            "בכל 3 הנקודות $f''$ משנה סימן, ולכן שלוש נקודות פיתול: $x = 0, \\pm\\sqrt{3}$."
        ),
        "grading_rubric": "אי-זוגיות ואסימפטוטה $y=0$ (25%), נגזרת ראשונה וקיצון $\\pm 1$ (35%), נגזרת שנייה ו-3 נקודות פיתול $0, \\pm\\sqrt{3}$ (40%).",
        "is_gap_filler": True,
    },
    # =========================================================================
    # CALC-07 (existing: T2-01) -> add T1-01, T3-01
    # =========================================================================
    {
        "id": "EX-CALC-07-T1-01",
        "module_id": "CALC-07",
        "atomic_unit_id": "CALC-07-U1",
        "tier": 1,
        "exercise_type": "math_calc",
        "title": "חימום: אינטגרציה בחלקים והצבה בסיסית",
        "prompt_md": "חשב את האינטגרל המסוים $\\int_{1}^{e} x \\ln x \\, dx$.",
        "hints_json": ["בחר $u = \\ln x,\\; v' = x$ לאינטגרציה בחלקים."],
        "official_solution_md": (
            "אינטגרציה בחלקים עם $u = \\ln x,\\; v = \\frac{x^2}{2}$:\n"
            "$$\\int_1^e x\\ln x\\,dx = \\left[\\frac{x^2}{2}\\ln x\\right]_1^e - \\int_1^e \\frac{x}{2}\\,dx = \\frac{e^2}{2} - \\left[\\frac{x^2}{4}\\right]_1^e = \\frac{e^2}{2} - \\frac{e^2 - 1}{4} = \\frac{e^2 + 1}{4}$$"
        ),
        "grading_rubric": "בחירת $u=\\ln x, v'=x$ ויישום חלקים (55%), הצבת גבולות וקבלת $(e^2+1)/4$ (45%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-07-T3-01",
        "module_id": "CALC-07",
        "atomic_unit_id": "CALC-07-U4",
        "tier": 3,
        "exercise_type": "math_calc",
        "title": "רמת מבחן: גבול של סכום רימן ופירוק לשברים חלקיים",
        "prompt_md": (
            "1. חשב את הגבול $\\lim_{n\\to\\infty} \\sum_{k=1}^{n} \\frac{n}{n^2 + k^2}$ ע\"י זיהוי כסכום רימן.\n"
            "2. חשב את האינטגרל $\\int \\frac{dx}{x^3 + x}$."
        ),
        "hints_json": [
            "הוצא $n^2$ מהמכנה לקבלת $\\frac{1}{n}\\sum_{k=1}^n \\frac{1}{1+(k/n)^2}$.",
            "בחלק 2 פרק $\\frac{1}{x(x^2+1)} = \\frac{A}{x} + \\frac{Bx+C}{x^2+1}$.",
        ],
        "official_solution_md": (
            "1. $\\sum_{k=1}^n \\frac{n}{n^2+k^2} = \\frac{1}{n}\\sum_{k=1}^n \\frac{1}{1+(k/n)^2} \\xrightarrow{n\\to\\infty} \\int_0^1 \\frac{dx}{1+x^2} = [\\arctan x]_0^1 = \\frac{\\pi}{4}$.\n"
            "2. $\\frac{1}{x(x^2+1)} = \\frac{1}{x} - \\frac{x}{x^2+1}$, ולכן:\n"
            "$$\\int \\frac{dx}{x^3+x} = \\ln|x| - \\frac{1}{2}\\ln(x^2+1) + C$$"
        ),
        "grading_rubric": "זיהוי סכום רימן וחישוב $\\pi/4$ (50%), פירוק לשברים חלקיים ואינטגרציה מדויקת $+ C$ (50%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # CALC-08 -> T1, T2, T3
    # =========================================================================
    {
        "id": "EX-CALC-08-T1-01",
        "module_id": "CALC-08",
        "atomic_unit_id": "CALC-08-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: התנאי ההכרחי להתכנסות טור מספרי",
        "prompt_md": "נתון הטור $\\sum_{n=1}^{\\infty} \\frac{n}{2n + 1}$. מה ניתן לקבוע עליו מידית?",
        "options_json": [
            {"id": "A", "label": "מתבדר, כי האיבר הכללי שואף ל-$\\frac{1}{2} \\ne 0$.", "is_correct": True},
            {"id": "B", "label": "מתכנס, כי האיבר הכללי חסום.", "is_correct": False},
            {"id": "C", "label": "מתכנס בתנאי לפי מבחן המנה.", "is_correct": False},
            {"id": "D", "label": "מתכנס כי $\\lim_{n\\to\\infty} a_n$ קיים וסופי.", "is_correct": False},
        ],
        "hints_json": ["אם טור מתכנס, אז בהכרח $a_n \\to 0$."],
        "official_solution_md": "התשובה הנכונה היא **A**. $\\lim_{n\\to\\infty} \\frac{n}{2n+1} = \\frac{1}{2} \\ne 0$, ולכן הטור מתבדר מהפרת התנאי ההכרחי.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-08-T2-01",
        "module_id": "CALC-08",
        "atomic_unit_id": "CALC-08-U2",
        "tier": 2,
        "exercise_type": "math_proof",
        "title": "מבחן ההשוואה הגבולי ומבחן המנה לטורים חיוביים",
        "prompt_md": (
            "קבע (עם הוכחה מלאה) האם הטורים הבאים מתכנסים או מתבדרים:\n"
            "1. $\\sum_{n=1}^{\\infty} \\frac{\\sqrt{n} + 1}{n^2 + 3n + 5}$\n"
            "2. $\\sum_{n=1}^{\\infty} \\frac{n!}{n^n}$"
        ),
        "hints_json": [
            "בחלק 1 השווה גבולית לטור $p$-הרמוני $\\sum \\frac{1}{n^{3/2}}$.",
            "בחלק 2 הפעל מבחן המנה ושים לב לגבול $\\left(1 + \\frac{1}{n}\\right)^n \\to e$.",
        ],
        "official_solution_md": (
            "1. טור חיובי. נשווה גבולית ל-$b_n = \\frac{1}{n^{3/2}}$: "
            "$\\frac{a_n}{b_n} = \\frac{n^2 + n^{3/2}}{n^2 + 3n + 5} \\to 1 \\in (0,\\infty)$. מאחר ש-$\\sum n^{-3/2}$ מתכנס ($p=3/2>1$), הטור **מתכנס**.\n"
            "2. לפי מבחן המנה:\n"
            "$\\frac{a_{n+1}}{a_n} = \\frac{(n+1)!}{(n+1)^{n+1}} \\cdot \\frac{n^n}{n!} = \\left(\\frac{n}{n+1}\\right)^n = \\frac{1}{(1+1/n)^n} \\to \\frac{1}{e} < 1$. לכן הטור **מתכנס**."
        ),
        "grading_rubric": "השוואה גבולית ל-$n^{-3/2}$ ונימוק $p=3/2>1$ (50%), חישוב מבחן המנה וקבלת $1/e < 1$ (50%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-08-T3-01",
        "module_id": "CALC-08",
        "atomic_unit_id": "CALC-08-U3",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: התכנסות בהחלט מול התכנסות בתנאי (לייבניץ)",
        "prompt_md": (
            "קבע האם הטור $\\sum_{n=2}^{\\infty} \\frac{(-1)^n}{n \\ln n}$ מתכנס בהחלט, מתכנס בתנאי, או מתבדר. נמק את כל תנאי המבחנים שבהם אתה משתמש."
        ),
        "hints_json": [
            "לבדיקת התכנסות בהחלט השתמש במבחן האינטגרל (או מבחן העיבוי של קושי) על $\\sum \\frac{1}{n\\ln n}$.",
            "לבדיקת התכנסות בתנאי בדוק את 3 תנאי מבחן לייבניץ.",
        ],
        "official_solution_md": (
            "1. **התכנסות בהחלט:** נבדוק $\\sum_{n=2}^\\infty \\frac{1}{n\\ln n}$. הפונקציה $f(x)=\\frac{1}{x\\ln x}$ חיובית, רציפה ויורדת ל-$x \\ge 2$.\n"
            "$\\int_2^\\infty \\frac{dx}{x\\ln x} = [\\ln(\\ln x)]_2^\\infty = \\infty$, ולכן ממבחן האינטגרל טור הערכים המוחלטים **מתבדר** (אין התכנסות בהחלט).\n"
            "2. **התכנסות בתנאי (לייבניץ):** נסמן $b_n = \\frac{1}{n\\ln n}$. מתקיים $b_n > 0$, $b_{n+1} < b_n$ (מונוטונית יורדת), ו-$\\lim_{n\\to\\infty} b_n = 0$.\n"
            "לכן ממבחן לייבניץ הטור מתכנס — ומכאן הוא **מתכנס בתנאי**."
        ),
        "grading_rubric": "שלילת התכנסות בהחלט דרך מבחן האינטגרל/עיבוי (55%), בדיקת 3 תנאי לייבניץ והסקת התכנסות בתנאי (45%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # CALC-09 (existing: T3-01) -> add T1-01, T2-01
    # =========================================================================
    {
        "id": "EX-CALC-09-T1-01",
        "module_id": "CALC-09",
        "atomic_unit_id": "CALC-09-U1",
        "tier": 1,
        "exercise_type": "math_calc",
        "title": "חימום: רדיוס התכנסות של טור חזקות",
        "prompt_md": "מצא את רדיוס ההתכנסות $R$ של טור החזקות $\\sum_{n=0}^{\\infty} \\frac{2^n}{n!} (x - 1)^n$, וקבע היכן הוא מתכנס.",
        "hints_json": ["הפעל מבחן המנה על המקדמים $a_n = 2^n / n!$."],
        "official_solution_md": (
            "$R = \\lim_{n\\to\\infty} \\left|\\frac{a_n}{a_{n+1}}\\right| = \\lim_{n\\to\\infty} \\frac{2^n}{n!} \\cdot \\frac{(n+1)!}{2^{n+1}} = \\lim_{n\\to\\infty} \\frac{n+1}{2} = \\infty$.\n"
            "לכן הטור מתכנס בהחלט לכל $x \\in \\mathbb{R}$ (וסכומו הוא $e^{2(x-1)}$)."
        ),
        "grading_rubric": "חישוב יחס מקדמים $\\frac{n+1}{2} \\to \\infty$ (65%), מסקנת התכנסות לכל $x\\in\\mathbb{R}$ (35%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-09-T2-01",
        "module_id": "CALC-09",
        "atomic_unit_id": "CALC-09-U3",
        "tier": 2,
        "exercise_type": "math_calc",
        "title": "גזירה ואינטגרציה איבר-איבר של טור חזקות לחישוב סכום טור",
        "prompt_md": (
            "1. פתח את $f(x) = \\frac{1}{(1-x)^2}$ לטור מקלורן וציין את תחום ההתכנסות.\n"
            "2. השתמש בכך לחישוב הסכום המדויק של הטור המספרי $\\sum_{n=1}^{\\infty} \\frac{n}{3^n}$."
        ),
        "hints_json": [
            "גזור איבר-איבר את הטור ההנדסי $\\frac{1}{1-x} = \\sum_{n=0}^\\infty x^n$ בתוך $(-1,1)$.",
            "הכפל ב-$x$ והצב $x = \\frac{1}{3}$.",
        ],
        "official_solution_md": (
            "1. לכל $|x| < 1$: $\\frac{1}{1-x} = \\sum_{n=0}^\\infty x^n$. גזירה איבר-איבר בתוך תחום ההתכנסות נותנת:\n"
            "$$\\frac{1}{(1-x)^2} = \\sum_{n=1}^{\\infty} n x^{n-1}, \\quad |x| < 1$$\n"
            "2. נכפול ב-$x$: $\\sum_{n=1}^\\infty n x^n = \\frac{x}{(1-x)^2}$. נציב $x = \\frac{1}{3} \\in (-1,1)$:\n"
            "$$\\sum_{n=1}^{\\infty} \\frac{n}{3^n} = \\frac{1/3}{(2/3)^2} = \\frac{1/3}{4/9} = \\frac{3}{4}$$"
        ),
        "grading_rubric": "גזירה איבר-איבר של הטור ההנדסי וציון $|x|<1$ (50%), כפל ב-$x$ והצבת $x=1/3$ לקבלת $3/4$ (50%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # CALC-10 -> T1, T2, T3
    # =========================================================================
    {
        "id": "EX-CALC-10-T1-01",
        "module_id": "CALC-10",
        "atomic_unit_id": "CALC-10-U1",
        "tier": 1,
        "exercise_type": "math_calc",
        "title": "חימום: חישוב אינטגרל מוכלל מסוג ראשון ושני",
        "prompt_md": (
            "חשב (או הוכח התבדרות) עבור:\n"
            "1. $\\int_{1}^{\\infty} \\frac{dx}{x^3}$\n"
            "2. $\\int_{0}^{1} \\frac{dx}{\\sqrt{x}}$"
        ),
        "hints_json": ["רשום את האינטגרל המוכלל במפורש כגבול ($\\lim_{M\\to\\infty}$ ו-$\\lim_{\\varepsilon\\to 0^+}$)."],
        "official_solution_md": (
            "1. $\\lim_{M\\to\\infty} \\left[-\\frac{1}{2x^2}\\right]_1^M = \\lim_{M\\to\\infty} \\left(\\frac{1}{2} - \\frac{1}{2M^2}\\right) = \\frac{1}{2}$ (מתכנס).\n"
            "2. $\\lim_{\\varepsilon\\to 0^+} [2\\sqrt{x}]_\\varepsilon^1 = \\lim_{\\varepsilon\\to 0^+} (2 - 2\\sqrt{\\varepsilon}) = 2$ (מתכנס)."
        ),
        "grading_rubric": "כתיבה כגבול וחישוב $1/2$ לסוג ראשון (50%), כתיבה כגבול וחישוב $2$ לסוג שני (50%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-10-T2-01",
        "module_id": "CALC-10",
        "atomic_unit_id": "CALC-10-U2",
        "tier": 2,
        "exercise_type": "math_proof",
        "title": "אינטגרל מוכלל מעורב (פיצול לנקודת $0$ ו-$\\infty$) עם פרמטר $p$",
        "prompt_md": (
            "מצא עבור אילו ערכי $p \\in \\mathbb{R}$ מתכנס האינטגרל המוכלל:\n"
            "$$\\int_{0}^{\\infty} \\frac{dx}{x^p (1 + x)}$$"
        ),
        "hints_json": [
            "פצל לשני אינטגרלים: $\\int_0^1$ (נקודת סינגולריות ב-$0$) ו-$\\int_1^\\infty$ (סוג ראשון).",
            "האינטגרל כולו מתכנס אם ורק אם **שניהם** מתכנסים בו-זמנית!",
        ],
        "official_solution_md": (
            "נפצל ב-$x=1$: $I = \\int_0^1 \\frac{dx}{x^p(1+x)} + \\int_1^\\infty \\frac{dx}{x^p(1+x)} = I_1 + I_2$.\n"
            "- ב-$I_1$ ($x \\to 0^+$): $\\frac{1}{x^p(1+x)} \\sim \\frac{1}{x^p}$. ממבחן ההשוואה הגבולי $I_1$ מתכנס $\\iff p < 1$.\n"
            "- ב-$I_2$ ($x \\to \\infty$): $\\frac{1}{x^p(1+x)} \\sim \\frac{1}{x^{p+1}}$. ממבחן ההשוואה הגבולי $I_2$ מתכנס $\\iff p + 1 > 1 \\iff p > 0$.\n"
            "חיתוך שני התנאים: האינטגרל מתכנס אם ורק אם $0 < p < 1$."
        ),
        "grading_rubric": "פיצול תקין ל-$[0,1]$ ו-$[1,\\infty)$ (25%), ניתוח $I_1$ וקבלת $p<1$ (35%), ניתוח $I_2$ וקבלת $p>0$ וחיתוך $(0,1)$ (40%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CALC-10-T3-01",
        "module_id": "CALC-10",
        "atomic_unit_id": "CALC-10-U3",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: התכנסות בתנאי של אינטגרל דיריכלה $\\int_1^\\infty \\frac{\\sin x}{x} dx$",
        "prompt_md": (
            "הוכח כי האינטגרל $\\int_{1}^{\\infty} \\frac{\\sin x}{x} \\, dx$ **מתכנס** (ע\"י אינטגרציה בחלקים או דיריכלה), "
            "אך **אינו מתכנס בהחלט** (כלומר $\\int_1^\\infty \\frac{|\\sin x|}{x} dx = \\infty$)."
        ),
        "hints_json": [
            "להתכנסות: בצע אינטגרציה בחלקים עם $u = 1/x,\\; v' = \\sin x$ והראה ש-$\\int_1^\\infty \\frac{\\cos x}{x^2} dx$ מתכנס בהחלט.",
            "לשלילת התכנסות בהחלט: השתמש ב-$|\\sin x| \\ge \\sin^2 x = \\frac{1 - \\cos(2x)}{2}$.",
        ],
        "official_solution_md": (
            "1. **התכנסות:** לכל $M > 1$, אינטגרציה בחלקים נותנת:\n"
            "$\\int_1^M \\frac{\\sin x}{x} dx = \\left[-\\frac{\\cos x}{x}\\right]_1^M - \\int_1^M \\frac{\\cos x}{x^2} dx = \\cos 1 - \\frac{\\cos M}{M} - \\int_1^M \\frac{\\cos x}{x^2} dx$.\n"
            "כש-$M \\to \\infty$, $\\frac{\\cos M}{M} \\to 0$ ו-$\\left|\\frac{\\cos x}{x^2}\\right| \\le \\frac{1}{x^2}$ אינטגרבילי ב-$[1,\\infty)$, ולכן הגבול קיים וסופי.\n"
            "2. **אי-התכנסות בהחלט:** מאחר ש-$|\\sin x| \\le 1$, מתקיים $|\\sin x| \\ge \\sin^2 x = \\frac{1 - \\cos(2x)}{2}$.\n"
            "לכן $\\int_1^M \\frac{|\\sin x|}{x} dx \\ge \\frac{1}{2}\\int_1^M \\frac{dx}{x} - \\frac{1}{2}\\int_1^M \\frac{\\cos(2x)}{x} dx$.\n"
            "האינטגרל השני מתכנס (אותו טיעון חלקים), בעוד $\\frac{1}{2}\\ln M \\to \\infty$, לכן $\\int_1^\\infty \\frac{|\\sin x|}{x} dx = \\infty$."
        ),
        "grading_rubric": "אינטגרציה בחלקים/דיריכלה והסקת התכנסות (50%), אי-שוויון $|\\sin x|\\ge \\sin^2 x = \\frac{1-\\cos 2x}{2}$ והסקת התבדרות לוגריתמית (50%).",
        "is_gap_filler": False,
    },
]
