"""
33 Hand-Crafted, Strictly Unit-Scoped 3-Tier Exercises for Academic Bridge (BRG-01..BRG-03).
11 Atomic Units x 3 Tiers = 33 exercises (Zero Forward-Reference Guarantee).
"""

UNIT_EXERCISES_BRG = [
    # =========================================================================
    # BRG-01-U1: פסוקים, סימנים מתמטיים, קשרים לוגיים וקונטרה-פוזיטיב
    # ZERO quantifiers (∀, ∃) and ZERO induction!
    # =========================================================================
    {
        "id": "EX-BRG-01-U1-T1",
        "module_id": "BRG-01",
        "atomic_unit_id": "BRG-01-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "טבלת אמת של גרירה לוגית ושלילה לפי חוקי דה-מורגן",
        "prompt_md": (
            "נתונים שני פסוקים $P$ ו-$Q$.\n\n"
            "1. לפי **טבלת האמת של הגרירה הלוגית** $(P \\implies Q)$, באיזה מקרה יחיד הגרירה היא **שקר ($F$)**?\n"
            "2. לאיזה ביטוי שקולה **שלילת הפסוק המורכב** $\\neg(P \\land \\neg Q)$ לפי חוקי דה-מורגן?"
        ),
        "options_json": [
            {
                "id": "A",
                "label": r"הגרירה שקרית רק כש-$P=F$ ו-$Q=T$, והשלילה היא $P \lor \neg Q$",
                "is_correct": False,
            },
            {
                "id": "B",
                "label": r"הגרירה שקרית רק במצב יחיד: $P=T$ ו-$Q=F$; והשלילה לפי דה-מורגן היא $\neg P \lor Q$ (שקולה בדיוק ל-$P \implies Q$!)",
                "is_correct": True,
            },
            {
                "id": "C",
                "label": r"הגרירה שקרית בכל מצב שבו $P=F$, והשלילה היא $\neg P \land Q$",
                "is_correct": False,
            },
            {
                "id": "D",
                "label": r"הגרירה שקרית כש-$P=F$ ו-$Q=F$, והשלילה היא $\neg P \lor \neg Q$",
                "is_correct": False,
            },
        ],
        "hints_json": [
            "זכור את משל ההבטחה: ההבטחה 'אם $P$ אז $Q$' מופרת רק כשהתנאי $P$ מתקיים (אמת) אבל ההבטחה $Q$ לא מתקיימת (שקר).",
            "בחוק דה-מורגן, כשמכניסים שלילה $\\neg$ לסוגריים, הקשר $\\land$ ('וגם') הופך ל-$\\lor$ ('או'), ושלילה כפולה $\\neg(\\neg Q)$ מתבטלת ל-$Q$.",
        ],
        "official_solution_md": (
            "**תשובה נכונה: B.**\n\n"
            "### חלק 1 — טבלת האמת המלאה של הגרירה $P \\implies Q$\n\n"
            "| $P$ | $Q$ | $\\neg P$ | $\\neg Q$ | $P \\land \\neg Q$ | $\\neg(P \\land \\neg Q)$ | $\\neg P \\lor Q$ | $P \\implies Q$ |\n"
            "| :-: | :-: | :-: | :-: | :-: | :-: | :-: | :-: |\n"
            "| $T$ | $T$ | $F$ | $F$ | $F$ | $T$ | $T$ | $T$ |\n"
            "| $T$ | $F$ | $F$ | $T$ | $T$ | **$F$** | **$F$** | **$F$** |\n"
            "| $F$ | $T$ | $T$ | $F$ | $F$ | $T$ | $T$ | $T$ |\n"
            "| $F$ | $F$ | $T$ | $T$ | $F$ | $T$ | $T$ | $T$ |\n\n"
            "רואים מיד שהגרירה $P \\implies Q$ היא **שקר ($F$)** רק בשורה השנייה: כשהתנאי $P$ הוא אמת ($T$) והתוצאה $Q$ היא שקר ($F$).\n\n"
            "### חלק 2 — פישוט $\\neg(P \\land \\neg Q)$ לפי חוק דה-מורגן\n"
            "מכניסים את השלילה פנימה והופכים $\\land$ ל-$\\lor$:\n"
            "$$\\neg(P \\land \\neg Q) \\iff (\\neg P) \\lor (\\neg(\\neg Q)) \\iff \\neg P \\lor Q$$\n"
            "ומטבלת האמת רואים שעמודות $\\neg(P \\land \\neg Q)$, $\\neg P \\lor Q$ ו-$P \\implies Q$ זהות לחלוטין! "
            "זה גם מסביר למה **שלילת גרירה** היא $\\neg(P \\implies Q) \\iff P \\land \\neg Q$."
        ),
        "grading_rubric": "בחירה מדויקת באפשרות B — זיהוי מקרה השקר היחיד של גרירה ושימוש נכון בחוק דה-מורגן (100%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-01-U1-T2",
        "module_id": "BRG-01",
        "atomic_unit_id": "BRG-01-U1",
        "tier": 2,
        "exercise_type": "math_proof",
        "title": "ניסוח קונטרה-פוזיטיב והוכחת שקילות לוגית בין $(P \\implies Q)$, $(\\neg P \\lor Q)$ ו-$(\\neg Q \\implies \\neg P)$",
        "prompt_md": (
            "1. רשום בעברית פשוטה את **הקונטרה-פוזיטיב** של המשפט: *\"אם המספר $n$ מתחלק ב-$6$, אז $n$ הוא מספר זוגי\"*, "
            "והסבר בקצרה מדוע הקונטרה-פוזיטיב **אינו** זהה למשפט ההפוך (*\"אם $n$ זוגי, אז $n$ מתחלק ב-$6$\"*).\n"
            "2. הוכח באמצעות טבלת אמת (או זהויות לוגיות מהשיעור) כי שלושת הפסוקים הבאים **שקולים לוגית**:\n"
            "$$(P \\implies Q) \\iff (\\neg P \\lor Q) \\iff (\\neg Q \\implies \\neg P)$$"
        ),
        "options_json": None,
        "hints_json": [
            "כדי לבנות קונטרה-פוזיטיב של $P \\implies Q$, הופכים את כיוון החץ ושוללים את שני הצדדים: $\\neg Q \\implies \\neg P$.",
            "השווה את עמודות האמת של $P \\implies Q$, $\\neg P \\lor Q$ ושל $\\neg Q \\implies \\neg P$ עבור כל 4 צירופי $(T,T), (T,F), (F,T), (F,F)$.",
        ],
        "official_solution_md": (
            "### חלק 1 — ניסוח הקונטרה-פוזיטיב והבחנה מהמשפט ההפוך\n"
            "- נסמן $P$: \"$n$ מתחלק ב-$6$\", ו-$Q$: \"$n$ זוגי\".\n"
            "- **הקונטרה-פוזיטיב ($\\neg Q \\implies \\neg P$):** *\"אם $n$ **אינו** זוגי (כלומר $n$ אי-זוגי), אז $n$ **אינו** מתחלק ב-$6$\".* (משפט אמת, בדיוק כמו המקור!)\n"
            "- **המשפט ההפוך ($Q \\implies P$):** *\"אם $n$ זוגי, אז $n$ מתחלק ב-$6$\".* זהו משפט **שקר** (למשל $n=4$ זוגי אך אינו מתחלק ב-$6$), ולכן ההפוך אינו שקול למקור.\n\n"
            "### חלק 2 — הוכחת השקילות הלוגית באמצעות טבלת אמת\n\n"
            "| $P$ | $Q$ | $\\neg P$ | $\\neg Q$ | $P \\implies Q$ | $\\neg P \\lor Q$ | $\\neg Q \\implies \\neg P$ |\n"
            "| :-: | :-: | :-: | :-: | :-: | :-: | :-: |\n"
            "| $T$ | $T$ | $F$ | $F$ | $T$ | $T$ | $T$ |\n"
            "| $T$ | $F$ | $F$ | $T$ | **$F$** | **$F$** | **$F$** |\n"
            "| $F$ | $T$ | $T$ | $F$ | $T$ | $T$ | $T$ |\n"
            "| $F$ | $F$ | $T$ | $T$ | $T$ | $T$ | $T$ |\n\n"
            "בכל ארבע השורות מתקבלים ערכי אמת זהים לחלוטין ($T, F, T, T$), ולכן:\n"
            "$$(P \\implies Q) \\iff (\\neg P \\lor Q) \\iff (\\neg Q \\implies \\neg P) \\quad \\blacksquare$$"
        ),
        "grading_rubric": "ניסוח נכון של הקונטרה-פוזיטיב (25%), הסבר והבחנה מהמשפט ההפוך כולל דוגמה כמו n=4 (25%), טבלת אמת או הוכחה מלאה לכל 4 המקרים של השקילות (50%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-01-U1-T3",
        "module_id": "BRG-01",
        "atomic_unit_id": "BRG-01-U1",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן (שיעור 1): הוכחה מלאה באמצעות קונטרה-פוזיטיב על מספרים שלמים",
        "prompt_md": (
            "הוכח באמצעות **קונטרה-פוזיטיב** את הטענה הבאה על מספרים שלמים ($n \\in \\mathbb{Z}$):\n\n"
            "> **טענה:** אם $3n + 2$ הוא מספר אי-זוגי, אז $n$ הוא מספר אי-זוגי.\n\n"
            "*הנחיות:*\n"
            "1. נסח תחילה במפורש את טענת הקונטרה-פוזיטיב ($\\neg Q \\implies \\neg P$).\n"
            "2. השתמש בהגדרת מספר זוגי ($n = 2k$ עבור מספר שלם $k \\in \\mathbb{Z}$) והראה במפורש ש-$3n+2$ הוא מספר זוגי.\n"
            "3. סיים בהסבר מדוע הוכחת הקונטרה-פוזיטיב מוכיחה את הטענה המקורית."
        ),
        "options_json": None,
        "hints_json": [
            "נסמן $P$: \"$3n+2$ אי-זוגי\" ו-$Q$: \"$n$ אי-זוגי\". שלילת אי-זוגי (במספרים שלמים) היא זוגי! לכן הקונטרה-פוזיטיב הוא: אם $n$ זוגי, אז $3n+2$ זוגי.",
            "הצב $n = 2k$ (עבור $k \\in \\mathbb{Z}$) בתוך $3n+2$ והוצא גורם משותף $2$ כדי להראות שהתוצאה היא מהצורה $2m$ עבור מספר שלם $m$.",
        ],
        "official_solution_md": (
            "### שלב 1 — ניסוח טענת הקונטרה-פוזיטיב\n"
            "- הטענה המקורית היא: $(3n + 2 \\text{ אי-זוגי}) \\implies (n \\text{ אי-זוגי})$.\n"
            "- מכיוון שמספר שלם הוא או זוגי או אי-זוגי, **הקונטרה-פוזיטיב** הוא:\n"
            "  **אם $n$ הוא מספר זוגי, אז $3n + 2$ הוא מספר זוגי.**\n\n"
            "### שלב 2 — הוכחת הקונטרה-פוזיטיב\n"
            "נניח כי $n \\in \\mathbb{Z}$ הוא מספר זוגי. לפי הגדרה, קיים מספר שלם $k \\in \\mathbb{Z}$ כך ש-$n = 2k$.\n"
            "נציב זאת בביטוי $3n + 2$:\n"
            "$$3n + 2 = 3(2k) + 2 = 6k + 2 = 2(3k + 1)$$\n"
            "נסמן $m = 3k + 1$. כיוון ש-$k \\in \\mathbb{Z}$ וחיבור וכפל של שלמים נותנים שלם, מתקיים $m \\in \\mathbb{Z}$.\n"
            "קיבלנו $3n + 2 = 2m$, ולכן $3n + 2$ הוא **מספר זוגי**.\n\n"
            "### שלב 3 — מסקנה\n"
            "כיוון שהוכחנו את הקונטרה-פוזיטיב ($\\neg Q \\implies \\neg P$) והוא שקול לוגית לטענה המקורית ($P \\implies Q$), "
            "נובע כי אם $3n + 2$ אי-זוגי אז בהכרח $n$ אי-זוגי. $\\blacksquare$"
        ),
        "grading_rubric": "ניסוח מפורש של הקונטרה-פוזיטיב (25%), הצבת n=2k עם k שלם (20%), אלגברה והוצאת גורם משותף 2(3k+1) עם ציון ש-3k+1 שלם (40%), סיום והסבר השקילות הלוגית (15%).",
        "is_gap_filler": False,
    },

    # =========================================================================
    # BRG-01-U2: כמתים (לכל וקיים), סדר כמתים ושלילת משפטים מתמטיים
    # =========================================================================
    {
        "id": "EX-BRG-01-U2-T1",
        "module_id": "BRG-01",
        "atomic_unit_id": "BRG-01-U2",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "קריאת כמתים ($\\forall, \\exists$), ערך אמת ב-$\\mathbb{Z}$ מול $\\mathbb{R}$ ושלילת פסוק מכומת",
        "prompt_md": (
            "התבונן בפסוק המכומת:\n"
            "$$S:\\quad \\forall x \\in A,\\ \\exists y \\in A,\\ 2y = x$$\n"
            "1. מהו ערך האמת של $S$ כאשר $A = \\mathbb{Z}$ (השלמים) לעומת כאשר $A = \\mathbb{R}$ (הממשיים)?\n"
            "2. מהי **השלילה** $\\neg S$ ללא שימוש בסימן $\\neg$?"
        ),
        "options_json": [
            {
                "id": "A",
                "label": r"$S$ אמת גם ב-$\mathbb{Z}$ וגם ב-$\mathbb{R}$, והשלילה היא $\forall x \in A,\,\exists y \in A,\,2y \ne x$",
                "is_correct": False,
            },
            {
                "id": "B",
                "label": r"$S$ שקר ב-$\mathbb{Z}$ (למשל $x=1$ אין שלם $y$ עם $2y=1$) ואמת ב-$\mathbb{R}$ (נבחר $y=x/2$); והשלילה היא $\exists x \in A,\,\forall y \in A,\,2y \ne x$",
                "is_correct": True,
            },
            {
                "id": "C",
                "label": r"$S$ אמת ב-$\mathbb{Z}$ ושקר ב-$\mathbb{R}$, והשלילה היא $\exists x \in A,\,\exists y \in A,\,2y \ne x$",
                "is_correct": False,
            },
            {
                "id": "D",
                "label": r"$S$ שקר גם ב-$\mathbb{Z}$ וגם ב-$\mathbb{R}$, והשלילה היא $\forall x \in A,\,\forall y \in A,\,2y \ne x$",
                "is_correct": False,
            },
        ],
        "hints_json": [
            "בדוק אם לכל מספר שלם $x$ חציו $x/2$ הוא עדיין מספר שלם (נסה $x=1$ או $x=3$).",
            "בשלילת פסוק עם כמתים: כל $\\forall$ הופך ל-$\\exists$, כל $\\exists$ הופך ל-$\\forall$, ובסוף שוללים את השוויון ($=$ הופך ל-$\\ne$).",
        ],
        "official_solution_md": (
            "**תשובה נכונה: B.**\n\n"
            "1. **מעל $\\mathbb{Z}$ (שקר):** ניקח $x = 1 \\in \\mathbb{Z}$. אין שום מספר שלם $y \\in \\mathbb{Z}$ המקיים $2y = 1$ (כי $y = 0.5 \\notin \\mathbb{Z}$).\n"
            "2. **מעל $\\mathbb{R}$ (אמת):** לכל $x \\in \\mathbb{R}$, נבחר $y = \\frac{x}{2} \\in \\mathbb{R}$, ואז $2y = 2 \\cdot \\frac{x}{2} = x$.\n"
            "3. **שלילת הפסוק:**\n"
            "$$\\neg\\left(\\forall x \\in A,\\ \\exists y \\in A,\\ 2y = x\\right) \\iff \\exists x \\in A,\\ \\forall y \\in A,\\ 2y \\ne x$$"
        ),
        "grading_rubric": "בחירה נכונה באפשרות B — קביעת ערך אמת ב-Z מול R ושלילת כמתים מדויקת (100%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-01-U2-T2",
        "module_id": "BRG-01",
        "atomic_unit_id": "BRG-01-U2",
        "tier": 2,
        "exercise_type": "math_proof",
        "title": "שלילה פורמלית של פסוק מרובה כמתים (הגדרת גבול $\\varepsilon$-$\\delta$)",
        "prompt_md": (
            "כתוב שלב-אחר-שלב את **השלילה הפורמלית** של הפסוק המכומת הבא (ללא שימוש בסימן $\\neg$ וללא סימן גרירה $\\implies$ בתשובה הסופית):\n"
            "$$\\forall \\varepsilon > 0,\\ \\exists \\delta > 0,\\ \\forall x \\in \\mathbb{R},\\ \\left(|x - x_0| < \\delta \\implies |f(x) - L| < \\varepsilon\\right)$$\n"
            "*שים לב:* אין צורך להכיר את תורת הגבולות — הפעל אך ורק את כללי שלילת הכמתים ושלילת הגרירה!"
        ),
        "options_json": None,
        "hints_json": [
            "הפוך כל כמת מבחוץ פנימה מבלי לשנות את תחום המשתנים ($\\varepsilon > 0$, $\\delta > 0$, $x \\in \\mathbb{R}$ נשארים כמות שהם!).",
            "זכור מיום 1: שלילת גרירה $\\neg(P \\implies Q)$ היא $P \\land \\neg Q$, ושלילת $<$ היא $\\ge$ (ולא $>$!).",
        ],
        "official_solution_md": (
            "נכניס את השלילה צעד-אחר-צעד מבחוץ פנימה:\n\n"
            "1. **הפיכת הכמת הראשון ($\\forall \\varepsilon > 0 \\to \\exists \\varepsilon > 0$):**\n"
            "   $$\\exists \\varepsilon > 0,\\ \\neg\\Big(\\exists \\delta > 0,\\ \\forall x \\in \\mathbb{R},\\ (|x - x_0| < \\delta \\implies |f(x) - L| < \\varepsilon)\\Big)$$\n"
            "2. **הפיכת הכמת השני ($\\exists \\delta > 0 \\to \\forall \\delta > 0$) והשלישי ($\\forall x \\in \\mathbb{R} \\to \\exists x \\in \\mathbb{R}$):**\n"
            "   $$\\exists \\varepsilon > 0,\\ \\forall \\delta > 0,\\ \\exists x \\in \\mathbb{R},\\ \\neg\\Big(|x - x_0| < \\delta \\implies |f(x) - L| < \\varepsilon\\Big)$$\n"
            "3. **שלילת הגרירה $\\neg(P \\implies Q) \\iff P \\land \\neg Q$ ושלילת אי-השוויון ($<$ הופך ל-$\\ge$):**\n"
            "   $$\\exists \\varepsilon > 0,\\ \\forall \\delta > 0,\\ \\exists x \\in \\mathbb{R},\\ \\Big(|x - x_0| < \\delta \\ \\land\\ |f(x) - L| \\ge \\varepsilon\\Big) \\quad \\blacksquare$$\n\n"
            "*שימו לב למלכודת הנפוצה:* התנאים $\\varepsilon > 0$ ו-$\\delta > 0$ הם **תחום המשתנה** ולא טענה פנימית, ולכן הם אינם הופכים ל-$\\le 0$!"
        ),
        "grading_rubric": "הפיכת שלושת הכמתים ל-∃ε>0 ∀δ>0 ∃x∈R תוך שמירה על ε>0 ו-δ>0 (40%), שלילת הגרירה ל-P ∧ ¬Q ולא לגרירה אחרת (35%), הפיכת < ל-≥ (25%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-01-U2-T3",
        "module_id": "BRG-01",
        "atomic_unit_id": "BRG-01-U2",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: חשיבות סדר הכמתים ($\\forall x\\,\\exists y$ לעומת $\\exists y\\,\\forall x$)",
        "prompt_md": (
            "קבע עבור כל אחת משתי הטענות הבאות מעל המספרים הממשיים ($\\mathbb{R}$) האם היא **אמת** או **שקר**, והוכח את קביעתך באופן מלא:\n\n"
            "1. טענה (א): $\\quad \\forall x \\in \\mathbb{R},\\ \\exists y \\in \\mathbb{R},\\ x + y = 5$\n"
            "2. טענה (ב): $\\quad \\exists y \\in \\mathbb{R},\\ \\forall x \\in \\mathbb{R},\\ x + y = 5$"
        ),
        "options_json": None,
        "hints_json": [
            "בטענה (א) בוחרים קודם את $x$ ואז מותר ל-$y$ להיות תלוי ב-$x$. איזו נוסחה ל-$y$ במונחי $x$ תיתן $x + y = 5$?",
            "בטענה (ב) חייב להיות מספר אחד קבוע $y_0$ שעובד בו-זמנית לכל $x \\in \\mathbb{R}$. רשום את שלילת טענה (ב) ובחר $x$ מתאים (למשל $x = 6 - y_0$) שמפריך את השוויון!",
        ],
        "official_solution_md": (
            "### טענה (א): **אמת ($T$)**\n"
            "**הוכחה:** יהי $x \\in \\mathbb{R}$ שרירותי. נבחר $y = 5 - x$. מכיוון ש-$x \\in \\mathbb{R}$, גם $y \\in \\mathbb{R}$, ומתקיים:\n"
            "$$x + y = x + (5 - x) = 5$$\n"
            "כאן $y$ מותר שיהיה תלוי ב-$x$ (לכל $x$ מתאימים $y$ משלו), ולכן הטענה נכונה.\n\n"
            "### טענה (ב): **שקר ($F$)**\n"
            "כדי להוכיח שטענה (ב) שקרית, נוכיח את **שלילתה**:\n"
            "$$\\forall y \\in \\mathbb{R},\\ \\exists x \\in \\mathbb{R},\\ x + y \\ne 5$$\n"
            "**הוכחה:** יהי $y \\in \\mathbb{R}$ כלשהו (מספר קבוע שהציעו לנו). נבחר $x = 6 - y \\in \\mathbb{R}$. אז:\n"
            "$$x + y = (6 - y) + y = 6 \\ne 5$$\n"
            "לכן אין אף מספר קבוע $y$ שעובד עבור כל $x \\in \\mathbb{R}$, וטענה (ב) שקרית. $\\blacksquare$"
        ),
        "grading_rubric": "קביעה והוכחה מלאה ש-(א) אמת ע\"י בחירת y=5-x (40%), ניסוח שלילת (ב) (20%), הוכחה ש-(ב) שקר ע\"י בחירת x התלוי ב-y כמו x=6-y או שני ערכי x שונים (40%).",
        "is_gap_filler": False,
    },

    # =========================================================================
    # BRG-01-U3: קבוצות, יחסים ופונקציות: חד-חד-ערכית, על והפיכה
    # =========================================================================
    {
        "id": "EX-BRG-01-U3-T1",
        "module_id": "BRG-01",
        "atomic_unit_id": "BRG-01-U3",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "שייכות ($\\in$) מול הכלה ($\\subseteq$) ופעולות $\\cup, \\cap, \\setminus$ על קבוצות",
        "prompt_md": (
            "נתונות הקבוצות $A = \\{1, 2, 3, 4\\}$ ו-$B = \\{3, 4, 5, 6\\}$.\n"
            "איזו מהטענות הבאות נכונה **בכל חלקיה**?"
        ),
        "options_json": [
            {
                "id": "A",
                "label": r"$3 \subseteq A$, וגם $A \cap B = \{3, 4\}$, וגם $A \setminus B = \{1, 2, 5, 6\}$",
                "is_correct": False,
            },
            {
                "id": "B",
                "label": r"$3 \in A$ ו-$\{3, 4\} \subseteq A$, וגם $A \cup B = \{1,2,3,4,5,6\}$, $A \cap B = \{3,4\}$, $A \setminus B = \{1,2\}$",
                "is_correct": True,
            },
            {
                "id": "C",
                "label": r"$\{3\} \in A$, וגם $A \cup B = \{3, 4\}$, וגם $A \setminus B = \{1, 2\}$",
                "is_correct": False,
            },
            {
                "id": "D",
                "label": r"$\{1, 2\} \in A$, וגם $A \cap B = \{3, 4\}$, וגם $B \setminus A = \{1, 2\}$",
                "is_correct": False,
            },
        ],
        "hints_json": [
            "הסימן $\\in$ מחבר בין **איבר** לקבוצה ($3 \\in A$), ואילו $\\subseteq$ מחבר בין **קבוצה** לקבוצה ($\\{3,4\\} \\subseteq A$).",
            "הפרש הקבוצות $A \\setminus B$ מכיל את האיברים שנמצאים ב-$A$ **ואינם** נמצאים ב-$B$.",
        ],
        "official_solution_md": (
            "**תשובה נכונה: B.**\n\n"
            "- **שייכות מול הכלה:** $3$ הוא איבר ב-$A$ ולכן $3 \\in A$ (ולא $3 \\subseteq A$). לעומת זאת $\\{3, 4\\}$ היא תת-קבוצה של $A$ ולכן $\\{3, 4\\} \\subseteq A$.\n"
            "- **איחוד:** $A \\cup B = \\{1, 2, 3, 4, 5, 6\\}$ (כל האיברים ב-$A$ או ב-$B$).\n"
            "- **חיתוך:** $A \\cap B = \\{3, 4\\}$ (רק האיברים המשותפים לשתי הקבוצות).\n"
            "- **הפרש:** $A \\setminus B = \\{1, 2\\}$ (איברים ב-$A$ שאינם ב-$B$; שים לב ש-$B \\setminus A = \\{5, 6\\} \\ne A \\setminus B$)."
        ),
        "grading_rubric": "בחירה נכונה באפשרות B — הפרדה בין שייכות להכלה וחישוב מדויק של איחוד, חיתוך והפרש (100%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-01-U3-T2",
        "module_id": "BRG-01",
        "atomic_unit_id": "BRG-01-U3",
        "tier": 2,
        "exercise_type": "math_proof",
        "title": "הוכחה לפי הגדרה ש-$f(x) = 3x - 4$ חד-חד-ערכית, על ומציאת $f^{-1}(x)$",
        "prompt_md": (
            "תהי הפונקציה $f: \\mathbb{R} \\to \\mathbb{R}$ המוגדרת על ידי $f(x) = 3x - 4$.\n\n"
            "1. הוכח לפי ההגדרה כי $f$ **חד-חד-ערכית (חח\"ע)**.\n"
            "2. הוכח לפי ההגדרה כי $f$ **על** $\\mathbb{R}$.\n"
            "3. הסק כי $f$ הפיכה, מצא את הנוסחה לפונקציה ההפוכה $f^{-1}(x)$, ובדוק שמתקיים $f(f^{-1}(y)) = y$."
        ),
        "options_json": None,
        "hints_json": [
            "להוכחת חח\"ע: הנח $f(x_1) = f(x_2)$ עבור $x_1, x_2 \\in \\mathbb{R}$ והוכח כי בהכרח $x_1 = x_2$.",
            "להוכחת על: יהי $y \\in \\mathbb{R}$ שרירותי בטווח. בודד את $x$ מהמשוואה $3x - 4 = y$ ובדוק ש-$x \\in \\mathbb{R}$ ומקיים $f(x) = y$.",
        ],
        "official_solution_md": (
            "### 1. הוכחת חד-חד-ערכיות (חח\"ע)\n"
            "יהיו $x_1, x_2 \\in \\mathbb{R}$ כך ש-$f(x_1) = f(x_2)$. אז:\n"
            "$$3x_1 - 4 = 3x_2 - 4 \\implies 3x_1 = 3x_2 \\implies x_1 = x_2$$\n"
            "ולכן $f$ חד-חד-ערכית.\n\n"
            "### 2. הוכחת על (Surjectivity)\n"
            "יהי $y \\in \\mathbb{R}$ שרירותי. נבחר $x = \\frac{y + 4}{3}$. מאחר ש-$y \\in \\mathbb{R}$, גם $x \\in \\mathbb{R}$, ומתקיים:\n"
            "$$f(x) = 3\\left(\\frac{y + 4}{3}\\right) - 4 = (y + 4) - 4 = y$$\n"
            "לכן לכל $y \\in \\mathbb{R}$ קיים מקור $x \\in \\mathbb{R}$, כלומר $f$ על.\n\n"
            "### 3. הפונקציה ההפוכה ובדיקה\n"
            "מאחר ש-$f$ חח\"ע ועל, היא הפיכה ופונקציית ההופכית שלה היא $f^{-1}: \\mathbb{R} \\to \\mathbb{R}$ הנתונה על ידי:\n"
            "$$f^{-1}(x) = \\frac{x + 4}{3}$$\n"
            "בדיקה: $f(f^{-1}(y)) = 3\\cdot\\frac{y+4}{3} - 4 = y$ וכן $f^{-1}(f(x)) = \\frac{(3x-4)+4}{3} = x$. $\\blacksquare$"
        ),
        "grading_rubric": "הוכחת חח\"ע לפי הגדרה f(x1)=f(x2)=>x1=x2 (35%), הוכחת על ע\"י הצגת x=(y+4)/3 ובדיקת f(x)=y (35%), רישום f⁻¹(x)=(x+4)/3 ובדיקת הרכבה (30%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-01-U3-T3",
        "module_id": "BRG-01",
        "atomic_unit_id": "BRG-01-U3",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: הוכחת זהות קבוצות בהכלה דו-כיוונית $A \\setminus (B \\cup C) = (A \\setminus B) \\cap (A \\setminus C)$",
        "prompt_md": (
            "תהיינה $A, B, C$ קבוצות כלשהן. הוכח בשיטת **ההכלה הדו-כיוונית** ($\\subseteq$ וגם $\\supseteq$) את זהות הקבוצות (חוק דה-מורגן לקבוצות):\n"
            "$$A \\setminus (B \\cup C) = (A \\setminus B) \\cap (A \\setminus C)$$"
        ),
        "options_json": None,
        "hints_json": [
            "כדי להוכיח $X = Y$ בין קבוצות, מוכיחים שני כיוונים: (1) יהי $x \\in X$ ונוכיח $x \\in Y$; (2) יהי $x \\in Y$ ונוכיח $x \\in X$.",
            "תרגם שייכות להפרש ולאיחוד באמצעות קשרים לוגיים: $x \\notin (B \\cup C) \\iff (x \\notin B) \\land (x \\notin C)$.",
        ],
        "official_solution_md": (
            "נוכיח שוויון קבוצות על ידי הכלה דו-כיוונית:\n\n"
            "### כיוון ראשון: $A \\setminus (B \\cup C) \\subseteq (A \\setminus B) \\cap (A \\setminus C)$\n"
            "יהי $x \\in A \\setminus (B \\cup C)$. לפי הגדרת הפרש קבוצות:\n"
            "$$x \\in A \\quad \\land \\quad x \\notin (B \\cup C)$$\n"
            "לפי הגדרת איחוד וחוק דה-מורגן, $x \\notin (B \\cup C)$ שקול לכך ש-$x \\notin B$ **וגם** $x \\notin C$.\n"
            "לכן מתקיים גם $(x \\in A \\land x \\notin B)$ כלומר $x \\in A \\setminus B$, וגם $(x \\in A \\land x \\notin C)$ כלומר $x \\in A \\setminus C$.\n"
            "מכאן $x \\in (A \\setminus B) \\cap (A \\setminus C)$.\n\n"
            "### כיוון שני: $(A \\setminus B) \\cap (A \\setminus C) \\subseteq A \\setminus (B \\cup C)$\n"
            "יהי $x \\in (A \\setminus B) \\cap (A \\setminus C)$. לפי הגדרת החיתוך:\n"
            "$$x \\in (A \\setminus B) \\quad \\land \\quad x \\in (A \\setminus C)$$\n"
            "כלומר $x \\in A$, $x \\notin B$ וכן $x \\notin C$. מאחר ש-$x$ אינו ב-$B$ ואינו ב-$C$, הוא אינו באיחוד שלהם: $x \\notin (B \\cup C)$.\n"
            "מכאן $x \\in A \\setminus (B \\cup C)$.\n\n"
            "משתי ההכלות נובע השוויון: $A \\setminus (B \\cup C) = (A \\setminus B) \\cap (A \\setminus C)$. $\\blacksquare$"
        ),
        "grading_rubric": "הוכחת כיוון ⊆ בצורה פורמלית מאיבר שרירותי x (45%), הוכחת כיוון ⊇ בצורה פורמלית (45%), שימוש מדויק בהגדרות הפרש, איחוד וחיתוך וסיכום השוויון (10%).",
        "is_gap_filler": False,
    },

    # =========================================================================
    # BRG-01-U4: שיטות הוכחה: ישירה, בשלילה, דוגמה נגדית ואינדוקציה מתמטית
    # =========================================================================
    {
        "id": "EX-BRG-01-U4-T1",
        "module_id": "BRG-01",
        "atomic_unit_id": "BRG-01-U4",
        "tier": 1,
        "exercise_type": "math_proof",
        "title": "הפרכה בדוגמה נגדית והוכחה ישירה בסיסית",
        "prompt_md": (
            "בצע את שני הסעיפים הבאים:\n\n"
            "1. **הפרכה באמצעות דוגמה נגדית:** הפרך את הטענה השגויה הבאה: *\"לכל מספר שלם $n \\in \\mathbb{N}$, המספר $n^2 + n + 11$ הוא מספר ראשוני\"*.\n"
            "2. **הוכחה ישירה:** הוכח ישירות כי סכום של שני מספרים שלמים אי-זוגיים הוא תמיד מספר זוגי."
        ),
        "options_json": None,
        "hints_json": [
            "בסעיף 1 נסה להציב $n = 10$ או $n = 11$ כדי לקבל מספר שמתחלק ב-$11$ (גדול מ-$11$).",
            "בסעיף 2 כתוב $a = 2k + 1$ ו-$b = 2m + 1$ עבור $k, m \\in \\mathbb{Z}$ (שים לב: שתי אותיות שונות $k, m$, לא אותה אות!) וחבר אותם.",
        ],
        "official_solution_md": (
            "### סעיף 1 — הפרכה בדוגמה נגדית\n"
            "נבחר $n = 10 \\in \\mathbb{N}$ (או $n = 11$). אז:\n"
            "$$10^2 + 10 + 11 = 100 + 10 + 11 = 121 = 11 \\cdot 11$$\n"
            "המספר $121$ פריק (מתחלק ב-$11$), ולכן הטענה **שקרית** (דוגמה נגדית אחת מספיקה להפרכת טענת $\\forall$!).\n\n"
            "### סעיף 2 — הוכחה ישירה\n"
            "יהיו $a, b \\in \\mathbb{Z}$ שני מספרים אי-זוגיים. לפי הגדרה קיימים $k, m \\in \\mathbb{Z}$ כך ש-$a = 2k + 1$ ו-$b = 2m + 1$.\n"
            "נחבר אותם:\n"
            "$$a + b = (2k + 1) + (2m + 1) = 2k + 2m + 2 = 2(k + m + 1)$$\n"
            "מכיוון ש-$k + m + 1 \\in \\mathbb{Z}$, הסכום $a + b$ הוא כפולה של $2$, ולכן הוא **זוגי**. $\\blacksquare$"
        ),
        "grading_rubric": "דוגמה נגדית תקפה לסעיף 1 (כגון n=10=>121 או n=11=>143) והסבר שאינו ראשוני (45%), הוכחה ישירה עם שני משתנים נפרדים a=2k+1, b=2m+1 (35%), הוצאת גורם 2 וציון שלמות (20%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-01-U4-T2",
        "module_id": "BRG-01",
        "atomic_unit_id": "BRG-01-U4",
        "tier": 2,
        "exercise_type": "math_proof",
        "title": "הוכחה בשלילה (Reductio ad Absurdum): המשוואה הדיופנטית $6a + 9b = 20$",
        "prompt_md": (
            "הוכח **בשלילה** את הטענה הבאה:\n\n"
            "> לא קיימים מספרים שלמים $a, b \\in \\mathbb{Z}$ המקיימים $6a + 9b = 20$."
        ),
        "options_json": None,
        "hints_json": [
            "הנח בשלילה כי קיימים $a, b \\in \\mathbb{Z}$ כך ש-$6a + 9b = 20$.",
            "הוצא גורם משותף $3$ מאגף שמאל ($3(2a+3b) = 20$) ושאל: האם $20$ מתחלק ב-$3$?",
        ],
        "official_solution_md": (
            "**הוכחה בשלילה:**\n"
            "נניח בשלילה כי קיימים מספרים שלמים $a, b \\in \\mathbb{Z}$ המקיימים:\n"
            "$$6a + 9b = 20$$\n"
            "נוציא גורם משותף $3$ מאגף שמאל:\n"
            "$$3(2a + 3b) = 20$$\n"
            "נסמן $m = 2a + 3b$. מכיוון ש-$a, b \\in \\mathbb{Z}$, גם $m \\in \\mathbb{Z}$, ולכן משמעות השוויון $3m = 20$ היא שהמספר $20$ מתחלק ב-$3$ ללא שארית.\n"
            "אולם $20 = 3 \\cdot 6 + 2$, כלומר $20$ **אינו** מתחלק ב-$3$ ($\\frac{20}{3} \\notin \\mathbb{Z}$) — **סתירה!**\n\n"
            "לכן הנחת השלילה שגויה, ולא קיימים $a, b \\in \\mathbb{Z}$ המקיימים $6a + 9b = 20$. $\\blacksquare$"
        ),
        "grading_rubric": "ניסוח ברור של הנחת השלילה (25%), הוצאת גורם משותף 3(2a+3b)=20 וציון ש-2a+3b שלם (40%), הסקת הסתירה מכך ש-20 אינו מתחלק ב-3 וסיום ההוכחה (35%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-01-U4-T3",
        "module_id": "BRG-01",
        "atomic_unit_id": "BRG-01-U4",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: הוכחה מלאה באינדוקציה מתמטית לסכום הריבועים $\\sum_{k=1}^{n} k^2$",
        "prompt_md": (
            "הוכח באמצעות **אינדוקציה מתמטית** כי לכל מספר טבעי $n \\in \\mathbb{N}$ מתקיימת הנוסחה:\n"
            "$$\\sum_{k=1}^{n} k^2 = 1^2 + 2^2 + \\dots + n^2 = \\frac{n(n+1)(2n+1)}{6}$$"
        ),
        "options_json": None,
        "hints_json": [
            "בדוק בסיס עבור $n=1$: אגף שמאל הוא $1^2=1$ ואגף ימין הוא $\\frac{1\\cdot 2\\cdot 3}{6}=1$.",
            "בצעד האינדוקציה: פצל את $\\sum_{k=1}^{n+1} k^2 = \\left(\\sum_{k=1}^{n} k^2\\right) + (n+1)^2$, הצב את הנחת האינדוקציה, עשה מכנה משותף $6$ והוצא גורם משותף $(n+1)$.",
        ],
        "official_solution_md": (
            "### 1. בסיס האינדוקציה ($n = 1$)\n"
            "- אגף שמאל: $\\sum_{k=1}^{1} k^2 = 1^2 = 1$.\n"
            "- אגף ימין: $\\frac{1(1+1)(2\\cdot 1 + 1)}{6} = \\frac{1 \\cdot 2 \\cdot 3}{6} = 1$.\n"
            "הבסיס מתקיים ✓.\n\n"
            "### 2. הנחת האינדוקציה\n"
            "נניח כי עבור $n \\in \\mathbb{N}$ כלשהו מתקיים: $\\sum_{k=1}^{n} k^2 = \\frac{n(n+1)(2n+1)}{6}$.\n\n"
            "### 3. צעד האינדוקציה (צ\"ל עבור $n+1$)\n"
            "צריך להוכיח: $\\sum_{k=1}^{n+1} k^2 = \\frac{(n+1)(n+2)(2n+3)}{6}$.\n"
            "נפתח מאגף שמאל ונשתמש בהנחת האינדוקציה:\n"
            "$$\\sum_{k=1}^{n+1} k^2 = \\left(\\sum_{k=1}^{n} k^2\\right) + (n+1)^2 \\stackrel{\\text{הנחה}}{=} \\frac{n(n+1)(2n+1)}{6} + (n+1)^2$$\n"
            "נוציא גורם משותף $\\frac{n+1}{6}$:\n"
            "$$= \\frac{n+1}{6}\\Big(n(2n+1) + 6(n+1)\\Big) = \\frac{n+1}{6}\\left(2n^2 + 7n + 6\\right)$$\n"
            "נפרק את הטרינום $2n^2 + 7n + 6 = (n+2)(2n+3)$:\n"
            "$$= \\frac{(n+1)(n+2)(2n+3)}{6}$$\n"
            "לפי אקסיומת האינדוקציה המתמטית, הנוסחה נכונה לכל $n \\in \\mathbb{N}$. $\\blacksquare$"
        ),
        "grading_rubric": "בדיקת בסיס n=1 בשני האגפים (15%), ניסוח הנחת אינדוקציה וצ\"ל עבור n+1 (20%), שימוש בהנחה ופישוט אלגברי כולל פירוק 2n²+7n+6=(n+2)(2n+3) (55%), מסקנת אינדוקציה (10%).",
        "is_gap_filler": False,
    },

    # =========================================================================
    # BRG-02-U1: אי-שוויונות, ערך מוחלט ואי-שוויון המשולש
    # =========================================================================
    {
        "id": "EX-BRG-02-U1-T1",
        "module_id": "BRG-02",
        "atomic_unit_id": "BRG-02-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: הגדרת ערך מוחלט ופתרון $|2x - 5| < 3$",
        "prompt_md": (
            "מהי קבוצת הפתרונות המדויקת ב-$\\mathbb{R}$ של אי-השוויון:\n"
            "$$|2x - 5| < 3$$"
        ),
        "options_json": [
            {"id": "A", "label": r"$x \in (1, 4)$", "is_correct": True},
            {"id": "B", "label": r"$x \in (-4, 4)$", "is_correct": False},
            {"id": "C", "label": r"$x \in (-\infty, 1) \cup (4, \infty)$", "is_correct": False},
            {"id": "D", "label": r"$x \in [1, 4]$", "is_correct": False},
        ],
        "hints_json": [
            "עבור $a > 0$, אי-השוויון $|u| < a$ שקול ל-$-a < u < a$.",
            "רשום $-3 < 2x - 5 < 3$, הוסף $5$ לכל האגפים וחלק ב-$2$.",
        ],
        "official_solution_md": (
            "**תשובה נכונה: A.**\n\n"
            "$$|2x - 5| < 3 \\iff -3 < 2x - 5 < 3 \\iff 2 < 2x < 8 \\iff 1 < x < 4$$\n"
            "כלומר $x \\in (1, 4)$ (קטע פתוח, כי אי-השוויון חזק $<$)."
        ),
        "grading_rubric": "בחירה נכונה באפשרות A — פירוק תקין של |u|<a לקטע פתוח (100%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-02-U1-T2",
        "module_id": "BRG-02",
        "atomic_unit_id": "BRG-02-U1",
        "tier": 2,
        "exercise_type": "math_calc",
        "title": "פתרון אי-שוויון עם ערכים מוחלטים ושורש ממשי",
        "prompt_md": (
            "מצא את כל הערכים הממשיים $x \\in \\mathbb{R}$ המקיימים את אי-השוויון:\n"
            "$$|x - 2| < \\sqrt{x + 4}$$\n"
            "הקפד לרשום במפורש את תחום ההגדרה ולנמק כל העלאה בריבוע."
        ),
        "options_json": None,
        "hints_json": [
            "קודם כל בדוק תחום הגדרה של השורש: $x + 4 \\ge 0 \\iff x \\ge -4$.",
            "שני האגפים אי-שליליים בכל תחום ההגדרה ($|x-2| \\ge 0$ וגם $\\sqrt{x+4} \\ge 0$), ולכן העלאה בריבוע שומרת על שקילות!",
        ],
        "official_solution_md": (
            "1. **תחום הגדרה:** $x + 4 \\ge 0 \\implies x \\ge -4$.\n"
            "2. **העלאה בריבוע:** שני האגפים אי-שליליים לכל $x \\ge -4$, ולכן:\n"
            "   $$(x - 2)^2 < x + 4 \\iff x^2 - 4x + 4 < x + 4 \\iff x^2 - 5x < 0 \\iff x(x - 5) < 0$$\n"
            "3. **פתרון הפרבולה:** $0 < x < 5$.\n"
            "4. **חיתוך עם תחום ההגדרה ($x \\ge -4$):**\n"
            "   $$x \\in (0, 5) \\quad \\blacksquare$$"
        ),
        "grading_rubric": "תחום הגדרה x≥-4 (20%), נימוק אי-שליליות והעלאה בריבוע (25%), פישוט ל-x(x-5)<0 (35%), חיתוך ותשובה סופית (0,5) (20%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-02-U1-T3",
        "module_id": "BRG-02",
        "atomic_unit_id": "BRG-02-U1",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: הוכחת אי-שוויון המשולש ההפוך ופתרון $|x-1| + |x+2| \\le 5$",
        "prompt_md": (
            "1. הוכח לכל $a, b \\in \\mathbb{R}$ את **אי-שוויון המשולש ההפוך**:\n"
            "   $$\\big||a| - |b|\\big| \\le |a - b|$$\n"
            "2. מצא את כל הפתרונות הממשיים $x \\in \\mathbb{R}$ של $|x - 1| + |x + 2| \\le 5$."
        ),
        "options_json": None,
        "hints_json": [
            "בסעיף 1 כתוב $a = (a-b) + b$ והפעל את אי-שוויון המשולש הרגיל לקבלת $|a|-|b| \\le |a-b|$, ובצע אותו דבר על $b = (b-a) + a$.",
            "בסעיף 2 פצל את ציר המספרים לפי נקודות האיפוס $x=-2$ ו-$x=1$ לשלושה תחומים: $x < -2$, $-2 \\le x \\le 1$, $x > 1$.",
        ],
        "official_solution_md": (
            "### חלק 1 — הוכחת אי-שוויון המשולש ההפוך\n"
            "לפי אי-שוויון המשולש הרגיל:\n"
            "$$|a| = |(a - b) + b| \\le |a - b| + |b| \\implies |a| - |b| \\le |a - b|$$\n"
            "באופן סימטרי:\n"
            "$$|b| = |(b - a) + a| \\le |b - a| + |a| = |a - b| + |a| \\implies -(|a| - |b|) = |b| - |a| \\le |a - b|$$\n"
            "משני אי-השוויונים יחד נובע $\\big||a| - |b|\\big| \\le |a - b|$.\n\n"
            "### חלק 2 — פתרון $|x - 1| + |x + 2| \\le 5$\n"
            "- **תחום 1 ($x < -2$):** $-(x-1) - (x+2) \\le 5 \\implies -2x - 1 \\le 5 \\implies x \\ge -3$, חיתוך: $[-3, -2)$.\n"
            "- **תחום 2 ($-2 \\le x \\le 1$):** $-(x-1) + (x+2) = 3 \\le 5$ — נכון תמיד! חיתוך: $[-2, 1]$.\n"
            "- **תחום 3 ($x > 1$):** $(x-1) + (x+2) \\le 5 \\implies 2x + 1 \\le 5 \\implies x \\le 2$, חיתוך: $(1, 2]$.\n"
            "- **איחוד כל הפתרונות:** $x \\in [-3, 2]$. $\\blacksquare$"
        ),
        "grading_rubric": "הוכחת שני הכיוונים של אי-שוויון המשולש ההפוך (50%), פיצול ל-3 תחומים ב-x=-2,1 (25%), איחוד נכון לקטע [-3,2] (25%).",
        "is_gap_filler": False,
    },

    # =========================================================================
    # BRG-02-U2: טריגונומטריה ברדיאנים, זהויות מפתח ופונקציות הפוכות (arcsin, arccos, arctan)
    # =========================================================================
    {
        "id": "EX-BRG-02-U2-T1",
        "module_id": "BRG-02",
        "atomic_unit_id": "BRG-02-U2",
        "tier": 1,
        "exercise_type": "math_calc",
        "title": "חישוב מדויק של $\\sin(\\arctan x)$ באמצעות משולש ישר-זווית",
        "prompt_md": (
            "מצא ביטוי אלגברי מדויק (ללא פונקציות טריגונומטריות) עבור:\n"
            "$$\\sin(\\arctan x), \\quad x \\in \\mathbb{R}$$\n"
            "והסבר מדוע הביטוי נכון גם עבור $x < 0$."
        ),
        "options_json": None,
        "hints_json": [
            "סמן $\\theta = \\arctan x$. אז $\\theta \\in (-\\frac{\\pi}{2}, \\frac{\\pi}{2})$, $\\tan\\theta = x$, ו-$\\cos\\theta > 0$.",
            "השתמש בזהות $1 + \\tan^2\\theta = \\frac{1}{\\cos^2\\theta}$ ובכך ש-$\\sin\\theta = \\tan\\theta \\cdot \\cos\\theta$.",
        ],
        "official_solution_md": (
            "נסמן $\\theta = \\arctan x \\in \\left(-\\frac{\\pi}{2}, \\frac{\\pi}{2}\\right)$. אז $\\tan\\theta = x$.\n"
            "בתחום $\\left(-\\frac{\\pi}{2}, \\frac{\\pi}{2}\\right)$ מתקיים תמיד $\\cos\\theta > 0$.\n"
            "מהזהות $1 + \\tan^2\\theta = \\frac{1}{\\cos^2\\theta}$ נקבל:\n"
            "$$\\cos\\theta = \\frac{1}{\\sqrt{1 + \\tan^2\\theta}} = \\frac{1}{\\sqrt{1 + x^2}}$$\n"
            "ולכן:\n"
            "$$\\sin(\\arctan x) = \\sin\\theta = \\tan\\theta \\cdot \\cos\\theta = \\frac{x}{\\sqrt{1 + x^2}}$$\n"
            "מאחר שהמכנה חיובי והמונה $x$ שומר על הסימן של $\\theta$, הנוסחה תקפה לכל $x \\in \\mathbb{R}$ (גם עבור $x < 0$). $\\blacksquare$"
        ),
        "grading_rubric": "סימון θ=arctan(x) וטווח (-π/2,π/2) (25%), הוכחת cos(θ)=1/√(1+x²) כולל סימן חיובי (40%), קבלת x/√(1+x²) והתייחסות ל-x<0 (35%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-02-U2-T2",
        "module_id": "BRG-02",
        "atomic_unit_id": "BRG-02-U2",
        "tier": 2,
        "exercise_type": "math_calc",
        "title": "רדיאנים, תחום וטווח של $\\arcsin, \\arccos$ ופישוט $\\cos(2\\arcsin x)$",
        "prompt_md": (
            "1. חשב במדויק ברדיאנים: $\\arcsin\\!\\left(-\\frac{\\sqrt{3}}{2}\\right)$ ו-$\\arccos\\!\\left(-\\frac{1}{2}\\right)$.\n"
            "2. פשט לביטוי פולינומי נקי לכל $x \\in [-1, 1]$ את $\\cos(2\\arcsin x)$.\n"
            "3. מדוע $\\arcsin\\!\\left(\\sin\\frac{5\\pi}{6}\\right) \\ne \\frac{5\\pi}{6}$? מהו הערך האמיתי?"
        ),
        "options_json": None,
        "hints_json": [
            "טווח $\\arcsin$ הוא $[-\\frac{\\pi}{2}, \\frac{\\pi}{2}]$ וטווח $\\arccos$ הוא $[0, \\pi]$.",
            "השתמש בזהות הזווית הכפולה $\\cos(2\\alpha) = 1 - 2\\sin^2\\alpha$.",
        ],
        "official_solution_md": (
            "1. **ערכים ברדיאנים:**\n"
            "   - $\\arcsin\\!\\left(-\\frac{\\sqrt{3}}{2}\\right) = -\\frac{\\pi}{3}$ (בטווח $[-\\frac{\\pi}{2}, \\frac{\\pi}{2}]$).\n"
            "   - $\\arccos\\!\\left(-\\frac{1}{2}\\right) = \\frac{2\\pi}{3}$ (בטווח $[0, \\pi]$).\n"
            "2. **פישוט $\\cos(2\\arcsin x)$:** נסמן $\\alpha = \\arcsin x$ ואז $\\sin\\alpha = x$. לפי זהות הזווית הכפולה:\n"
            "   $$\\cos(2\\arcsin x) = \\cos(2\\alpha) = 1 - 2\\sin^2\\alpha = 1 - 2x^2$$\n"
            "3. **זהירות בטווח $\\arcsin$:** $\\frac{5\\pi}{6} \\notin [-\\frac{\\pi}{2}, \\frac{\\pi}{2}]$. כיוון ש-$\\sin\\frac{5\\pi}{6} = \\frac{1}{2}$, מקבלים:\n"
            "   $$\\arcsin\\!\\left(\\sin\\frac{5\\pi}{6}\\right) = \\arcsin\\!\\left(\\frac{1}{2}\\right) = \\frac{\\pi}{6} \\quad \\blacksquare$$"
        ),
        "grading_rubric": "חישוב נכון של -π/3 ו-2π/3 (30%), פישוט cos(2arcsin x)=1-2x² (35%), הסבר טווח arcsin ותשובה π/6 (35%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-02-U2-T3",
        "module_id": "BRG-02",
        "atomic_unit_id": "BRG-02-U2",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: זהויות ההצבה האוניברסלית $t = \\tan(\\theta/2)$",
        "prompt_md": (
            "עבור $\\theta \\in (-\\pi, \\pi)$, נסמן $t = \\tan\\!\\left(\\frac{\\theta}{2}\\right)$.\n"
            "הוכח באמצעות זהויות טריגונומטריות של חצי-זווית כי:\n"
            "$$\\sin\\theta = \\frac{2t}{1 + t^2}, \\qquad \\cos\\theta = \\frac{1 - t^2}{1 + t^2}$$\n"
            "ואז השתמש בזהויות כדי לפתור את המשוואה $\\sin\\theta + \\cos\\theta = 1$ בתחום $(-\\pi, \\pi)$."
        ),
        "options_json": None,
        "hints_json": [
            "כתוב $\\sin\\theta = 2\\sin(\\theta/2)\\cos(\\theta/2) = \\frac{2\\sin(\\theta/2)\\cos(\\theta/2)}{\\cos^2(\\theta/2)+\\sin^2(\\theta/2)}$ וחלק מונה ומכנה ב-$\\cos^2(\\theta/2)$.",
            "עבור $\\cos\\theta$ עשה אותו תרגיל עם $\\cos\\theta = \\cos^2(\\theta/2) - \\sin^2(\\theta/2)$.",
        ],
        "official_solution_md": (
            "נסמן $\\alpha = \\theta/2 \\in (-\\pi/2, \\pi/2)$, כך ש-$\\cos\\alpha \\ne 0$ ו-$t = \\tan\\alpha$.\n\n"
            "1. **הוכחה עבור $\\sin\\theta$:**\n"
            "   $$\\sin\\theta = \\frac{2\\sin\\alpha\\cos\\alpha}{\\cos^2\\alpha + \\sin^2\\alpha} = \\frac{2\\tan\\alpha}{1 + \\tan^2\\alpha} = \\frac{2t}{1 + t^2}$$\n"
            "2. **הוכחה עבור $\\cos\\theta$:**\n"
            "   $$\\cos\\theta = \\frac{\\cos^2\\alpha - \\sin^2\\alpha}{\\cos^2\\alpha + \\sin^2\\alpha} = \\frac{1 - \\tan^2\\alpha}{1 + \\tan^2\\alpha} = \\frac{1 - t^2}{1 + t^2}$$\n"
            "3. **פתרון $\\sin\\theta + \\cos\\theta = 1$:**\n"
            "   $$\\frac{2t + 1 - t^2}{1 + t^2} = 1 \\implies 2t + 1 - t^2 = 1 + t^2 \\implies 2t(1 - t) = 0 \\implies t \\in \\{0, 1\\}$$\n"
            "   לכן $\\theta/2 = 0 \\implies \\theta = 0$, או $\\theta/2 = \\pi/4 \\implies \\theta = \\pi/2$. $\\blacksquare$"
        ),
        "grading_rubric": "הוכחת sin(θ)=2t/(1+t²) (35%), הוכחת cos(θ)=(1-t²)/(1+t²) (35%), פתרון המשוואה לקבלת θ=0, π/2 (30%).",
        "is_gap_filler": False,
    },

    # =========================================================================
    # BRG-02-U3: אקספוננט (e^x), לוגריתם טבעי (ln x) ופונקציות היפרבוליות
    # =========================================================================
    {
        "id": "EX-BRG-02-U3-T1",
        "module_id": "BRG-02",
        "atomic_unit_id": "BRG-02-U3",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: חוקי $\\ln x$, תחום הגדרה וערכי $\\sinh 0, \\cosh 0$",
        "prompt_md": (
            "פתור את המשוואה הלוגריתמית $\\ln(x^2 - 3) = \\ln(2x)$, וחשב את $\\sinh(0)$ ו-$\\cosh(0)$.\n"
            "מהי התשובה הנכונה?"
        ),
        "options_json": [
            {"id": "A", "label": r"$x = 3$ וגם $x = -1$; $\sinh(0)=0,\ \cosh(0)=1$", "is_correct": False},
            {"id": "B", "label": r"$x = 3$ בלבד ($x=-1$ נפסל מתחום ההגדרה); $\sinh(0)=0,\ \cosh(0)=1$", "is_correct": True},
            {"id": "C", "label": r"$x = 3$ בלבד; $\sinh(0)=1,\ \cosh(0)=0$", "is_correct": False},
            {"id": "D", "label": r"אין פתרון ממשי; $\sinh(0)=0,\ \cosh(0)=0$", "is_correct": False},
        ],
        "hints_json": [
            "בתוך $\\ln(\\cdot)$ הביטוי חייב להיות **חיובי ממש** ($2x > 0$ וגם $x^2 - 3 > 0$).",
            "הגדרת הפונקציות ההיפרבוליות: $\\sinh x = \\frac{e^x - e^{-x}}{2}$ ו-$\\cosh x = \\frac{e^x + e^{-x}}{2}$.",
        ],
        "official_solution_md": (
            "**תשובה נכונה: B.**\n\n"
            "1. **תחום הגדרה:** $2x > 0 \\implies x > 0$ וגם $x^2 > 3 \\implies x > \\sqrt{3}$.\n"
            "2. **פתרון:** מחח\"ע של $\\ln$ נקבל $x^2 - 3 = 2x \\implies x^2 - 2x - 3 = 0 \\implies (x-3)(x+1) = 0$.\n"
            "   הפתרון $x=-1$ נפסל מתחום ההגדרה, ולכן **$x = 3$** בלבד.\n"
            "3. **פונקציות היפרבוליות באפס:** $\\sinh 0 = \\frac{1-1}{2} = 0$, $\\cosh 0 = \\frac{1+1}{2} = 1$."
        ),
        "grading_rubric": "בחירה נכונה באפשרות B — פסילת פתרון זר בלוגריתם וערכי sinh(0), cosh(0) (100%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-02-U3-T2",
        "module_id": "BRG-02",
        "atomic_unit_id": "BRG-02-U3",
        "tier": 2,
        "exercise_type": "math_proof",
        "title": "פתרון משוואה מעריכית $e^{2x} - 5e^x + 6 = 0$ והוכחת הזהות $\\cosh^2 x - \\sinh^2 x = 1$",
        "prompt_md": (
            "1. מצא את כל הפתרונות הממשיים של המשוואה $e^{2x} - 5e^x + 6 = 0$.\n"
            "2. הוכח מההגדרה של $\\cosh x = \\frac{e^x + e^{-x}}{2}$ ו-$\\sinh x = \\frac{e^x - e^{-x}}{2}$ את הזהות היסודית:\n"
            "   $$\\cosh^2 x - \\sinh^2 x = 1 \\quad \\forall x \\in \\mathbb{R}$$"
        ),
        "options_json": None,
        "hints_json": [
            "בסעיף 1 הצב $t = e^x > 0$ וקבל משוואה ריבועית $t^2 - 5t + 6 = 0$.",
            "בסעיף 2 אפשר להעלות בריבוע כל ביטוי ולהחסיר, או להשתמש בהפרש ריבועים $(\\cosh x + \\sinh x)(\\cosh x - \\sinh x)$!",
        ],
        "official_solution_md": (
            "### חלק 1 — פתרון $e^{2x} - 5e^x + 6 = 0$\n"
            "נסמן $t = e^x > 0$. נקבל $t^2 - 5t + 6 = 0 \\implies (t - 2)(t - 3) = 0$.\n"
            "שני השורשים חיוביים ($t=2, t=3$), ולכן:\n"
            "$$e^x = 2 \\implies x = \\ln 2, \\qquad e^x = 3 \\implies x = \\ln 3$$\n\n"
            "### חלק 2 — הוכחת $\\cosh^2 x - \\sinh^2 x = 1$\n"
            "נחשב ישירות:\n"
            "$$\\cosh^2 x - \\sinh^2 x = \\frac{(e^x + e^{-x})^2 - (e^x - e^{-x})^2}{4} = \\frac{(e^{2x} + 2 + e^{-2x}) - (e^{2x} - 2 + e^{-2x})}{4} = \\frac{4}{4} = 1 \\quad \\blacksquare$$"
        ),
        "grading_rubric": "הצבת t=e^x ופתרון x=ln 2, ln 3 (45%), פיתוח מלא מהגדרת cosh ו-sinh להוכחת הזהות השווה 1 (55%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-02-U3-T3",
        "module_id": "BRG-02",
        "atomic_unit_id": "BRG-02-U3",
        "tier": 3,
        "exercise_type": "math_proof",
        "title": "רמת מבחן: גזירת הנוסחה המפורשת ל-$\operatorname{arsinh}(x) = \\ln(x + \\sqrt{x^2 + 1})$",
        "prompt_md": (
            "הפונקציה $y = \\sinh(u) = \\frac{e^u - e^{-u}}{2}$ היא הפיכה מעל $\\mathbb{R}$.\n"
            "פתור את המשוואה $\\frac{e^u - e^{-u}}{2} = x$ עבור $u$ במונחי $x$, והוכח כי הפונקציה ההפוכה היא:\n"
            "$$\\operatorname{arsinh}(x) = \\ln\\!\\left(x + \\sqrt{x^2 + 1}\\right) \\quad \\forall x \\in \\mathbb{R}$$\n"
            "הסבר מדוע השורש השני של המשוואה הריבועית נפסל לכל $x \\in \\mathbb{R}$."
        ),
        "options_json": None,
        "hints_json": [
            "כפול את $\\frac{e^u - e^{-u}}{2} = x$ ב-$2e^u$ כדי לקבל משוואה ריבועית ב-$t = e^u$: $t^2 - 2xt - 1 = 0$.",
            "שים לב כי $\\sqrt{x^2 + 1} > |x| \\ge x$, ולכן $x - \\sqrt{x^2+1} < 0$ לא יכול להיות שווה ל-$e^u > 0$!",
        ],
        "official_solution_md": (
            "נתחיל מ-$\\frac{e^u - e^{-u}}{2} = x$. נכפול ב-$2e^u$ ונסמן $t = e^u > 0$:\n"
            "$$e^{2u} - 1 = 2x e^u \\implies t^2 - 2xt - 1 = 0$$\n"
            "לפי נוסחת השורשים:\n"
            "$$t = \\frac{2x \\pm \\sqrt{4x^2 + 4}}{2} = x \\pm \\sqrt{x^2 + 1}$$\n"
            "מכיוון ש-$\\sqrt{x^2 + 1} > \\sqrt{x^2} = |x| \\ge x$ לכל $x \\in \\mathbb{R}$, מתקיים:\n"
            "- $x - \\sqrt{x^2 + 1} < 0$ — נפסל כי $t = e^u > 0$ תמיד!\n"
            "- $x + \\sqrt{x^2 + 1} > 0$ — הפתרון היחיד החוקי.\n\n"
            "נפעיל $\\ln$ על שני האגפים של $e^u = x + \\sqrt{x^2 + 1}$:\n"
            "$$u = \\operatorname{arsinh}(x) = \\ln\\!\\left(x + \\sqrt{x^2 + 1}\\right) \\quad \\blacksquare$$"
        ),
        "grading_rubric": "המרה למשוואה ריבועית t²-2xt-1=0 (30%), פתרון x±√(x²+1) (25%), נימוק מפורש לפסילת השורש השלילי כי √(x²+1)>|x| ו-e^u>0 (30%), הפעלת ln וקבלת הנוסחה (15%).",
        "is_gap_filler": False,
    },

    # =========================================================================
    # BRG-03-U1: וקטורים ב-2D ו-3D, מכפלה סקלרית ומכפלה וקטורית
    # =========================================================================
    {
        "id": "EX-BRG-03-U1-T1",
        "module_id": "BRG-03",
        "atomic_unit_id": "BRG-03-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: מכפלה סקלרית, היטל ומכפלה וקטורית ב-$\\mathbb{R}^3$",
        "prompt_md": (
            "נתונים הוקטורים $\\vec{a} = (1, 2, 0)$ ו-$\\vec{b} = (2, -1, 3)$.\n"
            "מהם המכפלה הסקלרית $\\vec{a} \\cdot \\vec{b}$ והמכפלה הוקטורית $\\vec{a} \\times \\vec{b}$?"
        ),
        "options_json": [
            {"id": "A", "label": r"$\vec{a}\cdot\vec{b} = 0$ (מאונכים), ו-$\vec{a}\times\vec{b} = (6, -3, -5)$", "is_correct": True},
            {"id": "B", "label": r"$\vec{a}\cdot\vec{b} = 4$, ו-$\vec{a}\times\vec{b} = (6, 3, -5)$", "is_correct": False},
            {"id": "C", "label": r"$\vec{a}\cdot\vec{b} = 0$, ו-$\vec{a}\times\vec{b} = (-6, 3, 5)$", "is_correct": False},
            {"id": "D", "label": r"$\vec{a}\cdot\vec{b} = 0$, ו-$\vec{a}\times\vec{b} = (6, -3, 5)$", "is_correct": False},
        ],
        "hints_json": [
            "מכפלה סקלרית: $\\vec{a}\\cdot\\vec{b} = 1\\cdot 2 + 2\\cdot(-1) + 0\\cdot 3$.",
            "מכפלה וקטורית בדטרמיננטה: $\\hat{i}(2\\cdot 3 - 0) - \\hat{j}(1\\cdot 3 - 0) + \\hat{k}(1\\cdot(-1) - 2\\cdot 2)$.",
        ],
        "official_solution_md": (
            "**תשובה נכונה: A.**\n\n"
            "- $\\vec{a}\\cdot\\vec{b} = 1(2) + 2(-1) + 0(3) = 0$ (ולכן $\\vec{a} \\perp \\vec{b}$).\n"
            "- $\\vec{a}\\times\\vec{b} = (2\\cdot 3 - 0,\\ -(1\\cdot 3 - 0),\\ 1\\cdot(-1) - 2\\cdot 2) = (6, -3, -5)$.\n"
            "- בדיקת אורתוגונליות: $\\vec{a}\\cdot(6,-3,-5) = 6 - 6 + 0 = 0$ ✓."
        ),
        "grading_rubric": "בחירה נכונה באפשרות A — חישוב מדויק של מכפלה סקלרית ווקטורית כולל סימנים (100%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-03-U1-T2",
        "module_id": "BRG-03",
        "atomic_unit_id": "BRG-03-U1",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "שטח משולש ווקטור יחידה מאונך למישור ב-$\\mathbb{R}^3$",
        "prompt_md": (
            "נתונות שלוש נקודות במרחב: $A(1, 0, 1)$, $B(3, 2, 1)$ ו-$C(1, 3, 2)$.\n"
            "1. חשב את הוקטורים $\\vec{u} = \\overrightarrow{AB}$ ו-$\\vec{v} = \\overrightarrow{AC}$ ואת הזווית ביניהם.\n"
            "2. מצא את **שטח המשולש** $\\triangle ABC$ ואת **וקטור היחידה** $\\hat{n}$ המאונך למישור המשולש (עם רכיב $z > 0$)."
        ),
        "options_json": None,
        "hints_json": [
            "שטח המשולש שווה לחצי אורך המכפלה הוקטורית: $S = \\frac{1}{2}|\\vec{u} \\times \\vec{v}|$.",
            "וקטור יחידה מאונך הוא $\\hat{n} = \\frac{\\vec{u} \\times \\vec{v}}{|\\vec{u} \\times \\vec{v}|}$ (וודא שהרכיב השלישי חיובי).",
        ],
        "official_solution_md": (
            "1. $\\vec{u} = B - A = (2, 2, 0)$, $\\vec{v} = C - A = (0, 3, 1)$.\n"
            "   $$\\cos\\theta = \\frac{\\vec{u}\\cdot\\vec{v}}{|\\vec{u}||\\vec{v}|} = \\frac{6}{\\sqrt{8}\\cdot\\sqrt{10}} = \\frac{6}{4\\sqrt{5}} = \\frac{3}{2\\sqrt{5}}$$\n"
            "2. **מכפלה וקטורית:**\n"
            "   $$\\vec{u} \\times \\vec{v} = (2\\cdot 1 - 0,\\ -(2\\cdot 1 - 0),\\ 2\\cdot 3 - 0) = (2, -2, 6)$$\n"
            "   אורכו: $|\\vec{u} \\times \\vec{v}| = \\sqrt{4 + 4 + 36} = \\sqrt{44} = 2\\sqrt{11}$.\n"
            "   - **שטח המשולש:** $S = \\frac{1}{2}\\cdot 2\\sqrt{11} = \\sqrt{11}$.\n"
            "   - **וקטור יחידה מאונך ($z>0$):** $\\hat{n} = \\frac{1}{\\sqrt{11}}(1, -1, 3)$. $\\blacksquare$"
        ),
        "grading_rubric": "מציאת u,v וקוסינוס הזווית (30%), חישוב u×v=(2,-2,6) (30%), שטח √11 ווקטור יחידה מנורמל (1,-1,3)/√11 (40%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-03-U1-T3",
        "module_id": "BRG-03",
        "atomic_unit_id": "BRG-03-U1",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "רמת מבחן: פירוק כוח לרכיב מקביל וניצב לכיוון מדרון תלת-ממדי",
        "prompt_md": (
            "כוח $\\vec{F} = (10, -4, 6)\\,\\text{N}$ פועל על מסה הנעה לאורך מסילה ישרה בכיוון $\\vec{d} = (2, 1, 2)$.\n"
            "1. פרק את $\\vec{F}$ לשני רכיבים: $\\vec{F}_{\\parallel}$ (מקביל למסילה) ו-$\\vec{F}_{\\perp}$ (מאונך למסילה), כך ש-$\\vec{F} = \\vec{F}_{\\parallel} + \\vec{F}_{\\perp}$.\n"
            "2. אמת אלגברית כי $\\vec{F}_{\\parallel} \\cdot \\vec{F}_{\\perp} = 0$ וכי $|\\vec{F}_{\\parallel}|^2 + |\\vec{F}_{\\perp}|^2 = |\\vec{F}|^2$."
        ),
        "options_json": None,
        "hints_json": [
            "חשב קודם את וקטור היחידה $\\hat{d} = \\frac{\\vec{d}}{|\\vec{d}|}$. שים לב ש-$|\\vec{d}| = \\sqrt{4+1+4} = 3$.",
            "היטל הכוח על המסילה הוא $\\vec{F}_{\\parallel} = (\\vec{F}\\cdot\\hat{d})\\hat{d}$, והרכיב הניצב הוא $\\vec{F}_{\\perp} = \\vec{F} - \\vec{F}_{\\parallel}$.",
        ],
        "official_solution_md": (
            "1. **וקטור יחידה:** $|\\vec{d}| = \\sqrt{2^2+1^2+2^2} = 3 \\implies \\hat{d} = \\frac{1}{3}(2, 1, 2)$.\n"
            "   - **רכיב מקביל:** $\\vec{F}\\cdot\\hat{d} = \\frac{20 - 4 + 12}{3} = \\frac{28}{3}\\,\\text{N}$, ולכן:\n"
            "     $$\\vec{F}_{\\parallel} = \\frac{28}{9}(2, 1, 2) = \\left(\\frac{56}{9},\\ \\frac{28}{9},\\ \\frac{56}{9}\\right)\\,\\text{N}$$\n"
            "   - **רכיב ניצב:**\n"
            "     $$\\vec{F}_{\\perp} = \\vec{F} - \\vec{F}_{\\parallel} = \\left(\\frac{34}{9},\\ -\\frac{64}{9},\\ -\\frac{2}{9}\\right)\\,\\text{N}$$\n"
            "2. **אימות:** $\\vec{F}_{\\parallel} \\cdot \\vec{F}_{\\perp} \\propto 2(34) + 1(-64) + 2(-2) = 68 - 64 - 4 = 0$ ✓, "
            "וגם $|\\vec{F}|^2 = 152 = \\frac{784}{9} + \\frac{5256}{81} = \\frac{784}{9} + \\frac{584}{9} = \\frac{1368}{9} = 152$ ✓. $\\blacksquare$"
        ),
        "grading_rubric": "וקטור יחידה d̂=(2,1,2)/3 (20%), חישוב F_parallel (35%), חישוב F_perp (25%), אימות אורתוגונליות ופיתגורס (20%).",
        "is_gap_filler": False,
    },

    # =========================================================================
    # BRG-03-U2: גזירה ואינטגרציה טכנית של מיקום, מהירות ותאוצה תלויי-זמן
    # =========================================================================
    {
        "id": "EX-BRG-03-U2-T1",
        "module_id": "BRG-03",
        "atomic_unit_id": "BRG-03-U2",
        "tier": 1,
        "exercise_type": "physics_problem",
        "title": "חימום: גזירה לפי הזמן של וקטור מיקום $\\vec{r}(t)$ למציאת $\\vec{v}(t)$ ו-$\\vec{a}(t)$",
        "prompt_md": (
            "מיקום חלקיק במישור נתון ביחידות SI על ידי:\n"
            "$$\\vec{r}(t) = (3t^2 - 4t)\\hat{i} + (2t^3 - 6t)\\hat{j}$$\n"
            "חשב את וקטור המהירות $\\vec{v}(t)$, את וקטור התאוצה $\\vec{a}(t)$, ואת גודל המהירות $|\\vec{v}(1)|$ ברגע $t = 1\\,\\text{s}$."
        ),
        "options_json": None,
        "hints_json": [
            "גוזרים כל רכיב בנפרד לפי $t$: $\\vec{v}(t) = \\dot{x}(t)\\hat{i} + \\dot{y}(t)\\hat{j}$ ו-$\\vec{a}(t) = \\ddot{x}(t)\\hat{i} + \\ddot{y}(t)\\hat{j}$.",
            "גודל וקטור המהירות הוא $|\\vec{v}| = \\sqrt{v_x^2 + v_y^2}$.",
        ],
        "official_solution_md": (
            "1. **מהירות:** $\\vec{v}(t) = \\frac{d\\vec{r}}{dt} = (6t - 4)\\hat{i} + (6t^2 - 6)\\hat{j}\\,\\text{m/s}$.\n"
            "2. **תאוצה:** $\\vec{a}(t) = \\frac{d\\vec{v}}{dt} = 6\\hat{i} + 12t\\hat{j}\\,\\text{m/s}^2$.\n"
            "3. **ברגע $t = 1\\,\\text{s}$:** $\\vec{v}(1) = 2\\hat{i} + 0\\hat{j}$, ולכן גודל המהירות הוא $|\\vec{v}(1)| = 2\\,\\text{m/s}$. $\\blacksquare$"
        ),
        "grading_rubric": "נגזרת ראשונה v(t) מדויקת (40%), נגזרת שנייה a(t) מדויקת (35%), הצבה ב-t=1 וגודל 2 m/s (25%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-03-U2-T2",
        "module_id": "BRG-03",
        "atomic_unit_id": "BRG-03-U2",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "אינטגרציה של תאוצה תלוית-זמן עם תנאי התחלה $\\vec{r}(0), \\vec{v}(0)$",
        "prompt_md": (
            "חלקיק נע בתאוצה $\\vec{a}(t) = 4\\cos(2t)\\hat{i} + 6t\\hat{j}\\,\\text{m/s}^2$.\n"
            "ידוע כי ברגע $t = 0$: $\\vec{v}(0) = 3\\hat{i} - 2\\hat{j}\\,\\text{m/s}$ ו-$\\vec{r}(0) = \\hat{j}\\,\\text{m}$.\n"
            "מצא את $\\vec{v}(t)$ ואת $\\vec{r}(t)$ לכל $t \\ge 0$."
        ),
        "options_json": None,
        "hints_json": [
            "אינטגרל של $4\\cos(2t)$ הוא $2\\sin(2t) + C_x$, ואל תשכח לקבוע את קבוע האינטגרציה בעזרת תנאי ההתחלה ב-$t=0$!",
            "אינטגרל של $2\\sin(2t)$ הוא $-\\cos(2t)$, ושים לב ש-$\\cos(0) = 1$ (לא אפס!) ולכן קבוע האינטגרציה של $x(t)$ אינו אפס!",
        ],
        "official_solution_md": (
            "1. **מהירות (אינטגרציה ראשונה):**\n"
            "   - $v_x(t) = \\int 4\\cos(2t)\\,dt = 2\\sin(2t) + C_1$. מ-$v_x(0) = 3 \\implies C_1 = 3$.\n"
            "   - $v_y(t) = \\int 6t\\,dt = 3t^2 + C_2$. מ-$v_y(0) = -2 \\implies C_2 = -2$.\n"
            "   $$\\vec{v}(t) = (2\\sin(2t) + 3)\\hat{i} + (3t^2 - 2)\\hat{j}$$\n"
            "2. **מיקום (אינטגרציה שנייה):**\n"
            "   - $x(t) = -\\cos(2t) + 3t + D_1$. מ-$x(0) = 0 \\implies -1 + D_1 = 0 \\implies D_1 = 1$.\n"
            "   - $y(t) = t^3 - 2t + D_2$. מ-$y(0) = 1 \\implies D_2 = 1$.\n"
            "   $$\\vec{r}(t) = (1 - \\cos(2t) + 3t)\\hat{i} + (t^3 - 2t + 1)\\hat{j} \\quad \\blacksquare$$"
        ),
        "grading_rubric": "אינטגרציה מדויקת ל-v(t) כולל קבועים (45%), אינטגרציה מדויקת ל-r(t) כולל D1=1 (45%), כתיב וקטורי מסודר (10%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-03-U2-T3",
        "module_id": "BRG-03",
        "atomic_unit_id": "BRG-03-U2",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "רמת מבחן: תאוצה משיקית, ניצבת והבדל בין העתק לדרך כוללת",
        "prompt_md": (
            "חלקיק נע על ציר $x$ במהירות $v(t) = 3t^2 - 12t + 9\\,\\text{m/s}$ בקטע הזמן $0 \\le t \\le 4\\,\\text{s}$.\n"
            "1. חשב את **ההעתק הכולל** $\\Delta x = \\int_0^4 v(t)\\,dt$.\n"
            "2. חשב את **הדרך הכוללת (המרחק שעבר החלקיק)** $s = \\int_0^4 |v(t)|\\,dt$.\n"
            "3. באילו זמנים החלקיק מאיץ (גודל מהירותו גדל, כלומר $v(t)\\cdot a(t) > 0$)?"
        ),
        "options_json": None,
        "hints_json": [
            "פרק את המהירות לגורמים: $v(t) = 3(t^2 - 4t + 3) = 3(t-1)(t-3)$ כדי לראות היכן $v(t) < 0$.",
            "הדרך הכוללת דורשת פיצול האינטגרל ל-$[0,1]$, $[1,3]$ (עם סימן מינוס!) ו-$[3,4]$.",
        ],
        "official_solution_md": (
            "1. **העתק כולל:** $x(t) - x(0) = [t^3 - 6t^2 + 9t]_0^4 = 64 - 96 + 36 = 4\\,\\text{m}$.\n"
            "2. **פירוק ודרך כוללת:** $v(t) = 3(t-1)(t-3)$, ולכן $v(t) < 0$ ב-$(1,3)$.\n"
            "   - ב-$[0,1]$: $[t^3-6t^2+9t]_0^1 = 4\\,\\text{m}$.\n"
            "   - ב-$[1,3]$: $[t^3-6t^2+9t]_1^3 = 0 - 4 = -4\\,\\text{m}$ (מרחק $+4\\,\\text{m}$).\n"
            "   - ב-$[3,4]$: $4 - 0 = 4\\,\\text{m}$.\n"
            "   סה\"כ דרך: $s = 4 + 4 + 4 = 12\\,\\text{m}$ (פי 3 מההעתק!).\n"
            "3. **האצה ($v\\cdot a > 0$):** $a(t) = 6t - 12 = 6(t-2)$. מכפלת הסימנים חיובית ב-$t \\in (1, 2) \\cup (3, 4)$. $\\blacksquare$"
        ),
        "grading_rubric": "חישוב העתק 4m (25%), פיצול ב-t=1,3 וחישוב דרך כוללת 12m (45%), מציאת תחומי v·a>0 ב-(1,2)∪(3,4) (30%).",
        "is_gap_filler": False,
    },

    # =========================================================================
    # BRG-03-U3: קואורדינטות פולריות (קוטביות) וגזירת וקטורי יחידה מסתובבים
    # =========================================================================
    {
        "id": "EX-BRG-03-U3-T1",
        "module_id": "BRG-03",
        "atomic_unit_id": "BRG-03-U3",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: נגזרות הזמן של וקטורי היחידה הפולריים $\\hat{r}$ ו-$\\hat{\\theta}$",
        "prompt_md": (
            "ידוע כי $\\hat{r} = \\cos\\theta\\,\\hat{i} + \\sin\\theta\\,\\hat{j}$ ו-$\\hat{\\theta} = -\\sin\\theta\\,\\hat{i} + \\cos\\theta\\,\\hat{j}$, "
            "כאשר $\\theta = \\theta(t)$.\n"
            "מהן הנגזרות לפי הזמן $\\dot{\\hat{r}}$ ו-$\\dot{\\hat{\\theta}}$?"
        ),
        "options_json": [
            {"id": "A", "label": r"$\dot{\hat{r}} = \dot{\theta}\,\hat{\theta}$ ו-$\dot{\hat{\theta}} = -\dot{\theta}\,\hat{r}$", "is_correct": True},
            {"id": "B", "label": r"$\dot{\hat{r}} = -\dot{\theta}\,\hat{\theta}$ ו-$\dot{\hat{\theta}} = \dot{\theta}\,\hat{r}$", "is_correct": False},
            {"id": "C", "label": r"$\dot{\hat{r}} = 0$ ו-$\dot{\hat{\theta}} = 0$ כי אורכם קבוע $1$", "is_correct": False},
            {"id": "D", "label": r"$\dot{\hat{r}} = \dot{r}\,\hat{\theta}$ ו-$\dot{\hat{\theta}} = -\dot{r}\,\hat{r}$", "is_correct": False},
        ],
        "hints_json": [
            "הפעל את כלל השרשרת: $\\frac{d}{dt}(\\cos\\theta(t)) = -\\sin\\theta\\cdot\\dot{\\theta}$.",
            "אורכו של $\\hat{r}$ קבוע ($1$), אבל **הכיוון** שלו מסתובב ולכן הנגזרת מאונכת לו (בכיוון $\\hat{\\theta}$).",
        ],
        "official_solution_md": (
            "**תשובה נכונה: A.**\n\n"
            "$$\\dot{\\hat{r}} = (-\\sin\\theta\\,\\hat{i} + \\cos\\theta\\,\\hat{j})\\dot{\\theta} = \\dot{\\theta}\\,\\hat{\\theta}$$\n"
            "$$\\dot{\\hat{\\theta}} = (-\\cos\\theta\\,\\hat{i} - \\sin\\theta\\,\\hat{j})\\dot{\\theta} = -\\dot{\\theta}\\,\\hat{r}$$"
        ),
        "grading_rubric": "בחירה נכונה באפשרות A — גזירת וקטורי יחידה פולריים עם כלל השרשרת (100%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-03-U3-T2",
        "module_id": "BRG-03",
        "atomic_unit_id": "BRG-03-U3",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "גזירת וקטור מיקום $\\vec{r} = r\\hat{r}$ לקבלת מהירות ותאוצה פולריות",
        "prompt_md": (
            "החל מ-$\\vec{r}(t) = r(t)\\hat{r}(t)$ והקשרים $\\dot{\\hat{r}} = \\dot{\\theta}\\hat{\\theta}$, $\\dot{\\hat{\\theta}} = -\\dot{\\theta}\\hat{r}$:\n"
            "1. גזור פעם ראשונה לקבלת וקטור המהירות $\\vec{v} = \\dot{r}\\hat{r} + r\\dot{\\theta}\\hat{\\theta}$.\n"
            "2. גזור פעם שנייה לקבלת וקטור התאוצה המלא בקואורדינטות פולריות:\n"
            "   $$\\vec{a} = (\\ddot{r} - r\\dot{\\theta}^2)\\hat{r} + (r\\ddot{\\theta} + 2\\dot{r}\\dot{\\theta})\\hat{\\theta}$$\n"
            "3. מהו הביטוי שמתקבל במקרה הפרטי של תנועה מעגלית קצובה ($r = R$, $\\dot{\\theta} = \\omega = \\text{const}$)?"
        ),
        "options_json": None,
        "hints_json": [
            "השתמש בכלל המכפלה על כל איבר, ובמיוחד על מכפלת שלוש הפונקציות $r\\cdot\\dot{\\theta}\\cdot\\hat{\\theta}$.",
            "אסוף יחד את מקדמי $\\hat{r}$ ואת מקדמי $\\hat{\\theta}$ — כך מופיע איבר קוריוליס $2\\dot{r}\\dot{\\theta}\\hat{\\theta}$!",
        ],
        "official_solution_md": (
            "1. **מהירות:** $\\vec{v} = \\frac{d}{dt}(r\\hat{r}) = \\dot{r}\\hat{r} + r\\dot{\\hat{r}} = \\dot{r}\\hat{r} + r\\dot{\\theta}\\hat{\\theta}$.\n"
            "2. **תאוצה:**\n"
            "   $$\\vec{a} = \\ddot{r}\\hat{r} + \\dot{r}(\\dot{\\theta}\\hat{\\theta}) + \\dot{r}\\dot{\\theta}\\hat{\\theta} + r\\ddot{\\theta}\\hat{\\theta} + r\\dot{\\theta}(-\\dot{\\theta}\\hat{r}) = (\\ddot{r} - r\\dot{\\theta}^2)\\hat{r} + (r\\ddot{\\theta} + 2\\dot{r}\\dot{\\theta})\\hat{\\theta}$$\n"
            "3. **תנועה מעגלית קצובה:** $\\dot{r} = \\ddot{r} = \\ddot{\\theta} = 0$, ולכן $\\vec{a} = -R\\omega^2\\hat{r}$ (תאוצה צנטריפטלית פנימה). $\\blacksquare$"
        ),
        "grading_rubric": "גזירת v (25%), גזירת a כולל איסוף 2ṙθ̇ ו-rθ̇² (55%), מקרה פרטי מעגלי קצוב -Rω²r̂ (20%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-03-U3-T3",
        "module_id": "BRG-03",
        "atomic_unit_id": "BRG-03-U3",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "רמת מבחן: חרוז על מוט מסתובב במסלול $r(t) = r_0 e^{kt},\\ \\theta(t) = \\omega t$",
        "prompt_md": (
            "חרוז מחליק החוצה לאורך מוט מסתובב כך ש-$r(t) = r_0 e^{kt}$ ו-$\\theta(t) = \\omega t$ ($r_0, k, \\omega > 0$ קבועים).\n"
            "1. חשב את וקטור המהירות $\\vec{v}(t)$ ואת וקטור התאוצה $\\vec{a}(t)$ בקואורדינטות פולריות.\n"
            "2. עבור איזה יחס $k/\\omega$ הרכיב הרדיאלי של התאוצה מתאפס ($a_r = 0$) בכל רגע $t$?\n"
            "3. הוכח כי הזווית $\\alpha$ בין $\\vec{v}(t)$ לבין $\\hat{r}$ קבועה בזמן."
        ),
        "options_json": None,
        "hints_json": [
            "חשב $\\dot{r} = k r$, $\\ddot{r} = k^2 r$, $\\dot{\\theta} = \\omega$, $\\ddot{\\theta} = 0$ והצב בנוסחאות הפולריות.",
            "הזווית מקיימת $\\tan\\alpha = \\frac{v_\\theta}{v_r}$ — בדוק האם $r(t)$ מצטמצם!",
        ],
        "official_solution_md": (
            "1. $\\dot{r} = kr$, $\\ddot{r} = k^2 r$, $\\dot{\\theta} = \\omega$, $\\ddot{\\theta} = 0$:\n"
            "   - $\\vec{v}(t) = r_0 e^{kt}(k\\hat{r} + \\omega\\hat{\\theta})$.\n"
            "   - $\\vec{a}(t) = r_0 e^{kt}\\Big((k^2 - \\omega^2)\\hat{r} + 2k\\omega\\hat{\\theta}\\Big)$.\n"
            "2. **איפוס תאוצה רדיאלית:** $a_r = 0 \\iff k^2 - \\omega^2 = 0 \\iff k = \\omega$ (כלומר $k/\\omega = 1$).\n"
            "3. **זווית קבועה:** $\\tan\\alpha = \\frac{v_\\theta}{v_r} = \\frac{\\omega r}{kr} = \\frac{\\omega}{k} = \\text{const}$ (אינו תלוי ב-$t$). $\\blacksquare$"
        ),
        "grading_rubric": "חישוב v(t) ו-a(t) (45%), מציאת k=ω עבור ar=0 (25%), הוכחת tan(α)=ω/k קבוע (30%).",
        "is_gap_filler": False,
    },

    # =========================================================================
    # BRG-03-U4: אינטגרל קווי בסיסי ומבוא טכני למשוואות דיפרנציאליות פשוטות (מד"ר)
    # =========================================================================
    {
        "id": "EX-BRG-03-U4-T1",
        "module_id": "BRG-03",
        "atomic_unit_id": "BRG-03-U4",
        "tier": 1,
        "exercise_type": "physics_problem",
        "title": "חימום: פתרון מד\"ר בהפרדת משתנים לדעיכה מעריכית $\\frac{dy}{dt} = -ky$",
        "prompt_md": (
            "פתור את המשוואה הדיפרנציאלית הראשונית בהפרדת משתנים:\n"
            "$$\\frac{dy}{dt} = -k y, \\qquad y(0) = y_0 > 0$$\n"
            "ומצא את זמן מחצית החיים $t_{1/2}$ שבו $y(t_{1/2}) = \\frac{y_0}{2}$."
        ),
        "options_json": None,
        "hints_json": [
            "הפרד משתנים: $\\frac{dy}{y} = -k\\,dt$ ובצע אינטגרציה משני הצדדים.",
            "השתמש ב-$y(0) = y_0$ לקביעת הקבוע ופתור $e^{-kt_{1/2}} = \\frac{1}{2}$.",
        ],
        "official_solution_md": (
            "נפריד משתנים ($y > 0$) ונבצע אינטגרציה:\n"
            "$$\\int_{y_0}^{y(t)} \\frac{dy'}{y'} = \\int_0^t (-k)\\,dt' \\implies \\ln\\!\\left(\\frac{y(t)}{y_0}\\right) = -kt \\implies y(t) = y_0 e^{-kt}$$\n"
            "זמן מחצית חיים:\n"
            "$$e^{-k t_{1/2}} = \\frac{1}{2} \\implies -k t_{1/2} = -\\ln 2 \\implies t_{1/2} = \\frac{\\ln 2}{k} \\quad \\blacksquare$$"
        ),
        "grading_rubric": "הפרדת משתנים ואינטגרציה ל-ln (40%), קבלת y(t)=y0 e^(-kt) (30%), מציאת t_1/2 = ln(2)/k (30%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-03-U4-T2",
        "module_id": "BRG-03",
        "atomic_unit_id": "BRG-03-U4",
        "tier": 2,
        "exercise_type": "physics_problem",
        "title": "חישוב אינטגרל קווי של כוח לאורך שני מסלולים שונים במישור",
        "prompt_md": (
            "נתון שדה הכוח $\\vec{F}(x, y) = (y,\\ 0)$ (כלומר $F_x = y, F_y = 0$).\n"
            "חשב את העבודה $W = \\int_C \\vec{F}\\cdot d\\vec{r}$ מהראשית $(0,0)$ לנקודה $(1,1)$ לאורך שני מסלולים:\n"
            "1. הקו הישר $C_1$: $y = x$ עבור $0 \\le x \\le 1$.\n"
            "2. הפרבולה $C_2$: $y = x^2$ עבור $0 \\le x \\le 1$.\n"
            "מה ניתן להסיק מכך שהתוצאות שונות?"
        ),
        "options_json": None,
        "hints_json": [
            "רשום $\\vec{F}\\cdot d\\vec{r} = F_x\\,dx + F_y\\,dy = y\\,dx$ והצב $y(x)$ של כל מסלול!",
            "אם העבודה תלויה במסלול, הכוח אינו כוח משמר.",
        ],
        "official_solution_md": (
            "מאחר ש-$\\vec{F}\\cdot d\\vec{r} = y\\,dx + 0\\,dy = y\\,dx$:\n"
            "1. **לאורך $C_1$ ($y = x$):** $W_1 = \\int_0^1 x\\,dx = \\frac{1}{2}$.\n"
            "2. **לאורך $C_2$ ($y = x^2$):** $W_2 = \\int_0^1 x^2\\,dx = \\frac{1}{3}$.\n"
            "3. **מסקנה:** $W_1 \\ne W_2$, כלומר העבודה תלויה במסלול ולכן השדה $\\vec{F}$ **אינו משמר**. $\\blacksquare$"
        ),
        "grading_rubric": "רישום F·dr = y dx (25%), חישוב W1 = 1/2 (30%), חישוב W2 = 1/3 (30%), מסקנת תלות במסלול / אי-שימור (15%).",
        "is_gap_filler": False,
    },
    {
        "id": "EX-BRG-03-U4-T3",
        "module_id": "BRG-03",
        "atomic_unit_id": "BRG-03-U4",
        "tier": 3,
        "exercise_type": "physics_problem",
        "title": "רמת מבחן: מד\"ר מופרדת משתנים לגוף נופל עם גרר ליניארי",
        "prompt_md": (
            "גוף שמסתו $m$ משוחרר ממנוחה ($v(0)=0$) תחת כוח כובד $mg$ והתנגדות אוויר ליניארית $-bv$ ($b > 0$):\n"
            "$$m\\frac{dv}{dt} = mg - bv$$\n"
            "1. פתור את המד\"ר ומצא את $v(t)$ לכל $t \\ge 0$.\n"
            "2. מצא את המהירות הטרמינלית $v_T = \\lim_{t\\to\\infty} v(t)$ ופרש אותה פיזיקלית."
        ),
        "options_json": None,
        "hints_json": [
            "סמן $v_T = \\frac{mg}{b}$ וכתוב את המד\"ר בצורה $\\frac{dv}{v_T - v} = \\frac{b}{m}\\,dt$.",
            "שים לב לסימן המינוס באינטגרל: $\\int \\frac{dv}{v_T - v} = -\\ln(v_T - v)$.",
        ],
        "official_solution_md": (
            "נסמן $v_T = \\frac{mg}{b}$ ו-$\\tau = \\frac{m}{b}$. המד\"ר היא $\\frac{dv}{dt} = \\frac{1}{\\tau}(v_T - v)$.\n"
            "נפריד משתנים ונבצע אינטגרציה מ-$v(0)=0$ עד $v(t)$:\n"
            "$$\\int_0^{v(t)} \\frac{dv'}{v_T - v'} = \\int_0^t \\frac{dt'}{\\tau} \\implies -\\ln\\!\\left(\\frac{v_T - v(t)}{v_T}\\right) = \\frac{t}{\\tau}$$\n"
            "נפעיל אקספוננט ונבודד את $v(t)$:\n"
            "$$v(t) = v_T\\left(1 - e^{-t/\\tau}\\right) = \\frac{mg}{b}\\left(1 - e^{-(b/m)t}\\right)$$\n"
            "בגבול $t \\to \\infty$, $e^{-(b/m)t} \\to 0$ ולכן $v(t) \\to v_T = \\frac{mg}{b}$ — המהירות שבה כוח הגרר $bv_T$ מאזן בדיוק את כוח הכובד $mg$ ($a=0$). $\\blacksquare$"
        ),
        "grading_rubric": "הפרדת משתנים (25%), אינטגרציה נכונה עם סימן מינוס ב-ln (30%), בידוד v(t)=(mg/b)(1-e^(-bt/m)) (30%), מהירות טרמינלית ופירוש פיזיקלי (15%).",
        "is_gap_filler": False,
    },
]
