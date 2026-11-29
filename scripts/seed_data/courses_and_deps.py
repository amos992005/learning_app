"""Courses (Layers 0, 1, 2) and full prerequisite DAG for Technion EE Prep OS."""

DRIVE_FOLDERS = {
    "root_hub": {
        "name": "Technion_EE_Prep_Hub",
        "id": "12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3",
        "url": "https://drive.google.com/drive/folders/12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3",
    },
    "00000001": {
        "name": "00_Academic_Bridge",
        "id": "1-NWijLxYPLixZkGyD9ZgiJJ6ctA6gw-R",
        "url": "https://drive.google.com/drive/folders/1-NWijLxYPLixZkGyD9ZgiJJ6ctA6gw-R",
    },
    "01040064": {
        "name": "01_Algebra_1M1_01040064",
        "id": "1CMJKnLDCHsAIBCTpZNwp5RSJ6u2C4nbr",
        "url": "https://drive.google.com/drive/folders/1CMJKnLDCHsAIBCTpZNwp5RSJ6u2C4nbr",
    },
    "01040012": {
        "name": "02_Calculus_1T_01040012",
        "id": "1WYCxYZ-gcSk6qBFnc919YgxKV0Iyu6xY",
        "url": "https://drive.google.com/drive/folders/1WYCxYZ-gcSk6qBFnc919YgxKV0Iyu6xY",
    },
    "02340117": {
        "name": "03_Intro_CS_C_02340117",
        "id": "1UJCmZMG7-5iQcoYjfeq2ZwlslRswX6bS",
        "url": "https://drive.google.com/drive/folders/1UJCmZMG7-5iQcoYjfeq2ZwlslRswX6bS",
    },
    "01140071": {
        "name": "04_Physics_1M_01140071",
        "id": "1PH1jzDlfba8clTmr2eRdcNnug1pzMZ4f",
        "url": "https://drive.google.com/drive/folders/1PH1jzDlfba8clTmr2eRdcNnug1pzMZ4f",
    },
    "formula_sheets": {
        "name": "05_Formula_Sheets_and_Exams",
        "id": "1WHvPG5ovuMp_9SIVX6u9kQE-tX_ajtJW",
        "url": "https://drive.google.com/drive/folders/1WHvPG5ovuMp_9SIVX6u9kQE-tX_ajtJW",
    },
}

PLAYLISTS = {
    "chilag": {
        "instructor": "פרופ' דוד צילג",
        "title": "אלגברה 1מ' (הטכניון)",
        "playlist_id": "PL3FE95A15AFC19789",
        "url": "https://www.youtube.com/playlist?list=PL3FE95A15AFC19789",
        "total_videos": 53,
        "course_cutoff": 35,
    },
    "malek": {
        "instructor": "אילנה מאלק",
        "title": "תרגולים באלגברה 1מ' (הטכניון)",
        "playlist_id": "PLC29CB5253267E4F0",
        "url": "https://www.youtube.com/playlist?list=PLC29CB5253267E4F0",
        "total_videos": 33,
        "course_cutoff": 29,
    },
    "censor": {
        "instructor": "פרופ' אביב צנזור",
        "title": "חדו\"א 1ת' (הטכניון)",
        "playlist_id": "PLF11B3F0849F4A503",
        "url": "https://www.youtube.com/playlist?list=PLF11B3F0849F4A503",
        "total_videos": 58,
        "course_cutoff": 58,
    },
    "marmor": {
        "instructor": "חן מרמור",
        "title": "תרגולים בחדו\"א 1ת' (הטכניון)",
        "playlist_id": "PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl",
        "url": "https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl",
        "total_videos": 44,
        "course_cutoff": 44,
    },
    "bar_yehuda": {
        "instructor": "פרופ' ראובן בר-יהודה",
        "title": "מבוא למדעי המחשב בשפת C (הטכניון)",
        "playlist_id": "PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf",
        "url": "https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf",
        "total_videos": 87,
        "course_cutoff": 87,
    },
    "nabwani": {
        "instructor": "נימר נבואני",
        "title": "תרגולים במבוא למדעי המחשב C (הטכניון)",
        "playlist_id": "PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE",
        "url": "https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE",
        "total_videos": 30,
        "course_cutoff": 30,
    },
    "dado": {
        "instructor": "פרופ' שלמה דדו",
        "title": "פיסיקה 1 + 1מ' (114051 + 114071, הטכניון)",
        "playlist_id": "PLF24AB788F5E9C493",
        "url": "https://www.youtube.com/playlist?list=PLF24AB788F5E9C493",
        "total_videos": 42,
        "course_cutoff": 42,
    },
    "livio": {
        "instructor": "פרופ' מריו ליביו",
        "title": "השלמות פיסיקה 1 (113013, הטכניון)",
        "playlist_id": "PLC5F5D57E843B310B",
        "url": "https://www.youtube.com/playlist?list=PLC5F5D57E843B310B",
        "total_videos": 44,
        "course_cutoff": 44,
    },
}

