"""Course 2: 01040012 Calculus 1t (CALC-01..10) — Censor & Marmor verified order."""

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
        "id": "CALC-01",
        "course_id": "01040012",
        "order_index": 1,
        "title_he": "המספרים הממשיים, חסמים ופונקציות",
        "title_en": "Real Numbers, Bounds (Sup/Inf), and Functions",
        "core_topics_he": (
            "אי-שוויונים וערך מוחלט, חסם עליון/תחתון (sup/inf), אקסיומת השלמות, "
            "פונקציה חסומה, חח\"ע, על, הרכבה, פונקציה הפוכה ופונקציות אלמנטריות."
        ),
        "estimated_hours": 7.0,
        "recommended_week": 1,
        "video_mapping_json": {
            "censor": {"playlist_id": "PLF11B3F0849F4A503", "videos": [1, 2, 3, 4, 5], "notes": "04 פונקציה חסומה; 05 חח\"ע/על/הפיכות"},
            "marmor": {"playlist_id": "PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl", "videos": [1, 2, 3, 4, 5], "notes": "05 חח\"ע/על/הפיכות"},
        },
        "book_mapping_json": {"notes": "תואם ישירות ל-BRG-01 ו-BRG-02"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CALC-01-U1",
                "order_index": 1,
                "title": "אקסיומות R, ערך מוחלט ואי-שוויונים",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [1, 2], "ממשיים וערך מוחלט"), _v("marmor", [1, 2], "תרגול אי-שוויונים וערך מוחלט")],
                "theory_md": (
                    "### שדה המספרים הממשיים וערך מוחלט\n"
                    "$\\mathbb{R}$ הוא שדה סדור ושלם. סביבת $\\delta$ של $a$ היא $(a-\\delta, a+\\delta) = \\{x : |x-a| < \\delta\\}$.\n"
                    "- תכונת ארכימדס: לכל $x \\in \\mathbb{R}$ קיים $n \\in \\mathbb{N}$ כך ש-$n > x$.\n"
                    "- צפיפות $\\mathbb{Q}$ ו-$\\mathbb{R}\\setminus\\mathbb{Q}$ ב-$\\mathbb{R}$: בין כל שני ממשיים שונים יש רציונלי ואי-רציונלי."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מצא את כל $x \\in \\mathbb{R}$ המקיימים $|2x - 3| < |x + 1|$.\n\n"
                    "נעלה בריבוע (שני האגפים אי-שליליים): $(2x-3)^2 < (x+1)^2 \\iff 4x^2 - 12x + 9 < x^2 + 2x + 1 \\iff 3x^2 - 14x + 8 < 0 \\iff (3x-2)(x-4) < 0 \\iff x \\in \\left(\\frac{2}{3}, 4\\right)$."
                ),
            },
            {
                "id": "CALC-01-U2",
                "order_index": 2,
                "title": "חסמים, סופרימום (sup), אינפימום (inf) ואקסיומת השלמות",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [3, 4], "חסמים, סופרימום, אינפימום ופונקציה חסומה"), _v("marmor", [3, 4], "תרגול הוכחות sup/inf")],
                "theory_md": (
                    "### סופרימום ואינפימום\n"
                    "**אקסיומת השלמות:** לכל קבוצה לא ריקה $A \\subseteq \\mathbb{R}$ החסומה מלעיל קיים חסם עליון מינימלי $M = \\sup A$.\n"
                    "- **אפיון $\\varepsilon$ של $\\sup A$:** $M = \\sup A \\iff$ (1) $\\forall a \\in A,\\; a \\le M$, וגם (2) $\\forall \\varepsilon > 0\\; \\exists a \\in A,\\; M - \\varepsilon < a$.\n"
                    "- **הבדל ממקסימום:** $\\max A$ קיים רק אם $\\sup A \\in A$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** הוכח כי עבור $A = \\left\\{1 - \\frac{1}{n} : n \\in \\mathbb{N}\\right\\}$, מתקיים $\\sup A = 1$ ואין מקסימום.\n\n"
                    "1. לכל $n \\ge 1$, $1 - \\frac{1}{n} < 1$, לכן $1$ חסם מלעיל (ו-$1 \\notin A$ לכן אין מקסימום).\n"
                    "2. לכל $\\varepsilon > 0$, מתכונת ארכימדס קיים $n \\in \\mathbb{N}$ כך ש-$n > \\frac{1}{\\varepsilon} \\implies \\frac{1}{n} < \\varepsilon \\implies 1 - \\varepsilon < 1 - \\frac{1}{n} \\in A$. לכן $\\sup A = 1$. $\\blacksquare$"
                ),
            },
            {
                "id": "CALC-01-U3",
                "order_index": 3,
                "title": "פונקציות: מונוטוניות, חסימות, חח\"ע, על והפיכות",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [4, 5], "פונקציות, חח\"ע, על והפיכות"), _v("marmor", [5], "תרגול פונקציות הפוכות ומונוטוניות")],
                "theory_md": (
                    "### תכונות יסוד של פונקציות ממשיות\n"
                    "- פונקציה $f: D \\to \\mathbb{R}$ **חסומה** אם $\\exists M > 0\\; \\forall x \\in D,\\; |f(x)| \\le M$.\n"
                    "- **מונוטוניות ממש גוררת חח\"ע:** אם $f$ עולה ממש (או יורדת ממש), אז היא חח\"ע והפיכה על תמונתה, והופכיתה מונוטונית מאותו סוג.\n"
                    "- פונקציה זוגית ($f(-x)=f(x)$) ואי-זוגית ($f(-x)=-f(x)$); כל פונקציה על תחום סימטרי מתפרקת יחידה לסכום זוגית ואי-זוגית."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** הוכח כי $f(x) = e^x - e^{-x}$ ($2\\sinh x$) הפיכה מ-$\\mathbb{R}$ ל-$\\mathbb{R}$ ומצא את $f^{-1}(y)$.\n\n"
                    "1. $e^x$ עולה ממש ו-$-e^{-x}$ עולה ממש ← סכומן עולה ממש ← חח\"ע.\n"
                    "2. נפתור $y = e^x - e^{-x}$: נציב $t = e^x > 0 \\implies t^2 - yt - 1 = 0 \\implies t = \\frac{y + \\sqrt{y^2+4}}{2}$ (השורש החיובי היחיד!).\n"
                    "3. לכן $f^{-1}(y) = \\ln\\left(\\frac{y + \\sqrt{y^2+4}}{2}\\right)$ מוגדר לכל $y \\in \\mathbb{R}$, ולכן $f$ גם על."
                ),
            },
        ],
    },
    {
        "id": "CALC-02",
        "course_id": "01040012",
        "order_index": 2,
        "title_he": "גבול של פונקציה (סדר צנזור-מרמור: לפני סדרות!)",
        "title_en": "Limits of Functions (ε-δ, Before Sequences)",
        "core_topics_he": (
            "הגדרת הגבול לפי קושי (ε-δ), יחידות הגבול, אריתמטיקה של גבולות, כלל הסנדוויץ', "
            "גבולות חד-צדדיים ובאינסוף, גבולות מיוחדים (sin(x)/x), פונקציות מונוטוניות וחסומות."
        ),
        "estimated_hours": 11.0,
        "recommended_week": 2,
        "video_mapping_json": {
            "censor": {"playlist_id": "PLF11B3F0849F4A503", "videos": [6, 7, 8, 9, 10, 11, 12, 13], "notes": "06 הגדרת ε-δ; 07-12 חישובים וסנדוויץ'; 13 מונוטונית וחסומה + sup/inf"},
            "marmor": {"playlist_id": "PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl", "videos": [6, 7, 8, 9, 10, 11, 12], "notes": "06 ε-δ; 11-12 חסמים וסופרימום בגבולות"},
        },
        "book_mapping_json": {"pedagogical_note": "בחדו\"א 1ת' גבול פונקציה נלמד לפני סדרות"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CALC-02-U1",
                "order_index": 1,
                "title": "הגדרת הגבול לפי קושי (ε-δ), יחידות וחסומות מקומית",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [6, 7], "הגדרת ε-δ, דוגמאות ויחידות הגבול"), _v("marmor", [6, 7], "תרגול הוכחות גבול לפי ε-δ")],
                "theory_md": (
                    "### הגדרת קושי לגבול פונקציה\n"
                    "$\\lim_{x\\to x_0} f(x) = L$ אם ורק אם:\n"
                    "$$\\forall \\varepsilon > 0\\; \\exists \\delta > 0\\; \\forall x \\in D,\\; \\big(0 < |x - x_0| < \\delta \\implies |f(x) - L| < \\varepsilon\\big)$$\n"
                    "- ערך הפונקציה ב-$x_0$ עצמה אינו משפיע כלל על הגבול ($0 < |x-x_0|$).\n"
                    "- **חסימות מקומית:** אם קיים גבול סופי ב-$x_0$, הפונקציה חסומה בסביבה מנוקבת של $x_0$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** הוכח לפי הגדרה כי $\\lim_{x\\to 3} x^2 = 9$.\n\n"
                    "יהי $\\varepsilon > 0$. נדרוש תחילה $\\delta \\le 1$, ואז $|x-3| < 1 \\implies 2 < x < 4 \\implies |x+3| < 7$.\n"
                    "לכן $|x^2 - 9| = |x-3||x+3| < 7|x-3|$. נבחר $\\delta = \\min\\left(1, \\frac{\\varepsilon}{7}\\right)$.\n"
                    "אז לכל $0 < |x-3| < \\delta$: $|x^2 - 9| < 7 \\cdot \\frac{\\varepsilon}{7} = \\varepsilon$. $\\blacksquare$"
                ),
            },
            {
                "id": "CALC-02-U2",
                "order_index": 2,
                "title": "אריתמטיקה של גבולות, כלל הסנדוויץ' וגבול sin(x)/x",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [8, 9, 10], "אריתמטיקה, סנדוויץ' וגבולות טריגונומטריים"), _v("marmor", [8, 9], "תרגול חישובי גבולות וסנדוויץ'")],
                "theory_md": (
                    "### כללי חישוב וכלל הסנדוויץ'\n"
                    "- **אריתמטיקה:** אם הגבולות הסופיים של $f, g$ קיימים, אז גבול הסכום/מכפלה/מנה (כשהמכנה $\\neq 0$) שווה לסכום/מכפלה/מנת הגבולות.\n"
                    "- **אפסה כפול חסומה:** אם $\\lim f(x) = 0$ ו-$g$ חסומה בסביבת $x_0$, אז $\\lim f(x)g(x) = 0$.\n"
                    "- **הגבול הטריגונומטרי היסודי:** $\\lim_{x\\to 0} \\frac{\\sin x}{x} = 1$, וממנו $\\lim_{x\\to 0} \\frac{1 - \\cos x}{x^2} = \\frac{1}{2}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב את $\\lim_{x\\to 0} \\frac{1 - \\cos(3x)}{x\\sin(2x)}$.\n\n"
                    "נכפול ונחלק בצמוד/בגורמים מתאימים:\n"
                    "$$\\frac{1 - \\cos(3x)}{x\\sin(2x)} = \\frac{1 - \\cos(3x)}{(3x)^2} \\cdot \\frac{2x}{\\sin(2x)} \\cdot \\frac{9x^2}{2x^2} \\xrightarrow{x\\to 0} \\frac{1}{2} \\cdot 1 \\cdot \\frac{9}{2} = \\frac{9}{4}$$"
                ),
            },
            {
                "id": "CALC-02-U3",
                "order_index": 3,
                "title": "גבולות חד-צדדיים, גבולות באינסוף ואינסופיים",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [11, 12], "גבולות חד-צדדיים, באינסוף וגבולות אינסופיים"), _v("marmor", [10], "תרגול גבולות באינסוף ואי-קיום גבול")],
                "theory_md": (
                    "### הרחבות מושג הגבול\n"
                    "- גבול דו-צדדי קיים ושווה ל-$L$ $\\iff$ הגבול הימני ($x\\to x_0^+$) והשמאלי ($x\\to x_0^-$) קיימים ושווים ל-$L$.\n"
                    "- **גבול באינסוף:** $\\lim_{x\\to\\infty} f(x) = L \\iff \\forall\\varepsilon>0\\;\\exists M\\;\\forall x>M,\\; |f(x)-L|<\\varepsilon$.\n"
                    "- מצבים בלתי מוגדרים ($\\frac{0}{0}, \\frac{\\infty}{\\infty}, \\infty-\\infty, 0\\cdot\\infty, 1^\\infty$) דורשים מניפולציה אלגברית (כפל בצמוד, חלוקה בחזקה הגבוהה)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב $\\lim_{x\\to\\infty} (\\sqrt{x^2 + 4x} - x)$.\n\n"
                    "נכפול ונחלק בצמוד:\n"
                    "$$\\sqrt{x^2+4x} - x = \\frac{(x^2+4x)-x^2}{\\sqrt{x^2+4x}+x} = \\frac{4x}{x\\left(\\sqrt{1+\\frac{4}{x}}+1\\right)} = \\frac{4}{\\sqrt{1+\\frac{4}{x}}+1} \\xrightarrow{x\\to\\infty} \\frac{4}{2} = 2$$"
                ),
            },
            {
                "id": "CALC-02-U4",
                "order_index": 4,
                "title": "גבולות של פונקציות מונוטוניות וחסומות (+ sup/inf)",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [13], "הרצאה #13 — מונוטונית וחסומה, קשר ל-sup/inf"), _v("marmor", [11, 12], "תרגולים #11-12 — חסמים וסופרימום בגבולות")],
                "theory_md": (
                    "### משפט ההתכנסות המונוטונית לפונקציות\n"
                    "תהי $f$ עולה על $(a, b)$ וחסומה מלעיל. אז הגבול השמאלי ב-$b$ קיים וסופי, ושווה ל:\n"
                    "$$\\lim_{x\\to b^-} f(x) = \\sup_{x \\in (a,b)} f(x)$$\n"
                    "באופן דומה לפונקציה יורדת וחסומה מלרע (עם $\\inf$), וכן בגבול $x \\to \\infty$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** תהי $f: [0,\\infty) \\to \\mathbb{R}$ מונוטונית עולה כך ש-$\\forall x \\ge 0,\\; f(x) \\le 5$. הוכח כי $\\lim_{x\\to\\infty} f(x)$ קיים וסופי.\n\n"
                    "הקבוצה $S = \\{f(x) : x \\ge 0\\}$ לא ריקה וחסומה מלעיל ע\"י $5$, לכן קיים $L = \\sup S \\le 5$.\n"
                    "לכל $\\varepsilon > 0$ קיים $x_0 \\ge 0$ כך ש-$L - \\varepsilon < f(x_0) \\le L$. ממונוטוניות, לכל $x > x_0$: $L - \\varepsilon < f(x_0) \\le f(x) \\le L < L+\\varepsilon$, ולכן $\\lim_{x\\to\\infty} f(x) = L$. $\\blacksquare$"
                ),
            },
        ],
    },
    {
        "id": "CALC-03",
        "course_id": "01040012",
        "order_index": 3,
        "title_he": "סדרות, תת-סדרות, קריטריון קושי וטעימת טורים",
        "title_en": "Sequences, Subsequences, Cauchy Criterion & Intro to Series",
        "core_topics_he": (
            "הגדרת גבול סדרה, אריתמטיקה וסנדוויץ', המספר e, סדרות מונוטוניות, הלמה של קנטור, "
            "תת-סדרות ומשפט בולצאנו-ויירשטראס, קריטריון קושי, משפט היינה ומבוא לטורים (הרצאה #22)."
        ),
        "estimated_hours": 11.0,
        "recommended_week": 4,
        "video_mapping_json": {
            "censor": {"playlist_id": "PLF11B3F0849F4A503", "videos": [14, 15, 16, 17, 18, 19, 20, 21, 22], "notes": "14 הגדרת גבול סדרה; 15-19 אריתמטיקה/e; 20 קנטור ובולצאנו-ויירשטראס; 21 קושי; 22 טורים בקטנה"},
            "marmor": {"playlist_id": "PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl", "videos": [13, 14, 15, 16, 17, 18], "notes": "13-17 סדרות; 18 תת-סדרות ומשפט היינה"},
        },
        "book_mapping_json": {},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CALC-03-U1",
                "order_index": 1,
                "title": "גבול סדרה, אריתמטיקה, סנדוויץ' והגדרת המספר e",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [14, 15, 16, 17], "גבול סדרה, אריתמטיקה והמספר e"), _v("marmor", [13, 14, 15], "תרגול גבולות סדרות ו-e")],
                "theory_md": (
                    "### סדרות מתכנסות והמספר $e$\n"
                    "$\\lim_{n\\to\\infty} a_n = L \\iff \\forall\\varepsilon>0\\;\\exists N\\;\\forall n>N,\\; |a_n - L| < \\varepsilon$.\n"
                    "- כל סדרה מתכנסת היא חסומה.\n"
                    "- **המספר $e$:** הסדרה $a_n = \\left(1 + \\frac{1}{n}\\right)^n$ עולה ממש וחסומה מלעיל (ע\"י 3), וגבולה הוא $e \\approx 2.71828$.\n"
                    "- **כלל חשוב:** אם $b_n \\to \\pm\\infty$, אז $\\left(1 + \\frac{1}{b_n}\\right)^{b_n} \\to e$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב $\\lim_{n\\to\\infty} \\left(\\frac{n+3}{n-1}\\right)^{2n+5}$.\n\n"
                    "$$\\left(1 + \\frac{4}{n-1}\\right)^{2n+5} = \\left[\\left(1 + \\frac{1}{(n-1)/4}\\right)^{\\frac{n-1}{4}}\\right]^{\\frac{4(2n+5)}{n-1}} \\xrightarrow{n\\to\\infty} e^8$$"
                ),
            },
            {
                "id": "CALC-03-U2",
                "order_index": 2,
                "title": "סדרות מונוטוניות, רקורסיביות ומבחן המנה לסדרות",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [18, 19], "סדרות מונוטוניות, רקורסיביות ומבחן המנה"), _v("marmor", [16, 17], "תרגול סדרות רקורסיביות")],
                "theory_md": (
                    "### אסטרטגיית 3 השלבים לסדרות רקורסיביות\n"
                    "עבור $a_{n+1} = f(a_n)$:\n"
                    "1. **ניחוש הגבול:** פותרים $L = f(L)$ (רק כטיוטה — אסור להניח שהגבול קיים!).\n"
                    "2. **הוכחת חסימות ומונוטוניות באינדוקציה:** מסיקים ש-$\\lim a_n = L$ קיים וסופי.\n"
                    "3. **מעבר לגבול:** כעת מותר להשאיף $n\\to\\infty$ ב-$a_{n+1} = f(a_n)$ ולבחור את הפתרון העקבי עם החסם."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** $a_1 = 1$, $a_{n+1} = \\sqrt{2 + a_n}$. הוכח שהסדרה מתכנסת ומצא גבולה.\n\n"
                    "1. **חסימות ($a_n < 2$):** $a_1 = 1 < 2$; אם $a_k < 2$ אז $a_{k+1} = \\sqrt{2+a_k} < \\sqrt{4} = 2$.\n"
                    "2. **עלייה:** $a_{n+1} - a_n = \\frac{2 + a_n - a_n^2}{\\sqrt{2+a_n}+a_n} = \\frac{(2-a_n)(1+a_n)}{\\sqrt{2+a_n}+a_n} > 0$ (כי $0 < a_n < 2$).\n"
                    "3. **גבול:** קיים $L \\in [1,2]$ המקיים $L = \\sqrt{2+L} \\implies L^2 - L - 2 = 0 \\implies L = 2$."
                ),
            },
            {
                "id": "CALC-03-U3",
                "order_index": 3,
                "title": "למת קנטור, תת-סדרות, בולצאנו-ויירשטראס, קושי והיינה",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [20, 21], "קנטור, תת-סדרות, בולצאנו-ויירשטראס וקריטריון קושי"), _v("marmor", [18], "תת-סדרות ומשפט היינה")],
                "theory_md": (
                    "### משפטי השלמות הגדולים של $\\mathbb{R}$\n"
                    "- **למת קנטור:** לכל סדרת קטעים סגורים ומכונסים שאורכם שואף ל-0 קיימת נקודה משותפת יחידה.\n"
                    "- **משפט בולצאנו-ויירשטראס:** לכל סדרה חסומה קיימת תת-סדרה מתכנסת.\n"
                    "- **קריטריון קושי:** סדרה מתכנסת ב-$\\mathbb{R}$ $\\iff$ היא סדרת קושי ($\\forall\\varepsilon>0\\;\\exists N\\;\\forall m,n>N,\\; |a_n-a_m|<\\varepsilon$).\n"
                    "- **משפט היינה:** $\\lim_{x\\to x_0} f(x) = L \\iff$ לכל סדרה $x_n \\to x_0$ ($x_n \\neq x_0$) מתקיים $f(x_n) \\to L$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה (היינה):** הוכח שאין גבול ל-$f(x) = \\sin\\left(\\frac{1}{x}\\right)$ ב-$x \\to 0$.\n\n"
                    "נבחר שתי סדרות השואפות ל-0: $x_n = \\frac{1}{2\\pi n} \\to 0$ (כאן $f(x_n) = 0 \\to 0$) ו-$y_n = \\frac{1}{\\frac{\\pi}{2} + 2\\pi n} \\to 0$ (כאן $f(y_n) = 1 \\to 1$). מאחר שהגבולות שונים, לפי היינה הגבול אינו קיים."
                ),
            },
            {
                "id": "CALC-03-U4",
                "order_index": 4,
                "title": "מבוא לטורים (\"טורים בקטנה\" — סכומים חלקיים וטור הנדסי)",
                "estimated_minutes": 35,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [22], "הרצאה #22 — מבוא לטורים, סכומים חלקיים וטור הנדסי")],
                "theory_md": (
                    "### טעימת טורים לפני רציפות ונגזרת\n"
                    "טור אינסופי $\\sum_{n=1}^\\infty a_n$ מוגדר כגבול סדרת הסכומים החלקיים $S_N = \\sum_{n=1}^N a_n$.\n"
                    "- **הטור ההנדסי:** $\\sum_{n=0}^\\infty q^n = \\frac{1}{1-q}$ אם ורק אם $|q| < 1$.\n"
                    "- **טור טלסקופי:** סכום חלקי המצטמצם לאיברים ראשונים ואחרונים."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב את סכום הטור $\\sum_{n=1}^\\infty \\frac{1}{n(n+1)}$.\n\n"
                    "נפרק: $\\frac{1}{n(n+1)} = \\frac{1}{n} - \\frac{1}{n+1}$. הסכום החלקי הוא $S_N = 1 - \\frac{1}{N+1} \\xrightarrow{N\\to\\infty} 1$."
                ),
            },
        ],
    },
    {
        "id": "CALC-04",
        "course_id": "01040012",
        "order_index": 4,
        "title_he": "רציפות של פונקציות ורציפות במידה שווה",
        "title_en": "Continuity and Uniform Continuity",
        "core_topics_he": (
            "הגדרת רציפות, מיון נקודות אי-רציפות (סליקה/קפיצה/עיקרית), פונקציית דיריכלה, רציפות לפי היינה, "
            "משפט ערך הביניים (ובולצאנו), משפטי ויירשטראס א'+ב' ורציפות במידה שווה (צנזור #46 + פער תרגול)."
        ),
        "estimated_hours": 8.0,
        "recommended_week": 5,
        "video_mapping_json": {
            "censor": {"playlist_id": "PLF11B3F0849F4A503", "videos": [23, 24, 25, 26, 46], "notes": "23-24 הגדרות ומיון; 25-26 ערך הביניים וויירשטראס; 46 (העשרה): רציפות במ\"ש"},
            "marmor": {"playlist_id": "PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl", "videos": [19, 20, 21, 22], "notes": "20 היינה לרציפות; 21-22 ערך הביניים וויירשטראס (ללא תרגול ייעודי לרציפות במ\"ש)"},
        },
        "book_mapping_json": {},
        "has_gap_filler": True,
        "gap_notes": "רציפות במידה שווה מופיעה כהרצאת העשרה אצל צנזור (#46) ואין לה תרגול ייעודי אצל מרמור; הושלמה ב-CALC-04-U4 + בנק תרגול.",
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CALC-04-U1",
                "order_index": 1,
                "title": "רציפות בנקודה, מיון אי-רציפות, דיריכלה והיינה",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [23, 24], "רציפות, מיון אי-רציפות ודיריכלה"), _v("marmor", [19, 20], "מיון אי-רציפות ומשפט היינה לרציפות")],
                "theory_md": (
                    "### רציפות ומיון נקודות אי-רציפות\n"
                    "$f$ רציפה ב-$x_0$ אם $\\lim_{x\\to x_0} f(x) = f(x_0)$.\n"
                    "1. **אי-רציפות סליקה:** הגבול הסופי $\\lim_{x\\to x_0} f(x)$ קיים אך שונה מ-$f(x_0)$ (או $f(x_0)$ לא מוגדר).\n"
                    "2. **אי-רציפות ממין ראשון (קפיצה):** הגבולות החד-צדדיים סופיים אך שונים.\n"
                    "3. **אי-רציפות ממין שני (עיקרית):** לפחות אחד מהגבולות החד-צדדיים אינו קיים או אינסופי."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מיין את נקודות אי-הרציפות של $f(x) = \\frac{\\sin x}{x}$ ב-$x=0$ ושל $g(x) = \\frac{|x|}{x}$ ב-$x=0$.\n\n"
                    "- ל-$f$: $\\lim_{x\\to 0}\\frac{\\sin x}{x}=1$ סופי אך $0 \\notin D_f$ ← **סליקה**.\n"
                    "- ל-$g$: גבול ימני $1$, גבול שמאלי $-1$ ← **קפיצה (מין ראשון)**."
                ),
            },
            {
                "id": "CALC-04-U2",
                "order_index": 2,
                "title": "משפט ערך הביניים (IVT), בולצאנו והוכחת קיום פתרונות",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [25], "משפט ערך הביניים והוכחתו"), _v("marmor", [21], "יישומי ערך הביניים ונקודות שבת")],
                "theory_md": (
                    "### משפט ערך הביניים\n"
                    "תהי $f$ רציפה בקטע סגור $[a,b]$. אז לכל $y$ בין $f(a)$ ל-$f(b)$ קיימת $c \\in [a,b]$ כך ש-$f(c) = y$.\n"
                    "- **טריק מבחנים קלאסי:** כדי להוכיח שקיימת $c$ כך ש-$f(c) = g(c)$, מגדירים $h(x) = f(x) - g(x)$ ומראים החלפת סימן בקצוות."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** תהי $f:[0,1] \\to [0,1]$ רציפה. הוכח שקיימת נקודת שבת $c \\in [0,1]$ המקיימת $f(c) = c$.\n\n"
                    "נגדיר $h(x) = f(x) - x$ (רציפה ב-$[0,1]$). $h(0) = f(0) \\ge 0$ ו-$h(1) = f(1) - 1 \\le 0$.\n"
                    "אם אחד הקצוות הוא 0 סיימנו; אחרת מערך הביניים קיימת $c \\in (0,1)$ עם $h(c) = 0 \\implies f(c) = c$. $\\blacksquare$"
                ),
            },
            {
                "id": "CALC-04-U3",
                "order_index": 3,
                "title": "משפטי ויירשטראס א' ו-ב' (חסימות ומקסימום/מינימום)",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [26], "משפטי ויירשטראס א'+ב'"), _v("marmor", [22], "תרגול ויירשטראס והוכחות חסימות")],
                "theory_md": (
                    "### משפטי ויירשטראס על קטע סגור $[a,b]$\n"
                    "- **ויירשטראס א':** פונקציה רציפה ב-$[a,b]$ היא **חסומה** ב-$[a,b]$.\n"
                    "- **ויירשטראס ב':** פונקציה רציפה ב-$[a,b]$ **מקבלת מקסימום ומינימום** ב-$[a,b]$.\n"
                    "- שתי דרישות חיוניות: הקטע **סגור וחסום** (קומפקטי), והפונקציה **רציפה בכל נקודה**."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** תהי $f:[0,\\infty) \\to \\mathbb{R}$ רציפה כך ש-$\\lim_{x\\to\\infty} f(x) = 0$ ו-$f(x) > 0$ לכל $x$. הוכח ש-$f$ מקבלת מקסימום ב-$[0,\\infty)$.\n\n"
                    "עבור $\\varepsilon = f(0) > 0$, קיים $M > 0$ כך שלכל $x > M$, $f(x) < f(0)$. ב-$[0,M]$ הרציפה $f$ מקבלת מקסימום ב-$c \\in [0,M]$ (ויירשטראס ב'), ו-$f(c) \\ge f(0) > f(x)$ לכל $x > M$. לכן $c$ מקסימום גלובלי."
                ),
            },
            {
                "id": "CALC-04-U4",
                "order_index": 4,
                "title": "[השלמת פער + העשרה #46] רציפות במידה שווה ומשפט קנטור",
                "estimated_minutes": 50,
                "checkpoint_type": "gap_filler",
                "video_resources_json": [_v("censor", [46], "הרצאת העשרה #46 — רציפות במידה שווה ומשפט קנטור")],
                "theory_md": (
                    "### רציפות במידה שווה (רבמ\"ש)\n"
                    "$f$ רציפה במ\"ש ב-$I$ אם $\\forall\\varepsilon>0\\;\\exists\\delta>0\\;\\forall x,y\\in I,\\; (|x-y|<\\delta \\implies |f(x)-f(y)|<\\varepsilon)$ (כאן $\\delta$ **אינו תלוי** ב-$x$!).\n"
                    "- **משפט קנטור:** כל פונקציה רציפה על קטע סגור $[a,b]$ היא רציפה במ\"ש.\n"
                    "- **תנאי שימושי בקטע פתוח $(a,b)$:** $f$ רציפה ב-$(a,b)$ היא רציפה במ\"ש $\\iff$ הגבולות החד-צדדיים $\\lim_{x\\to a^+} f(x)$ ו-$\\lim_{x\\to b^-} f(x)$ קיימים וסופיים.\n"
                    "- **שלילה בסדרות:** אם קיימות $x_n, y_n \\in I$ עם $|x_n - y_n| \\to 0$ אך $|f(x_n)-f(y_n)| \\not\\to 0$, אז $f$ **אינה** רבמ\"ש."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** הוכח ש-$f(x) = x^2$ אינה רציפה במ\"ש ב-$\\mathbb{R}$, אך $g(x) = \\sqrt{x}$ כן רציפה במ\"ש ב-$[0,\\infty)$.\n\n"
                    "1. ל-$x^2$: נבחר $x_n = n + \\frac{1}{n},\\; y_n = n$. אז $|x_n-y_n| = \\frac{1}{n} \\to 0$, אך $|x_n^2 - y_n^2| = 2 + \\frac{1}{n^2} \\ge 2 \\not\\to 0$ ← לא רבמ\"ש.\n"
                    "2. ל-$\\sqrt{x}$: לכל $x,y \\ge 0$, $|\\sqrt{x}-\\sqrt{y}| \\le \\sqrt{|x-y|}$ (נבדוק בהעלאה בריבוע). לכל $\\varepsilon>0$ נבחר $\\delta = \\varepsilon^2$ ונקבל $|\\sqrt{x}-\\sqrt{y}| < \\varepsilon$. $\\blacksquare$"
                ),
            },
        ],
    },
    {
        "id": "CALC-05",
        "course_id": "01040012",
        "order_index": 5,
        "title_he": "חשבון דיפרנציאלי ומשפטי הערך הממוצע",
        "title_en": "Differential Calculus, Mean Value Theorems & L'Hopital",
        "core_topics_he": (
            "הגדרת הנגזרת, גזירות גוררת רציפות, כללי גזירה (שרשרת, הופכית, לוגריתמית), נקודות קיצון, "
            "פרמה, רול, לגראנז', כלל לופיטל; העשרה #37 (משפט קושי, עקומים פרמטריים והוכחות לופיטל/טיילור)."
        ),
        "estimated_hours": 11.0,
        "recommended_week": 6,
        "video_mapping_json": {
            "censor": {"playlist_id": "PLF11B3F0849F4A503", "videos": [27, 28, 29, 30, 31, 32, 37], "notes": "27-32 נגזרת עד לופיטל; 37 (העשרה): קושי, פרמטריים, הוכחות לופיטל וטיילור"},
            "marmor": {"playlist_id": "PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl", "videos": [23, 24, 25, 26, 27, 28], "notes": "23 נגזרת, 24 כללי גזירה, 25-27 פרמה/רול/לגראנז', 28 לופיטל"},
        },
        "book_mapping_json": {},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CALC-05-U1",
                "order_index": 1,
                "title": "הגדרת הנגזרת, כללי גזירה, כלל השרשרת ונגזרת פונקציה הפוכה",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [27, 28], "הגדרת הנגזרת וכללי גזירה"), _v("marmor", [23, 24], "תרגול גזירה לפי הגדרה וכללים")],
                "theory_md": (
                    "### נגזרת וכללי גזירה\n"
                    "$f'(x_0) = \\lim_{h\\to 0}\\frac{f(x_0+h)-f(x_0)}{h}$. גזירות ב-$x_0$ גוררת רציפות ב-$x_0$ (ההיפך אינו נכון, למשל $|x|$ ב-0).\n"
                    "- **כלל השרשרת:** $(f(g(x)))' = f'(g(x))g'(x)$.\n"
                    "- **נגזרת הופכית:** אם $y_0 = f(x_0)$ ו-$f'(x_0) \\neq 0$, אז $(f^{-1})'(y_0) = \\frac{1}{f'(x_0)}$.\n"
                    "- **גזירה לוגריתמית:** עבור $u(x)^{v(x)} = e^{v(x)\\ln u(x)}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מצא את הנגזרת של $f(x) = \\arctan(x)$ מתוך נוסחת הנגזרת ההפוכה.\n\n"
                    "עבור $y = \\arctan x \\iff x = \\tan y$, $(\\tan y)' = \\frac{1}{\\cos^2 y} = 1 + \\tan^2 y = 1 + x^2$.\n"
                    "לכן $(\\arctan x)' = \\frac{1}{1 + x^2}$."
                ),
            },
            {
                "id": "CALC-05-U2",
                "order_index": 2,
                "title": "משפטי פרמה, רול ולגראנז' (משפט הערך הממוצע)",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [29, 30, 31], "פרמה, רול, לגראנז' והשלכות (מונוטוניות ואי-שוויונים)"), _v("marmor", [25, 26, 27], "תרגול הוכחות ברול ולגראנז'")],
                "theory_md": (
                    "### שלישיית משפטי הנגזרת המרכזיים\n"
                    "- **פרמה:** אם ל-$f$ קיצון מקומי בנקודה פנימית $c$ ו-$f$ גזירה ב-$c$, אז $f'(c) = 0$.\n"
                    "- **רול:** $f$ רציפה ב-$[a,b]$, גזירה ב-$(a,b)$ ו-$f(a)=f(b) \\implies \\exists c\\in(a,b),\\; f'(c)=0$.\n"
                    "- **לגראנז' (MVT):** $f$ רציפה ב-$[a,b]$ וגזירה ב-$(a,b) \\implies \\exists c\\in(a,b),\\; f'(c) = \\frac{f(b)-f(a)}{b-a}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** הוכח באמצעות לגראנז' כי לכל $x > 0$ מתקיים $\\frac{x}{1+x} < \\ln(1+x) < x$.\n\n"
                    "נפעיל לגראנז' על $f(t) = \\ln(1+t)$ בקטע $[0, x]$: קיימת $c \\in (0,x)$ כך ש-$\\frac{\\ln(1+x) - 0}{x - 0} = \\frac{1}{1+c}$.\n"
                    "מאחר ש-$0 < c < x$, נקבל $\\frac{1}{1+x} < \\frac{1}{1+c} < 1$, ומכפל ב-$x > 0$ נקבל $\\frac{x}{1+x} < \\ln(1+x) < x$. $\\blacksquare$"
                ),
            },
            {
                "id": "CALC-05-U3",
                "order_index": 3,
                "title": "כלל לופיטל (L'Hopital) והעשרה #37 (משפט קושי ועקומים פרמטריים)",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("censor", [32, 37], "32 כלל לופיטל; 37 [העשרה]: משפט קושי, פרמטריים והוכחת לופיטל"),
                    _v("marmor", [28], "תרגול #28 — כלל לופיטל וצורות אי-ודאות"),
                ],
                "theory_md": (
                    "### משפט קושי וכלל לופיטל\n"
                    "- **כלל לופיטל:** בצורות $\\frac{0}{0}$ או $\\frac{\\infty}{\\infty}$, אם $\\lim \\frac{f'(x)}{g'(x)} = L$ (סופי או $\\pm\\infty$), אז $\\lim \\frac{f(x)}{g(x)} = L$.\n"
                    "- ⚠️ **מלכודת קלאסית:** אם $\\lim \\frac{f'}{g'}$ *אינו קיים*, הדבר **אינו** מוכיח שהגבול המקורי לא קיים (למשל $\\frac{x+\\sin x}{x}$ ב-$\\infty$).\n"
                    "- חזקות $1^\\infty, 0^0, \\infty^0$: מעבירים תחילה ל-$e^{g(x)\\ln f(x)}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב $\\lim_{x\\to 0^+} x^x$.\n\n"
                    "נכתוב $x^x = e^{x\\ln x}$. נחשב את המעריך בלופיטל ($\\frac{-\\infty}{\\infty}$):\n"
                    "$$\\lim_{x\\to 0^+} \\frac{\\ln x}{1/x} \\stackrel{L'H}{=} \\lim_{x\\to 0^+} \\frac{1/x}{-1/x^2} = \\lim_{x\\to 0^+}(-x) = 0 \\implies \\lim_{x\\to 0^+} x^x = e^0 = 1$$"
                ),
            },
        ],
    },
    {
        "id": "CALC-06",
        "course_id": "01040012",
        "order_index": 6,
        "title_he": "פולינום ומשפט טיילור, קמירות וחקירת פונקציה",
        "title_en": "Taylor Polynomials, Convexity, and Curve Sketching",
        "core_topics_he": (
            "קירוב ליניארי ופולינום טיילור/מקלורן, שארית לגראנז' ושארית פיאנו, חישוב גבולות והערכות שגיאה בטיילור, "
            "קמירות/קעירות, נקודות פיתול, אסימפטוטות וחקירת פונקציה מלאה [פער תרגול חקירה מושלם]."
        ),
        "estimated_hours": 8.0,
        "recommended_week": 8,
        "video_mapping_json": {
            "censor": {"playlist_id": "PLF11B3F0849F4A503", "videos": [33, 34, 35, 36], "notes": "33-35 פולינום טיילור ושארית לגראנז'; 36 קמירות, פיתול וחקירת פונקציה"},
            "marmor": {"playlist_id": "PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl", "videos": [29, 30], "notes": "29-30 טיילור וגבולות בטיילור (אין תרגול נפרד לחקירת פונקציה)"},
        },
        "book_mapping_json": {},
        "has_gap_filler": True,
        "gap_notes": "לחקירת פונקציה מלאה (צנזור #36) אין יחידת תרגול נפרדת אצל מרמור; הושלמה ב-CALC-06-U3.",
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CALC-06-U1",
                "order_index": 1,
                "title": "פולינום טיילור/מקלורן ושארית לגראנז' (הערכות שגיאה)",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [33, 34], "פולינום טיילור ושארית לגראנז'"), _v("marmor", [29], "תרגול פיתוחי טיילור והערכת שגיאה")],
                "theory_md": (
                    "### משפט טיילור עם שארית לגראנז'\n"
                    "$$f(x) = \\sum_{k=0}^n \\frac{f^{(k)}(x_0)}{k!}(x-x_0)^k + R_n(x), \\qquad R_n(x) = \\frac{f^{(n+1)}(c)}{(n+1)!}(x-x_0)^{n+1}$$\n"
                    "עבור נקודת ביניים $c$ בין $x_0$ ל-$x$.\n"
                    "- פיתוחים חובה בעל-פה סביב $0$: $e^x = 1+x+\\frac{x^2}{2!}+\\dots$, $\\sin x = x-\\frac{x^3}{3!}+\\dots$, $\\cos x = 1-\\frac{x^2}{2!}+\\frac{x^4}{4!}-\\dots$, $\\ln(1+x) = x-\\frac{x^2}{2}+\\frac{x^3}{3}-\\dots$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** קרב את $e^{0.1}$ ע\"י פולינום מקלורן ממעלה 2 וחסום את השגיאה.\n\n"
                    "$P_2(0.1) = 1 + 0.1 + \\frac{0.01}{2} = 1.105$. שארית לגראנז': $|R_2(0.1)| = \\frac{e^c}{6}(0.1)^3$ ל-$c\\in(0,0.1)$.\n"
                    "מאחר ש-$e^{0.1} < 3$, נקבל $|R_2(0.1)| < \\frac{3}{6}\\cdot 10^{-3} = 5\\cdot 10^{-4}$."
                ),
            },
            {
                "id": "CALC-06-U2",
                "order_index": 2,
                "title": "שארית פיאנו וחישוב גבולות מורכבים באמצעות טיילור",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [35], "שארית פיאנו וגבולות בטיילור"), _v("marmor", [30], "גבולות ואי-שוויונים בטיילור")],
                "theory_md": (
                    "### שארית פיאנו $o((x-x_0)^n)$\n"
                    "$g(x) = o(x^n)$ כש-$x\\to 0$ משמעו $\\lim_{x\\to 0}\\frac{g(x)}{x^n} = 0$.\n"
                    "- **יתרון ענק על לופיטל:** כשיש מכפלות והרכבות בגבול $\\frac{0}{0}$ מסדר 3–5, פיתוח טיילור נקי ומהיר בהרבה מגזירה חוזרת!"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב $\\lim_{x\\to 0} \\frac{\\sin x - x\\cos x}{x^3}$.\n\n"
                    "$\\sin x = x - \\frac{x^3}{6} + o(x^3)$, ו-$x\\cos x = x\\left(1 - \\frac{x^2}{2} + o(x^2)\\right) = x - \\frac{x^3}{2} + o(x^3)$.\n"
                    "נחסר: $\\frac{\\left(-\\frac{1}{6} + \\frac{1}{2}\\right)x^3 + o(x^3)}{x^3} \\xrightarrow{x\\to 0} \\frac{1}{3}$."
                ),
            },
            {
                "id": "CALC-06-U3",
                "order_index": 3,
                "title": "[השלמת פער תרגול] קמירות, נקודות פיתול, אסימפטוטות וחקירת פונקציה",
                "estimated_minutes": 50,
                "checkpoint_type": "gap_filler",
                "video_resources_json": [_v("censor", [36], "הרצאה #36 — קמירות/קעירות, פיתול וחקירת פונקציה")],
                "theory_md": (
                    "### קמירות ומתודולוגיית חקירת פונקציה\n"
                    "- $f$ קמורה (כלפי מעלה) בקטע $\\iff$ $f''(x) \\ge 0$ (כאשר גזירה פעמיים); נקודת פיתול היא נקודה שבה הקמירות משנה סימן.\n"
                    "- **אסימפטוטה משופעת** $y = mx + b$ ב-$\\infty$: $m = \\lim_{x\\to\\infty}\\frac{f(x)}{x}$, $b = \\lim_{x\\to\\infty}(f(x)-mx)$.\n"
                    "- **שלבי חקירה:** (1) תחום הגדרה וזוגיות, (2) נקודות חיתוך, (3) אסימפטוטות, (4) תחומי עלייה/ירידה וקיצון ($f'$), (5) קמירות ופיתול ($f''$), (6) סקיצה."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מצא את האסימפטוטות והקמירות של $f(x) = x e^{-x}$.\n\n"
                    "- אסימפטוטה ב-$\\infty$: $\\lim_{x\\to\\infty} \\frac{x}{e^x} = 0$ ($y=0$ אופקית); ב-$-\\infty$ שואפת ל-$-\\infty$ (ללא משופעת).\n"
                    "- $f'(x) = (1-x)e^{-x}$ ← מקסימום ב-$x=1$ ($y=1/e$).\n"
                    "- $f''(x) = (x-2)e^{-x}$ ← קעורה ב-$(-\\infty,2)$, קמורה ב-$(2,\\infty)$, פיתול ב-$x=2$."
                ),
            },
        ],
    },
    {
        "id": "CALC-07",
        "course_id": "01040012",
        "order_index": 7,
        "title_he": "אינטגרל לא מסוים, אינטגרל רימן והמשפט היסודי",
        "title_en": "Indefinite Integrals, Riemann Integral, and FTC",
        "core_topics_he": (
            "פונקציה קדומה, טכניקות אינטגרציה (מיידיים, חלקים, שברים חלקיים, הצבה ורציונליות בטריגו'), "
            "אינטגרל רימן/דרבו (#46), משפט הערך הממוצע, המשפט היסודי של החדו\"א וניוטון-לייבניץ."
        ),
        "estimated_hours": 13.0,
        "recommended_week": 9,
        "video_mapping_json": {
            "censor": {"playlist_id": "PLF11B3F0849F4A503", "videos": [38, 39, 40, 41, 42, 43, 44, 45, 46], "notes": "38-40 לא מסוים (39 שברים חלקיים, 40 הצבה); 41-45 מסוים (44 משפט יסודי); 46 העשרה (דרבו ואינטגרביליות)"},
            "marmor": {"playlist_id": "PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl", "videos": [31, 32, 33, 34, 35, 36], "notes": "31 חלקים, 32 שברים חלקיים, 33 הצבה, 34-36 מסוים (35 משפט יסודי)"},
        },
        "book_mapping_json": {},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CALC-07-U1",
                "order_index": 1,
                "title": "אינטגרלים מיידיים ואינטגרציה בחלקים",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [38], "מיידיים ואינטגרציה בחלקים"), _v("marmor", [31], "תרגול #31 — מיידיים וחלקים")],
                "theory_md": (
                    "### אינטגרציה בחלקים\n"
                    "$$\\int u(x)v'(x)\\,dx = u(x)v(x) - \\int u'(x)v(x)\\,dx$$\n"
                    "- סדר העדפה לבחירת $u$ (כלל **LIATE**): לוגריתמים ← טריגו' הפוכות ← פולינומים ← טריגו' ← אקספוננט.\n"
                    "- טריק \"בומרנג\": ב-$\\int e^x\\sin x\\,dx$ מבצעים חלקים פעמיים ומעבירים אגף."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב $\\int \\arctan x\\,dx$.\n\n"
                    "נבחר $u = \\arctan x,\\; v' = 1 \\implies u' = \\frac{1}{1+x^2},\\; v = x$:\n"
                    "$$\\int \\arctan x\\,dx = x\\arctan x - \\int \\frac{x}{1+x^2}\\,dx = x\\arctan x - \\frac{1}{2}\\ln(1+x^2) + C$$"
                ),
            },
            {
                "id": "CALC-07-U2",
                "order_index": 2,
                "title": "אינטגרציה של פונקציות רציונליות (פירוק לשברים חלקיים)",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [39], "הרצאה #39 — שברים חלקיים"), _v("marmor", [32], "תרגול #32 — שברים חלקיים")],
                "theory_md": (
                    "### אלגוריתם פירוק לשברים חלקיים ל-$\\frac{P(x)}{Q(x)}$\n"
                    "1. אם $\\deg P \\ge \\deg Q$, מבצעים תחילה חילוק פולינומים.\n"
                    "2. מפרקים את $Q(x)$ מעל $\\mathbb{R}$ לגורמים ליניאריים $(x-a)^k$ וריבועיים אי-פריקים $(x^2+px+q)^m$.\n"
                    "3. משלימים לריבוע במכנה הריבועי לקבלת $\\ln$ ו-$\\arctan$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב $\\int \\frac{1}{x^2 - 1}\\,dx$.\n\n"
                    "$\\frac{1}{(x-1)(x+1)} = \\frac{1/2}{x-1} - \\frac{1/2}{x+1}$, ולכן האינטגרל הוא $\\frac{1}{2}\\ln\\left|\\frac{x-1}{x+1}\\right| + C$."
                ),
            },
            {
                "id": "CALC-07-U3",
                "order_index": 3,
                "title": "שיטת ההצבה, הצבות טריגונומטריות והצבה אוניברסלית",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [40], "הרצאה #40 — שיטת ההצבה"), _v("marmor", [33], "תרגול #33 — הצבות שונות")],
                "theory_md": (
                    "### הצבות מפתח\n"
                    "- $\\sqrt{a^2 - x^2} \\mapsto x = a\\sin t$; $\\quad \\sqrt{a^2 + x^2} \\mapsto x = a\\tan t$; $\\quad \\sqrt{x^2 - a^2} \\mapsto x = \\frac{a}{\\cos t}$.\n"
                    "- **הצבה אוניברסלית** $t = \\tan(x/2)$: $\\sin x = \\frac{2t}{1+t^2}$, $\\cos x = \\frac{1-t^2}{1+t^2}$, $dx = \\frac{2\\,dt}{1+t^2}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב $\\int \\sqrt{1 - x^2}\\,dx$.\n\n"
                    "נציב $x = \\sin t,\\; dx = \\cos t\\,dt$:\n"
                    "$$\\int \\cos^2 t\\,dt = \\int \\frac{1+\\cos 2t}{2}\\,dt = \\frac{t}{2} + \\frac{\\sin 2t}{4} + C = \\frac{1}{2}\\arcsin x + \\frac{1}{2}x\\sqrt{1-x^2} + C$$"
                ),
            },
            {
                "id": "CALC-07-U4",
                "order_index": 4,
                "title": "אינטגרל רימן/דרבו, המשפט היסודי (FTC) ונוסחת ניוטון-לייבניץ",
                "estimated_minutes": 60,
                "checkpoint_type": "core",
                "video_resources_json": [
                    _v("censor", [41, 42, 43, 44, 45, 46], "41-45 רימן ומשפט יסודי (44); 46 העשרה (דרבו ואינטגרביליות)"),
                    _v("marmor", [34, 35, 36], "34-36 מסוים, סכומי רימן והמשפט היסודי (35)"),
                ],
                "theory_md": (
                    "### אינטגרל רימן והמשפט היסודי של החדו\"א\n"
                    "- כל פונקציה רציפה (או מונוטונית, או רציפה למקוטעין) ב-$[a,b]$ היא אינטגרבילית רימן.\n"
                    "- **המשפט היסודי א':** אם $f$ רציפה ב-$[a,b]$ ו-$F(x) = \\int_a^x f(t)\\,dt$, אז $F'(x) = f(x)$.\n"
                    "- **כלל לייבניץ לגזירה עם גבולות משתנים:** $\\frac{d}{dx}\\int_{u(x)}^{v(x)} f(t)\\,dt = f(v(x))v'(x) - f(u(x))u'(x)$.\n"
                    "- **ניוטון-לייבניץ:** $\\int_a^b f(x)\\,dx = G(b) - G(a)$ לכל קדומה $G$ של $f$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב את הגבול $\\lim_{x\\to 0} \\frac{\\int_0^{x^2} \\cos(t^2)\\,dt}{x^2}$ וכן $\\lim_{n\\to\\infty} \\frac{1}{n}\\sum_{k=1}^n \\frac{1}{1 + k/n}$.\n\n"
                    "1. מלופיטל וכלל לייבניץ: $\\lim_{x\\to 0} \\frac{\\cos(x^4)\\cdot 2x}{2x} = \\cos(0) = 1$.\n"
                    "2. זהו סכום רימן של $f(x)=\\frac{1}{1+x}$ ב-$[0,1]$: $\\int_0^1 \\frac{1}{1+x}\\,dx = \\ln 2$."
                ),
            },
        ],
    },
    {
        "id": "CALC-08",
        "course_id": "01040012",
        "order_index": 8,
        "title_he": "טורים מספריים אינסופיים",
        "title_en": "Infinite Numerical Series",
        "core_topics_he": (
            "תנאי הכרחי להתכנסות, טורים חיוביים, מבחני השוואה (ראשון וגבולי), מבחן האינטגרל "
            "(+ הגדרת אינטגרל מוכלל על קרן), מבחני המנה והשורש, טורים מתחלפים ומבחן לייבניץ, התכנסות בהחלט ובתנאי."
        ),
        "estimated_hours": 10.0,
        "recommended_week": 11,
        "video_mapping_json": {
            "censor": {"playlist_id": "PLF11B3F0849F4A503", "videos": [47, 48, 49, 50], "notes": "47 חיוביים/השוואה; 48-49 מבחן האינטגרל + מוכלל על קרן; 50 לייבניץ/בהחלט/בתנאי"},
            "marmor": {"playlist_id": "PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl", "videos": [37, 38, 39, 40], "notes": "37 השוואה א', 38 גבולי, 39 מבחן האינטגרל, 40 שורש/מנה/לייבניץ"},
        },
        "book_mapping_json": {},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CALC-08-U1",
                "order_index": 1,
                "title": "תנאי הכרחי, טורים חיוביים ומבחני ההשוואה (ראשון וגבולי)",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [47], "טורים חיוביים ומבחני השוואה"), _v("marmor", [37, 38], "מבחן השוואה ראשון וגבולי")],
                "theory_md": (
                    "### טורים חיוביים ומבחני השוואה\n"
                    "- **תנאי הכרחי (מבחן האיבר הכללי):** אם $\\sum a_n$ מתכנס אז $a_n \\to 0$ (לכן $a_n \\not\\to 0 \\implies$ הטור מתבדר!).\n"
                    "- **טורי $p$:** $\\sum \\frac{1}{n^p}$ מתכנס $\\iff p > 1$ (הטור ההרמוני $p=1$ מתבדר!).\n"
                    "- **מבחן ההשוואה הגבולי:** לחיוביים $a_n, b_n$, אם $\\lim \\frac{a_n}{b_n} = c \\in (0,\\infty)$, אז $\\sum a_n$ ו-$\\sum b_n$ חברים (מתכנסים או מתבדרים יחד)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** קבע האם $\\sum_{n=1}^\\infty \\sin\\left(\\frac{1}{n^2}\\right)$ מתכנס.\n\n"
                    "האיברים חיוביים. נשווה גבולית לטור $\\sum \\frac{1}{n^2}$ המתכנס ($p=2>1$):\n"
                    "$\\lim_{n\\to\\infty} \\frac{\\sin(1/n^2)}{1/n^2} = 1 \\in (0,\\infty) \\implies$ הטור מתכנס."
                ),
            },
            {
                "id": "CALC-08-U2",
                "order_index": 2,
                "title": "מבחן האינטגרל (עם אינטגרל מוכלל על קרן) ומבחני המנה והשורש",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [48, 49], "מבחן האינטגרל, מוכלל על קרן, מנה ושורש"), _v("marmor", [39, 40], "מבחן האינטגרל, שורש ומנה")],
                "theory_md": (
                    "### מבחן האינטגרל, מנה (דאלמבר) ושורש (קושי)\n"
                    "- **מבחן האינטגרל:** אם $f$ חיובית, רציפה ויורדת ב-$[N,\\infty)$, אז $\\sum_{n=N}^\\infty f(n)$ מתכנס $\\iff \\int_N^\\infty f(x)\\,dx$ מתכנס.\n"
                    "- **מבחן המנה ($\\lim\\frac{a_{n+1}}{a_n}=L$) והשורש ($\\lim\\sqrt[n]{a_n}=L$):** $L<1$ מתכנס, $L>1$ מתבדר, $L=1$ לא מוכרע."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** קבע התכנסות של $\\sum_{n=2}^\\infty \\frac{1}{n\\ln n}$ ושל $\\sum_{n=1}^\\infty \\frac{n!}{n^n}$.\n\n"
                    "1. מבחן האינטגרל: $\\int_2^\\infty \\frac{dx}{x\\ln x} = [\\ln(\\ln x)]_2^\\infty = \\infty \\implies$ מתבדר.\n"
                    "2. מבחן המנה: $\\frac{a_{n+1}}{a_n} = \\frac{(n+1)!}{(n+1)^{n+1}}\\cdot\\frac{n^n}{n!} = \\frac{1}{(1+1/n)^n} \\to \\frac{1}{e} < 1 \\implies$ מתכנס."
                ),
            },
            {
                "id": "CALC-08-U3",
                "order_index": 3,
                "title": "טורים כלליים, מבחן לייבניץ והתכנסות בהחלט מול בתנאי",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [50], "הרצאה #50 — לייבניץ, התכנסות בהחלט ובתנאי"), _v("marmor", [40], "תרגול #40 — לייבניץ והתכנסות בתנאי")],
                "theory_md": (
                    "### התכנסות בהחלט ובתנאי\n"
                    "- **התכנסות בהחלט:** $\\sum |a_n|$ מתכנס $\\implies$ $\\sum a_n$ מתכנס (וגם עמיד לשינוי סדר האיברים!).\n"
                    "- **התכנסות בתנאי:** $\\sum a_n$ מתכנס אך $\\sum |a_n|$ מתבדר.\n"
                    "- **מבחן לייבניץ:** אם $b_n \\ge 0$ יורדת ו-$b_n \\to 0$, אז $\\sum (-1)^n b_n$ מתכנס (והשגיאה $|S - S_N| \\le b_{N+1}$)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** סווג את $\\sum_{n=1}^\\infty \\frac{(-1)^n}{\\sqrt{n}}$ (מתכנס בהחלט / בתנאי / מתבדר).\n\n"
                    "1. בערך מוחלט: $\\sum \\frac{1}{n^{1/2}}$ מתבדר ($p = \\frac{1}{2} \\le 1$) ← לא מתכנס בהחלט.\n"
                    "2. $b_n = \\frac{1}{\\sqrt{n}} > 0$ יורדת ושואפת ל-0 ← לפי לייבניץ הטור מתכנס. לכן **מתכנס בתנאי**."
                ),
            },
        ],
    },
    {
        "id": "CALC-09",
        "course_id": "01040012",
        "order_index": 9,
        "title_he": "טורי חזקות, טורי טיילור (+ הרחבה: טורי פונקציות)",
        "title_en": "Power Series, Taylor Series & Function Series Extension",
        "core_topics_he": (
            "רדיוס ותחום התכנסות של טור חזקות, בדיקת קצוות, גזירה ואינטגרציה איבר-איבר, פיתוחי טיילור ידועים "
            "וחישוב סכומים; [הרחבה #55-56]: סדרות וטורי פונקציות והתכנסות נקודתית/במ\"ש (תפר לחדו\"א 2ת')."
        ),
        "estimated_hours": 10.0,
        "recommended_week": 12,
        "video_mapping_json": {
            "censor": {"playlist_id": "PLF11B3F0849F4A503", "videos": [51, 52, 53, 54, 55, 56], "notes": "51-54 טורי חזקות וטיילור; 55-56 [הרחבה]: סדרות וטורי פונקציות ובמ\"ש"},
            "marmor": {"playlist_id": "PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl", "videos": [41, 42], "notes": "41-42 טורי חזקות וטיילור בלבד"},
        },
        "book_mapping_json": {},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CALC-09-U1",
                "order_index": 1,
                "title": "טורי חזקות: רדיוס התכנסות ותחום התכנסות (כולל קצוות)",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [51, 52], "רדיוס ותחום התכנסות"), _v("marmor", [41], "תרגול מציאת תחום התכנסות ובדיקת קצוות")],
                "theory_md": (
                    "### רדיוס ותחום התכנסות\n"
                    "לטור חזקות $\\sum_{n=0}^\\infty a_n (x - x_0)^n$ קיים רדיוס $R \\in [0, \\infty]$ המחושב ע\"י $R = \\frac{1}{\\lim |a_{n+1}/a_n|}$ או $R = \\frac{1}{\\lim \\sqrt[n]{|a_n|}}$ (כשקיימים).\n"
                    "- מתכנס בהחלט לכל $|x-x_0| < R$, מתבדר לכל $|x-x_0| > R$.\n"
                    "- **חובה לבדוק ידנית את שני הקצוות** $x = x_0 \\pm R$!"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מצא את תחום ההתכנסות של $\\sum_{n=1}^\\infty \\frac{(x-2)^n}{n\\cdot 3^n}$.\n\n"
                    "1. $\\left|\\frac{a_{n+1}}{a_n}\\right| = \\frac{n}{(n+1)\\cdot 3} \\to \\frac{1}{3} \\implies R = 3$, לכן הקטע הפתוח $(-1, 5)$.\n"
                    "2. קצה $x=5$: $\\sum \\frac{1}{n}$ מתבדר. קצה $x=-1$: $\\sum \\frac{(-1)^n}{n}$ מתכנס (לייבניץ).\n"
                    "3. תחום ההתכנסות: $[-1, 5)$."
                ),
            },
            {
                "id": "CALC-09-U2",
                "order_index": 2,
                "title": "גזירה ואינטגרציה איבר-איבר, טורי טיילור וחישוב סכומי טורים",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [53, 54], "גזירה/אינטגרציה איבר-איבר וטורי טיילור"), _v("marmor", [42], "תרגול פיתוח לטורים וחישוב סכומים")],
                "theory_md": (
                    "### גזירה ואינטגרציה בתוך רדיוס ההתכנסות\n"
                    "בתוך $(x_0 - R, x_0 + R)$ מותר לגזור ולאנטגרל טור חזקות **איבר-איבר** והרדיוס $R$ נשמר (הקצוות עשויים להשתנות).\n"
                    "- מ-$\\frac{1}{1-x} = \\sum_{n=0}^\\infty x^n$ ($|x|<1$) מקבלים מיד את $-\\ln(1-x) = \\sum_{n=1}^\\infty \\frac{x^n}{n}$ ואת $\\arctan x = \\sum_{n=0}^\\infty (-1)^n\\frac{x^{2n+1}}{2n+1}$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב את הסכום $\\sum_{n=1}^\\infty \\frac{n}{2^n}$.\n\n"
                    "ל-$|x|<1$: $\\frac{1}{1-x} = \\sum_{n=0}^\\infty x^n$. נגזור: $\\frac{1}{(1-x)^2} = \\sum_{n=1}^\\infty n x^{n-1}$.\n"
                    "נכפול ב-$x$: $\\frac{x}{(1-x)^2} = \\sum_{n=1}^\\infty n x^n$. נציב $x = \\frac{1}{2}$: $\\frac{1/2}{(1/2)^2} = 2$."
                ),
            },
            {
                "id": "CALC-09-U3",
                "order_index": 3,
                "title": "[הרחבה / גשר לחדו\"א 2ת'] סדרות וטורי פונקציות, התכנסות נקודתית ובמ\"ש",
                "estimated_minutes": 50,
                "checkpoint_type": "enrichment",
                "video_resources_json": [_v("censor", [55, 56], "הרצאות #55-56 [הרחבה]: סדרות וטורי פונקציות, מבחן M של ויירשטראס")],
                "theory_md": (
                    "### התכנסות במידה שווה של טורי פונקציות\n"
                    "$f_n \\rightrightarrows f$ ב-$I$ אם $\\sup_{x\\in I}|f_n(x)-f(x)| \\to 0$.\n"
                    "- **מבחן ה-$M$ של ויירשטראס:** אם $|u_n(x)| \\le M_n$ לכל $x\\in I$ ו-$\\sum M_n < \\infty$, אז $\\sum u_n(x)$ מתכנס בהחלט ובמ\"ש ב-$I$.\n"
                    "- גבול במ\"ש של פונקציות רציפות הוא רציף, ומותר להחליף סדר גבול ואינטגרל."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** הוכח ש-$\\sum_{n=1}^\\infty \\frac{\\cos(nx)}{n^2}$ מגדיר פונקציה רציפה בכל $\\mathbb{R}$.\n\n"
                    "לכל $x\\in\\mathbb{R}$, $\\left|\\frac{\\cos(nx)}{n^2}\\right| \\le \\frac{1}{n^2} = M_n$, ו-$\\sum M_n < \\infty$. ממבחן $M$ של ויירשטראס הטור מתכנס במ\"ש ב-$\\mathbb{R}$, ומאחר שכל מחובר רציף — הסכום רציף בכל $\\mathbb{R}$."
                ),
            },
        ],
    },
    {
        "id": "CALC-10",
        "course_id": "01040012",
        "order_index": 10,
        "title_he": "אינטגרלים מוכללים (דיון מלא)",
        "title_en": "Improper Integrals (Type I, Type II & Convergence Tests)",
        "core_topics_he": (
            "אינטגרל מוכלל מסוג ראשון (קטע אינסופי), אינטגרל מוכלל מסוג שני (פונקציה לא חסומה בקצה או בפנים), "
            "אינטגרלים משולבים, מבחני השוואה וגבולי, התכנסות בהחלט ובתנאי."
        ),
        "estimated_hours": 7.0,
        "recommended_week": 13,
        "video_mapping_json": {
            "censor": {"playlist_id": "PLF11B3F0849F4A503", "videos": [57, 58], "notes": "57-58 דיון מלא (בהמשך להגדרה על קרן ב-#48-49)"},
            "marmor": {"playlist_id": "PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl", "videos": [43, 44], "notes": "43-44 אינטגרלים מוכללים"},
        },
        "book_mapping_json": {},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CALC-10-U1",
                "order_index": 1,
                "title": "אינטגרלים מוכללים מסוג ראשון ושני ונקודות סינגולריות פנימיות",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [57], "סוג ראשון, סוג שני ואינטגרלי p"), _v("marmor", [43], "חישוב ופיצול אינטגרלים מוכללים")],
                "theory_md": (
                    "### הגדרות ואינטגרלי ייחוס ($p$-integrals)\n"
                    "- **סוג ראשון:** $\\int_a^\\infty f(x)\\,dx = \\lim_{R\\to\\infty}\\int_a^R f(x)\\,dx$.\n"
                    "- **סוג שני (סינגולריות ב-$a^+$):** $\\int_a^b f(x)\\,dx = \\lim_{\\varepsilon\\to 0^+}\\int_{a+\\varepsilon}^b f(x)\\,dx$.\n"
                    "- **כלל הפיצול:** אם יש מספר נקודות בעייתיות (כולל $-\\infty$ ו-$\\infty$), מפצלים לסכום אינטגרלים שלכל אחד בעיה **אחת בלבד** — כולם חייבים להתכנס בנפרד!\n"
                    "- **אינטגרלי הייחוס (זכרו את ההיפוך!):** $\\int_1^\\infty \\frac{dx}{x^p}$ מתכנס $\\iff p > 1$, ואילו $\\int_0^1 \\frac{dx}{x^p}$ מתכנס $\\iff p < 1$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** בדוק התכנסות של $\\int_0^\\infty \\frac{dx}{x^p}$ לכל $p \\in \\mathbb{R}$.\n\n"
                    "נפצל ב-$x=1$: $\\int_0^1 \\frac{dx}{x^p} + \\int_1^\\infty \\frac{dx}{x^p}$.\n"
                    "הראשון דורש $p < 1$, השני דורש $p > 1$ — אין $p$ המקיים את שניהם, ולכן האינטגרל **מתבדר לכל $p \\in \\mathbb{R}$**!"
                ),
            },
            {
                "id": "CALC-10-U2",
                "order_index": 2,
                "title": "מבחני ההשוואה (ראשון וגבולי) לאינטגרלים מוכללים",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [58], "מבחני השוואה לפונקציות חיוביות"), _v("marmor", [44], "תרגול מבחני השוואה במוכללים")],
                "theory_md": (
                    "### מבחני ההשוואה לאינטגרלים חיוביים\n"
                    "עבור $f, g \\ge 0$ בעלי אותה נקודה בעייתית (כגון $\\infty$ או $a^+$):\n"
                    "- אם $0 \\le f(x) \\le g(x)$: התכנסות הגדול גוררת התכנסות הקטן; התבדרות הקטן גוררת התבדרות הגדול.\n"
                    "- **מבחן גבולי:** אם $\\lim \\frac{f(x)}{g(x)} = c \\in (0,\\infty)$, שני האינטגרלים מתכנסים או מתבדרים יחד."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** בדוק התכנסות של $\\int_0^\\infty \\frac{dx}{\\sqrt{x}(1+x)}$.\n\n"
                    "נפצל ב-$x=1$:\n"
                    "1. ליד $0^+$: $\\frac{1}{\\sqrt{x}(1+x)} \\sim \\frac{1}{x^{1/2}}$ ($p=\\frac{1}{2}<1$) ← מתכנס.\n"
                    "2. ליד $\\infty$: $\\frac{1}{\\sqrt{x}(1+x)} \\sim \\frac{1}{x^{3/2}}$ ($p=\\frac{3}{2}>1$) ← מתכנס.\n"
                    "לכן האינטגרל כולו מתכנס (ואף שווה ל-$\\pi$ בהצבה $t=\\sqrt{x}$)."
                ),
            },
            {
                "id": "CALC-10-U3",
                "order_index": 3,
                "title": "התכנסות בהחלט ובתנאי באינטגרלים מוכללים (מבחן דיריכלה)",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("censor", [58], "התכנסות בהחלט ובתנאי, דוגמת sin(x)/x"), _v("marmor", [44], "תרגול התכנסות בתנאי באמצעות אינטגרציה בחלקים")],
                "theory_md": (
                    "### התכנסות בתנאי ואינטגרל דיריכלה\n"
                    "- אם $\\int_a^\\infty |f(x)|\\,dx < \\infty$ אז $\\int_a^\\infty f(x)\\,dx$ מתכנס (בהחלט).\n"
                    "- **מבחן דיריכלה (או טכניקת אינטגרציה בחלקים):** אם $\\int_a^R f(x)\\,dx$ חסום לכל $R$ ו-$g(x) \\searrow 0$ מונוטונית, אז $\\int_a^\\infty f(x)g(x)\\,dx$ מתכנס.\n"
                    "- הדוגמה הקנונית: $\\int_1^\\infty \\frac{\\sin x}{x}\\,dx$ **מתכנס בתנאי**."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** הוכח כי $\\int_1^\\infty \\frac{\\sin x}{x}\\,dx$ מתכנס באמצעות אינטגרציה בחלקים.\n\n"
                    "$$\\int_1^R \\frac{\\sin x}{x}\\,dx = \\left[-\\frac{\\cos x}{x}\\right]_1^R - \\int_1^R \\frac{\\cos x}{x^2}\\,dx = \\cos(1) - \\frac{\\cos R}{R} - \\int_1^R \\frac{\\cos x}{x^2}\\,dx$$\n"
                    "כש-$R\\to\\infty$: $\\frac{\\cos R}{R} \\to 0$, והאינטגרל $\\int_1^\\infty \\frac{\\cos x}{x^2}\\,dx$ מתכנס בהחלט כי $\\left|\\frac{\\cos x}{x^2}\\right| \\le \\frac{1}{x^2}$. $\\blacksquare$"
                ),
            },
        ],
    },
]
