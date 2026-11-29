"""Course 4: 01140071 Physics 1m (PHYS-01..11) — Dado (114051+114071) & Livio (113013) verified mapping."""

from .courses_and_deps import PLAYLISTS


def _v(key, items, note=""):
    pl = PLAYLISTS[key]
    return {
        "source": key,
        "instructor": pl["instructor"],
        "playlist_id": pl["playlist_id"],
        "playlist_url": pl["url"],
        "items": items,
        "note": note,
    }


MODULES = [
    {
        "id": "PHYS-01",
        "course_id": "01140071",
        "order_index": 1,
        "title_he": "וקטורים, מכפלות ופסבדו-וקטורים",
        "title_en": "Vectors, Vector Products, and Pseudovectors",
        "core_topics_he": (
            "חיבור ופירוק לרכיבים, מכפלה סקלרית, מכפלה וקטורית ומכפלה מעורבת, "
            "שימושים פיזיקליים (עבודה, כוח לורנץ), ודמויי-וקטורים (פסבדו-וקטורים תחת שיקוף)."
        ),
        "estimated_hours": 5.0,
        "recommended_week": 1,
        "video_mapping_json": {
            "dado": {"playlist_id": "PLF24AB788F5E9C493", "videos": [1, 2, 3], "notes": "01-02 וקטורים ומכפלות; 03 מכפלה מעורבת ופסבדו-וקטורים"},
            "livio": {"playlist_id": "PLC5F5D57E843B310B", "videos": [1, 2, 38], "notes": "01-02 וקטורים בסיס; 38 מכפלה וקטורית"},
        },
        "book_mapping_json": {"formula_sheet": "דף נוסחאות 114071 — חלק וקטורים"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "PHYS-01-U1",
                "order_index": 1,
                "title": "וקטורים, קואורדינטות וטרנספורמציית רכיבים בסיבוב",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [1], "הרצאה #01 — מבוא, סקלרים, וקטורים ופירוק"), _v("livio", [1, 2], "השלמה: ליביו #01-02 וקטורים ופעולות")],
                "theory_md": (
                    "### וקטור פיזיקלי מעבר לחץ\n"
                    "בפיזיקה 1מ' וקטור מוגדר כגודל שמתחלף לפי כללי טרנספורמציית סיבוב של מערכת צירים ($v'_x = v_x\\cos\\theta + v_y\\sin\\theta$, $v'_y = -v_x\\sin\\theta + v_y\\cos\\theta$).\n"
                    "- גודל הוקטור $|\\vec{v}|$ והמכפלה הסקלרית $\\vec{A}\\cdot\\vec{B}$ הם **אינווריאנטים** (שמורים תחת סיבוב מערכת הצירים)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** הראה כי גודל וקטור נשמר תחת סיבוב מערכת הצירים בזווית $\\theta$.\n\n"
                    "$$(v'_x)^2 + (v'_y)^2 = (v_x\\cos\\theta + v_y\\sin\\theta)^2 + (-v_x\\sin\\theta + v_y\\cos\\theta)^2 = v_x^2(\\cos^2\\theta+\\sin^2\\theta) + v_y^2(\\sin^2\\theta+\\cos^2\\theta) = v_x^2 + v_y^2$$"
                ),
            },
            {
                "id": "PHYS-01-U2",
                "order_index": 2,
                "title": "מכפלה סקלרית, מכפלה וקטורית ומכפלה מעורבת בפיזיקה",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [2, 3], "הרצאות #02-03 — מכפלות והוכחה שכוח מגנטי אינו מבצע עבודה"), _v("livio", [38], "מכפלה וקטורית וכלל יד ימין")],
                "theory_md": (
                    "### המכפלה המעורבת ושימושה הפיזיקלי\n"
                    "$\\vec{A}\\cdot(\\vec{B}\\times\\vec{C})$ שווה לנפח המקבילון (עם סימן), ומתאפסת אם שניים מהוקטורים מקבילים.\n"
                    "- **דוגמה קלאסית (דדו #03):** עבודת הכוח המגנטי $\\vec{F}_B = q\\vec{v}\\times\\vec{B}$ היא $dW = (q\\vec{v}\\times\\vec{B})\\cdot d\\vec{r} = q(\\vec{v}\\times\\vec{B})\\cdot\\vec{v}\\,dt = 0$ — לכן הכוח המגנטי אינו משנה את האנרגיה הקינטית!"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** הוכח ש-$\\frac{d}{dt}(v^2) = 0$ עבור חלקיק טעון הנע אך ורק תחת כוח מגנטי $\\vec{F} = q\\vec{v}\\times\\vec{B}$.\n\n"
                    "$\\frac{d}{dt}(\\vec{v}\\cdot\\vec{v}) = 2\\vec{v}\\cdot\\vec{a} = \\frac{2q}{m}\\vec{v}\\cdot(\\vec{v}\\times\\vec{B}) = 0$ (מכפלה מעורבת עם שני וקטורים זהים)."
                ),
            },
            {
                "id": "PHYS-01-U3",
                "order_index": 3,
                "title": "דמויי-וקטורים (פסבדו-וקטורים) תחת שיקוף",
                "estimated_minutes": 40,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [3], "הרצאה #03 — דמויי-וקטורים (פסבדו-וקטורים)")],
                "theory_md": (
                    "### וקטור אמיתי (פולרי) מול פסבדו-וקטור (אקסיאלי)\n"
                    "תחת שיקוף בראשית ($\\vec{r} \\mapsto -\\vec{r}$), וקטור אמיתי הופך סימן ($\\vec{A}' = -\\vec{A}$), אך מכפלה וקטורית של שני וקטורים אמיתיים **אינה הופכת סימן**: $(-\\vec{A})\\times(-\\vec{B}) = +\\vec{A}\\times\\vec{B}$.\n"
                    "- דוגמאות לפסבדו-וקטורים: מהירות זוויתית $\\vec{\\omega}$, מומנט כוח $\\vec{\\tau}$, תנע זוויתי $\\vec{L}$ ושדה מגנטי $\\vec{B}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מהו אופי הגודל $\\vec{v}\\cdot\\vec{L}$ תחת שיקוף בראשית?\n\n"
                    "$\\vec{v}$ וקטור אמיתי ($-\\vec{v}$) ו-$\\vec{L} = \\vec{r}\\times\\vec{p}$ פסבדו-וקטור ($+\\vec{L}$), לכן $\\vec{v}'\\cdot\\vec{L}' = -(\\vec{v}\\cdot\\vec{L})$ — זהו **פסבדו-סקלר**."
                ),
            },
        ],
    },
    {
        "id": "PHYS-02",
        "course_id": "01140071",
        "order_index": 2,
        "title_he": "קינמטיקה קלאסית וקינמטיקה בקואורדינטות קוטביות (1מ')",
        "title_en": "Kinematics & Polar Coordinates (1m)",
        "core_topics_he": (
            "תנועה ב-1D ו-2D (זריקה משופעת, מהירות יחסית), תנועה מעגלית, קואורדינטות קוטביות (r̂, θ̂), "
            "גזירת וקטורי יחידה, מהירות ותאוצה רדיאלית ומשיקית."
        ),
        "estimated_hours": 7.5,
        "recommended_week": 2,
        "video_mapping_json": {
            "dado": {"playlist_id": "PLF24AB788F5E9C493", "videos": [5, 6], "notes": "05-06 קואורדינטות קוטביות (1מ') — דדו מניח רקע תיכוני בקינמטיקה"},
            "livio": {"playlist_id": "PLC5F5D57E843B310B", "videos": [3, 4, 5, 6, 7, 8, 9, 10, 21, 22, 23, 24], "notes": "השלמת בסיס מלאה: 03-06 קו ישר, 07 מהירות יחסית, 08-10 זריקה בזווית, 21-24 תנועה מעגלית"},
        },
        "book_mapping_json": {"formula_sheet": "דף נוסחאות 114071 — קינמטיקה ומערכת קוטבית"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "PHYS-02-U1",
                "order_index": 1,
                "title": "קינמטיקה קלאסית ב-1D/2D: שוות-תאוצה, מהירות יחסית וזריקה משופעת",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("livio", [3, 4, 5, 6, 7, 8, 9, 10], "ליביו #03-10 — השלמה מלאה לקינמטיקה ב-1D, מהירות יחסית וזריקה בזווית")],
                "theory_md": (
                    "### משוואות התנועה בקואורדינטות קרטזיות\n"
                    "כאשר $\\vec{a}$ קבועה: $\\vec{v}(t) = \\vec{v}_0 + \\vec{a}t$, $\\vec{r}(t) = \\vec{r}_0 + \\vec{v}_0 t + \\frac{1}{2}\\vec{a}t^2$, ובמימד אחד $v^2 = v_0^2 + 2a\\Delta x$.\n"
                    "- בזריקה משופעת (ללא גרר), ציר $x$ במהירות קבועה $v_0\\cos\\alpha$ וציר $y$ בתאוצה $-g$; הטווח האופקי $R = \\frac{v_0^2\\sin(2\\alpha)}{g}$ מקסימלי ב-$\\alpha=45^\\circ$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** קליע נורה בזווית $\\alpha$ ובמהירות $v_0$ מצוק בגובה $H$. מצא את משוואת המסלול $y(x)$.\n\n"
                    "מ-$x = (v_0\\cos\\alpha)t \\implies t = \\frac{x}{v_0\\cos\\alpha}$, נציב ב-$y = H + (v_0\\sin\\alpha)t - \\frac{1}{2}gt^2$:\n"
                    "$$y(x) = H + x\\tan\\alpha - \\frac{g}{2v_0^2\\cos^2\\alpha}x^2$$"
                ),
            },
            {
                "id": "PHYS-02-U2",
                "order_index": 2,
                "title": "תנועה מעגלית קצובה ולא-קצובה (תאוצה רדיאלית ומשיקית)",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("livio", [21, 22, 23, 24], "ליביו #21-24 — תנועה מעגלית ודוגמאות (מטוטלת קונית, כיפה)")],
                "theory_md": (
                    "### רכיבי תאוצה בתנועה מעגלית ברדיוס $R$\n"
                    "- **תאוצה רדיאלית (צנטריפטלית):** $a_r = -\\frac{v^2}{R} = -\\omega^2 R$ (תמיד אל מרכז המעגל, משנה את *כיוון* המהירות).\n"
                    "- **תאוצה משיקית:** $a_\\theta = R\\dot{\\omega} = \\frac{dv}{dt}$ (משנה את *גודל* המהירות)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה (ליביו #24):** מסה נקודתית מחליקה ממנוחה מראש כיפה כדורית חלקה ברדיוס $R$. באיזה גובה היא מתנתקת?\n\n"
                    "משימור אנרגיה: $\\frac{1}{2}mv^2 = mgR(1-\\sin\\theta)$. ברדיאלי: $mg\\sin\\theta - N = \\frac{mv^2}{R}$.\n"
                    "בהתנתקות $N=0 \\implies g\\sin\\theta = 2g(1-\\sin\\theta) \\implies \\sin\\theta = \\frac{2}{3} \\implies h = \\frac{2}{3}R$."
                ),
            },
            {
                "id": "PHYS-02-U3",
                "order_index": 3,
                "title": "קינמטיקה בקואורדינטות קוטביות (1מ'): גזירת r̂, θ̂ ובעיות רדיוס משתנה",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [5, 6], "דדו #05-06 — קינמטיקה בקואורדינטות קוטביות (1מ')")],
                "theory_md": (
                    "### נוסחאות הזהב של המערכת הקוטבית (`1מ'`)\n"
                    "$$\\vec{r} = r\\hat{r}, \\qquad \\vec{v} = \\dot{r}\\hat{r} + r\\dot{\\theta}\\hat{\\theta}, \\qquad \\vec{a} = (\\ddot{r} - r\\dot{\\theta}^2)\\hat{r} + (r\\ddot{\\theta} + 2\\dot{r}\\dot{\\theta})\\hat{\\theta}$$\n"
                    "- שימו לב ל-4 איברי התאוצה: רדיאלית ישירה ($\\ddot{r}$), צנטריפטלית ($-r\\dot{\\theta}^2$), זוויתית ($r\\ddot{\\theta}$), וקוריוליס ($2\\dot{r}\\dot{\\theta}$)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חלקיק נע על ספירלה $r(\\theta) = k\\theta$ כך ש-$\\dot{\\theta} = \\omega = \\text{const}$. מצא $|\\vec{v}|$ ו-$\\vec{a}$.\n\n"
                    "$r(t) = k\\omega t \\implies \\dot{r} = k\\omega,\\; \\ddot{r} = 0$. לכן $\\vec{v} = k\\omega\\hat{r} + k\\omega^2 t\\hat{\\theta}$, $|\\vec{v}| = k\\omega\\sqrt{1 + \\omega^2 t^2}$, ו-$\\vec{a} = (-k\\omega^3 t)\\hat{r} + (2k\\omega^2)\\hat{\\theta}$."
                ),
            },
        ],
    },
    {
        "id": "PHYS-03",
        "course_id": "01140071",
        "order_index": 3,
        "title_he": "דינמיקה — חוקי ניוטון ומשוואות תנועה",
        "title_en": "Dynamics — Newton's Laws and Equations of Motion",
        "core_topics_he": (
            "אינרציה, חוקי ניוטון א'-ג', מתיחות, נורמל, חיכוך סטטי וקינטי, משוואות דיפרנציאליות של תנועה "
            "(כוח תלוי מהירות/זמן/מיקום), תנאי התחלה וכוח מחומר זורם."
        ),
        "estimated_hours": 8.0,
        "recommended_week": 3,
        "video_mapping_json": {
            "dado": {"playlist_id": "PLF24AB788F5E9C493", "videos": [4, 7, 8], "notes": "04 חוקי ניוטון; 07-08 משוואות תנועה, תנאי התחלה וכוח מחומר זורם"},
            "livio": {"playlist_id": "PLC5F5D57E843B310B", "videos": [11, 12, 13, 14, 15, 16], "notes": "11-16 חוקי ניוטון, מתיחות, חיכוך ובעיות רב-גופיות"},
        },
        "book_mapping_json": {"formula_sheet": "דף נוסחאות 114071 — דינמיקה"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "PHYS-03-U1",
                "order_index": 1,
                "title": "חוקי ניוטון, תרשים כוחות (FBD), אילוצים וחיכוך סטטי/קינטי",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [4], "דדו #04 — חוקי התנועה של ניוטון"), _v("livio", [11, 12, 13, 14, 15, 16], "ליביו #11-16 — חוקי ניוטון, מתיחות וחיכוך")],
                "theory_md": (
                    "### מתודולוגיית תרשים כוחות (FBD) וחיכוך\n"
                    "- **חיכוך סטטי:** $f_s \\le \\mu_s N$ — ערכו נקבע משיווי המשקל (ולא אוטומטית $\\mu_s N$, רק על סף החלקה!).\n"
                    "- **חיכוך קינטי:** $f_k = \\mu_k N$ בכיוון מנוגד למהירות היחסית.\n"
                    "- בגלגלות נעות: רשמו תחילה את **משוואת אילוץ אורך החוט** וגזרו פעמיים למציאת קשר התאוצות!"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** בלוק $m$ על משטח אופקי עם $\\mu_s = 0.5$ נמשך בזווית $\\theta$ מעל האופק. מהו הכוח המינימלי $F_{\\min}$ להתחלת תנועה?\n\n"
                    "$N = mg - F\\sin\\theta$. סף תנועה: $F\\cos\\theta = \\mu_s(mg - F\\sin\\theta) \\implies F(\\theta) = \\frac{\\mu_s mg}{\\cos\\theta + \\mu_s\\sin\\theta}$.\n"
                    "המכנה מקסימלי כאשר $\\tan\\theta = \\mu_s$, ואז $F_{\\min} = \\frac{\\mu_s mg}{\\sqrt{1 + \\mu_s^2}}$."
                ),
            },
            {
                "id": "PHYS-03-U2",
                "order_index": 2,
                "title": "משוואות תנועה דיפרנציאליות (כוח תלוי מהירות/זמן) ותנאי התחלה",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [7], "דדו #07 — משוואות תנועה, תנאי התחלה ואינטגרציה")],
                "theory_md": (
                    "### פתרון $m\\dot{v} = F(v, t, x)$\n"
                    "- כוח גרר ליניארי בנפילה: $m\\dot{v} = mg - bv \\implies v(t) = v_T(1 - e^{-bt/m})$ כאשר **מהירות סופית (טרמינלית)** $v_T = \\frac{mg}{b}$.\n"
                    "- כוח תלוי מיקום $F(x)$: משתמשים ב-$a = v\\frac{dv}{dx} \\implies \\frac{1}{2}m(v^2 - v_0^2) = \\int_{x_0}^x F(x')\\,dx'$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חלקיק שמסתו $m$ מוטל ממנוחה בנוזל עם $F_{\\text{drag}} = -cv^2$. מצא את המהירות הטרמינלית $v_T$.\n\n"
                    "בשיווי משקל דינמי ($\\dot{v}=0$): $mg - cv_T^2 = 0 \\implies v_T = \\sqrt{\\frac{mg}{c}}$."
                ),
            },
            {
                "id": "PHYS-03-U3",
                "order_index": 3,
                "title": "חוק שני כקצב שינוי תנע וכוח מחומר זורם",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [8], "דדו #08 — המשך משוואות תנועה וכוח מחומר זורם")],
                "theory_md": (
                    "### כוח מסילון/חומר זורם\n"
                    "כאשר זרם מים/חול בקצב מסה $\\dot{m} = \\rho A v$ פוגע בקיר ונעצר (או מוחזר), הכוח על הקיר הוא:\n"
                    "$$F = \\left|\\frac{\\Delta p}{\\Delta t}\\right| = \\dot{m}|\\Delta v|$$"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** סילון מים במהירות $v = 10\\text{ m/s}$ וספיקת מסה $\\dot{m} = 2\\text{ kg/s}$ פוגע אנכית בקיר ומחליק לאורכו ($v_{\\text{final},\\perp} = 0$). מה הכוח על הקיר?\n\n"
                    "$F = \\dot{m}\\Delta v = 2 \\cdot 10 = 20\\text{ N}$ (אם היה ניתז לאחור אלסטית באותה מהירות — הכוח היה כפול: $40\\text{ N}$)."
                ),
            },
        ],
    },
    {
        "id": "PHYS-04",
        "course_id": "01140071",
        "order_index": 4,
        "title_he": "מערכות ייחוס לא-אינרציאליות, גליליי וכוח קוריוליס (1מ')",
        "title_en": "Non-Inertial Frames, Galilean Transform & Coriolis Force (1m)",
        "core_topics_he": (
            "מערכות אינרציאליות וטרנספורמציית גליליי, מערכות מואצות ליניארית (כוח מדומה -ma_0), "
            "מערכות מסתובבות, כוח צנטריפוגלי וכוח קוריוליס (-2m ω×v') — כולל דדו #17 (1מ')!"
        ),
        "estimated_hours": 8.0,
        "recommended_week": 4,
        "video_mapping_json": {
            "dado": {
                "playlist_id": "PLF24AB788F5E9C493",
                "videos": [9, 10, 11, 12, 17],
                "ordering_correction": "חשוב! הרצאה #17 (המשך כוח קוריוליס — תרגיל נהר מתוקן 1מ') שובצה בפלייליסט באמצע פרק מסה משתנה; הוזזה לכאן מיד אחרי #11-12.",
                "notes": "09 גליליי; 10 מואצות ליניארית; 11-12 + 17 מערכות מסתובבות, צנטריפוגלי וקוריוליס (1מ')",
            },
            "livio": {"playlist_id": "PLC5F5D57E843B310B", "videos": [42], "notes": "42 סטטיקה במערכות מואצות ליניארית בלבד (ללא קוריוליס)"},
        },
        "book_mapping_json": {"formula_sheet": "דף נוסחאות 114071 — מערכות לא אינרציאליות"},
        "has_gap_filler": False,
        "gap_notes": "לפרקי 1מ' (קוריוליס) אין תרגול מצולם אצל ליביו; מגובה בבנק תרגילים ומבחני עבר 01140071.",
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "PHYS-04-U1",
                "order_index": 1,
                "title": "מערכות אינרציאליות, טרנספורמציית גליליי ומערכות מואצות ליניארית",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [9, 10], "דדו #09 גליליי; #10 מערכות מואצות ליניארית"), _v("livio", [42], "ליביו #42 — מערכות מואצות")],
                "theory_md": (
                    "### גליליי וכוח מדומה במערכת מואצת ליניארית\n"
                    "- במערכת הנעה בתאוצה קווית $\\vec{a}_0$ יחסית למערכת אינרציאלית, החוק השני של ניוטון במערכת המואצת הוא:\n"
                    "$$m\\vec{a}' = \\vec{F}_{\\text{real}} - m\\vec{a}_0$$\n"
                    "- עקרון השקילות (מקומי): במעלית/קרון בתאוצה $\\vec{a}_0$, מגדירים $\\vec{g}_{\\text{eff}} = \\vec{g} - \\vec{a}_0$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מטוטלת תלויה בתקרת קרון המאיץ אופקית בתאוצה $a_0$. מצא את זווית שיווי המשקל $\\theta$ והמתיחות $T$.\n\n"
                    "במערכת הקרון: $T\\sin\\theta = ma_0$ ו-$T\\cos\\theta = mg$. לכן $\\tan\\theta = \\frac{a_0}{g}$ ו-$T = m\\sqrt{g^2 + a_0^2}$."
                ),
            },
            {
                "id": "PHYS-04-U2",
                "order_index": 2,
                "title": "מערכות מסתובבות (1מ'): כוח צנטריפוגלי וכוח קוריוליס",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [11, 12], "דדו #11-12 — מערכות מסתובבות, כוח צנטריפוגלי וקוריוליס (1מ')")],
                "theory_md": (
                    "### משוואת התנועה במערכת מסתובבת בקצב קבוע $\\vec{\\omega}$\n"
                    "$$m\\vec{a}' = \\vec{F}_{\\text{real}} \\underbrace{- m\\vec{\\omega}\\times(\\vec{\\omega}\\times\\vec{r}')}_{\\vec{F}_{\\text{cf}} \\text{ (צנטריפוגלי)}} \\underbrace{- 2m\\vec{\\omega}\\times\\vec{v}'}_{\\vec{F}_{\\text{cor}} \\text{ (קוריוליס)}}$$\n"
                    "- אם $\\vec{\\omega}$ משתנה בזמן נוסף גם כוח אוילר $-m\\dot{\\vec{\\omega}}\\times\\vec{r}'$.\n"
                    "- **תכונת מפתח:** כוח קוריוליס ניצב ל-$\\vec{v}'$ ולכן **אינו מבצע עבודה** במערכת המסתובבת; כוח צנטריפוגלי הוא כוח משמר שפוטנציאלו $U_{\\text{cf}} = -\\frac{1}{2}m\\omega^2 r_\\perp^2$!"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חרוז משוחרר ממנוחה במרחק $r_0$ על מוט אופקי חלק המסתובב במהירות זוויתית קבועה $\\omega$. מצא את מהירותו הרדיאלית $\\dot{r}$ כפונקציה של $r$ ואת הכוח הנורמלי מהמוט.\n\n"
                    "1. משימור אנרגיה במערכת המסתובבת (קוריוליס והנורמל לא עושים עבודה!): $\\frac{1}{2}m\\dot{r}^2 - \\frac{1}{2}m\\omega^2 r^2 = -\\frac{1}{2}m\\omega^2 r_0^2 \\implies \\dot{r} = \\omega\\sqrt{r^2 - r_0^2}$.\n"
                    "2. בכיוון $\\hat{\\theta}$: $N + F_{\\text{cor},\\theta} = 0 \\implies N = 2m\\omega\\dot{r} = 2m\\omega^2\\sqrt{r^2 - r_0^2}$."
                ),
            },
            {
                "id": "PHYS-04-U3",
                "order_index": 3,
                "title": "[סדר מתוקן: דדו #17] יישומי כוח קוריוליס על פני כדור הארץ",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [17], "דדו #17 (1מ') — המשך כוח קוריוליס ותרגיל הנהר המתוקן (הוזז מסדר הפלייליסט לכאן!)")],
                "theory_md": (
                    "### קוריוליס בחצי הכדור הצפוני והדרומי\n"
                    "בחצי הכדור הצפוני, רכיב $\\vec{\\omega}$ האנכי מצביע החוצה (מעלה) בקו רוחב $\\lambda$: $\\omega_z = \\omega\\sin\\lambda$.\n"
                    "- לכן $\\vec{F}_{\\text{cor}} = -2m\\vec{\\omega}\\times\\vec{v}'$ מסיט גוף הנע אופקית **ימינה** לכיוון תנועתו בחצי הכדור הצפוני (ושמאלה בדרומי), וגוף נופל חופשית מוסט **מזרחה**!"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** גוף נופל ממנוחה מגובה $h$ בקו המשווה ($\\lambda=0$, $\\vec{\\omega}$ צפונה). לאיזה כיוון הוא סוטה ומה סדר הגודל?\n\n"
                    "$\\vec{v}' \\approx -gt\\hat{z}$, $\\vec{\\omega} = \\omega\\hat{y}$ (צפונה). לכן $-2m(\\omega\\hat{y})\\times(-gt\\hat{z}) = +2m\\omega g t\\,\\hat{x}$ (**מזרחה**!). באינטגרציה כפולה: $\\Delta x = \\frac{1}{3}\\omega g t^3$."
                ),
            },
        ],
    },
    {
        "id": "PHYS-05",
        "course_id": "01140071",
        "order_index": 5,
        "title_he": "עבודה, אנרגיה, כוח משמר ופוטנציאל",
        "title_en": "Work, Energy, Conservative Forces, and Potential Energy",
        "core_topics_he": (
            "אינטגרל קווי של עבודה, משפט עבודה-אנרגיה קינטית, כוחות משמרים ואי-תלות במסלול, "
            "אנרגיה פוטנציאלית (F = -∇U), שימור אנרגיה, נקודות שיווי משקל (יציב/רופף), אנרגיית קשר והספק."
        ),
        "estimated_hours": 7.0,
        "recommended_week": 5,
        "video_mapping_json": {
            "dado": {"playlist_id": "PLF24AB788F5E9C493", "videos": [13, 14, 15], "notes": "13 עבודה/כוח משמר/פוטנציאל; 14 שימור אנרגיה/שיווי משקל/אנרגיית קשר; 15 דוגמאות"},
            "livio": {"playlist_id": "PLC5F5D57E843B310B", "videos": [17, 18, 19, 20], "notes": "17-20 עבודה, אנרגיה, קפיצים והספק (#20)"},
        },
        "book_mapping_json": {"formula_sheet": "דף נוסחאות 114071 — עבודה ואנרגיה"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "PHYS-05-U1",
                "order_index": 1,
                "title": "עבודה כאינטגרל קווי, משפט עבודה-אנרגיה קינטית והספק",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [13], "דדו #13 — עבודה, משפט עבודה-אנרגיה וכוח משמר"), _v("livio", [17, 18, 20], "ליביו #17-18, #20 (הספק)")],
                "theory_md": (
                    "### משפט עבודה-אנרגיה\n"
                    "$$W_{\\text{total}} = \\int_A^B \\vec{F}_{\\text{net}}\\cdot d\\vec{r} = \\Delta E_k = \\frac{1}{2}mv_B^2 - \\frac{1}{2}mv_A^2$$\n"
                    "- **הספק רגעי:** $P = \\frac{dW}{dt} = \\vec{F}\\cdot\\vec{v}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב את העבודה של $\\vec{F} = (2xy, x^2)$ לאורך המסלול $y = x^2$ מ-$(0,0)$ ל-$(1,1)$.\n\n"
                    "$d\\vec{r} = (dx, 2x\\,dx)$, לכן $\\vec{F}\\cdot d\\vec{r} = (2x^3 + 2x^3)\\,dx = 4x^3\\,dx \\implies W = \\int_0^1 4x^3\\,dx = 1\\text{ J}$ (שימו לב: $\\vec{F} = \\nabla(x^2 y)$ משמר, ואכן $x^2 y|_{(0,0)}^{(1,1)} = 1$!)."
                ),
            },
            {
                "id": "PHYS-05-U2",
                "order_index": 2,
                "title": "כוחות משמרים, פונקציית פוטנציאל U(r) ושימור אנרגיה מכנית",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [13, 14], "כוח משמר, פוטנציאל ושימור אנרגיה"), _v("livio", [19, 20], "דוגמאות שימור אנרגיה וקפיצים")],
                "theory_md": (
                    "### כוח משמר ופוטנציאל\n"
                    "כוח משמר מקיים: עבודתו תלויה רק בנקודות הקצה ($\\oint \\vec{F}\\cdot d\\vec{r} = 0$), ומתקיים $\\vec{F} = -\\nabla U$ (במימד אחד: $F(x) = -\\frac{dU}{dx}$).\n"
                    "- בהימצא כוחות לא-משמרים (כגון חיכוך): $\\Delta E_{\\text{mech}} = \\Delta(E_k + U) = W_{\\text{nc}}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** קפיץ קבוע $k$ מתוח מהארכה $x_1$ להארכה $x_2$. הראה מדוע העבודה היא $\\frac{1}{2}k(x_2^2 - x_1^2)$ ולא $\\frac{1}{2}k(x_2 - x_1)^2$.\n\n"
                    "$W_{\\text{ext}} = \\int_{x_1}^{x_2} kx\\,dx = \\frac{1}{2}k(x_2^2 - x_1^2)$ — משום שהכוח גדל ליניארית עם ההארכה (דגש מפורש אצל ליביו #20)."
                ),
            },
            {
                "id": "PHYS-05-U3",
                "order_index": 3,
                "title": "ניתוח עקומת פוטנציאל U(x): שיווי משקל יציב/רופף ונקודות מפנה",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [14, 15], "דדו #14-15 — שיווי משקל, אנרגיית קשר ודוגמאות")],
                "theory_md": (
                    "### קריאת גרף $U(x)$\n"
                    "- **נקודות שיווי משקל:** $U'(x_0) = 0$ ($F = 0$). **יציב** אם $U''(x_0) > 0$ (מינימום — ואז תנודות קטנות הן הרמוניות עם $\\omega = \\sqrt{U''(x_0)/m}$!); **רופף** אם $U''(x_0) < 0$.\n"
                    "- **אזורים מותרים:** $E \\ge U(x)$; ב-$E = U(x)$ נמצאות **נקודות המפנה** ($v=0$)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** עבור $U(x) = \\frac{a}{x^2} - \\frac{b}{x}$ ($a,b>0$), מצא את נקודת שיווי המשקל וקבע יציבותה.\n\n"
                    "$U'(x) = -\\frac{2a}{x^3} + \\frac{b}{x^2} = 0 \\implies x_0 = \\frac{2a}{b}$. נגזרת שנייה: $U''(x_0) = \\frac{6a}{x_0^4} - \\frac{2b}{x_0^3} = \\frac{b^4}{8a^3} > 0$ ← **שיווי משקל יציב**."
                ),
            },
        ],
    },
    {
        "id": "PHYS-06",
        "course_id": "01140071",
        "order_index": 6,
        "title_he": "תנע קווי, מרכז מסה, התנגשויות ומערכות עם מסה משתנה (1מ')",
        "title_en": "Linear Momentum, Center of Mass, Collisions & Variable Mass (1m)",
        "core_topics_he": (
            "מתקף ותנע, שימור תנע במערכת מרובת גופים, מרכז מסה ותנועתו, התנגשויות אלסטיות ופלסטיות (1D/2D), "
            "משוואת הטיל של ציאולקובסקי ומערכות עם מסה משתנה (דדו #16, #18)."
        ),
        "estimated_hours": 8.0,
        "recommended_week": 6,
        "video_mapping_json": {
            "dado": {
                "playlist_id": "PLF24AB788F5E9C493",
                "videos": [19, 20, 16, 18],
                "ordering_correction": "מומלץ לצפות ב-#19-20 (מרכז מסה ותנע קווי) לפני #16 ו-#18 (מסה משתנה 1מ'); #17 שייך לקוריוליס ב-PHYS-04!",
            },
            "livio": {"playlist_id": "PLC5F5D57E843B310B", "videos": [25, 26, 27, 28, 29, 43], "notes": "25-29 מתקף, תנע והתנגשויות; 43 מרכז מסה"},
        },
        "book_mapping_json": {"formula_sheet": "דף נוסחאות 114071 — תנע, התנגשויות ומסה משתנה"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "PHYS-06-U1",
                "order_index": 1,
                "title": "מרכז מסה (בדיד ורציף) ותנועת מרכז המסה",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [19], "דדו #19 — מרכז מסה ותנועת מערכת חלקיקים"), _v("livio", [43], "ליביו #43 — מרכז המסה")],
                "theory_md": (
                    "### מרכז המסה\n"
                    "$\\vec{R}_{\\text{cm}} = \\frac{\\sum m_i\\vec{r}_i}{M} = \\frac{1}{M}\\int \\vec{r}\\,dm$.\n"
                    "- החוק השני למערכת: $\\vec{F}_{\\text{ext}} = M\\vec{A}_{\\text{cm}} = \\frac{d\\vec{P}_{\\text{total}}}{dt}$ — כוחות פנימיים מתבטלים בזוגות (חוק ג')."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מצא את מרכז המסה של מוט דק באורך $L$ שצפיפותו האורכית $\\lambda(x) = \\alpha x$.\n\n"
                    "$M = \\int_0^L \\alpha x\\,dx = \\frac{1}{2}\\alpha L^2$, ו-$\\int_0^L x(\\alpha x)\\,dx = \\frac{1}{3}\\alpha L^3 \\implies x_{\\text{cm}} = \\frac{2}{3}L$."
                ),
            },
            {
                "id": "PHYS-06-U2",
                "order_index": 2,
                "title": "שימור תנע, התנגשויות אלסטיות/פלסטיות ומערכת מרכז המסה",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [20], "דדו #20 — שימור תנע והתנגשויות"), _v("livio", [25, 26, 27, 28, 29], "ליביו #25-29 — מתקף, תנע והתנגשויות")],
                "theory_md": (
                    "### התנגשויות ומערכת מרכז המסה (CM)\n"
                    "- בהתנגשות אלסטית 1D: המהירות היחסית מתהפכת ($v_1 - v_2 = -(u_1 - u_2)$) — ליניארי ומהיר בהרבה ממשוואת האנרגיה הריבועית!\n"
                    "- במערכת CM, בהתנגשות אלסטית 1D כל חלקיק פשוט הופך את מהירותו: $u_i^* = -v_i^*$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** כדור $m$ במהירות $v_0$ מתנגש אלסטית מצחית בכדור $3m$ במנוחה. מצא את המהירויות לאחר ההתנגשות.\n\n"
                    "$v_{\\text{cm}} = \\frac{m v_0}{4m} = \\frac{v_0}{4}$. ב-CM: $v_1^* = \\frac{3}{4}v_0 \\mapsto -\\frac{3}{4}v_0$, $v_2^* = -\\frac{1}{4}v_0 \\mapsto +\\frac{1}{4}v_0$.\n"
                    "בחזרה למעבדה: $u_1 = -\\frac{1}{2}v_0$, $u_2 = +\\frac{1}{2}v_0$."
                ),
            },
            {
                "id": "PHYS-06-U3",
                "order_index": 3,
                "title": "מערכות עם מסה משתנה (1מ'): משוואת הטיל ושרשראות נופלות",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [16, 18], "דדו #16 ו-#18 — מערכות עם מסה משתנה (1מ')")],
                "theory_md": (
                    "### משוואת התנועה למסה משתנה\n"
                    "⚠️ **זהירות!** ב-$F_{\\text{ext}} = \\frac{d(mv)}{dt}$ צריך לעקוב אחר *אותה* קבוצת מסה! המשוואה הנכונה למסה $m(t)$ הקולטת/פולטת מסה במהירות יחסית $\\vec{u}_{\\text{rel}} = \\vec{v}_{\\text{dm}} - \\vec{v}$ היא:\n"
                    "$$m\\frac{d\\vec{v}}{dt} = \\vec{F}_{\\text{ext}} + \\vec{u}_{\\text{rel}}\\frac{dm}{dt}$$\n"
                    "- **משוואת הטיל (ציאולקובסקי, $F_{\\text{ext}}=0$):** $v(t) - v_0 = u_{\\text{ex}}\\ln\\left(\\frac{m_0}{m(t)}\\right)$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** טיל ממנוחה בחלל פולט גז במהירות יחסית $u_{\\text{ex}} = 2000\\text{ m/s}$ עד שמסתו יורדת ל-$\\frac{1}{e}$ ממסתו ההתחלתית. מה מהירותו?\n\n"
                    "$v = u_{\\text{ex}}\\ln(m_0 / (m_0/e)) = 2000\\ln(e) = 2000\\text{ m/s}$."
                ),
            },
        ],
    },
    {
        "id": "PHYS-07",
        "course_id": "01140071",
        "order_index": 7,
        "title_he": "תנועה סיבובית, תנע זוויתי ודינמיקה של גוף צפיד (1מ')",
        "title_en": "Rotational Motion, Angular Momentum & Rigid Body Dynamics (1m)",
        "core_topics_he": (
            "מומנט כוח (τ = r×F), תנע זוויתי (L) ושימורו, מומנט התמדה (I), משפט שטיינר (הצירים המקבילים), "
            "גלגול ללא החלקה, אנרגיה קינטית סיבובית ומשפט הצירים המקבילים לתנע זוויתי ומומנטים — כולל דדו #29-30 (1מ')!"
        ),
        "estimated_hours": 11.0,
        "recommended_week": 8,
        "video_mapping_json": {
            "dado": {
                "playlist_id": "PLF24AB788F5E9C493",
                "videos": [21, 22, 23, 24, 29, 30],
                "ordering_correction": "חשוב! הרצאות #29-30 (משפט הצירים המקבילים לתנע זוויתי ומומנטים ודוגמאות גוף צפיד 1מ') שובצו בפלייליסט בלב יחסות פרטית; הוזזו לכאן מיד אחרי #21-24!",
                "notes": "21 מומנט התמדה; 22 שימור L ושטיינר; 23-24 גוף צפיד וגלגול (1מ'); 29-30 משפטים ודוגמאות גוף צפיד (1מ')",
            },
            "livio": {"playlist_id": "PLC5F5D57E843B310B", "videos": [38, 39, 40, 41], "notes": "38-41 סטטיקה, מומנטים ושיווי משקל של גוף צפיד (ללא דינמיקה סיבובית)"},
        },
        "book_mapping_json": {"formula_sheet": "דף נוסחאות 114071 — גוף צפיד וטבלת מומנטי התמדה"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "PHYS-07-U1",
                "order_index": 1,
                "title": "מומנט התמדה (I), חישוב באינטגרציה ומשפט שטיינר",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [21, 22], "דדו #21 מומנט התמדה; #22 שטיינר ושימור תנע זוויתי")],
                "theory_md": (
                    "### מומנט התמדה ומשפט שטיינר (הצירים המקבילים)\n"
                    "$I = \\int r_\\perp^2\\,dm$. **משפט שטיינר:** $I_P = I_{\\text{cm}} + Md^2$ (ציר מקביל במרחק $d$ ממרכז המסה!).\n"
                    "- ערכי יסוד חובה: מוט סביב מרכז $\\frac{1}{12}ML^2$ (סביב קצה $\\frac{1}{3}ML^2$); דסקה/גליל מלא $\\frac{1}{2}MR^2$; טבעת $MR^2$; כדור מלא $\\frac{2}{5}MR^2$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב את מומנט ההתמדה של דסקה מלאה $(M, R)$ סביב ציר ניצב לדסקה העובר בשפתה.\n\n"
                    "לפי שטיינר: $I_{\\text{edge}} = I_{\\text{cm}} + MR^2 = \\frac{1}{2}MR^2 + MR^2 = \\frac{3}{2}MR^2$."
                ),
            },
            {
                "id": "PHYS-07-U2",
                "order_index": 2,
                "title": "תנע זוויתי (L), שימור תנע זוויתי והתנגשויות עם גוף צפיד",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [22], "דדו #22 — שימור תנע זוויתי ומומנטים"), _v("livio", [38, 39, 40, 41], "ליביו #38-41 — מומנטים וסטטיקה")],
                "theory_md": (
                    "### משוואת התנע הזוויתי\n"
                    "$\\vec{L}_O = \\vec{r}\\times\\vec{p}$, ו-$\\frac{d\\vec{L}_O}{dt} = \\vec{\\tau}_{\\text{ext}, O}$ (ביחס לראשית קבועה או למרכז המסה!).\n"
                    "- בהתנגשות קליע במוט תלוי על ציר: התנע הקווי **אינו נשמר** (יש כוח מהציר!), אך התנע הזוויתי סביב הציר **כן נשמר** כי למומנט כוח הציר זרוע 0!"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** קליע $(m, v)$ נתקע בקצה התחתון של מוט $(M, L)$ התלוי על ציר בקצהו העליון. מצא את $\\omega$ מיד לאחר ההתנגשות.\n\n"
                    "שימור $L$ סביב הציר: $mvL = \\left(\\frac{1}{3}ML^2 + mL^2\\right)\\omega \\implies \\omega = \\frac{mv}{\\left(\\frac{M}{3} + m\\right)L}$."
                ),
            },
            {
                "id": "PHYS-07-U3",
                "order_index": 3,
                "title": "דינמיקה של גוף צפיד (1מ'), אנרגיה וגלגול ללא החלקה",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [23, 24], "דדו #23-24 — דינמיקה של גופים צפידים וגלגול ללא החלקה (1מ')")],
                "theory_md": (
                    "### גלגול ללא החלקה ואנרגיה כוללת\n"
                    "- תנאי גלגול ללא החלקה על משטח נח: $v_{\\text{cm}} = \\omega R$ ו-$a_{\\text{cm}} = \\alpha R$.\n"
                    "- **אנרגיה קינטית (משפט קניג):** $E_k = \\frac{1}{2}Mv_{\\text{cm}}^2 + \\frac{1}{2}I_{\\text{cm}}\\omega^2$.\n"
                    "- בגלגול ללא החלקה, החיכוך הוא **סטטי** ואינו מבצע עבודה (נקודת המגע במנוחה רגעית!)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** גליל מלא ($I = \\frac{1}{2}MR^2$) מתגלגל ללא החלקה במורד מישור בזווית $\\theta$. מצא $a_{\\text{cm}}$ ואת $f_s$.\n\n"
                    "1. $Mg\\sin\\theta - f_s = Ma$, ומומנטים סביב CM: $f_s R = \\frac{1}{2}MR^2 \\cdot \\frac{a}{R} \\implies f_s = \\frac{1}{2}Ma$.\n"
                    "2. נציב: $Mg\\sin\\theta = \\frac{3}{2}Ma \\implies a = \\frac{2}{3}g\\sin\\theta$, ו-$f_s = \\frac{1}{3}Mg\\sin\\theta$."
                ),
            },
            {
                "id": "PHYS-07-U4",
                "order_index": 4,
                "title": "[סדר מתוקן: דדו #29-30] משפט הצירים המקבילים לתנע זוויתי ומומנטים (1מ')",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [29, 30], "דדו #29-30 (1מ') — משפטים ודוגמאות בגוף צפיד (הוזזו מלב יחסות פרטית לכאן!)")],
                "theory_md": (
                    "### פירוק תנע זוויתי ומומנטים סביב נקודה כללית $O$\n"
                    "$$\\vec{L}_O = \\vec{R}_{\\text{cm}}\\times M\\vec{V}_{\\text{cm}} + \\vec{L}_{\\text{cm}}$$\n"
                    "- משוואת המומנטים $\\vec{\\tau}_{\\text{ext},\\text{cm}} = \\frac{d\\vec{L}_{\\text{cm}}}{dt}$ תקפה **תמיד** סביב מרכז המסה — אפילו אם מרכז המסה מאיץ!\n"
                    "- לעומת זאת, סביב נקודה מאיצה שרירותית $Q$ מתווסף מומנט מדומה $-(\\vec{R}_{\\text{cm}}-\\vec{r}_Q)\\times M\\vec{a}_Q$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** גליל נזרק אופקית על משטח עם חיכוך $\\mu_k$ במהירות $v_0$ וללא סיבוב ($\\omega_0=0$). מתי יתחיל גלגול ללא החלקה?\n\n"
                    "$a = -\\mu_k g \\implies v(t) = v_0 - \\mu_k g t$. סביב CM: $\\alpha = \\frac{\\mu_k Mg R}{\\frac{1}{2}MR^2} = \\frac{2\\mu_k g}{R} \\implies \\omega(t) = \\frac{2\\mu_k g}{R}t$.\n"
                    "גלגול ללא החלקה כש-$v(t) = \\omega(t)R \\implies v_0 - \\mu_k g t = 2\\mu_k g t \\implies t^* = \\frac{v_0}{3\\mu_k g}$ ו-$v^* = \\frac{2}{3}v_0$."
                ),
            },
        ],
    },
    {
        "id": "PHYS-08",
        "course_id": "01140071",
        "order_index": 8,
        "title_he": "כבידה (גרביטציה), שדה מרכזי וחוקי קפלר",
        "title_en": "Gravitation, Central Forces, and Kepler's Laws",
        "core_topics_he": (
            "חוק הכבידה העולמי של ניוטון, משפט הקליפות הכדוריות, אנרגיה פוטנציאלית כבידתית (-GMm/r), "
            "מסלולים קשורים (E<0), מהירות מילוט, שלושת חוקי קפלר וחוק השטחים משימור תנע זוויתי."
        ),
        "estimated_hours": 6.5,
        "recommended_week": 9,
        "video_mapping_json": {
            "livio": {"playlist_id": "PLC5F5D57E843B310B", "videos": [34, 35, 36, 37], "notes": "מקור ראשי מלא! 34 קפלר וכבידה; 35 אנרגיה כבידתית ומסלולים; 36 משפט הקליפות; 37 דוגמאות"},
            "dado": {"playlist_id": "PLF24AB788F5E9C493", "videos": [22], "notes": "דדו #22 מוכיח את חוק קפלר השני מתוך שימור תנע זוויתי בכוח מרכזי"},
        },
        "book_mapping_json": {"formula_sheet": "דף נוסחאות 114071 — כבידה וחוקי קפלר"},
        "has_gap_filler": False,
        "gap_notes": "ליביו #34-37 משמש כאן כמקור ההרצאות הראשי המלא מאחר שדדו נוגע בכבידה רק כדוגמה לשימור L ב-#22.",
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "PHYS-08-U1",
                "order_index": 1,
                "title": "חוק הכבידה העולמי של ניוטון ומשפט הקליפות הכדוריות",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("livio", [34, 36], "ליביו #34 חוק הכבידה; #36 הוכחת משפט הקליפות הכדוריות")],
                "theory_md": (
                    "### חוק הכבידה ומשפט הקליפות של ניוטון\n"
                    "$\\vec{F} = -\\frac{GMm}{r^2}\\hat{r}$.\n"
                    "- **משפט הקליפות:** (1) מחוץ לקליפה כדורית אחידה, הכוח זהה לכוח ממסה נקודתית במרכז; (2) **בתוך** קליפה כדורית חלולה, הכוח השקול הוא **אפס**!\n"
                    "- מכאן שבתוך כדור אחיד ברדיוס $R$, הכוח פרופורציוני ל-$r$: $F(r) = -\\frac{GMm}{R^3}r$ (מתנד הרמוני במנהרה דרך כדור הארץ!)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מהו זמן המחזור של תנודה במנהרה קדוחה דרך מרכז כדור הארץ (צפיפות אחידה)?\n\n"
                    "$m\\ddot{r} = -\\frac{GMm}{R^3}r = -m\\frac{g}{R}r \\implies \\omega = \\sqrt{\\frac{g}{R}} \\implies T = 2\\pi\\sqrt{\\frac{R}{g}} \\approx 84\\text{ דקות}$ (זהה לזמן הקפת לוויין נמוך!)."
                ),
            },
            {
                "id": "PHYS-08-U2",
                "order_index": 2,
                "title": "אנרגיה פוטנציאלית כבידתית, מהירות מילוט ומסלולים קשורים",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("livio", [35, 37], "ליביו #35 ו-#37 — אנרגיה כבידתית, מהירות מילוט ודוגמאות")],
                "theory_md": (
                    "### אנרגיה וסיווג מסלולים\n"
                    "$U(r) = -\\frac{GMm}{r}$ (מאופסת באינסוף). האנרגיה הכוללת $E = \\frac{1}{2}mv^2 - \\frac{GMm}{r}$:\n"
                    "- $E < 0$: מסלול **קשור** (אליפסה/מעגל); במסלול מעגלי $E = -\\frac{GMm}{2r} = -E_k$ (משפט הוויריאל).\n"
                    "- $E = 0$: **מהירות מילוט** $v_{\\text{esc}} = \\sqrt{\\frac{2GM}{R}}$ (מסלול פרבולי); $E > 0$: מסלול היפרבולי."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** לוויין במסלול מעגלי ברדיוס $r$ מקבל דחף רגעי משיקי. בכמה יש להגדיל את מהירותו כדי שיימלט לחלל?\n\n"
                    "$v_{\\text{circ}} = \\sqrt{\\frac{GM}{r}}$, $v_{\\text{esc}} = \\sqrt{\\frac{2GM}{r}} = \\sqrt{2}\\,v_{\\text{circ}}$, לכן יש להגדיל פי $\\sqrt{2}$ (תוספת של כ-41.4%)."
                ),
            },
            {
                "id": "PHYS-08-U3",
                "order_index": 3,
                "title": "שלושת חוקי קפלר, שימור תנע זוויתי ופוטנציאל אפקטיבי",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("livio", [34, 37], "ליביו #34, #37 — שלושת חוקי קפלר"), _v("dado", [22], "דדו #22 — הוכחת חוק השטחים משימור L")],
                "theory_md": (
                    "### חוקי קפלר מתוך חוקי השימור\n"
                    "1. מסלולים אליפטיים כשהשמש במוקד ($E = -\\frac{GMm}{2a}$ תלויה רק בחצי הציר הגדול $a$!).\n"
                    "2. **חוק השטחים:** בכוח מרכזי $\\vec{\\tau}=0 \\implies \\vec{L}=\\text{const} \\implies \\frac{dA}{dt} = \\frac{L}{2m} = \\text{const}$ (בפרט $r_{\\min}v_{\\max} = r_{\\max}v_{\\min}$).\n"
                    "3. **חוק קפלר השלישי:** $T^2 = \\frac{4\\pi^2}{GM}a^3$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** לוויין במסלול אליפטי סביב כוכב מגיע למרחק מינימלי $r_p$ ולמקסימלי $r_a = 3r_p$. מה היחס $\\frac{v_p}{v_a}$?\n\n"
                    "משימור תנע זוויתי (בפריגיאה ואפוגיאה $\\vec{v} \\perp \\vec{r}$): $m r_p v_p = m r_a v_a \\implies \\frac{v_p}{v_a} = \\frac{r_a}{r_p} = 3$."
                ),
            },
        ],
    },
    {
        "id": "PHYS-09",
        "course_id": "01140071",
        "order_index": 9,
        "title_he": "תנודות הרמוניות פשוטות, מרוסנות ו[פער] מאולצות/תהודה",
        "title_en": "Simple, Damped, and [Gap] Forced Harmonic Oscillations & Resonance",
        "core_topics_he": (
            "משוואת המתנד ההרמוני (ẍ + ω₀²x = 0), אנרגיה, מטוטלת מתמטית ופיזיקלית, חיבור קפיצים, "
            "תנודות מרוסנות (תת/קריטי/על-ריסון); [פער השלמה]: תנודות מאולצות, אמפליטודת מצב מתמיד ותהודה (Resonance)."
        ),
        "estimated_hours": 7.5,
        "recommended_week": 10,
        "video_mapping_json": {
            "dado": {"playlist_id": "PLF24AB788F5E9C493", "videos": [25, 26], "notes": "25 תנודות הרמוניות פשוטות; 26 תנודות מרוסנות (ללא מאולצות ותהודה)"},
            "livio": {"playlist_id": "PLC5F5D57E843B310B", "videos": [30, 31, 32, 33], "notes": "30-33 SHM וחיבור קפיצים (ללא ריסון ומאולצות)"},
        },
        "book_mapping_json": {
            "formula_sheet": "דף נוסחאות 114071 — תנודות",
            "gap_reference": "Kleppner & Kolenkow Ch. 10 / MIT 8.03 (Forced Oscillations & Resonance)",
        },
        "has_gap_filler": True,
        "gap_notes": "תנודות מאולצות ותהודה חסרות אצל דדו (#26 עוצר בריסון) ואצל ליביו (#33 עוצר ב-SHM); הושלמו במלואן ב-PHYS-09-U3 + תרגול ייעודי.",
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "PHYS-09-U1",
                "order_index": 1,
                "title": "תנודות הרמוניות פשוטות (SHM), מטוטלת פיזיקלית וחיבור קפיצים",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [25], "דדו #25 — תנודות הרמוניות פשוטות"), _v("livio", [30, 31, 32, 33], "ליביו #30-33 — SHM, דוגמאות וחיבור קפיצים")],
                "theory_md": (
                    "### המתנד ההרמוני הפשוט\n"
                    "$\\ddot{x} + \\omega_0^2 x = 0 \\implies x(t) = A\\cos(\\omega_0 t + \\varphi)$.\n"
                    "- קפיץ-מסה: $\\omega_0 = \\sqrt{k/m}$; חיבור במקביל $k_{\\text{eff}} = k_1+k_2$; בטור $\\frac{1}{k_{\\text{eff}}} = \\frac{1}{k_1} + \\frac{1}{k_2}$.\n"
                    "- **מטוטלת פיזיקלית (זוויות קטנות):** $I\\ddot{\\theta} = -Mgd\\theta \\implies \\omega_0 = \\sqrt{\\frac{Mgd}{I}}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מוט אחיד באורך $L$ תלוי כמטוטלת פיזיקלית מקצהו העליון. מצא את זמן המחזור לתנודות קטנות.\n\n"
                    "$I = \\frac{1}{3}ML^2$ ו-$d = \\frac{L}{2}$, לכן $\\omega_0 = \\sqrt{\\frac{Mg(L/2)}{\\frac{1}{3}ML^2}} = \\sqrt{\\frac{3g}{2L}} \\implies T = 2\\pi\\sqrt{\\frac{2L}{3g}}$."
                ),
            },
            {
                "id": "PHYS-09-U2",
                "order_index": 2,
                "title": "תנודות הרמוניות מרוסנות (תת-ריסון, ריסון קריטי ועל-ריסון)",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [26], "דדו #26 — תנודות הרמוניות מרוסנות")],
                "theory_md": (
                    "### משוואת המתנד המרוסן\n"
                    "$\\ddot{x} + 2\\gamma\\dot{x} + \\omega_0^2 x = 0$ (כאשר $2\\gamma = b/m$). נציב $x = e^{\\lambda t} \\implies \\lambda = -\\gamma \\pm \\sqrt{\\gamma^2 - \\omega_0^2}$:\n"
                    "1. **תת-ריסון ($\\gamma < \\omega_0$):** תנודות דועכות $x(t) = Ae^{-\\gamma t}\\cos(\\omega_d t + \\varphi)$ עם $\\omega_d = \\sqrt{\\omega_0^2 - \\gamma^2}$.\n"
                    "2. **ריסון קריטי ($\\gamma = \\omega_0$):** החזרה המהירה ביותר לשיווי משקל ללא תנודות: $x(t) = (A + Bt)e^{-\\gamma t}$.\n"
                    "3. **על-ריסון ($\\gamma > \\omega_0$):** דעיכה אקספוננציאלית איטית של שני קבועי זמן."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** למתנד $m=1\\text{ kg}, k=25\\text{ N/m}$ מוסיפים מרסן $F_d = -b\\dot{x}$. מהו $b$ לריסון קריטי?\n\n"
                    "$\\omega_0 = \\sqrt{k/m} = 5\\text{ rad/s}$. נדרש $\\gamma = \\frac{b}{2m} = \\omega_0 \\implies b = 2m\\omega_0 = 10\\text{ N}\\cdot\\text{s/m}$."
                ),
            },
            {
                "id": "PHYS-09-U3",
                "order_index": 3,
                "title": "[השלמת פער] תנודות מאולצות, מצב מתמיד (Steady State) ותהודה (Resonance)",
                "estimated_minutes": 50,
                "checkpoint_type": "gap_filler",
                "video_resources_json": [],
                "theory_md": (
                    "### תנודות מאולצות בשיטת הפאזור המרוכב (סינרגיה עם `ALG-01` ומעגלי RLC!)\n"
                    "עבור $\\ddot{x} + 2\\gamma\\dot{x} + \\omega_0^2 x = \\frac{F_0}{m}\\cos(\\omega t)$, במצב המתמיד (לאחר שהחלק החולף דועך) נציב $x(t) = \\text{Re}(z_0 e^{i\\omega t})$:\n"
                    "$$z_0 = \\frac{F_0/m}{(\\omega_0^2 - \\omega^2) + 2i\\gamma\\omega} \\implies A(\\omega) = \\frac{F_0/m}{\\sqrt{(\\omega_0^2 - \\omega^2)^2 + 4\\gamma^2\\omega^2}}, \\quad \\tan\\delta = \\frac{2\\gamma\\omega}{\\omega_0^2 - \\omega^2}$$\n"
                    "- **תהודת אמפליטודה:** מתקבלת ב-$\\omega_{\\text{res}} = \\sqrt{\\omega_0^2 - 2\\gamma^2}$ (כאשר $\\omega_0 > \\sqrt{2}\\gamma$); **תהודת הספק/מהירות** מתקבלת בדיוק ב-$\\omega = \\omega_0$!\n"
                    "- **גורם איכות $Q$:** $Q = \\frac{\\omega_0}{2\\gamma}$ — ככל ש-$Q$ גדול יותר, שיא התהודה חד וגבוה יותר (בסיס ישיר למסנני תדר בהנדסת חשמל!)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מתנד עם $\\omega_0 = 10\\text{ rad/s}$ ו-$\\gamma = 1\\text{ s}^{-1}$ מאולץ ע\"י $F_0/m = 20\\text{ m/s}^2$. מצא את אמפליטודת המצב המתמיד ב-$\\omega = \\omega_0$ ואת תדר תהודת האמפליטודה.\n\n"
                    "1. ב-$\\omega = \\omega_0 = 10$: $A(\\omega_0) = \\frac{20}{2\\gamma\\omega_0} = \\frac{20}{2\\cdot 1\\cdot 10} = 1\\text{ m}$ (ופיגור פאזה $\\delta = \\frac{\\pi}{2}$).\n"
                    "2. תדר שיא האמפליטודה: $\\omega_{\\text{res}} = \\sqrt{100 - 2} = \\sqrt{98} \\approx 9.90\\text{ rad/s}$."
                ),
            },
        ],
    },
    {
        "id": "PHYS-10",
        "course_id": "01140071",
        "order_index": 10,
        "title_he": "תורת היחסות הפרטית — קינמטיקה וטרנספורמציית לורנץ",
        "title_en": "Special Relativity — Kinematics & Lorentz Transformation",
        "core_topics_he": (
            "פוסטולטים של איינשטיין, סינכרון שעונים, התארכות הזמן והתקצרות האורך, אפקט דופלר קלאסי ויחסותי, "
            "טרנספורמציית לורנץ, חיבור מהירויות (מקביל וניצב) ופרדוקסים ביחסות (תאומים, סולם-אסם 1מ')."
        ),
        "estimated_hours": 10.0,
        "recommended_week": 11,
        "video_mapping_json": {
            "dado": {
                "playlist_id": "PLF24AB788F5E9C493",
                "videos": [27, 28, 31, 32, 33, 34, 35, 36],
                "ordering_correction": "מדלגים מעל #29-30 (שכבר נלמדו ב-PHYS-07: גוף צפיד 1מ')!",
                "notes": "27-28 פוסטולטים והתארכות זמן; 31 התקצרות אורך ודופלר קלאסי; 32 דופלר יחסותי ומהירויות; 33-34 לורנץ ומהירות ניצבת; 35-36 פרדוקסים (1מ')",
            },
            "livio": {"note": "לא נלמד אצל ליביו (113013)"},
        },
        "book_mapping_json": {"formula_sheet": "דף נוסחאות 114071 — יחסות פרטית קינמטיקה"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "PHYS-10-U1",
                "order_index": 1,
                "title": "פוסטולטים של איינשטיין, התארכות הזמן והתקצרות האורך",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [27, 28, 31], "דדו #27-28, #31 — פוסטולטים, התארכות זמן והתקצרות אורך")],
                "theory_md": (
                    "### גורם לורנץ, זמן עצמי ואורך עצמי\n"
                    "$\\beta = \\frac{v}{c}$, $\\gamma = \\frac{1}{\\sqrt{1 - \\beta^2}} \\ge 1$.\n"
                    "- **התארכות הזמן:** $\\Delta t = \\gamma \\Delta\\tau$, כאשר $\\Delta\\tau$ הוא **הזמן העצמי** (נמדד ע\"י שעון אחד הנמצא בשני המאורעות).\n"
                    "- **התקצרות האורך:** $L = \\frac{L_0}{\\gamma}$ (רק לאורך כיוון התנועה!), כאשר $L_0$ הוא **האורך העצמי** במערכת המנוחה של העצם."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מיואון בעל זמן חיים עצמי $\\tau_0 = 2.2\\,\\mu\\text{s}$ נע במהירות $v = 0.99c$ ($\\gamma \\approx 7.09$). מה המרחק הממוצע שיעבור במערכת כדור הארץ?\n\n"
                    "$\\Delta t = \\gamma\\tau_0 \\approx 15.6\\,\\mu\\text{s} \\implies d = v\\Delta t \\approx 0.99 \\cdot 3\\times 10^8 \\cdot 15.6\\times 10^{-6} \\approx 4.63\\text{ km}$."
                ),
            },
            {
                "id": "PHYS-10-U2",
                "order_index": 2,
                "title": "טרנספורמציית לורנץ, יחסיות הבו-זמניות ואינווריאנט המרחב-זמן",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [33, 34], "דדו #33-34 — טרנספורמציית לורנץ והשלכותיה")],
                "theory_md": (
                    "### טרנספורמציית לורנץ (תצורה סטנדרטית בכיוון $x$)\n"
                    "$$x' = \\gamma(x - vt), \\qquad t' = \\gamma\\left(t - \\frac{vx}{c^2}\\right), \\qquad y' = y, \\qquad z' = z$$\n"
                    "- **אינווריאנט המרחב-זמן:** $(\\Delta s)^2 = (c\\Delta t)^2 - (\\Delta x)^2 - (\\Delta y)^2 - (\\Delta z)^2$ זהה בכל מערכת אינרציאלית!\n"
                    "- **הפרש סינכרון (\"שעון מוביל מפגר\"):** שני שעונים מסונכרנים במערכת $S'$ במרחק $L_0$ זה מזה נראים ב-$S$ כלא מסונכרנים בהפרש $\\Delta t' = \\frac{vL_0}{c^2}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** שני מאורעות מתרחשים בו-זמנית ב-$S$ במרחק $\\Delta x = 600\\text{ m}$. מהו הפרש הזמנים $\\Delta t'$ במערכת הנעה ב-$v = 0.6c$ ($\\gamma = 1.25$)?\n\n"
                    "$\\Delta t' = \\gamma\\left(0 - \\frac{v\\Delta x}{c^2}\\right) = -1.25 \\cdot \\frac{0.6 \\cdot 600}{3\\times 10^8} = -1.5\\,\\mu\\text{s}$."
                ),
            },
            {
                "id": "PHYS-10-U3",
                "order_index": 3,
                "title": "אפקט דופלר היחסותי וחיבור מהירויות (מקביל וניצב)",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [31, 32, 34], "דדו #31-32 דופלר קלאסי ויחסותי; #32,#34 חיבור מהירויות מקביל וניצב")],
                "theory_md": (
                    "### חיבור מהירויות ודופלר יחסותי\n"
                    "$$u'_x = \\frac{u_x - v}{1 - u_x v / c^2}, \\qquad u'_y = \\frac{u_y}{\\gamma(1 - u_x v / c^2)}$$\n"
                    "- **דופלר יחסותי לאור (התקרבות במהירות $v$):** $f_{\\text{obs}} = f_0\\sqrt{\\frac{1+\\beta}{1-\\beta}}$ (בהתרחקות מחליפים סימן $\\beta$)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** שתי חלליות מתקרבות זו לזו, כל אחת במהירות $0.8c$ יחסית לכדור הארץ. מה מהירותה של אחת יחסית לשנייה?\n\n"
                    "$u_{\\text{rel}} = \\frac{0.8c + 0.8c}{1 + (0.8)(0.8)} = \\frac{1.6c}{1.64} = \\frac{40}{41}c \\approx 0.976c < c$."
                ),
            },
            {
                "id": "PHYS-10-U4",
                "order_index": 4,
                "title": "פרדוקסים ביחסות פרטית (1מ'): פרדוקס התאומים, הסולם והאסם",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [35, 36], "דדו #35-36 — פרדוקסים בתורת היחסות הפרטית (1מ')")],
                "theory_md": (
                    "### פתרון הפרדוקסים הקלאסיים\n"
                    "- **פרדוקס התאומים:** אין סימטריה! התאום הטס מחליף מערכת אינרציאלית בנקודת ההיפוך (מאיץ), וכתוצאה מכך \"מדלג\" על פרק זמן שלם על שעון התאום שנשאר על כדור הארץ — לכן התאום הטס חוזר צעיר יותר.\n"
                    "- **פרדוקס הסולם והאסם:** נפתר במלואו דרך **יחסיות הבו-זמניות** (סגירת שתי הדלתות בו-זמנית במערכת האסם אינה בו-זמנית במערכת הסולם!)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** תאום טס לכוכב במרחק $4\\text{ שנות אור}$ במהירות $0.8c$ ($\\gamma = \\frac{5}{3}$) וחוזר מיד באותה מהירות. בכמה הזדקן כל תאום?\n\n"
                    "- בכדור הארץ: $T_{\\text{earth}} = 2 \\cdot \\frac{4}{0.8} = 10\\text{ שנים}$.\n"
                    "- בתאום הטס: $T_{\\text{twin}} = \\frac{T_{\\text{earth}}}{\\gamma} = 10 \\cdot \\frac{3}{5} = 6\\text{ שנים}$ (צעיר ב-4 שנים!)."
                ),
            },
        ],
    },
    {
        "id": "PHYS-11",
        "course_id": "01140071",
        "order_index": 11,
        "title_he": "תורת היחסות הפרטית — דינמיקה יחסותית (1מ')",
        "title_en": "Special Relativity — Relativistic Dynamics (1m)",
        "core_topics_he": (
            "תנע יחסותי (p = γmv), אנרגיה יחסותית (E = γmc²), הקשר E² = (pc)² + (mc²)², "
            "4-וקטור תנע-אנרגיה ומערכת CM, פיזור קומפטון, יצירה והשמדת חלקיקים, אנרגיית סף ואינווריאנטיות המסה (1מ')."
        ),
        "estimated_hours": 10.0,
        "recommended_week": 13,
        "video_mapping_json": {
            "dado": {
                "playlist_id": "PLF24AB788F5E9C493",
                "videos": [37, 38, 39, 40, 41, 42],
                "notes": "37 תנע/אנרגיה יחסותיים; 38 טרנספורמציית לורנץ ל-(p,E) ומרכז מסה; 39 קומפטון וחלקיקים; 40 אנרגיית סף; 41 אינווריאנטיות מסה (1מ'); 42 תרגילים (1מ')",
            },
            "livio": {"playlist_id": "PLC5F5D57E843B310B", "videos": [44], "notes": "בונוס חזרה כללית במכניקה קלאסית (#44); ללא יחסות"},
        },
        "book_mapping_json": {"formula_sheet": "דף נוסחאות 114071 — דינמיקה יחסותית"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "PHYS-11-U1",
                "order_index": 1,
                "title": "תנע יחסותי, אנרגיה יחסותית והקשר E² = (pc)² + (mc²)²",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [37], "דדו #37 — תנע ואנרגיה יחסותיים")],
                "theory_md": (
                    "### משוואות הדינמיקה היחסותית\n"
                    "$$\\vec{p} = \\gamma m\\vec{v}, \\qquad E = \\gamma mc^2 = mc^2 + E_k, \\qquad E^2 = (pc)^2 + (mc^2)^2$$\n"
                    "- קשר מהיר ושימושי ביותר: $\\vec{v} = \\frac{\\vec{p}c^2}{E}$.\n"
                    "- **עבור פוטון ($m = 0$):** $E = pc = h\\nu = \\frac{hc}{\\lambda}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חלקיק שמסתו $m$ נע עם אנרגיה קינטית שווה לאנרגיית המנוחה שלו ($E_k = mc^2$). מצא את $\\gamma$, $v$ ו-$p$.\n\n"
                    "$E = E_k + mc^2 = 2mc^2 \\implies \\gamma = 2 \\implies v = \\frac{\\sqrt{3}}{2}c$, ו-$pc = \\sqrt{E^2 - (mc^2)^2} = \\sqrt{3}\\,mc^2 \\implies p = \\sqrt{3}\\,mc$."
                ),
            },
            {
                "id": "PHYS-11-U2",
                "order_index": 2,
                "title": "טרנספורמציית לורנץ ל-4-וקטור (E/c, p) ומערכת מרכז המסה היחסותית",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [38], "דדו #38 — טרנספורמציית לורנץ לתנע ואנרגיה ומערכת CM")],
                "theory_md": (
                    "### 4-וקטור תנע-אנרגיה ומערכת CM\n"
                    "$$p'_x = \\gamma\\left(p_x - \\frac{vE}{c^2}\\right), \\qquad E' = \\gamma(E - vp_x)$$\n"
                    "- **אינווריאנט המסה של מערכת חלקיקים:** $(E_{\\text{tot}})^2 - (P_{\\text{tot}} c)^2 = (M_{\\text{inv}} c^2)^2$ שווה בכל מערכת אינרציאלית!\n"
                    "- מהירות מערכת מרכז המסה ($P^*_{\\text{tot}} = 0$): $\\vec{V}_{\\text{cm}} = \\frac{\\vec{P}_{\\text{tot}} c^2}{E_{\\text{tot}}}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** שני פוטונים בעלי אנרגיה $E$ כל אחד נעים בזווית $90^\\circ$ זה לזה. מהי המסה האינווריאנטית של המערכת?\n\n"
                    "$E_{\\text{tot}} = 2E$, $|\\vec{P}_{\\text{tot}}|c = \\sqrt{E^2 + E^2} = \\sqrt{2}E$. לכן $M_{\\text{inv}}c^2 = \\sqrt{(2E)^2 - (\\sqrt{2}E)^2} = \\sqrt{2}E$."
                ),
            },
            {
                "id": "PHYS-11-U3",
                "order_index": 3,
                "title": "פיזור קומפטון, התפרקויות ויצירה/השמדה של חלקיקים",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [39], "דדו #39 — פיזור קומפטון ויצירה/השמדת חלקיקים")],
                "theory_md": (
                    "### פיזור קומפטון\n"
                    "פוטון באורך גל $\\lambda$ הפוגע באלקטרון חופשי במנוחה ($m_e$) ומתפזר בזווית $\\theta$ משנה את אורך גלו לפי:\n"
                    "$$\\Delta\\lambda = \\lambda' - \\lambda = \\frac{h}{m_e c}(1 - \\cos\\theta)$$\n"
                    "- **כלל חשוב:** פוטון יחיד בריק **אינו יכול** להפוך לזוג $e^+e^-$ (סתירה לשימור $E$ ו-$p$ יחד!) — נדרש גרעין סמוך לספיגת עודף התנע."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** פוזיטרוניום במנוחה ($m = 2m_e$) מתאיין לשני פוטונים. מה האנרגיה והזווית בין שני הפוטונים?\n\n"
                    "משימור תנע ($\\vec{P}=0$): $\\vec{p}_1 = -\\vec{p}_2$ (זווית $180^\\circ$, אנרגיות שוות). משימור אנרגיה: $2E_\\gamma = 2m_e c^2 \\implies E_\\gamma = m_e c^2 = 0.511\\text{ MeV}$."
                ),
            },
            {
                "id": "PHYS-11-U4",
                "order_index": 4,
                "title": "אנרגיית סף (Threshold Energy) ואינווריאנטיות המסה (1מ')",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [_v("dado", [40, 41, 42], "דדו #40 אנרגיית סף; #41 אינווריאנטיות המסה (1מ'); #42 תרגילים מסכמים (1מ')")],
                "theory_md": (
                    "### טריק הזהב של מבחני `01140071`: אנרגיית סף דרך אינווריאנט המסה!\n"
                    "בסף יצירת חלקיקים חדשים בתגובה $A + B \\to C_1 + C_2 + \\dots$, כל התוצרים נוצרים **במנוחה במערכת CM** ($P^*_{\\text{tot}}=0$, $E^*_{\\text{tot}} = \\sum m_{\\text{out}} c^2$).\n"
                    "משווים את האינווריאנט בין מערכת המעבדה (לפני) למערכת CM (אחרי):\n"
                    "$$E_{\\text{lab,in}}^2 - (P_{\\text{lab,in}} c)^2 = \\left(\\sum m_{\\text{out}} c^2\\right)^2$$"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה (קלאסיקה בטכניון):** פרוטון ($m$) פוגע בפרוטון במנוחה ליצירת זוג פרוטון-אנטיפרוטון: $p + p \\to p + p + p + \\bar{p}$. מהי האנרגיה הקינטית המינימלית $E_{k,\\text{th}}$ של הפרוטון הפוגע?\n\n"
                    "במעבדה: $E_{\\text{tot}} = E_1 + mc^2$, $P_{\\text{tot}}c = p_1 c$. אינווריאנט לפני:\n"
                    "$$(E_1 + mc^2)^2 - (p_1 c)^2 = \\underbrace{E_1^2 - (p_1 c)^2}_{(mc^2)^2} + 2E_1 mc^2 + (mc^2)^2 = 2m^2c^4 + 2E_1 mc^2$$\n"
                    "בסף ב-CM: $(4mc^2)^2 = 16m^2c^4$. נשווה: $2E_1 mc^2 = 14m^2c^4 \\implies E_1 = 7mc^2 \\implies E_{k,\\text{th}} = E_1 - mc^2 = 6mc^2$!"
                ),
            },
        ],
    },
]