COURSES = [
    # ------------------------------------------------------------------
    # Layer 0 — Academic Bridge (Pre-Semester)
    # ------------------------------------------------------------------
    {
        "id": "00000001",
        "course_code": "00000001",
        "title_he": "הגשר האקדמי להנדסת חשמל",
        "title_en": "Academic Bridge for Electrical Engineering",
        "credits": 0.0,
        "layer": 0,
        "status": "active",
        "display_order": 0,
        "description_he": (
            "קורס הכנה ממוקד (שכבה 0) המגשר בין תיכון לרמה האוניברסיטאית בטכניון: "
            "לוגיקה ושיטות הוכחה, ריענון אלגברי וטריגונומטרי חד, וגשר מתמטי-וקטורי "
            "המונע חסימה בתחילת פיזיקה 1מ' לפני לימוד הנגזרת והאינטגרל בחדו\"א 1ת'."
        ),
        "resources_meta": {
            "google_drive_folder_id": DRIVE_FOLDERS["00000001"]["id"],
            "google_drive_folder_name": DRIVE_FOLDERS["00000001"]["name"],
            "google_drive_folder_url": DRIVE_FOLDERS["00000001"]["url"],
            "hub_root_folder_id": DRIVE_FOLDERS["root_hub"]["id"],
            "formula_sheets_folder_id": DRIVE_FOLDERS["formula_sheets"]["id"],
            "primary_lectures": [
                {
                    **PLAYLISTS["livio"],
                    "relevant_videos": [1, 2, 30, 38],
                    "note": "וקטורים (#01-02), מכפלה וקטורית (#38), ואתנחתא מתמטית בנגזרות ואינטגרלים (#30)",
                }
            ],
            "reference_notes": [
                "חוברות מכינה וריענון מתמטיקה — הטכניון",
                "סיכומי לוגיקה ושיטות הוכחה (בסיס לאלגברה 1מ1 וחדו\"א 1ת')",
            ],
        },
    },
    # ------------------------------------------------------------------
    # Layer 1 — Semester A Core (18.0 Credits, Technion Viterbi EE)
    # ------------------------------------------------------------------
    {
        "id": "01040064",
        "course_code": "01040064",
        "title_he": "אלגברה 1מ1",
        "title_en": "Algebra 1m1",
        "credits": 5.0,
        "layer": 1,
        "status": "active",
        "display_order": 1,
        "description_he": (
            "קורס היסוד באלגברה ליניארית להנדסת חשמל בטכניון: שדות ומספרים מרוכבים, "
            "מערכות משוואות ליניאריות ומטריצות, מרחבים וקטוריים, דטרמיננטות, העתקות ליניאריות, "
            "ייצוג מטריציוני, ערכים ווקטורים עצמיים, לכסון ומשפט קיילי-המילטון."
        ),
        "resources_meta": {
            "google_drive_folder_id": DRIVE_FOLDERS["01040064"]["id"],
            "google_drive_folder_name": DRIVE_FOLDERS["01040064"]["name"],
            "google_drive_folder_url": DRIVE_FOLDERS["01040064"]["url"],
            "hub_root_folder_id": DRIVE_FOLDERS["root_hub"]["id"],
            "formula_sheets_folder_id": DRIVE_FOLDERS["formula_sheets"]["id"],
            "primary_lectures": [PLAYLISTS["chilag"]],
            "primary_recitations": [PLAYLISTS["malek"]],
            "textbooks": [
                {
                    "author": "פרופ' אמנון יקותיאלי",
                    "title": "אלגברה ליניארית 1 (מהדורה 5, 21.10.2011)",
                    "url": "https://www.math.bgu.ac.il/~amyekut/book/book.pdf",
                    "chapters_in_scope": "פרקים א'–ז' (עמ' 3–97)",
                    "out_of_scope": "פרק ח' (מרחבי מכפלה פנימית, עמ' 98+)",
                }
            ],
            "out_of_scope_boundaries": {
                "chilag": "הרצאות 36–53 (פולינום מינימלי, ז'ורדן, מכפלה פנימית ותבניות ריבועיות — אלגברה 2מ')",
                "malek": "תרגולים 30–33 (מכפלה פנימית ולכסון אורתוגונלי — אלגברה 2מ')",
                "yekutieli": "פרק ח' (מרחבי מכפלה פנימית)",
            },
            "verified_gaps": [
                "תרגול משפט קיילי-המילטון (ALG-07) — נלמד אצל צילג #34-35, חסר אצל מאלק ויקותיאלי."
            ],
        },
    },
    {
        "id": "01040012",
        "course_code": "01040012",
        "title_he": "חדו\"א 1ת'",
        "title_en": "Calculus 1t",
        "credits": 5.5,
        "layer": 1,
        "status": "active",
        "display_order": 2,
        "description_he": (
            "חשבון דיפרנציאלי ואינטגרלי למשתנה יחיד ברמה הנדסית-מתמטית גבוהה (מסלול ת'): "
            "חסמים ופונקציות, גבול פונקציה לפני סדרות (סדר צנזור-מרמור), רציפות ורציפות במ\"ש, "
            "נגזרת ומשפטי ערך ממוצע, טיילור, אינטגרל רימן, טורים מספריים וטורי חזקות ואינטגרלים מוכללים."
        ),
        "resources_meta": {
            "google_drive_folder_id": DRIVE_FOLDERS["01040012"]["id"],
            "google_drive_folder_name": DRIVE_FOLDERS["01040012"]["name"],
            "google_drive_folder_url": DRIVE_FOLDERS["01040012"]["url"],
            "hub_root_folder_id": DRIVE_FOLDERS["root_hub"]["id"],
            "formula_sheets_folder_id": DRIVE_FOLDERS["formula_sheets"]["id"],
            "primary_lectures": [PLAYLISTS["censor"]],
            "primary_recitations": [PLAYLISTS["marmor"]],
            "pedagogical_order_note": (
                "צנזור ומרמור מלמדים גבול של פונקציה (06-13) לפני סדרות (14-21), "
                "ומשבצים הרצאות העשרה ב-#37 (משפט קושי/הוכחות לופיטל וטיילור) וב-#46 (דרבו ורציפות במ\"ש)."
            ),
            "enrichment_lectures": [37, 46, 55, 56],
            "verified_gaps": [
                "תרגול ייעודי לרציפות במ\"ש (CALC-04) ולחקירת פונקציה מלאה (CALC-06) — חסרים כיחידות נפרדות אצל מרמור."
            ],
        },
    },
    {
        "id": "02340117",
        "course_code": "02340117",
        "title_he": "מבוא למדעי המחשב ח' (C)",
        "title_en": "Introduction to Computer Science H (C)",
        "credits": 4.0,
        "layer": 1,
        "status": "active",
        "display_order": 3,
        "description_he": (
            "מבוא למדעי המחשב ותכנות מובנה בשפת C למהנדסי חשמל: ייצוג מידע, בקרת זרימה, "
            "מערכים ופונקציות, מצביעים והקצאת זיכרון דינמית, מחרוזות, ניתוח סיבוכיות וחיפוש בינארי, "
            "רקורסיה, מיונים מתקדמים, Backtracking וגשר ל-struct ומבני נתונים."
        ),
        "resources_meta": {
            "google_drive_folder_id": DRIVE_FOLDERS["02340117"]["id"],
            "google_drive_folder_name": DRIVE_FOLDERS["02340117"]["name"],
            "google_drive_folder_url": DRIVE_FOLDERS["02340117"]["url"],
            "hub_root_folder_id": DRIVE_FOLDERS["root_hub"]["id"],
            "formula_sheets_folder_id": DRIVE_FOLDERS["formula_sheets"]["id"],
            "primary_lectures": [PLAYLISTS["bar_yehuda"]],
            "primary_recitations": [PLAYLISTS["nabwani"]],
            "interactive_platform": {
                "name": "קמפוס IL — מבוא למדעי המחשב בשפת C (הטכניון)",
                "url": "https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/",
                "weeks": 11,
            },
            "verified_gaps": [
                "מודול CS-11 (struct, typedef, מבוא לרשימות מקושרות ו-FILE*) חסר בבר-יהודה, נבואני וקמפוס IL — הושלם כמודול גשר."
            ],
        },
    },
    {
        "id": "01140071",
        "course_code": "01140071",
        "title_he": "פיזיקה 1מ'",
        "title_en": "Physics 1m (Mechanics & Special Relativity)",
        "credits": 3.5,
        "layer": 1,
        "status": "active",
        "display_order": 4,
        "description_he": (
            "מכניקה קלאסית ותורת היחסות הפרטית למהנדסים במסלול 1מ': וקטורים ופסבדו-וקטורים, "
            "קואורדינטות קוטביות, דינמיקה וחוקי ניוטון, מערכות מסתובבות וקוריוליס, עבודה ואנרגיה, "
            "תנע ומסה משתנה, תנע זוויתי וגוף צפיד, כבידה וחוקי קפלר, תנודות הרמוניות ויחסות פרטית מלאה."
        ),
        "resources_meta": {
            "google_drive_folder_id": DRIVE_FOLDERS["01140071"]["id"],
            "google_drive_folder_name": DRIVE_FOLDERS["01140071"]["name"],
            "google_drive_folder_url": DRIVE_FOLDERS["01140071"]["url"],
            "hub_root_folder_id": DRIVE_FOLDERS["root_hub"]["id"],
            "formula_sheets_folder_id": DRIVE_FOLDERS["formula_sheets"]["id"],
            "primary_lectures": [PLAYLISTS["dado"]],
            "complementary_foundation_lectures": [PLAYLISTS["livio"]],
            "critical_ordering_corrections": {
                "dado_17": "הרצאה #17 (המשך כוח קוריוליס 1מ') הוזזה מפרק מסה משתנה אל PHYS-04 מיד אחרי #11-12.",
                "dado_29_30": "הרצאות #29-30 (גוף צפיד ומשפט הצירים המקבילים 1מ') הוזזו מלב יחסות פרטית אל PHYS-07 מיד אחרי #21-24.",
                "livio_34_37": "הרצאות #34-37 של ליביו משמשות כמקור ראשי ל-PHYS-08 (כבידה וקפלר).",
            },
            "verified_gaps": [
                "תנודות מאולצות ותהודה (PHYS-09) — דדו עוצר בריסון (#26) וליביו ב-SHM (#33).",
                "אין פלייליסט תרגולים מצולם מלא ל-1מ' (קוריוליס, מסה משתנה, גוף צפיד, יחסות) — מגובה בבנק תרגילים ומבחני עבר.",
            ],
        },
    },
    # ------------------------------------------------------------------
    # Layer 2 — Semester B Roadmap (22.0 Credits, Viterbi EE)
    # ------------------------------------------------------------------
    {
        "id": "00440252",
        "course_code": "00440252",
        "title_he": "מערכות ספרתיות ומבנה המחשב",
        "title_en": "Digital Systems and Computer Structure",
        "credits": 5.0,
        "layer": 2,
        "status": "roadmap",
        "display_order": 5,
        "description_he": "סמסטר ב' (Roadmap): אלגברה בוליאנית, מערכות צירופיות וסדרתיות, מכונות מצבים, מיקרו-ארכיטקטורה ואסמבלי.",
        "resources_meta": {
            "semester": "B",
            "hub_root_folder_id": DRIVE_FOLDERS["root_hub"]["id"],
            "prerequisites_semester_a": ["02340117"],
        },
    },
    {
        "id": "01040013",
        "course_code": "01040013",
        "title_he": "חדו\"א 2ת'",
        "title_en": "Calculus 2t",
        "credits": 5.5,
        "layer": 2,
        "status": "roadmap",
        "display_order": 6,
        "description_he": "סמסטר ב' (Roadmap): פונקציות מרובות משתנים, נגזרות חלקיות וגרדיאנט, אינטגרלים כפולים ומשולשים, אנליזה וקטורית (גרין, גאוס, סטוקס).",
        "resources_meta": {
            "semester": "B",
            "hub_root_folder_id": DRIVE_FOLDERS["root_hub"]["id"],
            "prerequisites_semester_a": ["01040012", "01040064"],
        },
    },
    {
        "id": "01040038",
        "course_code": "01040038",
        "title_he": "אלגברה 2מ'",
        "title_en": "Algebra 2m",
        "credits": 2.5,
        "layer": 2,
        "status": "roadmap",
        "display_order": 7,
        "description_he": "סמסטר ב' (Roadmap): פולינום מינימלי, צורת ז'ורדן, מרחבי מכפלה פנימית, תהליך גראם-שמידט, אופרטורים הרמיטיים ואוניטריים ותבניות ריבועיות.",
        "resources_meta": {
            "semester": "B",
            "hub_root_folder_id": DRIVE_FOLDERS["root_hub"]["id"],
            "prerequisites_semester_a": ["01040064"],
            "playlist_continuation_note": "המשך ישיר של צילג (#36-53), מאלק (#30-33) ויקותיאלי (פרק ח').",
        },
    },
    {
        "id": "01040136",
        "course_code": "01040136",
        "title_he": "משוואות דיפרנציאליות רגילות מ' (מד\"ר מ')",
        "title_en": "Ordinary Differential Equations M",
        "credits": 4.0,
        "layer": 2,
        "status": "roadmap",
        "display_order": 8,
        "description_he": "סמסטר ב' (Roadmap): מד\"ר מסדר ראשון, קיום ויחידות, מד\"ר ליניאריות מסדר גבוה, מערכות מד\"ר, התמרת לפלס ופתרון באמצעות טורי חזקות.",
        "resources_meta": {
            "semester": "B",
            "hub_root_folder_id": DRIVE_FOLDERS["root_hub"]["id"],
            "prerequisites_semester_a": ["01040012", "01040064"],
        },
    },
    {
        "id": "01140075",
        "course_code": "01140075",
        "title_he": "פיזיקה 2ממ'",
        "title_en": "Physics 2mm (Electricity & Magnetism)",
        "credits": 5.0,
        "layer": 2,
        "status": "roadmap",
        "display_order": 9,
        "description_he": "סמסטר ב' (Roadmap): אלקטרוסטטיקה, חוק גאוס, פוטנציאל וקבלים, מעגלי זרם, שדה מגנטי, השראה אלקטרומגנטית ומשוואות מקסוול.",
        "resources_meta": {
            "semester": "B",
            "hub_root_folder_id": DRIVE_FOLDERS["root_hub"]["id"],
            "prerequisites_semester_a": ["01140071", "01040012"],
        },
    },
]

