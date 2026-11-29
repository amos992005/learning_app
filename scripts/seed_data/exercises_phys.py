"""
Sprint 4 Exercise Expansion — Physics 1M (01140071, PHYS-01..11).
Completes 100% Tier 1 / Tier 2 / Tier 3 coverage across all 11 Physics 1M modules,
with extra depth on gap-filler PHYS-09-U3 (forced damped oscillations & resonance),
Dado's reordered friction/rigid-body dynamics, Livio's gravitation, and Special Relativity.
"""

EXERCISES_PHYS = [
    # =========================================================================
    # PHYS-01 -> T1, T2, T3
    # =========================================================================
    {
        "id": "EX-PHYS-01-T1-01",
        "module_id": "PHYS-01",
        "atomic_unit_id": "PHYS-01-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: שטח מקבילית ומכפלה מעורבת של וקטורים",
        "prompt_md": "נתונים שני וקטורים $\\vec{A}$ ו-$\\vec{B}$ במישור $xy$ שאורכיהם $4$ ו-$5$ והזווית ביניהם $30^\\circ$. מהו גודל המכפלה הווקטורית $|\\vec{A}\\times\\vec{B}|$?",
        "options_json": [
            {"id": "A", "label": "$10$, כי $|\\vec{A}\\times\\vec{B}| = AB\\sin 30^\\circ = 20 \\cdot \\frac{1}{2} = 10$.", "is_correct": True},
            {"id": "B", "label": "$10\\sqrt{3}$, כי משתמשים ב-$\\cos 30^\\circ$.", "is_correct": False},
            {"id": "C", "label": "$20$, כי שניהם במישור $xy$.", "is_correct": False},
            {"id": "D", "label": "$0$, כי וקטורים באותו מישור מקבילים.", "is_correct": False},
        ],
        "hints_json": ["זכור: במכפלה סקלרית $\\cos\\theta$, ובמכפלה וקטורית $\\sin\\theta$."],
        "official_solution_md": "התשובה הנכונה היא **A**. $|\\vec{A}\\times\\vec{B}| = 4 \\cdot 5 \\cdot \\sin(30^\\circ) = 10$ (בכיוון $\\pm\\hat{z}$).",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-01-T2-01",
        "module_id": "PHYS-01",
        "atomic_unit_id": "PHYS-01-U2",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "פירוק וקטור לרכיב מקביל וניצב ונפח מקבילון",
        "prompt_md": (
            "נתונים הווקטורים $\\vec{a} = (3, 1, 2)$, $\\vec{b} = (1, 0, -1)$, $\\vec{c} = (0, 2, 1)$.\n"
            "1. פרק את $\\vec{a}$ ל-$\\vec{a}_{\\parallel} + \\vec{a}_{\\perp}$ ביחס לכיוון $\\vec{b}$.\n"
            "2. חשב את נפח המקבילון הנפרש ע\"י $\\vec{a}, \\vec{b}, \\vec{c}$ באמצעות המכפלה המעורבת $|\\vec{a}\\cdot(\\vec{b}\\times\\vec{c})|$."
        ),
        "hints_json": [
            "הרכיב המקביל הוא $\\vec{a}_{\\parallel} = \\frac{\\vec{a}\\cdot\\vec{b}}{|\\vec{b}|^2}\\vec{b}$, והניצב הוא $\\vec{a} - \\vec{a}_{\\parallel}$.",
            "בדוק ש-$\\vec{a}_{\\perp} \\cdot \\vec{b} = 0$ כאימות עצמי!",
        ],
        "official_solution_md": (
            "1. $\\vec{a}\\cdot\\vec{b} = 3 - 2 = 1$, $|\\vec{b}|^2 = 1 + 1 = 2$. לכן $\\vec{a}_{\\parallel} = \\frac{1}{2}(1, 0, -1) = (0.5, 0, -0.5)$.\n"
            "$\\vec{a}_{\\perp} = \\vec{a} - \\vec{a}_{\\parallel} = (2.5, 1, 2.5)$ (אימות: $2.5\\cdot 1 + 2.5(-1) = 0$).\n"
            "2. $\\vec{b}\\times\\vec{c} = (0 - (-2),\\; -(1 - 0),\\; 2 - 0) = (2, -1, 2)$.\n"
            "נפח: $V = |\\vec{a}\\cdot(\\vec{b}\\times\\vec{c})| = |3\\cdot 2 + 1(-1) + 2\\cdot 2| = |6 - 1 + 4| = 9$."
        ),
        "grading_rubric": "חישוב $\\vec{a}_{\\parallel}=(0.5,0,-0.5)$ (35%), חישוב $\\vec{a}_{\\perp}=(2.5,1,2.5)$ (25%), חישוב $\\vec{b}\\times\\vec{c}$ ונפח $V=9$ (40%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-01-T3-01",
        "module_id": "PHYS-01",
        "atomic_unit_id": "PHYS-01-U3",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "רמת מבחן: וקטורים אמיתיים מול פסבדו-וקטורים (היפוך מרחב $\\vec{r} \\to -\\vec{r}$)",
        "prompt_md": (
            "תחת שיקוף מרחבי (Parity) $\\vec{r} \\to -\\vec{r}$:\n"
            "1. קבע והסבר כיצד משתנים הווקטורים: מהירות $\\vec{v}$, תאוצה $\\vec{a}$, תנע זוויתי $\\vec{L} = \\vec{r}\\times\\vec{p}$, ומומנט כוח $\\vec{\\tau} = \\vec{r}\\times\\vec{F}$.\n"
            "2. קבע האם הגודל הסקלרי $H = \\vec{v}\\cdot\\vec{\\omega}$ (הליקיות) הוא סקלר אמיתי או פסבדו-סקלר, ונמק."
        ),
        "hints_json": [
            "וקטור קוטבי (אמיתי) הופך סימן תחת Parity; מכפלה וקטורית של שני וקטורים אמיתיים אינה הופכת סימן (פסבדו-וקטור).",
            "בדוק מה קורה למכפלה סקלרית בין וקטור אמיתי לפסבדו-וקטור.",
        ],
        "official_solution_md": (
            "1. מאחר שהזמן אינו משתנה בשיקוף מרחבי: $\\vec{v} = \\frac{d\\vec{r}}{dt} \\to -\\vec{v}$ ו-$\\vec{a} \\to -\\vec{a}$ (וקטורים אמיתיים/קוטביים), וכך גם $\\vec{p}$ ו-$\\vec{F}$.\n"
            "עבור $\\vec{L} = \\vec{r}\\times\\vec{p} \\to (-\\vec{r})\\times(-\\vec{p}) = +\\vec{L}$ ו-$\\vec{\\tau} = \\vec{r}\\times\\vec{F} \\to +\\vec{\\tau}$ — שניהם **פסבדו-וקטורים** (וקטורים ציריים).\n"
            "2. מאחר ש-$\\vec{v} \\to -\\vec{v}$ (וקטור אמיתי) ואילו $\\vec{\\omega} \\to +\\vec{\\omega}$ (פסבדו-וקטור), מתקיים $H = \\vec{v}\\cdot\\vec{\\omega} \\to (-\\vec{v})\\cdot(+\\vec{\\omega}) = -H$. "
            "לכן $H$ הוא **פסבדו-סקלר**."
        ),
        "grading_rubric": "סיווג $\\vec{v},\\vec{a}$ כווקטורים אמיתיים (25%), הוכחת $\\vec{L},\\vec{\\tau}$ כפסבדו-וקטורים דרך $(-\\vec{r})\\times(-\\vec{p})$ (40%), הוכחת $H$ כפסבדו-סקלר (35%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # PHYS-02 -> T1, T2, T3
    # =========================================================================
    {
        "id": "EX-PHYS-02-T1-01",
        "module_id": "PHYS-02",
        "atomic_unit_id": "PHYS-02-U1",
        "tier": 1,
        "exercise_type": "physics_problem",
        "title": "חימום: תנועה בליסטית — טווח מקסימלי וגובה שיא",
        "prompt_md": "פגז נורה מראש הקרקע במהירות $v_0 = 20\\text{ m/s}$ בזווית $\\theta = 30^\\circ$ מעל האופק ($g = 10\\text{ m/s}^2$). מצא את זמן השהייה באוויר $T$, גובה השיא $H$ והטווח האופקי $R$.",
        "hints_json": ["$v_{0x} = v_0\\cos\\theta,\\; v_{0y} = v_0\\sin\\theta$; $T = \\frac{2v_{0y}}{g}$, $H = \\frac{v_{0y}^2}{2g}$, $R = v_{0x}T$."],
        "official_solution_md": (
            "$v_{0y} = 20\\sin 30^\\circ = 10\\text{ m/s}$, $v_{0x} = 20\\cos 30^\\circ = 10\\sqrt{3}\\text{ m/s}$.\n"
            "- $T = \\frac{2\\cdot 10}{10} = 2\\text{ s}$.\n"
            "- $H = \\frac{10^2}{2\\cdot 10} = 5\\text{ m}$.\n"
            "- $R = 10\\sqrt{3} \\cdot 2 = 20\\sqrt{3} \\approx 34.64\\text{ m}$."
        ),
        "grading_rubric": "רכיבי מהירות (25%), זמן שהייה $T=2\\text{ s}$ (25%), גובה $H=5\\text{ m}$ (25%), טווח $20\\sqrt{3}\\text{ m}$ (25%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-02-T2-01",
        "module_id": "PHYS-02",
        "atomic_unit_id": "PHYS-02-U2",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "קינמטיקה פולרית מלאה של ספירלה אקספוננציאלית",
        "prompt_md": (
            "חלקיק נע במסלול פולרי הנתון ע\"י $r(t) = r_0 e^{\\alpha t}$ ו-$\\theta(t) = \\omega t$ ($r_0, \\alpha, \\omega > 0$ קבועים).\n"
            "1. חשב את וקטור המהירות $\\vec{v}(t)$ ואת וקטור התאוצה $\\vec{a}(t)$ בבסיס $(\\hat{r}, \\hat{\\theta})$.\n"
            "2. מצא את הזווית בין $\\vec{v}$ ל-$\\hat{r}$ והראה שהיא קבועה בזמן."
        ),
        "hints_json": [
            "השתמש ב-$\\vec{v} = \\dot{r}\\hat{r} + r\\dot{\\theta}\\hat{\\theta}$ וב-$\\vec{a} = (\\ddot{r} - r\\dot{\\theta}^2)\\hat{r} + (r\\ddot{\\theta} + 2\\dot{r}\\dot{\\theta})\\hat{\\theta}$.",
            "חשב $\\tan\\phi = \\frac{v_\\theta}{v_r}$.",
        ],
        "official_solution_md": (
            "1. $\\dot{r} = \\alpha r,\\; \\ddot{r} = \\alpha^2 r,\\; \\dot{\\theta} = \\omega,\\; \\ddot{\\theta} = 0$.\n"
            "- $\\vec{v}(t) = r_0 e^{\\alpha t}(\\alpha\\hat{r} + \\omega\\hat{\\theta})$.\n"
            "- $\\vec{a}(t) = r_0 e^{\\alpha t}[(\\alpha^2 - \\omega^2)\\hat{r} + 2\\alpha\\omega\\hat{\\theta}]$.\n"
            "2. $\\tan\\phi = \\frac{v_\\theta}{v_r} = \\frac{\\omega r}{\\alpha r} = \\frac{\\omega}{\\alpha} = \\text{const}$, לכן הזווית קבועה בזמן."
        ),
        "grading_rubric": "וקטור מהירות פולרי (35%), וקטור תאוצה כולל $-r\\omega^2$ ו-$2\\alpha\\omega r$ (45%), הוכחת זווית קבועה $\\tan\\phi=\\omega/\\alpha$ (20%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-02-T3-01",
        "module_id": "PHYS-02",
        "atomic_unit_id": "PHYS-02-U3",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "רמת מבחן: אילוץ קינמטי של חוט על גלגלת נעה (תאוצות יחסיות)",
        "prompt_md": (
            "שתי מסות $m_1, m_2$ מחוברות בחוט באורך קבוע $L$ דרך גלגלת חסרת מסה שנמשכת כלפי מעלה בתאוצה $a_p$ "
            "(יחסית למעבדה). רשום את משוואת האילוץ הגיאומטרי ומצא את הקשר המדויק בין תאוצות המעבדה $a_1, a_2$ לבין $a_p$."
        ),
        "hints_json": [
            "סמן קואורדינטות גובה $y_1, y_2, y_p$ ביחס לקרקע; אורך החוט הוא $(y_p - y_1) + (y_p - y_2) = L$.",
            "גזור פעמיים לפי הזמן!",
        ],
        "official_solution_md": (
            "מאחר שאורך החוט קבוע (עד כדי חצי היקף הגלגלת הקבוע):\n"
            "$$(y_p - y_1) + (y_p - y_2) = L \\implies 2y_p - y_1 - y_2 = L$$\n"
            "גזירה ראשונה: $2\\dot{y}_p = \\dot{y}_1 + \\dot{y}_2$.\n"
            "גזירה שנייה: $2a_p = a_1 + a_2 \\implies a_p = \\frac{a_1 + a_2}{2}$ (תאוצת הגלגלת היא ממוצע תאוצות שתי המסות)."
        ),
        "grading_rubric": "הגדרת קואורדינטות במערכת המעבדה (30%), משוואת אורך חוט $2y_p - y_1 - y_2 = L$ (40%), גזירה פעמיים וקבלת $a_p = (a_1+a_2)/2$ (30%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # PHYS-03 -> T1, T2, T3
    # =========================================================================
    {
        "id": "EX-PHYS-03-T1-01",
        "module_id": "PHYS-03",
        "atomic_unit_id": "PHYS-03-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: החוק השלישי של ניוטון וזוגות פעולה-תגובה",
        "prompt_md": "ספר מונח במנוחה על שולחן אופקי. מהו כוח התגובה (לפי החוק השלישי של ניוטון) לכוח הכובד $m\\vec{g}$ שכדור הארץ מפעיל על הספר?",
        "options_json": [
            {"id": "A", "label": "כוח המשיכה הכבידתי שהספר מפעיל כלפי מעלה על כדור הארץ.", "is_correct": True},
            {"id": "B", "label": "הכוח הנורמלי $\\vec{N}$ שהשולחן מפעיל על הספר.", "is_correct": False},
            {"id": "C", "label": "כוח החיכוך הסטטי בין הספר לשולחן.", "is_correct": False},
            {"id": "D", "label": "הכוח הנורמלי שהספר מפעיל על השולחן.", "is_correct": False},
        ],
        "hints_json": ["זוג פעולה-תגובה תמיד פועל על **שני גופים שונים** והוא מאותו סוג אינטראקציה פיזיקלית."],
        "official_solution_md": "התשובה הנכונה היא **A**. $\\vec{N}$ ו-$m\\vec{g}$ פועלים שניהם על הספר ומתאזנים מהחוק השני ($\\vec{a}=0$), אך אינם זוג חוק שלישי.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-03-T2-01",
        "module_id": "PHYS-03",
        "atomic_unit_id": "PHYS-03-U2",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "מישור משופע עם שתי מסות, גלגלת וחיכוך קינטי",
        "prompt_md": (
            "מסה $m_1$ על מישור משופע בזווית $\\theta$ (מקדם חיכוך קינטי $\\mu_k$) קשורה בחוט העובר מעל גלגלת אידיאלית "
            "למסה תלויה $m_2$. בהנחה ש-$m_2$ יורדת ומאיצה את $m_1$ במעלה המדרון, מצא את התאוצה $a$ ואת מתיחות החוט $T$."
        ),
        "hints_json": [
            "שרטט דג\"ח לכל מסה: על $m_1$ פועל חיכוך $f_k = \\mu_k m_1 g\\cos\\theta$ במורד המדרון (נגד כיוון התנועה!).",
            "חבר את שתי משוואות ניוטון כדי לבטל את $T$.",
        ],
        "official_solution_md": (
            "משוואות תנועה (כיוון חיובי עם התנועה):\n"
            "- על $m_1$: $N = m_1 g\\cos\\theta$, $T - m_1 g\\sin\\theta - \\mu_k m_1 g\\cos\\theta = m_1 a$.\n"
            "- על $m_2$: $m_2 g - T = m_2 a$.\n"
            "חיבור נותן: $a = g\\frac{m_2 - m_1(\\sin\\theta + \\mu_k\\cos\\theta)}{m_1 + m_2}$, ומתיחות: $T = m_2(g - a)$."
        ),
        "grading_rubric": "דג\"ח וכיוון חיכוך קינטי נכון (35%), שתי משוואות ניוטון (35%), ביטויים סופיים ל-$a$ ו-$T$ (30%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-03-T3-01",
        "module_id": "PHYS-03",
        "atomic_unit_id": "PHYS-03-U3",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "רמת מבחן: טריז חופשי להחלקה (Wedge) עם בלוק מחליק ללא חיכוך",
        "prompt_md": (
            "בלוק במסה $m$ מחליק ללא חיכוך על טריז במסה $M$ וזווית $\\theta$, המונח על רצפה חלקה לחלוטין.\n"
            "1. רשום את משוואות ניוטון והאילוץ הקינמטי בין תאוצת הטריז $A$ לתאוצת הבלוק.\n"
            "2. מצא את תאוצת הטריז האופקית $A$."
        ),
        "hints_json": [
            "עבור למערכת המאיצה של הטריז (כוח מדומה $mA$ אופקי) או רשום אילוץ $a_{y} = (a_x + A)\\tan\\theta$ (בהתאם לכיוון הצירים).",
            "כוח $N\\sin\\theta$ דוחף את הטריז: $MA = N\\sin\\theta$.",
        ],
        "official_solution_md": (
            "נבחר מערכת ייחוס של הטריז המאיץ ימינה ב-$A$ (כוח מדומה $mA$ שמאלה על הבלוק, היורד שמאלה במדרון):\n"
            "- ניצב למדרון (אין ניתוק): $N + mA\\sin\\theta = mg\\cos\\theta \\implies N = mg\\cos\\theta - mA\\sin\\theta$.\n"
            "- על הטריז בציר האופקי (מעבדה): $MA = N\\sin\\theta$.\n"
            "הצבת $N$: $MA = (mg\\cos\\theta - mA\\sin\\theta)\\sin\\theta \\implies A(M + m\\sin^2\\theta) = mg\\sin\\theta\\cos\\theta$.\n"
            "לכן: $A = \\frac{mg\\sin\\theta\\cos\\theta}{M + m\\sin^2\\theta}$."
        ),
        "grading_rubric": "משוואת הטריז $MA = N\\sin\\theta$ (30%), משוואה ניצבת למדרון/אילוץ $N = mg\\cos\\theta - mA\\sin\\theta$ (40%), פתרון סופי $A$ ובדיקת גבול $M\\to\\infty$ (30%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # PHYS-04 (existing: T2-01) -> add T1-01, T3-01 (Dado #17 Friction + Non-inertial)
    # =========================================================================
    {
        "id": "EX-PHYS-04-T1-01",
        "module_id": "PHYS-04",
        "atomic_unit_id": "PHYS-04-U1",
        "tier": 1,
        "exercise_type": "physics_problem",
        "title": "חימום: משקל מדומה במעלית מאיצה וטרנספורמציית גליליי",
        "prompt_md": "אדם במסה $m = 70\\text{ kg}$ עומד על משקל במעלית המאיצה כלפי מעלה ב-$a = 2\\text{ m/s}^2$ ($g = 10\\text{ m/s}^2$). מה מורה המשקל (בניוטון), ומה יורה אם המעלית תאיץ כלפי מטה ב-$2\\text{ m/s}^2$?",
        "hints_json": ["המשקל מודד את הכוח הנורמלי $N$; במערכת המעלית פועל כוח מדומה $-m\\vec{a}$."],
        "official_solution_md": (
            "- בתאוצה מעלה: $N - mg = ma \\implies N = m(g+a) = 70\\cdot 12 = 840\\text{ N}$.\n"
            "- בתאוצה מטה: $mg - N = ma \\implies N = m(g-a) = 70\\cdot 8 = 560\\text{ N}$."
        ),
        "grading_rubric": "זיהוי קריאת המשקל כ-$N$ ורישום משוואה (40%), תוצאות $840\\text{ N}$ ו-$560\\text{ N}$ (60%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-04-T3-01",
        "module_id": "PHYS-04",
        "atomic_unit_id": "PHYS-04-U3",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "רמת מבחן (דדו #17): חיכוך סטטי על כביש משופע בסיבוב מעגלי",
        "prompt_md": (
            "מכונית במסה $m$ נוסעת במהירות $v$ בסיבוב אופקי ברדיוס $R$ על כביש מוטה בזווית $\\theta$ (מקדם חיכוך סטטי $\\mu_s$, עם $\\mu_s \\tan\\theta < 1$).\n"
            "מצא את המהירות המקסימלית $v_{\\max}$ שבה המכונית אינה מחליקה החוצה במעלה השיפוע."
        ),
        "hints_json": [
            "כאשר המכונית על סף החלקה **החוצה**, החיכוך הסטטי פועל **במורד** השיפוע ומגיע לערכו המרבי $f_s = \\mu_s N$.",
            "התאוצה הצנטריפטלית $v^2/R$ היא **אופקית** (למרכז המעגל, לאורך ציר $x$), לא לאורך המדרון!",
        ],
        "official_solution_md": (
            "נבחר ציר $x$ אופקי למרכז הסיבוב וציר $y$ אנכי מעלה. בסף החלקה החוצה $f_s = \\mu_s N$ במורד השיפוע:\n"
            "- בציר $y$: $N\\cos\\theta - \\mu_s N\\sin\\theta = mg \\implies N = \\frac{mg}{\\cos\\theta - \\mu_s\\sin\\theta}$.\n"
            "- בציר $x$: $N\\sin\\theta + \\mu_s N\\cos\\theta = m\\frac{v_{\\max}^2}{R}$.\n"
            "חלוקת המשוואות (ובחלוקה ב-$\\cos\\theta$) נותנת:\n"
            "$$v_{\\max} = \\sqrt{gR\\frac{\\sin\\theta + \\mu_s\\cos\\theta}{\\cos\\theta - \\mu_s\\sin\\theta}} = \\sqrt{gR\\frac{\\tan\\theta + \\mu_s}{1 - \\mu_s\\tan\\theta}}$$"
        ),
        "grading_rubric": "בחירת ציר צנטריפטלי אופקי וכיוון חיכוך נכון במורד השיפוע (35%), משוואות ציר $x$ ו-$y$ (35%), ביטוי סופי מדויק ל-$v_{\\max}$ (30%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # PHYS-05 -> T1, T2, T3
    # =========================================================================
    {
        "id": "EX-PHYS-05-T1-01",
        "module_id": "PHYS-05",
        "atomic_unit_id": "PHYS-05-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: זיהוי כוח משמר באמצעות רוטור ($\\nabla \\times \\vec{F} = \\vec{0}$)",
        "prompt_md": "נתון שדה כוח דו-ממדי $\\vec{F}(x, y) = (2xy + y^2)\\hat{i} + (x^2 + \\alpha xy)\\hat{j}$. עבור איזה ערך של $\\alpha$ הכוח הוא **משמר**?",
        "options_json": [
            {"id": "A", "label": "$\\alpha = 2$, כי אז $\\frac{\\partial F_x}{\\partial y} = 2x + 2y = \\frac{\\partial F_y}{\\partial x}$.", "is_correct": True},
            {"id": "B", "label": "$\\alpha = 1$, כי אז המקדמים שווים.", "is_correct": False},
            {"id": "C", "label": "$\\alpha = 0$, כדי ש-$F_y$ לא יהיה תלוי ב-$y$.", "is_correct": False},
            {"id": "D", "label": "אף ערך של $\\alpha$ אינו הופך את הכוח למשמר.", "is_correct": False},
        ],
        "hints_json": ["בדוק את התנאי $\\frac{\\partial F_y}{\\partial x} = \\frac{\\partial F_x}{\\partial y}$."],
        "official_solution_md": "התשובה הנכונה היא **A**. $\\frac{\\partial F_x}{\\partial y} = 2x + 2y$ ו-$\\frac{\\partial F_y}{\\partial x} = 2x + \\alpha y$, לכן $\\alpha = 2$ (והפוטנציאל הוא $U(x,y) = -x^2y - xy^2$).",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-05-T2-01",
        "module_id": "PHYS-05",
        "atomic_unit_id": "PHYS-05-U2",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "פוטנציאל חד-ממדי, נקודות שיווי משקל ותנודות קטנות",
        "prompt_md": (
            "חלקיק במסה $m$ נע בפוטנציאל $U(x) = U_0\\left(\\frac{x^4}{4a^4} - \\frac{x^2}{2a^2}\\right)$ ($U_0, a > 0$).\n"
            "1. מצא את הכוח $F(x) = -\\frac{dU}{dx}$ ואת כל נקודות שיווי המשקל, וסווג אותן ליציב / לא יציב.\n"
            "2. מצא את תדירות התנודות הקטנות $\\omega$ סביב נקודת שיווי משקל יציב."
        ),
        "hints_json": [
            "בדוק את סימן הנגזרת השנייה $U''(x_0)$: חיובי $\\implies$ יציב, שלילי $\\implies$ לא יציב.",
            "סביב מינימום, הקבוע האפקטיבי הוא $k_{\\text{eff}} = U''(x_0)$ ולכן $\\omega = \\sqrt{U''(x_0)/m}$.",
        ],
        "official_solution_md": (
            "1. $F(x) = -U'(x) = -U_0\\left(\\frac{x^3}{a^4} - \\frac{x}{a^2}\\right) = 0 \\iff x = 0,\\; x = \\pm a$.\n"
            "$U''(x) = U_0\\left(\\frac{3x^2}{a^4} - \\frac{1}{a^2}\\right)$: ב-$x=0$, $U''(0) = -\\frac{U_0}{a^2} < 0$ (לא יציב); ב-$x = \\pm a$, $U''(\\pm a) = \\frac{2U_0}{a^2} > 0$ (יציב).\n"
            "2. $k_{\\text{eff}} = \\frac{2U_0}{a^2} \\implies \\omega = \\sqrt{\\frac{2U_0}{ma^2}}$."
        ),
        "grading_rubric": "חישוב כוח ו-3 נקודות שיווי משקל $0, \\pm a$ (35%), סיווג יציבות לפי $U''$ (35%), תדירות $\\omega = \\sqrt{2U_0/(ma^2)}$ (30%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-05-T3-01",
        "module_id": "PHYS-05",
        "atomic_unit_id": "PHYS-05-U3",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "רמת מבחן: גוף מחליק על כיפה חצי-כדורית חלקה — זווית ההתנתקות",
        "prompt_md": (
            "חלקיק במסה $m$ מתחיל ממנוחה בראש כיפה חצי-כדורית חלקה ברדיוס $R$ ומחליק מטה.\n"
            "1. השתמש בשימור אנרגיה ובמשוואת הכוח הרדיאלי כדי למצוא את הכוח הנורמלי $N(\\theta)$ כפונקציה של הזווית $\\theta$ מהאנך.\n"
            "2. מצא את זווית ההתנתקות $\\theta_c$ (כאשר $N=0$) ואת מהירות החלקיק ברגע ההתנתקות."
        ),
        "hints_json": [
            "שימור אנרגיה: $mgR = mgR\\cos\\theta + \\frac{1}{2}mv^2$.",
            "רדיאלית פנימה: $mg\\cos\\theta - N = \\frac{mv^2}{R}$.",
        ],
        "official_solution_md": (
            "1. משימור אנרגיה: $\\frac{1}{2}mv^2 = mgR(1 - \\cos\\theta) \\implies \\frac{mv^2}{R} = 2mg(1 - \\cos\\theta)$.\n"
            "מהחוק השני בכיוון הרדיאלי פנימה: $mg\\cos\\theta - N = \\frac{mv^2}{R} \\implies N(\\theta) = mg(3\\cos\\theta - 2)$.\n"
            "2. התנתקות כאשר $N(\\theta_c) = 0 \\implies \\cos\\theta_c = \\frac{2}{3} \\implies \\theta_c = \\arccos\\left(\\frac{2}{3}\\right) \\approx 48.2^\\circ$.\n"
            "מהירות ההתנתקות: $v_c = \\sqrt{2gR(1 - 2/3)} = \\sqrt{\\frac{2}{3}gR}$."
        ),
        "grading_rubric": "משוואת שימור אנרגיה (35%), ביטוי $N(\\theta) = mg(3\\cos\\theta - 2)$ (35%), זווית $\\cos\\theta_c = 2/3$ ומהירות $\\sqrt{2gR/3}$ (30%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # PHYS-06 (existing: T2-01) -> add T1-01, T3-01
    # =========================================================================
    {
        "id": "EX-PHYS-06-T1-01",
        "module_id": "PHYS-06",
        "atomic_unit_id": "PHYS-06-U1",
        "tier": 1,
        "exercise_type": "physics_problem",
        "title": "חימום: התנגשות פלסטית ואלסטית חד-ממדית — אובדן אנרגיה",
        "prompt_md": "גוף במסה $m$ הנע במהירות $v_0$ מתנגש פלסטית (נדבק) בגוף זהה במסה $m$ הנמצא במנוחה. מצא את המהירות המשותפת $v_f$ ואת אחוז האנרגיה הקינטית שאבד בהתנגשות.",
        "hints_json": ["שמור תנע קווי $mv_0 = 2m v_f$, והשווה $E_f = \\frac{1}{2}(2m)v_f^2$ ל-$E_i = \\frac{1}{2}mv_0^2$."],
        "official_solution_md": (
            "משימור תנע: $mv_0 = 2mv_f \\implies v_f = \\frac{v_0}{2}$.\n"
            "אנרגיה התחלתית $E_i = \\frac{1}{2}mv_0^2$, סופית $E_f = \\frac{1}{2}(2m)(v_0/2)^2 = \\frac{1}{4}mv_0^2 = \\frac{1}{2}E_i$.\n"
            "אבדו **50%** מהאנרגיה הקינטית (הומרו לחום/דפורמציה)."
        ),
        "grading_rubric": "שימור תנע וקבלת $v_f=v_0/2$ (50%), חישוב אנרגיה ואובדן 50% (50%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-06-T3-01",
        "module_id": "PHYS-06",
        "atomic_unit_id": "PHYS-06-U3",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "רמת מבחן: משוואת הטיל של ציאולקובסקי בחלל ריק ובשדה כבידה אחיד",
        "prompt_md": (
            "טיל שמסתו ההתחלתית $M_0$ פולט גז במהירות קבועה $u$ ביחס לטיל ובקצב קבוע $\\alpha = -\\frac{dm}{dt} > 0$, "
            "וממריא אנכית ממנוחה בשדה כבידה אחיד $g$.\n"
            "1. פתח את משוואת התנועה $m\\frac{dv}{dt} = -mg + u\\alpha$ (מערכות מסה משתנה).\n"
            "2. בצע אינטגרציה למציאת $v(t)$ כפונקציה של המסה הנותרת $m(t) = M_0 - \\alpha t$."
        ),
        "hints_json": [
            "חלק את המשוואה ב-$m(t) = M_0 - \\alpha t$ ובצע אינטגרציה מ-$0$ עד $t$.",
            "היזכר כי $\\int_0^t \\frac{\\alpha}{M_0 - \\alpha t'} dt' = \\ln\\left(\\frac{M_0}{m(t)}\\right)$.",
        ],
        "official_solution_md": (
            "1. משימור תנע בפרק זמן $dt$: $dP = (m-dm)(v+dv) + dm(v-u) - mv = -mg\\,dt \\implies m\\,dv - u\\,dm_{\\text{ej}} = -mg\\,dt$, "
            "כלומר $m\\frac{dv}{dt} = u\\alpha - mg$ (כי $\\frac{dm}{dt} = -\\alpha$).\n"
            "2. נחלק ב-$m(t)$: $\\frac{dv}{dt} = \\frac{u\\alpha}{M_0 - \\alpha t} - g$.\n"
            "אינטגרציה עם $v(0) = 0$: $v(t) = u\\ln\\left(\\frac{M_0}{M_0 - \\alpha t}\\right) - gt = u\\ln\\left(\\frac{M_0}{m(t)}\\right) - gt$."
        ),
        "grading_rubric": "פיתוח משוואת הטיל עם כבידה $m\\dot{v} = u\\alpha - mg$ (45%), אינטגרציה מדויקת לקבלת $u\\ln(M_0/m) - gt$ (55%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # PHYS-07 (existing: T3-01) -> add T1-01, T2-01
    # =========================================================================
    {
        "id": "EX-PHYS-07-T1-01",
        "module_id": "PHYS-07",
        "atomic_unit_id": "PHYS-07-U2",
        "tier": 1,
        "exercise_type": "physics_problem",
        "title": "חימום: משפט הצירים המקבילים (שטיינר) למוט אחיד",
        "prompt_md": "מוט דק ואחיד במסה $M$ ואורך $L$ הוא בעל מומנט התמד $I_{\\text{CM}} = \\frac{1}{12}ML^2$ סביב מרכזו. חשב בעזרת משפט שטיינר את מומנט ההתמד סביב קצהו, וסביב נקודה במרחק $L/4$ ממרכזו.",
        "hints_json": ["משפט שטיינר: $I = I_{\\text{CM}} + Md^2$."],
        "official_solution_md": (
            "- סביב הקצה ($d = L/2$): $I_{\\text{end}} = \\frac{1}{12}ML^2 + M\\left(\\frac{L}{2}\\right)^2 = \\frac{1}{3}ML^2$.\n"
            "- במרחק $d = L/4$: $I = \\frac{1}{12}ML^2 + \\frac{1}{16}ML^2 = \\frac{7}{48}ML^2$."
        ),
        "grading_rubric": "שימוש במשפט שטיינר (30%), תוצאת הקצה $\\frac{1}{3}ML^2$ (35%), תוצאת $L/4$: $\\frac{7}{48}ML^2$ (35%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-07-T2-01",
        "module_id": "PHYS-07",
        "atomic_unit_id": "PHYS-07-U3",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "גלגול ללא החלקה של גליל מלא במורד מישור משופע (דדו #29)",
        "prompt_md": (
            "גליל אחיד מלא במסה $M$ ורדיוס $R$ ($I_{\\text{CM}} = \\frac{1}{2}MR^2$) מתגלגל ללא החלקה במורד מישור משופע בזווית $\\theta$.\n"
            "1. מצא את תאוצת מרכז המסה $a$ ואת כוח החיכוך הסטטי $f_s$.\n"
            "2. מצא את מקדם החיכוך הסטטי המינימלי $\\mu_{s,\\min}$ הדרוש כדי למנוע החלקה."
        ),
        "hints_json": [
            "רשום $Mg\\sin\\theta - f_s = Ma$, $f_s R = I_{\\text{CM}}\\alpha$ ואילוץ $a = \\alpha R$.",
            "דרוש $f_s \\le \\mu_s N = \\mu_s Mg\\cos\\theta$.",
        ],
        "official_solution_md": (
            "1. מהמומנטים והאילוץ: $f_s R = \\frac{1}{2}MR^2\\cdot\\frac{a}{R} \\implies f_s = \\frac{1}{2}Ma$.\n"
            "הצבה במשוואת הכוחות: $Mg\\sin\\theta = \\frac{3}{2}Ma \\implies a = \\frac{2}{3}g\\sin\\theta$, ולכן $f_s = \\frac{1}{3}Mg\\sin\\theta$.\n"
            "2. תנאי אי-החלקה: $f_s \\le \\mu_s Mg\\cos\\theta \\implies \\frac{1}{3}Mg\\sin\\theta \\le \\mu_s Mg\\cos\\theta \\implies \\mu_{s,\\min} = \\frac{1}{3}\\tan\\theta$."
        ),
        "grading_rubric": "משוואות תנועה, מומנטים ואילוץ (40%), קבלת $a=\\frac{2}{3}g\\sin\\theta$ ו-$f_s=\\frac{1}{3}Mg\\sin\\theta$ (35%), מציאת $\\mu_{s,\\min}=\\frac{1}{3}\\tan\\theta$ (25%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # PHYS-08 (existing: T2-01) -> add T1-01, T3-01 (Livio #34-37)
    # =========================================================================
    {
        "id": "EX-PHYS-08-T1-01",
        "module_id": "PHYS-08",
        "atomic_unit_id": "PHYS-08-U1",
        "tier": 1,
        "exercise_type": "physics_problem",
        "title": "חימום: מהירות מסלולית מעגלית ומהירות מילוט מכוכב לכת",
        "prompt_md": "לוויין מקיף כוכב לכת במסה $M$ במסלול מעגלי ברדיוס $R$. בטא את מהירותו המסלולית $v_{\\text{orb}}$ ואת מהירות המילוט $v_{\\text{esc}}$ מאותו רדיוס, ומצא את היחס $v_{\\text{esc}} / v_{\\text{orb}}$.",
        "hints_json": ["במעגל $\\frac{mv^2}{R} = \\frac{GMm}{R^2}$; למילוט $E = \\frac{1}{2}mv_{\\text{esc}}^2 - \\frac{GMm}{R} = 0$."],
        "official_solution_md": (
            "- מהירות מעגלית: $v_{\\text{orb}} = \\sqrt{\\frac{GM}{R}}$.\n"
            "- מהירות מילוט: $v_{\\text{esc}} = \\sqrt{\\frac{2GM}{R}}$.\n"
            "- היחס: $\\frac{v_{\\text{esc}}}{v_{\\text{orb}}} = \\sqrt{2}$."
        ),
        "grading_rubric": "פיתוח $v_{\\text{orb}}$ (35%), פיתוח $v_{\\text{esc}}$ מ-$E=0$ (35%), יחס $\\sqrt{2}$ (30%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-08-T3-01",
        "module_id": "PHYS-08",
        "atomic_unit_id": "PHYS-08-U2",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "רמת מבחן (ליביו): פוטנציאל אפקטיבי $U_{\\text{eff}}(r)$, יציבות מסלול מעגלי ותדירות תנודות רדיאליות",
        "prompt_md": (
            "חלקיק במסה $m$ ותנע זוויתי $L$ נע תחת כוח כבידה מרכזי $U(r) = -\\frac{GMm}{r}$.\n"
            "1. רשום את הפוטנציאל האפקטיבי $U_{\\text{eff}}(r)$ ומצא את רדיוס המסלול המעגלי היציב $r_0$.\n"
            "2. הוכח כי תדירות התנודות הרדיאליות הקטנות $\\omega_r$ סביב $r_0$ שווה בדיוק לתדירות הזוויתית המסלולית $\\omega_\\theta$ (ולכן המסלולים המופרעים סגורים — אליפסות!)."
        ),
        "hints_json": [
            "$U_{\\text{eff}}(r) = -\\frac{GMm}{r} + \\frac{L^2}{2mr^2}$.",
            "חשב $U_{\\text{eff}}''(r_0)$ והשתמש ב-$r_0 = \\frac{L^2}{GMm^2}$ וב-$\\omega_\\theta = \\frac{L}{mr_0^2}$.",
        ],
        "official_solution_md": (
            "1. $U_{\\text{eff}}(r) = -\\frac{GMm}{r} + \\frac{L^2}{2mr^2}$. נגזרת ראשונה: $U_{\\text{eff}}'(r) = \\frac{GMm}{r^2} - \\frac{L^2}{mr^3} = 0 \\implies r_0 = \\frac{L^2}{GMm^2}$.\n"
            "2. נגזרת שנייה: $U_{\\text{eff}}''(r) = -\\frac{2GMm}{r^3} + \\frac{3L^2}{mr^4}$.\n"
            "נציב $GMm = \\frac{L^2}{mr_0}$: $U_{\\text{eff}}''(r_0) = \\frac{-2L^2 + 3L^2}{mr_0^4} = \\frac{L^2}{mr_0^4} > 0$ (מינימום יציב).\n"
            "לכן $\\omega_r = \\sqrt{\\frac{U_{\\text{eff}}''(r_0)}{m}} = \\frac{L}{mr_0^2} = \\omega_\\theta$!"
        ),
        "grading_rubric": "רישום $U_{\\text{eff}}(r)$ ומציאת $r_0 = L^2/(GMm^2)$ (40%), חישוב $U_{\\text{eff}}''(r_0) = L^2/(mr_0^4)$ (35%), הוכחת $\\omega_r = \\omega_\\theta$ (25%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # PHYS-09 [GAP FILLER PHYS-09-U3] (existing: T2-01) -> add T1-01, T3-01 (gap_filler)
    # =========================================================================
    {
        "id": "EX-PHYS-09-T1-01",
        "module_id": "PHYS-09",
        "atomic_unit_id": "PHYS-09-U1",
        "tier": 1,
        "exercise_type": "physics_problem",
        "title": "חימום: מתנד הרמוני פשוט — תנאי התחלה, אמפליטודה ופאזה",
        "prompt_md": "מסה $m = 0.5\\text{ kg}$ על קפיץ $k = 50\\text{ N/m}$ משוחררת ב-$t=0$ ממיקום $x(0) = 0.03\\text{ m}$ במהירות $v(0) = 0.4\\text{ m/s}$. מצא את $\\omega_0$, האמפליטודה $A$ והאנרגיה הכוללת $E$.",
        "hints_json": ["$\\omega_0 = \\sqrt{k/m}$, והשתמש ב-$A = \\sqrt{x(0)^2 + (v(0)/\\omega_0)^2}$."],
        "official_solution_md": (
            "$\\omega_0 = \\sqrt{50/0.5} = 10\\text{ rad/s}$.\n"
            "$A = \\sqrt{0.03^2 + (0.4/10)^2} = \\sqrt{0.03^2 + 0.04^2} = 0.05\\text{ m}$.\n"
            "$E = \\frac{1}{2}kA^2 = \\frac{1}{2}\\cdot 50 \\cdot 0.0025 = 0.0625\\text{ J}$."
        ),
        "grading_rubric": "חישוב $\\omega_0=10\\text{ rad/s}$ (30%), חישוב $A=0.05\\text{ m}$ (40%), חישוב אנרגיה $E=0.0625\\text{ J}$ (30%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-09-T3-01",
        "module_id": "PHYS-09",
        "atomic_unit_id": "PHYS-09-U3",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "[השלמת פער] רמת מבחן: מתנד מאולץ מרוסן — תדירות תהודת אמפליטודה, פאזה ב-$\u03c9 = \u03c9_0$ ורוחב סרט (FWHM)",
        "prompt_md": (
            "נתון מתנד הרמוני מרוסן ומאולץ המקיים $\\ddot{x} + 2\\gamma\\dot{x} + \\omega_0^2 x = \\frac{F_0}{m}\\cos(\\omega t)$ (בריסון חלש $\\gamma \\ll \\omega_0$).\n"
            "1. בעזרת פאזור מרוכב $x(t) = \\text{Re}(Ae^{i(\\omega t - \\delta)})$, הוכח כי:\n"
            "$$A(\\omega) = \\frac{F_0/m}{\\sqrt{(\\omega_0^2 - \\omega^2)^2 + (2\\gamma\\omega)^2}}, \\quad \\tan\\delta = \\frac{2\\gamma\\omega}{\\omega_0^2 - \\omega^2}$$\n"
            "2. מצא במדויק את התדירות $\\omega_{\\text{res}}$ שבה $A(\\omega)$ מקסימלית (ע\"י גזירת המכנה), ואת הפרש הפאזה $\\delta$ ב-$\\omega = \\omega_0$."
        ),
        "hints_json": [
            "הצב $z(t) = \\tilde{A} e^{i\\omega t}$ במשוואה המרוכבת $\\ddot{z} + 2\\gamma\\dot{z} + \\omega_0^2 z = \\frac{F_0}{m}e^{i\\omega t}$ ומצא $|\\tilde{A}|$ וארגומנט.",
            "גזור את $g(\\omega^2) = (\\omega_0^2 - \\omega^2)^2 + 4\\gamma^2\\omega^2$ לפי $\\omega^2$ והשווה ל-0.",
        ],
        "official_solution_md": (
            "1. הצבת $z(t) = \\tilde{A}e^{i\\omega t}$ נותנת: $(-\\omega^2 + 2i\\gamma\\omega + \\omega_0^2)\\tilde{A} = \\frac{F_0}{m}$.\n"
            "לכן $A(\\omega) = |\\tilde{A}| = \\frac{F_0/m}{\\sqrt{(\\omega_0^2-\\omega^2)^2 + 4\\gamma^2\\omega^2}}$ והפיגור בפאזה מקיים $\\tan\\delta = \\frac{2\\gamma\\omega}{\\omega_0^2 - \\omega^2}$.\n"
            "2. נסמן $u = \\omega^2$ ונגזור את המכנה בריבוע: $\\frac{d}{du}[(\\omega_0^2 - u)^2 + 4\\gamma^2 u] = -2(\\omega_0^2 - u) + 4\\gamma^2 = 0 \\implies u = \\omega_0^2 - 2\\gamma^2$.\n"
            "לכן תדירות תהודת האמפליטודה היא $\\omega_{\\text{res}} = \\sqrt{\\omega_0^2 - 2\\gamma^2}$ (מעט נמוכה מ-$\\omega_0$!).\n"
            "ב-$\\omega = \\omega_0$ המכנה של $\\tan\\delta$ מתאפס ולכן הפאזה היא $\\delta = \\frac{\\pi}{2}$ (פיגור של $90^\\circ$, שיא ההספק)."
        ),
        "grading_rubric": "שימוש בפאזור מרוכב ופיתוח $A(\\omega), \\tan\\delta$ (45%), גזירת המכנה ומציאת $\\omega_{\\text{res}} = \\sqrt{\\omega_0^2 - 2\\gamma^2}$ (35%), זיהוי פאזה $\\delta = \\pi/2$ בתהודה (20%).",
        "is_gap_filler": True,
    },
    # =========================================================================
    # PHYS-10 (existing: T1-01 MCQ) -> add T2-01, T3-01
    # =========================================================================
    {
        "id": "EX-PHYS-10-T2-01",
        "module_id": "PHYS-10",
        "atomic_unit_id": "PHYS-10-U3",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "דעיכת מיואונים (התארכות זמן והתקצרות אורך) וחיבור מהירויות יחסותי",
        "prompt_md": (
            "1. מיואון בעל זמן חיים במנוחה $\\tau_0 = 2.2\\,\\mu\\text{s}$ נע כלפי כדור הארץ במהירות $v = 0.99c$ ($\\gamma \\approx 7.09$).\n"
            "חשב את המרחק שהוא עובר במערכת כדור הארץ לפני הדעיכה, ואת עובי האטמוספירה הזהה כפי שהוא נמדד במערכת המיואון.\n"
            "2. שתי חלליות מתקרבות זו לזו חזיתית במהירויות $0.8c$ ו-$-0.8c$ ביחס לכדור הארץ. מהי מהירותן היחסית?"
        ),
        "hints_json": [
            "במעבדה $\\Delta t = \\gamma\\tau_0$, $L = v\\Delta t$; במערכת המיואון האורך מתקצר ל-$L' = L/\\gamma = v\\tau_0$.",
            "חיבור מהירויות יחסותי: $u' = \\frac{u_1 + u_2}{1 + u_1 u_2 / c^2}$.",
        ],
        "official_solution_md": (
            "1. $\\gamma = \\frac{1}{\\sqrt{1-0.99^2}} \\approx 7.09$. במערכת כדור הארץ: $\\Delta t = \\gamma\\tau_0 \\approx 15.6\\,\\mu\\text{s}$, והמרחק $L = 0.99c \\cdot 15.6\\,\\mu\\text{s} \\approx 4633\\text{ m}$.\n"
            "במערכת המיואון, המרחק התקצר בפקטור $\\gamma$: $L' = L/\\gamma = 0.99c\\tau_0 \\approx 653\\text{ m}$.\n"
            "2. מהירות יחסית: $v_{\\text{rel}} = \\frac{0.8c + 0.8c}{1 + (0.8)(0.8)} = \\frac{1.6c}{1.64} = \\frac{40}{41}c \\approx 0.976c < c$."
        ),
        "grading_rubric": "חישוב $\\gamma \\approx 7.09$ והתארכות זמן/התקצרות אורך (50%), נוסחת חיבור מהירויות יחסותית וקבלת $\\frac{40}{41}c$ (50%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-10-T3-01",
        "module_id": "PHYS-10",
        "atomic_unit_id": "PHYS-10-U4",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "רמת מבחן: אפקט דופלר היחסותי ואי-בו-זמניות בטרנספורמציית לורנץ",
        "prompt_md": (
            "1. מוט באורך מנוחה $L_0$ נע במהירות $v$ בציר $+x$ של מערכת המעבדה $S$. במערכת $S$, שני ברקים פוגעים בו-זמנית ($t_1 = t_2 = 0$) בשני קצותיו ($x_1 = 0,\\; x_2 = L_0/\\gamma$).\n"
            "מצא באמצעות טרנספורמציית לורנץ איזה קצה נפגע קודם במערכת המוט $S'$ ומהו הפרש הזמנים $\\Delta t' = t_2' - t_1'$.\n"
            "2. מקור אור מתרחק מצופה במהירות $v = 0.6c$. פי כמה משתנה תדירות האור הנקלט ($f_{\\text{obs}} / f_0$)?"
        ),
        "hints_json": [
            "הצב $t_1=t_2=0$ ב-$t' = \\gamma(t - vx/c^2)$.",
            "דופלר יחסותי להתרחקות: $f_{\\text{obs}} = f_0 \\sqrt{\\frac{1 - \\beta}{1 + \\beta}}$.",
        ],
        "official_solution_md": (
            "1. מטרנספורמציית לורנץ: $t_1' = 0$ ו-$t_2' = \\gamma\\left(0 - \\frac{v(L_0/\\gamma)}{c^2}\\right) = -\\frac{vL_0}{c^2} < 0$.\n"
            "מכיוון ש-$t_2' < t_1'$, הקצה הקדמי ($x_2$) נפגע **קודם** במערכת המוט, בהפרש $|\\Delta t'| = \\frac{vL_0}{c^2}$.\n"
            "2. עבור $\\beta = 0.6$: $\\frac{f_{\\text{obs}}}{f_0} = \\sqrt{\\frac{1 - 0.6}{1 + 0.6}} = \\sqrt{\\frac{0.4}{1.6}} = \\sqrt{\\frac{1}{4}} = \\frac{1}{2}$."
        ),
        "grading_rubric": "שימוש נכון בלורנץ וקבלת $\\Delta t' = -vL_0/c^2$ + זיהוי קצה קדמי קודם (60%), אפקט דופלר וקבלת יחס $1/2$ (40%).",
        "is_gap_filler": False,
    },
    # =========================================================================
    # PHYS-11 (existing: T3-01) -> add T1-01, T2-01
    # =========================================================================
    {
        "id": "EX-PHYS-11-T1-01",
        "module_id": "PHYS-11",
        "atomic_unit_id": "PHYS-11-U1",
        "tier": 1,
        "exercise_type": "physics_problem",
        "title": "חימום: אנרגיה קינטית יחסותית, תנע ואינווריאנט $E^2 - (pc)^2 = (mc^2)^2$",
        "prompt_md": "אלקטרון (אנרגיית מנוחה $mc^2 = 0.511\\text{ MeV}$) מואץ עד שהאנרגיה הקינטית שלו שווה בדיוק לאנרגיית המנוחה שלו ($K = mc^2$). מצא את פקטור $\\gamma$, את מהירותו $v/c$, ואת התנע שלו $pc$ ביחידות $\\text{MeV}$.",
        "hints_json": ["$E = \\gamma mc^2 = mc^2 + K = 2mc^2 \\implies \\gamma = 2$.", "השתמש ב-$(pc)^2 = E^2 - (mc^2)^2$."],
        "official_solution_md": (
            "$E = mc^2 + K = 2mc^2 \\implies \\gamma = 2$.\n"
            "- מהירות: $1 - \\beta^2 = \\frac{1}{\\gamma^2} = \\frac{1}{4} \\implies \\beta = \\frac{\\sqrt{3}}{2} \\approx 0.866$, כלומר $v = \\frac{\\sqrt{3}}{2}c$.\n"
            "- תנע: $pc = \\sqrt{(2mc^2)^2 - (mc^2)^2} = \\sqrt{3}\\,mc^2 \\approx 0.885\\text{ MeV}$."
        ),
        "grading_rubric": "מציאת $\\gamma=2$ (30%), מהירות $\\frac{\\sqrt{3}}{2}c$ (35%), תנע $\\sqrt{3}mc^2 \\approx 0.885\\text{ MeV}$ (35%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-PHYS-11-T2-01",
        "module_id": "PHYS-11",
        "atomic_unit_id": "PHYS-11-U3",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "התפרקות חלקיק במנוחה לשני חלקיקים + פיזור קומפטון",
        "prompt_md": (
            "חלקיק במסת מנוחה $M$ הנמצא במנוחה מתפרק לשני חלקיקים: פוטון (חסר מסה) וחלקיק במסת מנוחה $m < M$.\n"
            "מצא בעזרת שימור 4-תנע (או שימור $E$ ו-$\\vec{p}$) את אנרגיית הפוטון $E_\\gamma$ ואת האנרגיה הכוללת $E_m$ של החלקיק הנותר."
        ),
        "hints_json": [
            "שימור תנע במנוחה: $p_m = p_\\gamma = E_\\gamma / c$.",
            "הצב $E_m = Mc^2 - E_\\gamma$ בזהות $E_m^2 - (p_m c)^2 = m^2 c^4$ (או השתמש ב-$(P_M - P_\\gamma)^2 = m^2c^2$).",
        ],
        "official_solution_md": (
            "משימור אנרגיה ותנע: $E_m = Mc^2 - E_\\gamma$ ו-$p_m c = E_\\gamma$.\n"
            "נציב באינווריאנט החלקיק הנותר: $(Mc^2 - E_\\gamma)^2 - E_\\gamma^2 = m^2 c^4$.\n"
            "נפתח סוגריים ($E_\\gamma^2$ מצטמצם!): $M^2 c^4 - 2Mc^2 E_\\gamma = m^2 c^4 \\implies E_\\gamma = \\frac{M^2 - m^2}{2M}c^2$.\n"
            "והאנרגיה הכוללת של החלקיק: $E_m = Mc^2 - E_\\gamma = \\frac{M^2 + m^2}{2M}c^2$."
        ),
        "grading_rubric": "משוואות שימור אנרגיה ותנע (30%), הצבה באינווריאנט וצמצום $E_\\gamma^2$ (35%), ביטויים סופיים ל-$E_\\gamma$ ו-$E_m$ (35%).",
        "is_gap_filler": False,
    },
]
