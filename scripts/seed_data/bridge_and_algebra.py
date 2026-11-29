"""Layer 0 Academic Bridge (BRG-01..03) and Course 1 Algebra 1m1 (ALG-01..07)."""

from .courses_and_deps import PLAYLISTS


def _v(key, items, note="", anchor_urls=None):
    pl = PLAYLISTS[key]
    obj = {
        "source": key,
        "instructor": pl["instructor"],
        "playlist_id": pl["playlist_id"],
        "playlist_url": pl["url"],
        "items": items,
        "note": note,
    }
    if anchor_urls:
        obj["direct_links"] = anchor_urls
    return obj


MODULES = [
    # ==================================================================
    # LAYER 0: 00000001 — Academic Bridge (3 Modules)
    # ==================================================================
    {
        "id": "BRG-01",
        "course_id": "00000001",
        "order_index": 1,
        "title_he": "השפה המתמטית, לוגיקה ושיטות הוכחה",
        "title_en": "Mathematical Language, Logic, and Proof Techniques",
        "core_topics_he": (
            "פסוקים, קשרים לוגיים וטבלאות אמת, כמתים (∀, ∃) ושלילתם, קבוצות ופונקציות (חח\"ע/על/הפיכה), "
            "הוכחה ישירה, הוכחה בשלילה, הפרכה בדוגמה נגדית ואינדוקציה מתמטית."
        ),
        "estimated_hours": 5.0,
        "recommended_week": 0,
        "video_mapping_json": {
            "recommended_prep": [
                "יחידת בסיס מובנית באפליקציה (לפני צילג #01 וצנזור #01)",
                "סינרגיה ישירה עם צנזור #05 (חח\"ע, על והפיכות)",
            ]
        },
        "book_mapping_json": {
            "references": ["מבוא ללוגיקה ושיטות הוכחה — חוברת הכנה טכניונית"]
        },
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "BRG-01-U1",
                "order_index": 1,
                "title": "פסוקים, קשרים לוגיים, גרירה וקונטרה-פוזיטיב",
                "estimated_minutes": 40,
                "checkpoint_type": "bridge",
                "video_resources_json": [],
                "theory_md": (
                    "### פסוקים ולוגיקה פורמלית\n"
                    "במתמטיקה אוניברסיטאית, **פסוק** הוא טענה שערך האמת שלה מוגדר היטב ($T$ או $F$).\n\n"
                    "- **קשרים מרכזיים:** שלילה ($\\neg P$), \"וגם\" ($P \\land Q$), \"או\" ($P \\lor Q$), גרירה ($P \\implies Q$) ושקילות ($P \\iff Q$).\n"
                    "- **גרירה לוגית:** $P \\implies Q$ שקרית **רק** כאשר $P$ אמת ו-$Q$ שקר. שקול ל-$\\neg P \\lor Q$.\n"
                    "- **חוקי דה-מורגן:** $\\neg(P \\land Q) \\equiv \\neg P \\lor \\neg Q$ ו-$\\neg(P \\lor Q) \\equiv \\neg P \\land \\neg Q$.\n"
                    "- **קונטרה-פוזיטיב (הפוך ושלילי):** הטענה $P \\implies Q$ שקולה לוגית ל-$\\neg Q \\implies \\neg P$ — כלי מרכזי בהוכחות באלגברה וחדו\"א."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** הוכח באמצעות קונטרה-פוזיטיב כי לכל $n \\in \\mathbb{Z}$, אם $n^2$ זוגי אז $n$ זוגי.\n\n"
                    "1. ננסח את הקונטרה-פוזיטיב: אם $n$ אי-זוגי, אז $n^2$ אי-זוגי.\n"
                    "2. נניח ש-$n$ אי-זוגי, כלומר קיים $k \\in \\mathbb{Z}$ כך ש-$n = 2k + 1$.\n"
                    "3. נחשב: $n^2 = (2k+1)^2 = 4k^2 + 4k + 1 = 2(2k^2 + 2k) + 1$.\n"
                    "4. מאחר ש-$2k^2 + 2k \\in \\mathbb{Z}$, קיבלנו ש-$n^2$ אי-זוגי. לפי שקילות הקונטרה-פוזיטיב, הטענה המקורית הוכחה. $\\blacksquare$"
                ),
            },
            {
                "id": "BRG-01-U2",
                "order_index": 2,
                "title": "כמתים (∀, ∃), סדר כמתים ושלילת פסוקים מכומתים",
                "estimated_minutes": 45,
                "checkpoint_type": "bridge",
                "video_resources_json": [],
                "theory_md": (
                    "### כמתים ושלילתם — המפתח להגדרות $\\varepsilon$-$\\delta$\n"
                    "- **כמת כולל ($\\forall$):** \"לכל\" — הטענה מתקיימת לכל איבר בקבוצה.\n"
                    "- **כמת ישי ($\\exists$):** \"קיים\" — קיים לפחות איבר אחד המקיים את התנאי.\n"
                    "- **סדר כמתים משנה משמעות!** $\\forall x \\exists y\\, (y > x)$ היא אמת ב-$\\mathbb{R}$, אך $\\exists y \\forall x\\, (y > x)$ היא שקר.\n"
                    "- **כלל השלילה המהיר:** הופכים כל $\\forall$ ל-$\\exists$, כל $\\exists$ ל-$\\forall$, ושוללים את התנאי הפנימי:\n"
                    "$$\\neg\\big(\\forall \\varepsilon > 0\\; \\exists \\delta > 0\\; \\forall x,\\; P(x)\\big) \\equiv \\exists \\varepsilon > 0\\; \\forall \\delta > 0\\; \\exists x,\\; \\neg P(x)$$"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** שלול את הגדרת הגבול $\\lim_{x\\to a} f(x) = L$:\n"
                    "$$\\forall \\varepsilon > 0\\; \\exists \\delta > 0\\; \\forall x \\in D,\\; \\big(0 < |x-a| < \\delta \\implies |f(x)-L| < \\varepsilon\\big)$$\n\n"
                    "**פתרון:** נזכור ש-$\\neg(A \\implies B) \\equiv A \\land \\neg B$. לכן השלילה היא:\n"
                    "$$\\exists \\varepsilon > 0\\; \\forall \\delta > 0\\; \\exists x \\in D,\\; \\big(0 < |x-a| < \\delta \\;\\land\\; |f(x)-L| \\ge \\varepsilon\\big)$$\n"
                    "שלילה מדויקת זו תשמש אותך ישירות ב-`CALC-02` להוכחה שלפונקציה אין גבול."
                ),
            },
            {
                "id": "BRG-01-U3",
                "order_index": 3,
                "title": "קבוצות, יחסים ופונקציות: חח\"ע, על והפיכות",
                "estimated_minutes": 45,
                "checkpoint_type": "bridge",
                "video_resources_json": [_v("censor", [5], "חיזוק בהרצאה #05 של צנזור — חח\"ע, על ופונקציה הפוכה")],
                "theory_md": (
                    "### קבוצות ופונקציות\n"
                    "תהי $f: A \\to B$ פונקציה מתחום $A$ לטווח $B$.\n"
                    "- **חד-חד-ערכית (חח\"ע / Injective):** $\\forall x_1, x_2 \\in A,\\; f(x_1) = f(x_2) \\implies x_1 = x_2$.\n"
                    "- **על (Surjective):** $\\forall y \\in B\\; \\exists x \\in A,\\; f(x) = y$ (כלומר $\\text{Im}(f) = B$).\n"
                    "- **הפיכה (Bijective):** $f$ הפיכה אם ורק אם היא **גם חח\"ע וגם על**, ואז קיימת $f^{-1}: B \\to A$ כך ש-$f^{-1} \\circ f = \\text{id}_A$ ו-$f \\circ f^{-1} = \\text{id}_B$.\n"
                    "- מושגים אלו חוזרים מיד בהעתקות ליניאריות (`ALG-05`) ובפונקציות ממשיות (`CALC-01`)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** בדוק האם $f: \\mathbb{R} \\setminus \\{1\\} \\to \\mathbb{R} \\setminus \\{2\\}$ המוגדרת ע\"י $f(x) = \\frac{2x+1}{x-1}$ הפיכה, ואם כן מצא את $f^{-1}$.\n\n"
                    "1. **חח\"ע:** נניח $\\frac{2x_1+1}{x_1-1} = \\frac{2x_2+1}{x_2-1}$. מכפל בהצלבה: $2x_1 x_2 - 2x_1 + x_2 - 1 = 2x_1 x_2 - 2x_2 + x_1 - 1 \\implies 3x_2 = 3x_1 \\implies x_1 = x_2$.\n"
                    "2. **על ומציאת הופכית:** לכל $y \\neq 2$, נפתור $y = \\frac{2x+1}{x-1} \\implies yx - y = 2x + 1 \\implies x(y-2) = y+1 \\implies x = \\frac{y+1}{y-2}$.\n"
                    "   נבדוק $x \\neq 1$: אילו $\\frac{y+1}{y-2}=1$ אז $y+1=y-2 \\implies 1=-2$, סתירה. לכן $f$ על ו-$f^{-1}(y) = \\frac{y+1}{y-2}$."
                ),
            },
            {
                "id": "BRG-01-U4",
                "order_index": 4,
                "title": "שיטות הוכחה: ישירה, בשלילה, דוגמה נגדית ואינדוקציה מתמטית",
                "estimated_minutes": 50,
                "checkpoint_type": "bridge",
                "video_resources_json": [],
                "theory_md": (
                    "### ארגז כלי ההוכחה האקדמי\n"
                    "1. **הוכחה ישירה:** הנחת התנאים וגזירה דדוקטיבית עד למסקנה.\n"
                    "2. **הוכחה בשלילה:** מניחים $P \\land \\neg Q$ ומגיעים לסתירה לוגית ($R \\land \\neg R$).\n"
                    "3. **הפרכה בדוגמה נגדית:** להפרכת טענה מהצורה $\\forall x,\\, P(x)$ די בדוגמה אחת קונקרטית המקיימת $\\neg P(x_0)$.\n"
                    "4. **אינדוקציה מתמטית (רגילה ושלמה):**\n"
                    "   - *בסיס:* הוכחה עבור $n = n_0$.\n"
                    "   - *צעד (רגילה):* הנחה עבור $n=k$ והוכחה עבור $n=k+1$.\n"
                    "   - *אינדוקציה שלמה:* הנחה לכל $n_0 \\le m \\le k$ והוכחה ל-$k+1$ (חיונית ברקורסיה `CS-08` ובממדים `ALG-03`)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה (אינדוקציה):** הוכח כי לכל $n \\in \\mathbb{N}$ מתקיים אי-שוויון ברנולי: לכל $x > -1$, $(1+x)^n \\ge 1 + nx$.\n\n"
                    "- **בסיס ($n=1$):** $(1+x)^1 = 1+x \\ge 1 + 1\\cdot x$. מתקיים.\n"
                    "- **הנחת אינדוקציה:** נניח ש-$(1+x)^k \\ge 1 + kx$ עבור $k \\ge 1$.\n"
                    "- **צעד ($k+1$):** מאחר ש-$x > -1$ אז $1+x > 0$, לכן ניתן לכפול בו את אי-השוויון ללא היפוך סימן:\n"
                    "$$(1+x)^{k+1} = (1+x)^k(1+x) \\ge (1+kx)(1+x) = 1 + (k+1)x + kx^2 \\ge 1 + (k+1)x$$\n"
                    "שכן $kx^2 \\ge 0$. מש\"ל. $\\blacksquare$"
                ),
            },
        ],
    },
    {
        "id": "BRG-02",
        "course_id": "00000001",
        "order_index": 2,
        "title_he": "ריענון אלגברי וטריגונומטרי חד",
        "title_en": "Sharp Algebraic & Trigonometric Refresher",
        "core_topics_he": (
            "אי-שוויונות רציונליים, ערך מוחלט ואי-שוויון המשולש (כולל אי-שוויון המשולש ההפוך), "
            "זהויות טריגונומטריות ופונקציות טריגונומטריות הפוכות (arcsin, arccos, arctan), אקספוננט ולוגריתם."
        ),
        "estimated_hours": 4.5,
        "recommended_week": 0,
        "video_mapping_json": {
            "recommended_prep": ["ריענון טכני ממוקד לפני CALC-01, ALG-01 ו-PHYS-01"]
        },
        "book_mapping_json": {
            "references": ["דף זהויות טריגונומטריות ואלגבריות — תיקיית 05_Formula_Sheets_and_Exams"]
        },
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "BRG-02-U1",
                "order_index": 1,
                "title": "אי-שוויונות, ערך מוחלט ואי-שוויון המשולש",
                "estimated_minutes": 45,
                "checkpoint_type": "bridge",
                "video_resources_json": [],
                "theory_md": (
                    "### ערך מוחלט והערכות בחדו\"א\n"
                    "לכל $a, b \\in \\mathbb{R}$:\n"
                    "- $|x| < r \\iff -r < x < r$, ו-$|x - a| < \\delta$ היא הסביבה הפתוחה $(a-\\delta, a+\\delta)$.\n"
                    "- **אי-שוויון המשולש:** $|a + b| \\le |a| + |b|$.\n"
                    "- **אי-שוויון המשולש ההפוך:** $\\big||a| - |b|\\big| \\le |a - b|$.\n"
                    "- **טעות קלאסית להימנע ממנה:** $\\sqrt{x^2} = |x|$ (ולא $x$!)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** הראה שאם $|x - 2| < \\frac{1}{2}$, אז $|x^2 - 4| < \\frac{9}{2}|x - 2|$.\n\n"
                    "1. נפרק: $|x^2 - 4| = |x - 2|\\cdot|x + 2|$.\n"
                    "2. מתוך $|x - 2| < \\frac{1}{2}$ נקבל $\\frac{3}{2} < x < \\frac{5}{2}$, ולכן $|x + 2| < \\frac{5}{2} + 2 = \\frac{9}{2}$.\n"
                    "3. נציב ונקבל $|x^2 - 4| < \\frac{9}{2}|x - 2|$. טכניקת חסימה זו היא הלב של הוכחות $\\varepsilon$-$\\delta$ ב-`CALC-02`."
                ),
            },
            {
                "id": "BRG-02-U2",
                "order_index": 2,
                "title": "זהויות טריגונומטריות ופונקציות הפוכות (arcsin, arccos, arctan)",
                "estimated_minutes": 50,
                "checkpoint_type": "bridge",
                "video_resources_json": [],
                "theory_md": (
                    "### טריגונומטריה ברדיאנים וזהויות מפתח\n"
                    "באוניברסיטה עובדים **תמיד ברדיאנים** ($\\pi\\text{ rad} = 180^\\circ$).\n"
                    "- $\\sin^2 x + \\cos^2 x = 1$, $1 + \\tan^2 x = \\frac{1}{\\cos^2 x}$.\n"
                    "- $\\sin(\\alpha \\pm \\beta) = \\sin\\alpha\\cos\\beta \\pm \\cos\\alpha\\sin\\beta$, $\\cos(\\alpha \\pm \\beta) = \\cos\\alpha\\cos\\beta \\mp \\sin\\alpha\\sin\\beta$.\n"
                    "- **הורדת מעלה (קריטי באינטגרלים):** $\\cos^2 x = \\frac{1+\\cos 2x}{2}$, $\\sin^2 x = \\frac{1-\\cos 2x}{2}$.\n"
                    "- **תחום וטווח של ההפוכות:**\n"
                    "  - $\\arcsin: [-1,1] \\to [-\\tfrac{\\pi}{2}, \\tfrac{\\pi}{2}]$\n"
                    "  - $\\arccos: [-1,1] \\to [0, \\pi]$\n"
                    "  - $\\arctan: \\mathbb{R} \\to (-\\tfrac{\\pi}{2}, \\tfrac{\\pi}{2})$"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** בטא את $\\cos(\\arcsin x)$ ואת $\\sin(2\\arctan x)$ כפונקציות אלגבריות של $x$.\n\n"
                    "1. נסמן $\\theta = \\arcsin x \\in [-\\tfrac{\\pi}{2}, \\tfrac{\\pi}{2}]$. בתחום זה $\\cos\\theta \\ge 0$, ולכן $\\cos(\\arcsin x) = \\sqrt{1 - \\sin^2\\theta} = \\sqrt{1 - x^2}$.\n"
                    "2. נסמן $\\alpha = \\arctan x \\in (-\\tfrac{\\pi}{2}, \\tfrac{\\pi}{2})$. אז $\\tan\\alpha = x$, $\\sin\\alpha = \\frac{x}{\\sqrt{1+x^2}}$, $\\cos\\alpha = \\frac{1}{\\sqrt{1+x^2}}$.\n"
                    "   לכן $\\sin(2\\alpha) = 2\\sin\\alpha\\cos\\alpha = \\frac{2x}{1+x^2}$."
                ),
            },
            {
                "id": "BRG-02-U3",
                "order_index": 3,
                "title": "אקספוננט, לוגריתם טבעי וחזקות ממשיות",
                "estimated_minutes": 40,
                "checkpoint_type": "bridge",
                "video_resources_json": [],
                "theory_md": (
                    "### פונקציות אקספוננציאליות ולוגריתמיות\n"
                    "- $\\ln x = \\log_e x$ מוגדר ל-$x > 0$ והוא ההופכי של $e^x$: $e^{\\ln x} = x$ ו-$\\ln(e^y) = y$.\n"
                    "- **מעבר בסיס (קריטי בנגזרות וסיבוכיות):** $a^x = e^{x\\ln a}$ (ל-$a>0$) ו-$\\log_a x = \\frac{\\ln x}{\\ln a}$.\n"
                    "- **פונקציות היפרבוליות (שימושיות ב-CALC ובפיזיקה):** $\\sinh x = \\frac{e^x - e^{-x}}{2}$, $\\cosh x = \\frac{e^x + e^{-x}}{2}$, עם $\\cosh^2 x - \\sinh^2 x = 1$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** פתור את המשוואה $e^{2x} - 5e^x + 6 = 0$ ופשט את הביטוי $x^{\\log_2 8} \\cdot 2^{\\log_2(x+1)}$ עבור $x > 0$.\n\n"
                    "1. נציב $t = e^x > 0$: נקבל $t^2 - 5t + 6 = (t-2)(t-3) = 0 \\implies t \\in \\{2,3\\} \\implies x \\in \\{\\ln 2, \\ln 3\\}$.\n"
                    "2. מאחר ש-$\\log_2 8 = 3$ ו-$2^{\\log_2(x+1)} = x+1$, הביטוי שווה ל-$x^3(x+1) = x^4 + x^3$."
                ),
            },
        ],
    },
    {
        "id": "BRG-03",
        "course_id": "00000001",
        "order_index": 3,
        "title_he": "גשר מתמטי לפיזיקה 1מ' (וקטורים, גזירה, קוטביות ומד\"ר)",
        "title_en": "Mathematical Bridge for Physics 1m",
        "core_topics_he": (
            "וקטורים ב-2D/3D (מכפלה סקלרית ווקטורית), גזירה ואינטגרציה טכנית של פונקציות ווקטורים תלויי-זמן r(t), "
            "קואורדינטות פולריות (r̂, θ̂) וגזירתן, אינטגרל קווי בסיסי, ומבוא טכני למד\"ר פשוטות (הפרדת משתנים ומתנד הרמוני)."
        ),
        "estimated_hours": 6.0,
        "recommended_week": 0,
        "video_mapping_json": {
            "livio_113013": {
                "playlist_id": "PLC5F5D57E843B310B",
                "videos": [1, 2, 30, 38],
                "breakdown": {
                    "vectors_and_ops": [1, 2],
                    "cross_product": [38],
                    "calculus_interlude_for_kinematics": [30],
                },
            }
        },
        "book_mapping_json": {
            "references": ["דף נוסחאות פיזיקה 1מ' (114071) — חלק קינמטיקה ווקטורים"]
        },
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "BRG-03-U1",
                "order_index": 1,
                "title": "וקטורים ב-2D/3D, מכפלה סקלרית ומכפלה וקטורית",
                "estimated_minutes": 50,
                "checkpoint_type": "bridge",
                "video_resources_json": [
                    _v("livio", [1, 2, 38], "ליביו #01-02 וקטורים ופעולות; #38 הגדרת המכפלה הוקטורית וכלל יד ימין")
                ],
                "theory_md": (
                    "### אלגברה וקטורית לשימוש מיידי בפיזיקה 1מ'\n"
                    "וקטור במרחב נרשם בבסיס קרטזי $\\vec{A} = A_x\\hat{i} + A_y\\hat{j} + A_z\\hat{k}$ וגודלו $|\\vec{A}| = \\sqrt{A_x^2+A_y^2+A_z^2}$.\n"
                    "- **מכפלה סקלרית:** $\\vec{A}\\cdot\\vec{B} = |\\vec{A}||\\vec{B}|\\cos\\theta = A_xB_x + A_yB_y + A_zB_z$ (תוצאה: סקלר; משמשת לעבודה והטלות).\n"
                    "- **מכפלה וקטורית:** $|\\vec{A}\\times\\vec{B}| = |\\vec{A}||\\vec{B}|\\sin\\theta$, כיוון לפי כלל יד ימין, אנטי-סימטרית ($\\vec{A}\\times\\vec{B} = -\\vec{B}\\times\\vec{A}$), ומחושבת כדטרמיננטה:\n"
                    "$$\\vec{A}\\times\\vec{B} = \\begin{vmatrix} \\hat{i} & \\hat{j} & \\hat{k} \\\\ A_x & A_y & A_z \\\\ B_x & B_y & B_z \\end{vmatrix}$$"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** נתונים $\\vec{r} = (2, -1, 0)\\text{ m}$ ו-$\\vec{F} = (0, 3, 4)\\text{ N}$. חשב את מומנט הכוח $\\vec{\\tau} = \\vec{r}\\times\\vec{F}$ וודא שהוא ניצב ל-$\\vec{r}$.\n\n"
                    "1. $\\vec{\\tau} = \\begin{vmatrix} \\hat{i} & \\hat{j} & \\hat{k} \\\\ 2 & -1 & 0 \\\\ 0 & 3 & 4 \\end{vmatrix} = (-4-0)\\hat{i} - (8-0)\\hat{j} + (6-0)\\hat{k} = (-4, -8, 6)\\text{ N}\\cdot\\text{m}$.\n"
                    "2. בדיקת ניצבות: $\\vec{\\tau}\\cdot\\vec{r} = (-4)(2) + (-8)(-1) + (6)(0) = -8 + 8 + 0 = 0$. $\\checkmark$"
                ),
            },
            {
                "id": "BRG-03-U2",
                "order_index": 2,
                "title": "גזירה ואינטגרציה טכנית של פונקציות ווקטורים תלויי-זמן r(t)",
                "estimated_minutes": 45,
                "checkpoint_type": "bridge",
                "video_resources_json": [
                    _v("livio", [30], "ליביו #30 (חלק א'): אתנחתא מתמטית — מהירות ותאוצה כנגזרות ואינטגרלים")
                ],
                "theory_md": (
                    "### חשבון אינפיניטסימלי מהיר לקינמטיקה\n"
                    "כדי ש-`PHYS-02` ו-`PHYS-03` לא ייחסמו לפני `CALC-05`/`CALC-07`, ננעל את כלי החישוב הטכניים:\n"
                    "- **נגזרת וקטור במערכת קבועה:** $\\vec{v}(t) = \\dot{\\vec{r}}(t) = \\dot{x}\\hat{i} + \\dot{y}\\hat{j} + \\dot{z}\\hat{k}$, $\\vec{a}(t) = \\ddot{\\vec{r}}(t)$.\n"
                    "- **כלל המכפלה לוקטורים:** $\\frac{d}{dt}(\\vec{A}\\cdot\\vec{B}) = \\dot{\\vec{A}}\\cdot\\vec{B} + \\vec{A}\\cdot\\dot{\\vec{B}}$ וכן $\\frac{d}{dt}(\\vec{A}\\times\\vec{B}) = \\dot{\\vec{A}}\\times\\vec{B} + \\vec{A}\\times\\dot{\\vec{B}}$ (שמירה על סדר!).\n"
                    "- **אינטגרציה מתנאי התחלה:** $\\vec{v}(t) = \\vec{v}(t_0) + \\int_{t_0}^t \\vec{a}(\\tau)\\,d\\tau$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חלקיק נע בתאוצה $a(t) = 6t - 2\\text{ m/s}^2$, עם $v(0) = 3\\text{ m/s}$ ו-$x(0) = 1\\text{ m}$. מצא $v(t)$ ו-$x(t)$.\n\n"
                    "1. $v(t) = 3 + \\int_0^t (6\\tau - 2)\\,d\\tau = 3 + 3t^2 - 2t$.\n"
                    "2. $x(t) = 1 + \\int_0^t (3\\tau^2 - 2\\tau + 3)\\,d\\tau = 1 + t^3 - t^2 + 3t$."
                ),
            },
            {
                "id": "BRG-03-U3",
                "order_index": 3,
                "title": "קואורדינטות פולריות (r̂, θ̂) וגזירת וקטורי יחידה מסתובבים",
                "estimated_minutes": 45,
                "checkpoint_type": "bridge",
                "video_resources_json": [
                    _v("dado", [5], "תצוגה מקדימה להרצאה #05 של דדו — קואורדינטות קוטביות (1מ')")
                ],
                "theory_md": (
                    "### וקטורי יחידה התלויים בזמן\n"
                    "במערכת קוטבית, וקטורי היחידה תלויים בזווית $\\theta(t)$:\n"
                    "$$\\hat{r}(\\theta) = \\cos\\theta\\,\\hat{i} + \\sin\\theta\\,\\hat{j}, \\qquad \\hat{\\theta}(\\theta) = -\\sin\\theta\\,\\hat{i} + \\cos\\theta\\,\\hat{j}$$\n"
                    "מכלל השרשרת מתקבלות שתי הזהויות החשובות ביותר בפיזיקה 1מ':\n"
                    "$$\\dot{\\hat{r}} = \\dot{\\theta}\\,\\hat{\\theta}, \\qquad \\dot{\\hat{\\theta}} = -\\dot{\\theta}\\,\\hat{r}$$\n"
                    "ומכאן וקטורי המהירות והתאוצה ל-$\\vec{r} = r\\hat{r}$:\n"
                    "$$\\vec{v} = \\dot{r}\\hat{r} + r\\dot{\\theta}\\hat{\\theta}, \\qquad \\vec{a} = (\\ddot{r} - r\\dot{\\theta}^2)\\hat{r} + (r\\ddot{\\theta} + 2\\dot{r}\\dot{\\theta})\\hat{\\theta}$$"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חרוז נע על מוט המסתובב במהירות זוויתית קבועה $\\dot{\\theta} = \\omega$ לפי $r(t) = v_0 t$. מצא את וקטור התאוצה $\\vec{a}(t)$.\n\n"
                    "נציב $\\dot{r} = v_0$, $\\ddot{r} = 0$, $\\dot{\\theta} = \\omega$, $\\ddot{\\theta} = 0$:\n"
                    "$$\\vec{a}(t) = (-v_0 t\\,\\omega^2)\\hat{r} + (2v_0\\omega)\\hat{\\theta}$$\n"
                    "שימו לב לאיבר $2v_0\\omega\\hat{\\theta}$ — זוהי בדיוק תאוצת קוריוליס שתופיע שוב ב-`PHYS-04`!"
                ),
            },
            {
                "id": "BRG-03-U4",
                "order_index": 4,
                "title": "אינטגרל קווי בסיסי ומבוא טכני למד\"ר פשוטות (הפרדת משתנים ומתנד)",
                "estimated_minutes": 50,
                "checkpoint_type": "bridge",
                "video_resources_json": [],
                "theory_md": (
                    "### אינטגרל קווי ומד\"ר של פיזיקה 1מ'\n"
                    "1. **אינטגרל קווי לעבודה:** $W = \\int_A^B \\vec{F}\\cdot d\\vec{r} = \\int_{t_1}^{t_2} \\vec{F}(\\vec{r}(t))\\cdot \\vec{v}(t)\\,dt$.\n"
                    "2. **מד\"ר בהפרדת משתנים (דדו #07–08):** משוואה מהצורה $\\frac{dv}{dt} = f(v)g(t)$ נפתרת ע\"י $\\int \\frac{dv}{f(v)} = \\int g(t)\\,dt$, או באמצעות כלל השרשרת $a = v\\frac{dv}{dx}$ כאשר הכוח תלוי במיקום $F(x)$.\n"
                    "3. **משוואת המתנד ההרמוני:** ל-$\\ddot{x} + \\omega_0^2 x = 0$ הפתרון הכללי הוא $x(t) = A\\cos(\\omega_0 t + \\varphi)$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חלקיק שמסתו $m$ נע במהירות התחלתית $v_0$ תחת כוח גרר $F = -bv$. מצא $v(t)$.\n\n"
                    "1. חוק שני: $m\\frac{dv}{dt} = -bv \\implies \\frac{dv}{v} = -\\frac{b}{m}\\,dt$.\n"
                    "2. אינטגרציה מ-$(0, v_0)$ עד $(t, v)$: $\\ln\\left(\\frac{v}{v_0}\\right) = -\\frac{b}{m}t$.\n"
                    "3. לכן $v(t) = v_0 e^{-(b/m)t}$ — דעיכה אקספוננציאלית."
                ),
            },
        ],
    },
    # ==================================================================
    # COURSE 1: 01040064 — Algebra 1m1 (7 Modules: ALG-01..07)
    # ==================================================================
    {
        "id": "ALG-01",
        "course_id": "01040064",
        "order_index": 1,
        "title_he": "שדות, פולינומים ומספרים מרוכבים",
        "title_en": "Fields, Polynomials, and Complex Numbers",
        "core_topics_he": (
            "אקסיומות שדה, C, צמוד וערך מוחלט, הצגה קוטבית/טריגונומטרית, נוסחת דה-מואבר, "
            "שורשים מרוכבים מסדר n, פולינומים והמשפט היסודי של האלגברה."
        ),
        "estimated_hours": 8.0,
        "recommended_week": 1,
        "video_mapping_json": {
            "chilag": {"playlist_id": "PL3FE95A15AFC19789", "videos": [1, 2, 3, 4, 5], "notes": "04 הצגה טריגונומטרית, 05 שורשים מרוכבים"},
            "malek": {"playlist_id": "PLC29CB5253267E4F0", "videos": [1, 2, 3, 4], "notes": "כולל פולינומים וחילוק פולינומים"},
        },
        "book_mapping_json": {
            "yekutieli": {"chapter": "א'", "pages": "3–10", "title": "שדות ומספרים מרוכבים"}
        },
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "ALG-01-U1",
                "order_index": 1,
                "title": "אקסיומות שדה ומבנה המספרים המרוכבים C",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [1, 2], "הקדמה, שדות והגדרת שדה המרוכבים"),
                    _v("malek", [1], "תרגול מבוא לשדות ומרוכבים"),
                ],
                "theory_md": (
                    "### שדות ושדה המספרים המרוכבים $\\mathbb{C}$\n"
                    "**שדה** $(\\mathbb{F}, +, \\cdot)$ הוא קבוצה עם פעולות חיבור וכפל המקיימות אסוציאטיביות, חילופיות, פילוג, איברי יחידה ($0 \\neq 1$), נגדי לכל איבר והופכי לכל איבר שונה מ-$0$. דוגמאות: $\\mathbb{Q}, \\mathbb{R}, \\mathbb{C}, \\mathbb{Z}_p$ ($p$ ראשוני).\n\n"
                    "ב-$\\mathbb{C} = \\{a + bi : a, b \\in \\mathbb{R},\\; i^2 = -1\\}$:\n"
                    "- **צמוד:** $\\overline{a+bi} = a-bi$, מקיים $\\overline{z+w} = \\bar{z}+\\bar{w}$ ו-$\\overline{zw} = \\bar{z}\\bar{w}$.\n"
                    "- **ערך מוחלט:** $|z| = \\sqrt{a^2+b^2} = \\sqrt{z\\bar{z}}$, ומכאן $z^{-1} = \\frac{\\bar{z}}{|z|^2}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** כתוב בצורה אלגברית $a+bi$ את $z = \\frac{3+4i}{1-2i}$ ומצא את $|z|$.\n\n"
                    "$$z = \\frac{(3+4i)(1+2i)}{(1-2i)(1+2i)} = \\frac{3+6i+4i-8}{1+4} = \\frac{-5+10i}{5} = -1 + 2i$$\n"
                    "ערך מוחלט: $|z| = \\sqrt{(-1)^2 + 2^2} = \\sqrt{5}$ (ובדיקה: $\\frac{|3+4i|}{|1-2i|} = \\frac{5}{\\sqrt{5}} = \\sqrt{5}$)."
                ),
            },
            {
                "id": "ALG-01-U2",
                "order_index": 2,
                "title": "הצגה קוטבית (טריגונומטרית) ונוסחת דה-מואבר",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [3, 4], "צמוד, ערך מוחלט והצגה טריגונומטרית"),
                    _v("malek", [2], "תרגול הצגה קוטבית ודה-מואבר"),
                ],
                "theory_md": (
                    "### הצגה קוטבית וכפל גאומטרי\n"
                    "לכל $z \\neq 0$ קיימים $r = |z| > 0$ וזווית $\\theta = \\arg(z)$ כך ש-$z = r(\\cos\\theta + i\\sin\\theta) = r\\,\\text{cis}\\,\\theta = re^{i\\theta}$.\n"
                    "- **כפל וחילוק:** $r_1\\text{cis}\\theta_1 \\cdot r_2\\text{cis}\\theta_2 = (r_1 r_2)\\text{cis}(\\theta_1 + \\theta_2)$.\n"
                    "- **נוסחת דה-מואבר:** לכל $n \\in \\mathbb{Z}$, $(r\\,\\text{cis}\\,\\theta)^n = r^n\\,\\text{cis}(n\\theta)$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב את $(1 + i\\sqrt{3})^{12}$.\n\n"
                    "1. $r = \\sqrt{1 + 3} = 2$, ו-$\\theta = \\arctan(\\sqrt{3}) = \\frac{\\pi}{3}$ (רביע ראשון).\n"
                    "2. לפי דה-מואבר: $(2\\,\\text{cis}\\,\\tfrac{\\pi}{3})^{12} = 2^{12}\\,\\text{cis}(4\\pi) = 4096\\cdot 1 = 4096$."
                ),
            },
            {
                "id": "ALG-01-U3",
                "order_index": 3,
                "title": "שורשים מרוכבים מסדר n ושורשי היחידה",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [5], "הרצאה #05 — שורשים של מספרים מרוכבים"),
                    _v("malek", [3], "תרגול הוצאת שורשים ומשוואות במרוכבים"),
                ],
                "theory_md": (
                    "### פתרון המשוואה $z^n = w$\n"
                    "עבור $w = R\\,\\text{cis}\\,\\varphi \\neq 0$, קיימים בדיוק $n$ שורשים שונים המהווים קודקודי מצולע משוכלל:\n"
                    "$$z_k = \\sqrt[n]{R}\\;\\text{cis}\\left(\\frac{\\varphi + 2\\pi k}{n}\\right), \\qquad k = 0, 1, \\dots, n-1$$\n"
                    "- **שורשי היחידה ($z^n = 1$):** $1, \\omega, \\omega^2, \\dots, \\omega^{n-1}$ כאשר $\\omega = e^{2\\pi i/n}$, וסכומם תמיד אפס ($n \\ge 2$): $\\sum_{k=0}^{n-1} \\omega^k = 0$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מצא את כל פתרונות המשוואה $z^4 = -16$.\n\n"
                    "נרשום $-16 = 16\\,\\text{cis}\\,\\pi$. אז $R^{1/4} = 2$ ו-$z_k = 2\\,\\text{cis}\\left(\\frac{\\pi + 2\\pi k}{4}\\right)$ ל-$k=0,1,2,3$:\n"
                    "הזוויות הן $\\frac{\\pi}{4}, \\frac{3\\pi}{4}, \\frac{5\\pi}{4}, \\frac{7\\pi}{4}$, ולכן הפתרונות הם $\\pm\\sqrt{2} \\pm i\\sqrt{2}$."
                ),
            },
            {
                "id": "ALG-01-U4",
                "order_index": 4,
                "title": "פולינומים מעל שדה והמשפט היסודי של האלגברה",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("malek", [4], "תרגול פולינומים, שורשים צמודים ופירוק לגורמים"),
                ],
                "theory_md": (
                    "### פולינומים ב-$\\mathbb{F}[x]$\n"
                    "- **חילוק עם שארית:** לכל $p(x), d(x) \\neq 0$ קיימים יחידים $q, r$ כך ש-$p = dq + r$ עם $\\deg r < \\deg d$.\n"
                    "- **משפט בזו:** $\\alpha$ שורש של $p(x)$ אם ורק אם $(x - \\alpha) \\mid p(x)$.\n"
                    "- **המשפט היסודי של האלגברה:** כל פולינום ממעלה $n \\ge 1$ מעל $\\mathbb{C}$ מתפרק לגורמים ליניאריים.\n"
                    "- **פולינום ממשי:** אם $p(x) \\in \\mathbb{R}[x]$ ו-$z_0$ שורש שלו, אז גם $\\overline{z_0}$ שורש שלו באותו ריבוי."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** נתון כי $1 + i$ הוא שורש של $p(x) = x^4 - 2x^3 + 3x^2 - 2x + 2 \\in \\mathbb{R}[x]$. פרק את $p(x)$ מעל $\\mathbb{R}$ ומעל $\\mathbb{C}$.\n\n"
                    "1. המקדמים ממשיים, לכן גם $1-i$ שורש. המכפלה $(x-(1+i))(x-(1-i)) = x^2 - 2x + 2$ מחלקת את $p(x)$.\n"
                    "2. בחילוק פולינומים: $p(x) = (x^2 - 2x + 2)(x^2 + 1)$ (פירוק מלא מעל $\\mathbb{R}$).\n"
                    "3. מעל $\\mathbb{C}$: $p(x) = (x - 1 - i)(x - 1 + i)(x - i)(x + i)$."
                ),
            },
        ],
    },
    {
        "id": "ALG-02",
        "course_id": "01040064",
        "order_index": 2,
        "title_he": "מטריצות, מערכות משוואות ליניאריות ומטריצות הפיכות",
        "title_en": "Matrices, Linear Systems, and Invertible Matrices",
        "core_topics_he": (
            "פעולות במטריצות, שחלוף, דירוג גאוס-ז'ורדן, צורה קנונית, מרחב פתרונות למערכת הומוגנית "
            "ולא-הומוגנית, מטריצות אלמנטריות ואלגוריתם מציאת מטריצה הפוכה."
        ),
        "estimated_hours": 10.0,
        "recommended_week": 2,
        "video_mapping_json": {
            "chilag": {
                "playlist_id": "PL3FE95A15AFC19789",
                "videos": [6, 7, 8, 9, 10, 15, 16, 17],
                "notes": "06–10 אלגברה של מטריצות; 15–16 מערכות ודירוג; 17 מטריצות הפיכות (צילג משבץ מ\"ו 11–14 באמצע)",
            },
            "malek": {
                "playlist_id": "PLC29CB5253267E4F0",
                "videos": [5, 6, 7, 8, 9, 19],
                "notes": "05–06 מטריצות; 07–09 מערכות (סוף #9 מתחיל מ\"ו); 19 הפיכות",
            },
        },
        "book_mapping_json": {
            "yekutieli": [
                {"chapter": "ב'", "pages": "11–24", "title": "משוואות ליניאריות"},
                {"chapter": "ד'", "pages": "47–58", "title": "מטריצות והפיכות"},
            ]
        },
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "ALG-02-U1",
                "order_index": 1,
                "title": "אלגברה של מטריצות, כפל מטריצות ושחלוף",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [6, 7, 8, 9, 10], "אלגברה של מטריצות, כפל, שחלוף, סימטריות ועקבה"),
                    _v("malek", [5, 6], "תרגול פעולות במטריצות"),
                ],
                "theory_md": (
                    "### פעולות במטריצות מעל $\\mathbb{F}$\n"
                    "ל-$A \\in M_{m\\times n}(\\mathbb{F})$ ו-$B \\in M_{n\\times p}(\\mathbb{F})$, הכפל מוגדר ע\"י $(AB)_{ij} = \\sum_{k=1}^n A_{ik}B_{kj}$.\n"
                    "- **אין חילופיות:** באופן כללי $AB \\neq BA$, וייתכן $AB = 0$ אף ש-$A \\neq 0, B \\neq 0$.\n"
                    "- **שחלוף (Transpose):** $(AB)^T = B^T A^T$ (סדר מתהפך!).\n"
                    "- **עקבה (Trace):** $\\text{tr}(AB) = \\text{tr}(BA)$ לכל מטריצות תואמות."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** הוכח שלכל מטריצה ריבועית $A$ מעל $\\mathbb{R}$, $A + A^T$ סימטרית ו-$A - A^T$ אנטי-סימטרית, וכל מטריצה היא סכום יחיד של סימטרית ואנטי-סימטרית.\n\n"
                    "1. $(A+A^T)^T = A^T + A = A + A^T$, ו-$(A-A^T)^T = A^T - A = -(A-A^T)$.\n"
                    "2. הפירוק: $A = \\frac{1}{2}(A+A^T) + \\frac{1}{2}(A-A^T)$. ליחידות: אם $A = S + K$ אז $A^T = S - K$, ומחיבור/חיסור $S = \\frac{A+A^T}{2}, K = \\frac{A-A^T}{2}$."
                ),
            },
            {
                "id": "ALG-02-U2",
                "order_index": 2,
                "title": "דירוג גאוס-ז'ורדן, צורה קנונית ופרמטרים במערכת ליניארית",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [15, 16], "מערכות משוואות ליניאריות, דירוג וצורה קנונית"),
                    _v("malek", [7, 8, 9], "תרגול דירוג, מערכות עם פרמטרים ופתרון כללי"),
                ],
                "theory_md": (
                    "### דירוג מטריצה ומרחב הפתרונות\n"
                    "פעולות השורה האלמנטריות (החלפת שורות, כפל בסקלר $c\\neq 0$, הוספת כפולה של שורה לאחרת) שומרות על קבוצת הפתרונות של $Ax=b$.\n"
                    "- **יחידות הצורה הקנונית (RREF):** לכל מטריצה קיימת צורה מדורגת קנונית יחידה.\n"
                    "- **משפט רושה-קפלי:** ל-$Ax=b$ יש פתרון $\\iff \\text{rank}(A) = \\text{rank}(A|b)$. מספר הפרמטרים החופשיים הוא $n - \\text{rank}(A)$.\n"
                    "- **מבנה הפתרון:** כל פתרון של $Ax=b$ הוא מהצורה $x = x_p + x_h$, כאשר $x_p$ פתרון פרטי ו-$x_h$ פתרון המערכת ההומוגנית $Ax=0$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** קבע עבור אילו ערכי $a \\in \\mathbb{R}$ למערכת $\\begin{cases} x + y + z = 1 \\\\ x + 2y + az = 2 \\\\ 2x + 3y + 2z = a+2 \\end{cases}$ יש פתרון יחיד, אינסוף פתרונות, או אף פתרון.\n\n"
                    "נדרג את המטריצה המורחבת:\n"
                    "$$\\left(\\begin{array}{ccc|c} 1 & 1 & 1 & 1 \\\\ 1 & 2 & a & 2 \\\\ 2 & 3 & 2 & a+2 \\end{array}\\right) \\xrightarrow{R_2-R_1,\\; R_3-2R_1} \\left(\\begin{array}{ccc|c} 1 & 1 & 1 & 1 \\\\ 0 & 1 & a-1 & 1 \\\\ 0 & 1 & 0 & a \\end{array}\\right) \\xrightarrow{R_3-R_2} \\left(\\begin{array}{ccc|c} 1 & 1 & 1 & 1 \\\\ 0 & 1 & a-1 & 1 \\\\ 0 & 0 & 1-a & a-1 \\end{array}\\right)$$\n"
                    "- אם $a \\neq 1$: יש 3 איברים מובילים ← **פתרון יחיד**.\n"
                    "- אם $a = 1$: השורה השלישית היא $(0,0,0\\mid 0)$ ← **אינסוף פתרונות** (פרמטר חופשי אחד).\n"
                    "- אין ערך של $a$ ללא פתרון."
                ),
            },
            {
                "id": "ALG-02-U3",
                "order_index": 3,
                "title": "מטריצות אלמנטריות, מטריצות הפיכות ואלגוריתם [A|I] → [I|A⁻¹]",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [17], "הרצאה #17 — מטריצות הפיכות ומטריצות אלמנטריות"),
                    _v("malek", [19], "תרגול #19 — מטריצות הפיכות ואלמנטריות"),
                ],
                "theory_md": (
                    "### מטריצות הפיכות ושקילות הפיכות\n"
                    "מטריצה $A \\in M_n(\\mathbb{F})$ נקראת **הפיכה** אם קיימת $B$ כך ש-$AB = BA = I_n$.\n"
                    "- **תכונות:** $(AB)^{-1} = B^{-1}A^{-1}$, $(A^T)^{-1} = (A^{-1})^T$.\n"
                    "- **מטריצות אלמנטריות:** ביצוע פעולת שורה אלמנטרית על $A$ שקול לכפל משמאל במטריצה אלמנטרית $E$ (שהיא תמיד הפיכה).\n"
                    "- **המשפט השקול להפיכות:** $A$ הפיכה $\\iff$ הצורה הקנונית של $A$ היא $I_n$ $\\iff$ $A$ היא מכפלת מטריצות אלמנטריות $\\iff$ ל-$Ax=0$ פתרון טריוויאלי בלבד."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מצא את ההופכית של $A = \\begin{pmatrix} 1 & 2 \\\\ 3 & 7 \\end{pmatrix}$ וכתוב את $A$ כמכפלת מטריצות אלמנטריות.\n\n"
                    "$$[A\\mid I] = \\left(\\begin{array}{cc|cc} 1 & 2 & 1 & 0 \\\\ 3 & 7 & 0 & 1 \\end{array}\\right) \\xrightarrow{R_2 \\leftarrow R_2 - 3R_1} \\left(\\begin{array}{cc|cc} 1 & 2 & 1 & 0 \\\\ 0 & 1 & -3 & 1 \\end{array}\\right) \\xrightarrow{R_1 \\leftarrow R_1 - 2R_2} \\left(\\begin{array}{cc|cc} 1 & 0 & 7 & -2 \\\\ 0 & 1 & -3 & 1 \\end{array}\\right)$$\n"
                    "לכן $A^{-1} = \\begin{pmatrix} 7 & -2 \\\\ -3 & 1 \\end{pmatrix}$, ומתוך $E_2 E_1 A = I$ מקבלים $A = E_1^{-1} E_2^{-1} = \\begin{pmatrix} 1 & 0 \\\\ 3 & 1 \\end{pmatrix}\\begin{pmatrix} 1 & 2 \\\\ 0 & 1 \\end{pmatrix}$."
                ),
            },
        ],
    },
    {
        "id": "ALG-03",
        "course_id": "01040064",
        "order_index": 3,
        "title_he": "מרחבים וקטוריים, תת-מרחבים, תלות ליניארית, בסיס וממד",
        "title_en": "Vector Spaces, Subspaces, Independence, Basis, and Dimension",
        "core_topics_he": (
            "מרחב וקטורי ותת-מרחב, צירוף ליניארי ופרישה (Span), סכום וסכום ישר, מרחב שורה/עמודה ודרגה, "
            "תלות ואי-תלות ליניארית, בסיס, ממד, משפט הממדים לסכום תת-מרחבים, קואורדינטות ומטריצת מעבר."
        ),
        "estimated_hours": 14.0,
        "recommended_week": 4,
        "video_mapping_json": {
            "chilag": {"playlist_id": "PL3FE95A15AFC19789", "videos": [11, 12, 13, 14, 18, 19, 20, 21], "notes": "11–14 מ\"ו/ת\"מ/סכום ישר/צירופים; 18–21 תלות, בסיס, ממד, קואורדינטות"},
            "malek": {"playlist_id": "PLC29CB5253267E4F0", "videos": [9, 10, 11, 12, 13, 14, 15, 16, 17, 18], "notes": "09–11 מ\"ו ות\"מ, 12–14 פרישה ושורה/עמודה, 15–18 תלות/בסיס/ממד/קואורדינטות"},
        },
        "book_mapping_json": {
            "yekutieli": {"chapter": "ג'", "pages": "25–46", "title": "מרחבים וקטוריים"}
        },
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "ALG-03-U1",
                "order_index": 1,
                "title": "מרחבים וקטוריים, תת-מרחבים, סכום וסכום ישר",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [11, 12, 13], "מרחב וקטורי, תת-מרחבים, חיתוך וסכום ישר"),
                    _v("malek", [9, 10, 11], "תרגול בדיקת תת-מרחבים וסכום ישר"),
                ],
                "theory_md": (
                    "### תת-מרחב וקריטריון מקוצר\n"
                    "תת-קבוצה $W \\subseteq V$ היא **תת-מרחב** ($W \\le V$) אם ורק אם: (1) $0_V \\in W$, ו-(2) לכל $u, v \\in W$ ו-$\\alpha, \\beta \\in \\mathbb{F}$, $\\alpha u + \\beta v \\in W$.\n"
                    "- חיתוך של תת-מרחבים הוא תמיד תת-מרחב; איחוד אינו תת-מרחב אלא אם אחד מוכל בשני.\n"
                    "- **סכום ישר ($V = U \\oplus W$):** מתקיים $\\iff$ $V = U + W$ וגם $U \\cap W = \\{0\\}$ (כל וקטור מתפרק באופן יחיד כ-$u+w$)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** ב-$V = \\mathbb{R}^3$, בדוק האם $U = \\{(x,y,z) : x+y+z=0\\}$ ו-$W = \\text{Span}\\{(1,1,1)\\}$ מקיימים $\\mathbb{R}^3 = U \\oplus W$.\n\n"
                    "1. **חיתוך:** אם $v = (t,t,t) \\in U \\cap W$, אז $t+t+t = 3t = 0 \\implies t=0 \\implies U \\cap W = \\{0\\}$.\n"
                    "2. **סכום:** לכל $v=(x,y,z)$, נבחר $t = \\frac{x+y+z}{3}$, ו-$u = v - (t,t,t)$. סכום רכיבי $u$ הוא $x+y+z - 3t = 0$, לכן $u \\in U$ ו-$v = u + w \\in U + W$. מש\"ל."
                ),
            },
            {
                "id": "ALG-03-U2",
                "order_index": 2,
                "title": "צירופים ליניאריים, פרישה (Span), מרחב שורה ועמודה",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [14], "צירופים ליניאריים ופרישה"),
                    _v("malek", [12, 13, 14], "פרישה, מרחב שורה ומרחב עמודה"),
                ],
                "theory_md": (
                    "### פרישה ומרחבי המטריצה\n"
                    "$\\text{Span}\\{v_1,\\dots,v_k\\}$ הוא התת-מרחב הקטן ביותר המכיל את $v_1,\\dots,v_k$.\n"
                    "- **מרחב שורה ($R(A)$):** פעולות שורה אלמנטריות **אינן משנות** את $R(A)$; השורות השונות מאפס בצורה מדורגת מהוות בסיס ל-$R(A)$.\n"
                    "- **מרחב עמודה ($C(A)$):** עמודות $A$ המתאימות לעמודות האיברים המובילים בצורה המדורגת מהוות בסיס ל-$C(A)$.\n"
                    "- **משפט יסודי:** $\\dim R(A) = \\dim C(A) = \\text{rank}(A)$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מצא בסיס למרחב השורה ולמרחב העמודה של $A = \\begin{pmatrix} 1 & 2 & 1 \\\\ 2 & 4 & 3 \\\\ 3 & 6 & 4 \\end{pmatrix}$.\n\n"
                    "נדרג: $A \\sim \\begin{pmatrix} 1 & 2 & 1 \\\\ 0 & 0 & 1 \\\\ 0 & 0 & 0 \\end{pmatrix}$. האיברים המובילים בעמודות 1 ו-3.\n"
                    "- בסיס ל-$R(A)$: $\\{(1,2,1), (0,0,1)\\}$.\n"
                    "- בסיס ל-$C(A)$ (מהמטריצה המקורית!): $\\{(1,2,3)^T, (1,3,4)^T\\}$, ולכן $\\text{rank}(A)=2$."
                ),
            },
            {
                "id": "ALG-03-U3",
                "order_index": 3,
                "title": "תלות ואי-תלות ליניארית, בסיס, ממד ומשפט הממדים לסכום",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [18, 19, 20], "תלות ליניארית, בסיס, ממד ומשפט שטייניץ"),
                    _v("malek", [15, 16, 17], "תרגול תלות, בסיס, ממד ונוסחת הממדים"),
                ],
                "theory_md": (
                    "### בסיס וממד\n"
                    "קבוצה $B$ היא **בסיס** ל-$V$ אם היא גם פורשת וגם בלתי-תלויה ליניארית (בת\"ל). כל שני בסיסים של $V$ הם בעלי אותו גודל — זהו $\\dim V$.\n"
                    "- **משפט שטייניץ (החלפה):** גודל כל קבוצה בת\"ל $\\le$ גודל כל קבוצה פורשת.\n"
                    "- **כלל הזהב (2 מתוך 3):** אם $\\dim V = n$ ו-$|S|=n$, אז $S$ בת\"ל $\\iff$ $S$ פורשת $\\iff$ $S$ בסיס.\n"
                    "- **משפט הממדים לסכום תת-מרחבים:**\n"
                    "$$\\dim(U + W) = \\dim U + \\dim W - \\dim(U \\cap W)$$"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** יהיו $U, W \\le \\mathbb{R}^5$ כך ש-$\\dim U = 3$ ו-$\\dim W = 4$. מהם הערכים האפשריים של $\\dim(U \\cap W)$?\n\n"
                    "מאחר ש-$U+W \\le \\mathbb{R}^5$, מתקיים $\\dim(U+W) \\le 5$, ומאחר ש-$W \\subseteq U+W$, מתקיים $\\dim(U+W) \\ge 4$.\n"
                    "מנוסחת הממדים: $\\dim(U \\cap W) = 3 + 4 - \\dim(U+W) = 7 - \\dim(U+W)$.\n"
                    "לכן $\\dim(U \\cap W) \\in \\{2, 3\\}$ (בפרט החיתוך אינו יכול להיות טריוויאלי!)."
                ),
            },
            {
                "id": "ALG-03-U4",
                "order_index": 4,
                "title": "וקטור קואורדינטות ומטריצת מעבר בין בסיסים",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [21], "הרצאה #21 — וקטורי קואורדינטות ומטריצת מעבר"),
                    _v("malek", [18], "תרגול #18 — קואורדינטות והחלפת בסיס"),
                ],
                "theory_md": (
                    "### קואורדינטות ומטריצת מעבר\n"
                    "עבור בסיס סדור $B = (v_1,\\dots,v_n)$ של $V$, לכל $v = \\sum \\alpha_i v_i$ וקטור הקואורדינטות הוא $[v]_B = (\\alpha_1,\\dots,\\alpha_n)^T \\in \\mathbb{F}^n$.\n"
                    "- **מטריצת מעבר** $P = [I]_{B'}^{B}$ (עמודותיה הן $[v'_j]_B$ — איברי הבסיס החדש בבסיס הישן) מקיימת:\n"
                    "$$[v]_B = P\\,[v]_{B'}, \\qquad [v]_{B'} = P^{-1}[v]_B$$"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** ב-$\\mathbb{R}^2$, יהי $E$ הבסיס הסטנדרטי ו-$B = ((1,1), (1,-1))$. מצא את $[(4,2)]_B$.\n\n"
                    "מטריצת המעבר מ-$B$ ל-$E$ היא $P = \\begin{pmatrix} 1 & 1 \\\\ 1 & -1 \\end{pmatrix}$, והופכיתה $P^{-1} = \\frac{1}{2}\\begin{pmatrix} 1 & 1 \\\\ 1 & -1 \\end{pmatrix}$.\n"
                    "לכן $[(4,2)]_B = P^{-1}\\begin{pmatrix} 4 \\\\ 2 \\end{pmatrix} = \\begin{pmatrix} 3 \\\\ 1 \\end{pmatrix}$. בדיקה: $3(1,1) + 1(1,-1) = (4,2)$. $\\checkmark$"
                ),
            },
        ],
    },
    {
        "id": "ALG-04",
        "course_id": "01040064",
        "order_index": 4,
        "title_he": "דטרמיננטות ושימושיהן",
        "title_en": "Determinants and Applications",
        "core_topics_he": (
            "תמורות וסימן תמורה, הגדרת הדטרמיננטה ותכונותיה, חישוב באמצעות דירוג ופיתוח לפי שורה/עמודה, "
            "דטרמיננטה של מכפלה det(AB)=det(A)det(B), מטריצה מצורפת (adj), נוסחת ההפוכה וכלל קרמר."
        ),
        "estimated_hours": 8.0,
        "recommended_week": 6,
        "video_mapping_json": {
            "chilag": {"playlist_id": "PL3FE95A15AFC19789", "videos": [27, 28, 29, 30], "notes": "30: כלל קרמר, adj ופולינומים של מטריצות"},
            "malek": {"playlist_id": "PLC29CB5253267E4F0", "videos": [20, 21, 22], "notes": "20–21 דטרמיננטות; תחילת 22 עוסקת ב-adj"},
        },
        "book_mapping_json": {
            "yekutieli": {"chapter": "ה'", "pages": "59–64", "title": "דטרמיננטות"}
        },
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "ALG-04-U1",
                "order_index": 1,
                "title": "תמורות, סימן תמורה והגדרת הדטרמיננטה",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [27, 28], "תמורות והגדרת הדטרמיננטה לפי לייבניץ"),
                    _v("malek", [20], "תרגול תכונות בסיסיות וחישוב דטרמיננטות"),
                ],
                "theory_md": (
                    "### הגדרת לייבניץ ותכונות מולטי-ליניאריות\n"
                    "$$\\det(A) = \\sum_{\\sigma \\in S_n} \\text{sgn}(\\sigma)\\, a_{1,\\sigma(1)} a_{2,\\sigma(2)} \\cdots a_{n,\\sigma(n)}$$\n"
                    "- **השפעת פעולות שורה:** החלפת שתי שורות כופלת ב-$(-1)$; כפל שורה ב-$c$ כופל ב-$c$; הוספת כפולה של שורה לאחרת **אינה משנה** את הדטרמיננטה.\n"
                    "- **זהויות מפתח:** $\\det(cA) = c^n \\det(A)$ (זהירות מהחזקה $n$!), ו-$\\det(A^T) = \\det(A)$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** תהי $A \\in M_3(\\mathbb{R})$ אנטי-סימטרית ($A^T = -A$). הוכח ש-$\\det(A) = 0$.\n\n"
                    "$\\det(A) = \\det(A^T) = \\det(-A) = (-1)^3 \\det(A) = -\\det(A) \\implies 2\\det(A) = 0 \\implies \\det(A) = 0$."
                ),
            },
            {
                "id": "ALG-04-U2",
                "order_index": 2,
                "title": "פיתוח לפי שורה/עמודה, דטרמיננטה של מכפלה ומטריצות בלוקים",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [29], "פיתוח לפי שורה/עמודה ומשפט det(AB)=det(A)det(B)"),
                    _v("malek", [21], "תרגול חישובי דטרמיננטה $n\\times n$ (ונדרמונד, בלוקים)"),
                ],
                "theory_md": (
                    "### פיתוח לפלס וכפליות\n"
                    "- **פיתוח לפי שורה $i$:** $\\det(A) = \\sum_{j=1}^n (-1)^{i+j} a_{ij} M_{ij}$ ($M_{ij}$ הוא המינור).\n"
                    "- **כפליות:** $\\det(AB) = \\det(A)\\det(B)$, ומכאן $A$ הפיכה $\\iff \\det(A) \\neq 0$, ואז $\\det(A^{-1}) = \\frac{1}{\\det(A)}$.\n"
                    "- **מטריצת בלוקים משולשית:** $\\det\\begin{pmatrix} A & B \\\\ 0 & D \\end{pmatrix} = \\det(A)\\det(D)$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב את דטרמיננטת ונדרמונד מסדר 3: $\\det\\begin{pmatrix} 1 & a & a^2 \\\\ 1 & b & b^2 \\\\ 1 & c & c^2 \\end{pmatrix}$.\n\n"
                    "נחסר $R_1$ מ-$R_2$ ומ-$R_3$: $\\det\\begin{pmatrix} 1 & a & a^2 \\\\ 0 & b-a & b^2-a^2 \\\\ 0 & c-a & c^2-a^2 \\end{pmatrix}$.\n"
                    "נוציא $(b-a)$ משורה 2 ו-$(c-a)$ משורה 3: $(b-a)(c-a)\\det\\begin{pmatrix} 1 & b+a \\\\ 1 & c+a \\end{pmatrix} = (b-a)(c-a)(c-b)$."
                ),
            },
            {
                "id": "ALG-04-U3",
                "order_index": 3,
                "title": "מטריצה מצורפת (adj), נוסחת ההופכית וכלל קרמר",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [30], "הרצאה #30 — כלל קרמר, מטריצה מצורפת (adj) ופולינומי מטריצות"),
                    _v("malek", [22], "תחילת תרגול #22 — תרגיל על מטריצה מצורפת"),
                ],
                "theory_md": (
                    "### המטריצה המצורפת $\\text{adj}(A)$ וכלל קרמר\n"
                    "נגדיר $(\\text{adj}(A))_{ij} = (-1)^{i+j} M_{ji}$ (שימו לב לשחלוף האינדקסים!).\n"
                    "- **הזהות היסודית:** $A\\cdot\\text{adj}(A) = \\text{adj}(A)\\cdot A = \\det(A)\\,I_n$.\n"
                    "- אם $\\det(A) \\neq 0$: $A^{-1} = \\frac{1}{\\det(A)}\\text{adj}(A)$ וכן $\\det(\\text{adj}(A)) = (\\det A)^{n-1}$.\n"
                    "- **כלל קרמר:** עבור $Ax=b$ עם $\\det(A) \\neq 0$, $x_j = \\frac{\\det(A_j)}{\\det(A)}$ ($A_j$ מתקבלת מהחלפת עמודה $j$ ב-$b$)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** תהי $A \\in M_4(\\mathbb{R})$ עם $\\det(A) = 2$. חשב $\\det(3\\,\\text{adj}(A))$.\n\n"
                    "$$\\det(3\\,\\text{adj}(A)) = 3^4\\,\\det(\\text{adj}(A)) = 81\\cdot (\\det A)^{4-1} = 81 \\cdot 2^3 = 81 \\cdot 8 = 648$$"
                ),
            },
        ],
    },
    {
        "id": "ALG-05",
        "course_id": "01040064",
        "order_index": 5,
        "title_he": "העתקות (טרנספורמציות) ליניאריות",
        "title_en": "Linear Transformations",
        "core_topics_he": (
            "הגדרת העתקה ליניארית, קביעה יחידה ע\"פ בסיס, גרעין (ker) ותמונה (Im), "
            "משפט הממדים (הדרגה והאפסיות), חח\"ע/על/איזומורפיזם, הרכבה והפיכות."
        ),
        "estimated_hours": 9.0,
        "recommended_week": 7,
        "video_mapping_json": {
            "chilag": {"playlist_id": "PL3FE95A15AFC19789", "videos": [22, 23, 24], "notes": "22–24 הגדרות, גרעין, תמונה, משפט הממדים ואיזומורפיזם"},
            "malek": {"playlist_id": "PLC29CB5253267E4F0", "videos": [22, 23, 24], "notes": "תרגולי העתקות ליניאריות"},
        },
        "book_mapping_json": {
            "yekutieli": {"chapter": "ו' (חלק א')", "pages": "65–72", "title": "טרנספורמציות ליניאריות"}
        },
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "ALG-05-U1",
                "order_index": 1,
                "title": "הגדרת העתקה ליניארית והמשפט היסודי (קביעה על בסיס)",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [22], "הגדרה, דוגמאות וקביעת העתקה ע\"פ בסיס"),
                    _v("malek", [22], "תרגול בדיקת ליניאריות ובניית העתקות"),
                ],
                "theory_md": (
                    "### ליניאריות וקביעה ע\"פ בסיס\n"
                    "$T: V \\to W$ היא **העתקה ליניארית** אם לכל $u,v \\in V$ ו-$\\alpha, \\beta \\in \\mathbb{F}$: $T(\\alpha u + \\beta v) = \\alpha T(u) + \\beta T(v)$ (בפרט $T(0_V)=0_W$).\n"
                    "- **קביעה על בסיס:** לכל בסיס $\\{v_1,\\dots,v_n\\}$ של $V$ וכל $w_1,\\dots,w_n \\in W$, קיימת העתקה ליניארית **יחידה** $T: V \\to W$ המקיימת $T(v_i) = w_i$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מצא העתקה ליניארית $T: \\mathbb{R}^2 \\to \\mathbb{R}^2$ המקיימת $T(1,1) = (3,1)$ ו-$T(1,-1) = (1,5)$, וחשב את $T(x,y)$.\n\n"
                    "נבטא $(x,y) = \\frac{x+y}{2}(1,1) + \\frac{x-y}{2}(1,-1)$. מליניאריות:\n"
                    "$$T(x,y) = \\frac{x+y}{2}(3,1) + \\frac{x-y}{2}(1,5) = (2x+y,\\; 3x-2y)$$"
                ),
            },
            {
                "id": "ALG-05-U2",
                "order_index": 2,
                "title": "גרעין (ker), תמונה (Im) ומשפט הממדים (Rank-Nullity)",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [23], "גרעין, תמונה והוכחת משפט הממדים"),
                    _v("malek", [23], "חישוב בסיס לגרעין ולתמונה ויישומי משפט הממדים"),
                ],
                "theory_md": (
                    "### גרעין, תמונה ומשפט הממדים\n"
                    "- $\\ker(T) = \\{v \\in V : T(v) = 0_W\\} \\le V$, ו-$\\text{Im}(T) = \\{T(v) : v \\in V\\} \\le W$.\n"
                    "- **קריטריון חח\"ע:** $T$ חח\"ע $\\iff \\ker(T) = \\{0_V\\}$.\n"
                    "- **משפט הממדים (דרגה + אפסיות):** אם $\\dim V < \\infty$, אז\n"
                    "$$\\dim\\ker(T) + \\dim\\text{Im}(T) = \\dim V$$"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** תהי $T: \\mathbb{R}_2[x] \\to \\mathbb{R}_2[x]$ המוגדרת ע\"י $T(p(x)) = p'(x) + p(0)$. מצא בסיסים ל-$\\ker(T)$ ול-$\\text{Im}(T)$.\n\n"
                    "עבור $p(x) = a + bx + cx^2$: $T(p) = (a+b) + 2cx$.\n"
                    "- $\\ker(T)$: $a+b=0, 2c=0 \\implies b=-a, c=0$, לכן $\\ker(T) = \\text{Span}\\{1-x\\}$ (ממד 1).\n"
                    "- $\\text{Im}(T) = \\text{Span}\\{1, x\\}$ (ממד 2). בדיקה: $1 + 2 = 3 = \\dim \\mathbb{R}_2[x]$. $\\checkmark$"
                ),
            },
            {
                "id": "ALG-05-U3",
                "order_index": 3,
                "title": "איזומורפיזם, הפיכות והרכבת העתקות ליניאריות",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [24], "איזומורפיזם, מרחבים איזומורפיים והרכבה"),
                    _v("malek", [24], "תרגול איזומורפיזם והפיכות של העתקות"),
                ],
                "theory_md": (
                    "### איזומורפיזם בין מרחבים\n"
                    "- אם $\\dim V = \\dim W < \\infty$, אז עבור $T: V \\to W$: $T$ חח\"ע $\\iff$ $T$ על $\\iff$ $T$ הפיכה (איזומורפיזם).\n"
                    "- שני מרחבים סוף-ממדיים מעל $\\mathbb{F}$ הם איזומורפיים $\\iff$ יש להם אותו ממד (בפרט $V \\cong \\mathbb{F}^n$ באמצעות מפת הקואורדינטות $[\\cdot]_B$).\n"
                    "- הרכבת העתקות ליניאריות $S \\circ T$ היא ליניארית, ו-$(S \\circ T)^{-1} = T^{-1} \\circ S^{-1}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** יהי $T: V \\to V$ אופרטור ליניארי המקיים $T^2 - 3T + 2I = 0$. הוכח כי $T$ הפיכה ומצא ביטוי ל-$T^{-1}$.\n\n"
                    "נעביר אגפים: $T(3I - T) = 2I \\implies T\\left(\\frac{3I-T}{2}\\right) = I$ (וכן משמאל).\n"
                    "לכן $T$ הפיכה ו-$T^{-1} = \\frac{3}{2}I - \\frac{1}{2}T$."
                ),
            },
        ],
    },
    {
        "id": "ALG-06",
        "course_id": "01040064",
        "order_index": 6,
        "title_he": "ייצוג מטריציוני של העתקות, החלפת בסיס ודמיון מטריצות",
        "title_en": "Matrix Representation, Change of Basis, and Matrix Similarity",
        "core_topics_he": (
            "מטריצה מייצגת [T]_B^C, הקשר בין הרכבה לכפל מטריצות, נוסחת החלפת בסיס [T]_{B'} = P^{-1}[T]_B P, "
            "יחס הדמיון ואינווריאנטים של דמיון (דרגה, עקבה, דטרמיננטה)."
        ),
        "estimated_hours": 8.0,
        "recommended_week": 9,
        "video_mapping_json": {
            "chilag": {"playlist_id": "PL3FE95A15AFC19789", "videos": [25, 26], "notes": "25 מטריצה מייצגת; 26 החלפת בסיס ודמיון"},
            "malek": {"playlist_id": "PLC29CB5253267E4F0", "videos": [25, 26], "notes": "25–26 תרגול ייצוג מטריציוני והחלפת בסיס"},
        },
        "book_mapping_json": {
            "yekutieli": {"chapter": "ו' (חלק ב')", "pages": "73–79", "title": "ייצוג מטריציוני ודמיון"}
        },
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "ALG-06-U1",
                "order_index": 1,
                "title": "בניית המטריצה המייצגת [T]_B^C והקשר להרכבה",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [25], "בניית המטריצה המייצגת ואיזומורפיזם להרכבה"),
                    _v("malek", [25], "חישוב [T]_B^C עבור פולינומים ומטריצות"),
                ],
                "theory_md": (
                    "### המטריצה המייצגת $[T]_B^C$\n"
                    "ל-$T: V \\to W$ עם בסיסים $B=(v_1,\\dots,v_n)$ ו-$C=(w_1,\\dots,w_m)$, העמודה ה-$j$ של $[T]_B^C$ היא $[T(v_j)]_C$.\n"
                    "- **נוסחת הפעולה:** $[T(v)]_C = [T]_B^C \\cdot [v]_B$.\n"
                    "- **הרכבה = כפל:** $[S \\circ T]_B^D = [S]_C^D \\cdot [T]_B^C$, וכן $[T^{-1}]_C^B = ([T]_B^C)^{-1}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מצא את המטריצה המייצגת של אופרטור הגזירה $D: \\mathbb{R}_2[x] \\to \\mathbb{R}_2[x]$ בבסיס הסטנדרטי $B=(1,x,x^2)$.\n\n"
                    "$D(1)=0, D(x)=1, D(x^2)=2x$. נציב כעמודות בקואורדינטות $B$:\n"
                    "$$[D]_B = \\begin{pmatrix} 0 & 1 & 0 \\\\ 0 & 0 & 2 \\\\ 0 & 0 & 0 \\end{pmatrix}$$\n"
                    "שימו לב כי $[D]_B^3 = 0$ (נילפוטנטית), התואם לעובדה שנגזרת שלישית של פולינום ממעלה $\\le 2$ היא 0."
                ),
            },
            {
                "id": "ALG-06-U2",
                "order_index": 2,
                "title": "נוסחת החלפת בסיס לאופרטור ליניארי",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [26], "החלפת בסיס ונוסחת [T]_{B'} = P^{-1}[T]_B P"),
                    _v("malek", [26], "תרגול החלפת בסיסים"),
                ],
                "theory_md": (
                    "### החלפת בסיס לאופרטור $T: V \\to V$\n"
                    "אם $P = [I]_{B'}^B$ היא מטריצת המעבר מ-$B'$ ל-$B$ (עמודותיה הם איברי $B'$ בבסיס $B$), אז:\n"
                    "$$[T]_{B'} = P^{-1}[T]_B P$$\n"
                    "עבור שני מרחבים שונים $T: V \\to W$ עם בסיסים $B, B'$ ו-$C, C'$: $[T]_{B'}^{C'} = Q^{-1}[T]_B^C P$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** נתון $[T]_E = \\begin{pmatrix} 2 & 1 \\\\ 1 & 2 \\end{pmatrix}$. חשב את $[T]_B$ עבור $B = ((1,1), (1,-1))$.\n\n"
                    "$P = \\begin{pmatrix} 1 & 1 \\\\ 1 & -1 \\end{pmatrix}$, $P^{-1} = \\frac{1}{2}\\begin{pmatrix} 1 & 1 \\\\ 1 & -1 \\end{pmatrix}$.\n"
                    "$$[T]_B = P^{-1}[T]_E P = \\frac{1}{2}\\begin{pmatrix} 1 & 1 \\\\ 1 & -1 \\end{pmatrix}\\begin{pmatrix} 3 & 1 \\\\ 3 & -1 \\end{pmatrix} = \\begin{pmatrix} 3 & 0 \\\\ 0 & 1 \\end{pmatrix}$$\n"
                    "בבסיס $B$ המטריצה הפכה לאלכסונית — זוהי ההקדמה הישירה ל-`ALG-07`!"
                ),
            },
            {
                "id": "ALG-06-U3",
                "order_index": 3,
                "title": "דמיון מטריצות ואינווריאנטים של דמיון",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [26], "יחס הדמיון ותכונות שמורות תחת דמיון"),
                    _v("malek", [26, 29], "שימוש באינווריאנטים להפרכת דמיון"),
                ],
                "theory_md": (
                    "### יחס הדמיון\n"
                    "$A$ ו-$B$ **דומות** ($A \\sim B$) אם קיימת $P$ הפיכה כך ש-$B = P^{-1}AP$ (שקול לכך שהן מייצגות אותו אופרטור בבסיסים שונים).\n"
                    "- **אינווריאנטים (תנאים הכרחיים לדמיון):** למטריצות דומות יש אותה **דרגה**, אותה **דטרמיננטה**, אותה **עקבה**, אותו **פולינום אופייני** ואותן חזקות ($B^k = P^{-1}A^k P$)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** האם $A = \\begin{pmatrix} 1 & 1 \\\\ 0 & 1 \\end{pmatrix}$ דומה ל-$I_2 = \\begin{pmatrix} 1 & 0 \\\\ 0 & 1 \\end{pmatrix}$?\n\n"
                    "לשתיהן אותה דרגה (2), עקבה (2) ודטרמיננטה (1), **אך הן אינן דומות!**\n"
                    "הוכחה: לכל $P$ הפיכה, $P^{-1}I_2 P = I_2 \\neq A$. לכן האינווריאנטים הכרחיים אך לא מספיקים."
                ),
            },
        ],
    },
    {
        "id": "ALG-07",
        "course_id": "01040064",
        "order_index": 7,
        "title_he": "ערכים ווקטורים עצמיים, לכסון ומשפט קיילי-המילטון",
        "title_en": "Eigenvalues, Eigenvectors, Diagonalization & Cayley-Hamilton",
        "core_topics_he": (
            "ערכים ווקטורים עצמיים, פולינום אופייני, מרחב עצמי, ריבוי אלגברי וגאומטרי, "
            "קריטריוני לכסון ויישומים (חזקות מטריצה), משפט קיילי-המילטון [פער תרגול מושלם]."
        ),
        "estimated_hours": 11.0,
        "recommended_week": 11,
        "video_mapping_json": {
            "chilag": {
                "playlist_id": "PL3FE95A15AFC19789",
                "videos": [31, 32, 33, 34, 35],
                "notes": "31–33 ע\"ע/ו\"ע ולכסון; 34–35 משפט קיילי-המילטון וסיום אלגברה 1 (36–53 שייך לאלגברה 2מ')",
            },
            "malek": {
                "playlist_id": "PLC29CB5253267E4F0",
                "videos": [27, 28, 29],
                "notes": "27–29 ע\"ע, לכסון ודמיון (ללא קיילי-המילטון; 30–33 שייך לאלגברה 2מ')",
            },
        },
        "book_mapping_json": {
            "yekutieli": {
                "chapter": "ז'",
                "pages": "80–97",
                "title": "ערכים עצמיים ולכסון (ללא קיילי-המילטון)",
            }
        },
        "has_gap_filler": True,
        "gap_notes": (
            "תרגול משפט קיילי-המילטון (ALG-07-U4) נלמד בהרצאות צילג #34-35 אך נעדר מתרגולי מאלק ומספרו של יקותיאלי; "
            "הושלם באפליקציה כיחידת Gap Filler + תרגילי Tier 1–3."
        ),
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "ALG-07-U1",
                "order_index": 1,
                "title": "ערכים עצמיים, וקטורים עצמיים ופולינום אופייני",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [31, 32], "הגדרות ע\"ע/ו\"ע, פולינום אופייני ומרחבים עצמיים"),
                    _v("malek", [27], "תרגול מציאת ע\"ע וו\"ע"),
                ],
                "theory_md": (
                    "### משוואת הערכים העצמיים\n"
                    "$\\lambda \\in \\mathbb{F}$ הוא **ערך עצמי** של $A$ אם קיים $v \\neq 0$ כך ש-$Av = \\lambda v \\iff (\\lambda I - A)v = 0$.\n"
                    "- **הפולינום האופייני:** $p_A(\\lambda) = \\det(\\lambda I - A)$. שורשיו בשדה $\\mathbb{F}$ הם בדיוק הערכים העצמיים.\n"
                    "- **קשרים מהירים:** סכום הע\"ע (כולל ריבוי ב-$\\mathbb{C}$) הוא $\\text{tr}(A)$, ומכפלתם היא $\\det(A)$.\n"
                    "- **המרחב העצמי:** $V_\\lambda = \\ker(\\lambda I - A)$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מצא את הערכים והמרחבים העצמיים של $A = \\begin{pmatrix} 4 & 1 \\\\ 2 & 3 \\end{pmatrix}$.\n\n"
                    "1. $p_A(\\lambda) = (\\lambda-4)(\\lambda-3) - 2 = \\lambda^2 - 7\\lambda + 10 = (\\lambda-5)(\\lambda-2) \\implies \\lambda \\in \\{5, 2\\}$.\n"
                    "2. $V_5 = \\ker\\begin{pmatrix} 1 & -1 \\\\ -2 & 2 \\end{pmatrix} = \\text{Span}\\{(1,1)^T\\}$, $V_2 = \\ker\\begin{pmatrix} -2 & -1 \\\\ -2 & -1 \\end{pmatrix} = \\text{Span}\\{(1,-2)^T\\}$."
                ),
            },
            {
                "id": "ALG-07-U2",
                "order_index": 2,
                "title": "ריבוי אלגברי וגאומטרי וקריטריון הלכסון",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [32, 33], "אי-תלות ו\"ע של ע\"ע שונים וקריטריון לכסון"),
                    _v("malek", [28], "תרגול בדיקת לכסינות ומציאת P, D"),
                ],
                "theory_md": (
                    "### לכסון מטריצה\n"
                    "$A$ **לכסינה מעל $\\mathbb{F}$** אם קיימות $P$ הפיכה ו-$D$ אלכסונית כך ש-$P^{-1}AP = D$ (שקול לקיום בסיס של $\\mathbb{F}^n$ המורכב מו\"ע של $A$).\n"
                    "- **ריבוי גאומטרי מול אלגברי:** תמיד $1 \\le g(\\lambda) = \\dim V_\\lambda \\le a(\\lambda)$.\n"
                    "- **קריטריון הלכסון:** $A$ לכסינה מעל $\\mathbb{F}$ $\\iff$ (1) $p_A(x)$ מתפרק לגורמים ליניאריים מעל $\\mathbb{F}$, וגם (2) לכל ע\"ע מתקיים $g(\\lambda) = a(\\lambda)$.\n"
                    "- **מקרה פרטי חשוב:** אם ל-$A$ יש $n$ ע\"ע שונים בשדה, היא בוודאות לכסינה."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** קבע עבור אילו $k \\in \\mathbb{R}$ המטריצה $A = \\begin{pmatrix} 2 & k & 0 \\\\ 0 & 2 & 0 \\\\ 0 & 0 & 3 \\end{pmatrix}$ לכסינה.\n\n"
                    "$p_A(\\lambda) = (\\lambda-2)^2(\\lambda-3)$, לכן $a(2)=2, a(3)=1$.\n"
                    "ל-$\\lambda=2$: $2I - A = \\begin{pmatrix} 0 & -k & 0 \\\\ 0 & 0 & 0 \\\\ 0 & 0 & -1 \\end{pmatrix}$.\n"
                    "נדרש $g(2) = 3 - \\text{rank}(2I-A) = 2 \\iff \\text{rank}(2I-A) = 1 \\iff k = 0$."
                ),
            },
            {
                "id": "ALG-07-U3",
                "order_index": 3,
                "title": "יישומי לכסון: חזקות מטריצה A^k ודמיון מטריצות",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("chilag", [33], "יישומי לכסון"),
                    _v("malek", [29], "תרגול חזקות מטריצה ובדיקת דמיון דרך לכסון"),
                ],
                "theory_md": (
                    "### חזקות מטריצה ודמיון באמצעות לכסון\n"
                    "אם $A = PDP^{-1}$ עם $D = \\text{diag}(\\lambda_1,\\dots,\\lambda_n)$, אז לכל $k \\in \\mathbb{N}$:\n"
                    "$$A^k = P D^k P^{-1} = P\\,\\text{diag}(\\lambda_1^k,\\dots,\\lambda_n^k)\\,P^{-1}$$\n"
                    "- **דמיון של מטריצות לכסינות:** שתי מטריצות לכסינות מעל $\\mathbb{F}$ דומות $\\iff$ יש להן אותו פולינום אופייני!"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** עבור $A = \\begin{pmatrix} 4 & 1 \\\\ 2 & 3 \\end{pmatrix}$ מ-U1, חשב את $A^n$.\n\n"
                    "$P = \\begin{pmatrix} 1 & 1 \\\\ 1 & -2 \\end{pmatrix}$, $P^{-1} = \\frac{1}{3}\\begin{pmatrix} 2 & 1 \\\\ 1 & -1 \\end{pmatrix}$, $D = \\begin{pmatrix} 5 & 0 \\\\ 0 & 2 \\end{pmatrix}$.\n"
                    "$$A^n = \\frac{1}{3}\\begin{pmatrix} 1 & 1 \\\\ 1 & -2 \\end{pmatrix}\\begin{pmatrix} 5^n & 0 \\\\ 0 & 2^n \\end{pmatrix}\\begin{pmatrix} 2 & 1 \\\\ 1 & -1 \\end{pmatrix} = \\frac{1}{3}\\begin{pmatrix} 2\\cdot 5^n + 2^n & 5^n - 2^n \\\\ 2\\cdot 5^n - 2^{n+1} & 5^n + 2^{n+1} \\end{pmatrix}$$"
                ),
            },
            {
                "id": "ALG-07-U4",
                "order_index": 4,
                "title": "[השלמת פער] משפט קיילי-המילטון ויישומיו לחישוב A⁻¹ ו-A^k",
                "estimated_minutes": 50,
                "checkpoint_type": "gap_filler",
                "video_resources_json": [
                    _v("chilag", [34, 35], "הרצאות #34-35 — משפט קיילי-המילטון (חסר אצל מאלק ויקותיאלי!)")
                ],
                "theory_md": (
                    "### משפט קיילי-המילטון (Cayley-Hamilton)\n"
                    "**המשפט:** כל מטריצה ריבועית $A \\in M_n(\\mathbb{F})$ מאפסת את הפולינום האופייני שלה: $p_A(A) = 0$.\n\n"
                    "⚠️ **זהירות ממלכודת קלאסית:** אסור \"להציב\" $A$ בתוך $\\det(\\lambda I - A)$! יש לפתח תחילה את הפולינום $p_A(\\lambda) = \\lambda^n + c_{n-1}\\lambda^{n-1} + \\dots + c_0$ ורק אז להחליף $\\lambda \\mapsto A$ ו-$c_0 \\mapsto c_0 I_n$.\n"
                    "- **חישוב $A^{-1}$:** אם $c_0 = (-1)^n\\det(A) \\neq 0$, אז $A^{-1} = -\\frac{1}{c_0}(A^{n-1} + c_{n-1}A^{n-2} + \\dots + c_1 I)$.\n"
                    "- **צמצום חזקות גבוהות:** מחלקים $x^k = q(x)p_A(x) + r(x)$ עם $\\deg r < n$, ומקבלים $A^k = r(A)$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה (רמת מבחן טכניון):** נתונה $A = \\begin{pmatrix} 1 & 2 \\\\ 3 & 4 \\end{pmatrix}$. חשב את $A^{-1}$ ואת $A^4$ באמצעות קיילי-המילטון בלבד.\n\n"
                    "1. $p_A(\\lambda) = \\lambda^2 - 5\\lambda - 2$, לכן $A^2 - 5A - 2I = 0 \\implies A^2 = 5A + 2I$.\n"
                    "2. להופכית: $A(A - 5I) = 2I \\implies A^{-1} = \\frac{1}{2}(A - 5I) = \\frac{1}{2}\\begin{pmatrix} -4 & 2 \\\\ 3 & -1 \\end{pmatrix}$.\n"
                    "3. ל-$A^4$: $A^4 = (A^2)^2 = (5A+2I)^2 = 25A^2 + 20A + 4I = 25(5A+2I) + 20A + 4I = 145A + 54I = \\begin{pmatrix} 199 & 290 \\\\ 435 & 634 \\end{pmatrix}$."
                ),
            },
        ],
    },
]