# ----------------------------------------------------------------------
# Complete Module Dependency DAG (Intra-course + Layer 0 Bridge + Cross-course)
# Strictly acyclic (validated via Kahn's topological sort in build script)
# ----------------------------------------------------------------------
DEPENDENCIES = [
    # --- Layer 0 Bridge internal ---
    ("BRG-02", "BRG-01", "soft", "שליטה בלוגיקה ובאי-שוויונות פורמליים מקלה על ריענון אלגברי"),
    ("BRG-03", "BRG-02", "hard", "זהויות טריגונומטריות נדרשות לפירוק וקטורים וקואורדינטות קוטביות"),

    # --- Layer 0 -> Layer 1 entry edges ---
    ("ALG-01", "BRG-01", "cross_course_bridge", "לוגיקה, כמתים ושיטות הוכחה נדרשים להוכחות באלגברה ליניארית"),
    ("ALG-01", "BRG-02", "cross_course_bridge", "טריגונומטריה וזהויות זווית נדרשות להצגה קוטבית ודה-מואבר במרוכבים"),
    ("CALC-01", "BRG-01", "cross_course_bridge", "שלילת כמתים (ε-δ) ופונקציות חח\"ע/על הן תשתית ישירה לחדו\"א 1ת'"),
    ("CALC-01", "BRG-02", "cross_course_bridge", "אי-שוויונות, ערך מוחלט, אי-שוויון המשולש ופונקציות הפוכות"),
    ("CS-02", "BRG-01", "cross_course_bridge", "קשרים לוגיים, חוקי דה-מורגן ואינדוקציה תומכים בתנאים ולולאות"),
    ("PHYS-01", "BRG-03", "cross_course_bridge", "היכרות מוקדמת עם וקטורים ב-2D/3D ומכפלות סקלרית/וקטורית"),
    ("PHYS-02", "BRG-03", "cross_course_bridge", "גזירה טכנית של וקטורי יחידה קוטביים (r̂, θ̂) לפני CALC-05"),
    ("PHYS-03", "BRG-03", "cross_course_bridge", "הפרדת משתנים ואינטגרציה טכנית במשוואות תנועה של ניוטון לפני CALC-07"),
    ("PHYS-05", "BRG-03", "cross_course_bridge", "אינטגרל קווי בסיסי לחישוב עבודה לפני השלמת CALC-07"),

    # --- Algebra 1m1 (01040064) intra-course ---
    ("ALG-02", "ALG-01", "hard", "עבודה מעל שדות כלליים (R ו-C) במערכות משוואות ומטריצות"),
    ("ALG-03", "ALG-02", "hard", "דירוג גאוס משמש לבדיקת תלות ליניארית, מציאת בסיס ודרגה"),
    ("ALG-04", "ALG-02", "hard", "חישוב דטרמיננטות באמצעות פעולות שורה אלמנטריות ומטריצות הפיכות"),
    ("ALG-04", "ALG-03", "soft", "הקשר בין דטרמיננטה שונה מאפס לאי-תלות ליניארית של שורות/עמודות"),
    ("ALG-05", "ALG-03", "hard", "גרעין, תמונה ומשפט הממדים מבוססים על בסיס וממד של תת-מרחבים"),
    ("ALG-06", "ALG-03", "hard", "וקטורי קואורדינטות ומטריצות מעבר בין בסיסים"),
    ("ALG-06", "ALG-05", "hard", "ייצוג העתקה ליניארית באמצעות מטריצה תלוית-בסיסים"),
    ("ALG-07", "ALG-04", "hard", "פולינום אופייני p_A(λ) = det(λI - A) מבוסס על דטרמיננטות"),
    ("ALG-07", "ALG-06", "hard", "לכסון הוא דמיון למטריצה אלכסונית והחלפת בסיס לבסיס עצמי"),

    # --- Calculus 1t (01040012) intra-course (Censor/Marmor order) ---
    ("CALC-02", "CALC-01", "hard", "חסמים, ערך מוחלט והגדרת פונקציה הם הבסיס לגבול ε-δ"),
    ("CALC-03", "CALC-02", "hard", "בסדר צנזור-מרמור סדרות נבנות לאחר גבולות פונקציות וחסמים"),
    ("CALC-04", "CALC-02", "hard", "רציפות בנקודה מוגדרת כגבול הפונקציה השווה לערכה"),
    ("CALC-04", "CALC-03", "hard", "משפט היינה לרציפות וויירשטראס משתמשים בסדרות ותת-סדרות"),
    ("CALC-05", "CALC-04", "hard", "גזירות גוררת רציפות ומשפטי רול/לגראנז' דורשים רציפות על קטע סגור"),
    ("CALC-06", "CALC-05", "hard", "פולינום טיילור, שארית לגראנז' וקמירות מבוססים על נגזרות גבוהות"),
    ("CALC-07", "CALC-05", "hard", "פונקציה קדומה והמשפט היסודי מקשרים אינטגרציה לגזירה"),
    ("CALC-07", "CALC-06", "soft", "טכניקות הערכה והיכרות עם התנהגות פונקציות"),
    ("CALC-08", "CALC-03", "hard", "טור מוגדר כגבול סדרת הסכומים החלקיים (בהמשך להרצאה #22)"),
    ("CALC-08", "CALC-07", "hard", "מבחן האינטגרל דורש אינטגרציה ואינטגרל מוכלל על קרן"),
    ("CALC-09", "CALC-06", "hard", "טור טיילור הוא הגבול של פולינומי טיילור עם שארית השואפת ל-0"),
    ("CALC-09", "CALC-08", "hard", "רדיוס ותחום התכנסות מבוססים על מבחני המנה, השורש ולייבניץ"),
    ("CALC-10", "CALC-07", "hard", "אינטגרל מוכלל מוגדר כגבול של אינטגרלים מסוימים"),
    ("CALC-10", "CALC-08", "hard", "מבחני ההשוואה לאינטגרלים מוכללים מקבילים למבחני התכנסות טורים"),

    # --- Intro CS C (02340117) intra-course ---
    ("CS-02", "CS-01", "hard", "משתנים, טיפוסים וביטויים הם הבסיס לתנאים ולולאות"),
    ("CS-03", "CS-02", "hard", "מעבר על מערכים חד/רב-ממדיים דורש לולאות ותנאים"),
    ("CS-04", "CS-02", "hard", "פירוק לוגיקה לפונקציות וזרימת בקרה"),
    ("CS-04", "CS-03", "hard", "העברת מערכים לפונקציות וניהול scope"),
    ("CS-05", "CS-03", "hard", "דעיכת מערך למצביע ואריתמטיקת מצביעים"),
    ("CS-05", "CS-04", "hard", "העברה לפי כתובת (pass by pointer) ומחסנית הקריאות"),
    ("CS-06", "CS-05", "hard", "malloc/free ומחרוזות (char*) נשענים ישירות על מצביעים"),
    ("CS-07", "CS-04", "hard", "מימוש חיפוש בינארי ומיונים כפונקציות מודולריות"),
    ("CS-07", "CS-05", "soft", "ניתוח עבודה עם מערכים ומצביעים בלולאות"),
    ("CS-08", "CS-04", "hard", "הבנת מחסנית הקריאות (Call Stack) הכרחית למעקב רקורסיבי"),
    ("CS-08", "CS-07", "soft", "השוואת סיבוכיות וחיפוש בינארי איטרטיבי מול רקורסיבי"),
    ("CS-09", "CS-06", "hard", "Merge Sort משתמש במערך עזר בהקצאה דינמית"),
    ("CS-09", "CS-07", "hard", "ניתוח O(n log n) מול O(n^2) ומיון ליניארי O(n+k)"),
    ("CS-09", "CS-08", "hard", "Merge Sort ו-Quick Sort ממומשים ברקורסיה (הפרד ומשול)"),
    ("CS-10", "CS-08", "hard", "Backtracking הוא רקורסיה עם בחירה, ביטול וגיזום"),
    ("CS-10", "CS-09", "soft", "יישום אלגוריתמים מתקדמים בשאלות מבחן מסכמות"),
    ("CS-11", "CS-06", "hard", "struct עם הקצאה דינמית ומצביעי חץ (->) לרשימות מקושרות"),

    # --- Physics 1m (01140071) intra-course ---
    ("PHYS-02", "PHYS-01", "hard", "קינמטיקה קוטבית ו-2D נשענות על וקטורים ופירוק לרכיבים"),
    ("PHYS-03", "PHYS-02", "hard", "חוק שני של ניוטון קושר שקול כוחות לתאוצה קינמטית"),
    ("PHYS-04", "PHYS-02", "hard", "גזירת וקטורי יחידה מסתובבים במערכות לא-אינרציאליות"),
    ("PHYS-04", "PHYS-03", "hard", "הכללת חוקי ניוטון עם כוחות מדומים וקוריוליס"),
    ("PHYS-05", "PHYS-03", "hard", "משפט עבודה-אנרגיה נגזר ישירות מהחוק השני של ניוטון"),
    ("PHYS-06", "PHYS-05", "hard", "התנגשויות אלסטיות משלבות שימור תנע ושימור אנרגיה"),
    ("PHYS-07", "PHYS-06", "hard", "תנע זוויתי וגוף צפיד מרחיבים מערכות מרובות חלקיקים ומרכז מסה"),
    ("PHYS-08", "PHYS-05", "hard", "אנרגיה פוטנציאלית כבידתית ומהירות מילוט"),
    ("PHYS-08", "PHYS-07", "hard", "חוק קפלר השני נובע ישירות משימור תנע זוויתי בכוח מרכזי"),
    ("PHYS-09", "PHYS-03", "hard", "ניסוח משוואת המתנד ההרמוני והמרוסן מהחוק השני של ניוטון"),
    ("PHYS-09", "PHYS-05", "hard", "שימור אנרגיה במתנד וניתוח סביב מינימום פוטנציאל"),
    ("PHYS-10", "PHYS-04", "hard", "טרנספורמציית לורנץ מחליפה את טרנספורמציית גליליי במהירויות גבוהות"),
    ("PHYS-11", "PHYS-06", "hard", "הכללת שימור תנע והתנגשויות לדינמיקה יחסותית ומערכת מרכז מסה"),
    ("PHYS-11", "PHYS-10", "hard", "תנע ואנרגיה יחסותיים בנויים על גורם לורנץ וטרנספורמציית לורנץ"),

    # --- Cross-course Layer 1 synergies & soft math dependencies ---
    ("PHYS-02", "CALC-05", "soft", "נגזרת פורמלית וכלל השרשרת מעמיקים גזירה קינמטית (מגובים תחילה ע\"י BRG-03)"),
    ("PHYS-05", "CALC-07", "soft", "אינטגרל רימן והמשפט היסודי מבססים חישוב עבודה ופוטנציאל (מגובים תחילה ע\"י BRG-03)"),
    ("PHYS-09", "ALG-01", "synergy", "מספרים מרוכבים (e^{iωt}) מפשטים מאוד פתרון מתנד מרוסן ומאולץ"),
    ("CS-07", "CALC-02", "synergy", "גבולות יחסים וקצבי גדילה בחדו\"א מבססים ניתוח סיבוכיות אסימפטוטית O(·)"),
    ("CS-07", "CALC-03", "synergy", "סכומים חלקיים וסדרות (כגון טור הנדסי וחשבוני) לחישוב זמן ריצה של לולאות"),
    ("ALG-04", "PHYS-01", "synergy", "מכפלה וקטורית ומעורבת בפיזיקה ממחישות דטרמיננטות 3x3 ונפח מקבילון"),
]
