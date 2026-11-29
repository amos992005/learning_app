"""Course 3: 02340117 Intro CS C (CS-01..11) — Bar-Yehuda, Nabwani, Campus IL + CS-11 gap filler."""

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


def _campus(weeks, note=""):
    return {
        "source": "campus_il",
        "instructor": "הטכניון — קמפוס IL",
        "url": "https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/",
        "weeks": weeks,
        "note": note,
    }


MODULES = [
    {
        "id": "CS-01",
        "course_id": "02340117",
        "order_index": 1,
        "title_he": "מבוא למחשב, ייצוג מידע, משתנים וטיפוסי בסיס",
        "title_en": "Computer Fundamentals, Data Representation, Variables & Types",
        "core_topics_he": (
            "ארכיטקטורת פון-נוימן, ייצוג בינארי והקסדצימלי, קומפילציה, int/double/char, טבלת ASCII, "
            "קלט/פלט (scanf/printf), ביטויים, קדימות אופרטורים והמרות טיפוסים (casting)."
        ),
        "estimated_hours": 6.0,
        "recommended_week": 1,
        "video_mapping_json": {
            "bar_yehuda": {"playlist_id": "PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf", "units": ["1.1-1.8", "2.1-2.4"]},
            "nabwani": {"playlist_id": "PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE", "videos": ["Intro", 1, 2, 3, 4]},
            "campus_il": {"weeks": [1, 2], "notes": "שבוע 1 מבוא; שבוע 2 יסודות ו-ASCII"},
        },
        "book_mapping_json": {"campus_il_syllabus": "Units 1–2", "kr_reference": "K&R Chapters 1–2"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CS-01-U1",
                "order_index": 1,
                "title": "ארכיטקטורת מחשב, ייצוג בינארי, קומפילציה ותוכנית C ראשונה",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["1.1-1.8"], "מבוא למדמ\"ח, מחשב וקומפילציה"), _v("nabwani", ["Intro", 1], "מנהלה ותוכנית ראשונה"), _campus([1], "שבוע 1 — מבוא")],
                "theory_md": (
                    "### ממקור C לקוד מכונה\n"
                    "תהליך ההידור (Compilation) עובר 4 שלבים: **Preprocessor** (`#include`, `#define`) ← **Compiler** (לקוד אסמבלי) ← **Assembler** (לקובץ אובייקט `.o`) ← **Linker** (לקובץ הרצה).\n"
                    "- כל מידע בזיכרון מיוצג כרצף ביטים (`1 byte = 8 bits`); שלמים שליליים מיוצגים בשיטת **משלים ל-2** (`Two's Complement`).\n"
                    "- בטכניון מהדרים תמיד עם אזהרות מחמירות: `gcc -std=c99 -Wall -Werror -pedantic-errors`."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** תוכנית מינימלית הקוראת שני שלמים ומדפיסה את סכומם עם בדיקת קלט.\n\n"
                    "```c\n#include <stdio.h>\n\nint main(void) {\n    int a, b;\n    if (scanf(\"%d %d\", &a, &b) != 2) {\n        return 1;\n    }\n    printf(\"%d\\n\", a + b);\n    return 0;\n}\n```\n"
                    "שימו לב: `scanf` מחזירה את מספר הפריטים שנקלטו בהצלחה, ויש להעביר את **כתובת** המשתנה (`&a`)."
                ),
            },
            {
                "id": "CS-01-U2",
                "order_index": 2,
                "title": "טיפוסי נתונים (int, double, char), טבלת ASCII וגלישה (Overflow)",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["2.1-2.2"], "משתנים, טיפוסים ו-ASCII"), _v("nabwani", [2, 4], "משתנים וטיפוסים"), _campus([2], "שבוע 2 — יסודות ו-ASCII")],
                "theory_md": (
                    "### טיפוסים וייצוג תווים ב-ASCII\n"
                    "- `char` הוא מספר שלם בגודל בית אחד: `'0'..'9'` (48–57), `'A'..'Z'` (65–90), `'a'..'z'` (97–122).\n"
                    "- המרת ספרה תווית למספר: `int digit = ch - '0';` והמרת אות גדולה לקטנה: `ch - 'A' + 'a'`.\n"
                    "- `double` מייצג נקודה צפה (IEEE-754) — **לעולם אין להשוות `double` עם `==`** בגלל שגיאות עיגול; משווים `fabs(a - b) < EPS`."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** קלוט אות קטנה באנגלית והדפס את מיקומה באלפבית (1–26) ואת האות הגדולה המקבילה.\n\n"
                    "```c\nchar c;\nscanf(\" %c\", &c); // הרווח לפני %c מדלג על תווי רווח/ירידת שורה\nint pos = (c - 'a') + 1;\nchar upper = (char)(c - 'a' + 'A');\nprintf(\"%d %c\\n\", pos, upper);\n```"
                ),
            },
            {
                "id": "CS-01-U3",
                "order_index": 3,
                "title": "אופרטורים, חלוקת שלמים, מודולו (%) והמרות טיפוסים (Casting)",
                "estimated_minutes": 40,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["2.3-2.4"], "ביטויים, חלוקה והמרות"), _v("nabwani", [3, 4], "קלט/פלט, תנאים וטיפוסי ביטויים")],
                "theory_md": (
                    "### מלכודות חישוב קלאסיות ב-C\n"
                    "- **חלוקת שלמים:** `5 / 2` נותן `2` (ולא `2.5`!). כדי לקבל ממשי נדרש casting מפורש: `(double)a / b`.\n"
                    "- **קידום אוטומטי (Implicit Promotion):** בביטוי מעורב `int` ו-`double`, ה-`int` מומר ל-`double` *רק* באופרטור עצמו: `1/2 + 0.5` הוא `0 + 0.5 = 0.5`!\n"
                    "- אופרטורים `++i` (מקדם ואז מחזיר ערך חדש) מול `i++` (מחזיר ערך ישן ואז מקדם)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חשב ממוצע מדויק של שלושה שלמים `a, b, c` בלי לאבד דיוק.\n\n"
                    "```c\nint a = 3, b = 4, c = 3;\ndouble avg = (a + b + c) / 3.0; // 3.333333 (ולא 3.0!)\nprintf(\"%.2f\\n\", avg);\n```"
                ),
            },
        ],
    },
    {
        "id": "CS-02",
        "course_id": "02340117",
        "order_index": 2,
        "title_he": "בקרת זרימה, ביטויים בוליאניים ולולאות",
        "title_en": "Control Flow, Boolean Logic, and Loops",
        "core_topics_he": (
            "משפטי תנאי (if/else/switch), לוגיקה בוליאנית והערכה מקוצרת (short-circuit), "
            "לולאות (while, for, do-while), לולאות מקוננות, break/continue ואלגוריתם אוקלידס (GCD)."
        ),
        "estimated_hours": 7.0,
        "recommended_week": 2,
        "video_mapping_json": {
            "bar_yehuda": {"playlist_id": "PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf", "units": ["3.1-3.12"]},
            "nabwani": {"playlist_id": "PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE", "videos": [5, 7]},
            "campus_il": {"weeks": [3], "notes": "שבוע 3 — בקרת זרימה ולולאות"},
        },
        "book_mapping_json": {"campus_il_syllabus": "Unit 3", "kr_reference": "K&R Chapter 3"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CS-02-U1",
                "order_index": 1,
                "title": "לוגיקה בוליאנית, Short-Circuit ומשפטי תנאי (if/else/switch)",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["3.1-3.4"], "ביטויים לוגיים ותנאים"), _v("nabwani", [5], "תרגול #05 — בוליאנים ו-short-circuit"), _campus([3], "שבוע 3 חלק א'")],
                "theory_md": (
                    "### לוגיקה בוליאנית והערכה מקוצרת\n"
                    "ב-C, הערך `0` הוא שקר (`false`) וכל ערך שונה מ-0 הוא אמת (`true`).\n"
                    "- **Short-Circuit Evaluation:** ב-`A && B`, אם `A` שקר — `B` **אינו מחושב כלל** (מונע חלוקה באפס: `b != 0 && a / b > 2`). ב-`A || B`, אם `A` אמת — `B` לא מחושב.\n"
                    "- ב-`switch`, שכחת `break;` גורמת ל-**fall-through** למקרה הבא!"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** בדוק בבטחה אם `d` מחלק את `n` מבלי לקרוס כאשר `d == 0`.\n\n"
                    "```c\nif (d != 0 && n % d == 0) {\n    printf(\"Divides\\n\");\n} else {\n    printf(\"Does not divide\\n\");\n}\n```"
                ),
            },
            {
                "id": "CS-02-U2",
                "order_index": 2,
                "title": "לולאות while, for, do-while ושמורת לולאה (Loop Invariant)",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["3.5-3.8"], "לולאות while/for ומבנה חזרתי"), _v("nabwani", [7], "תרגול #07 — לולאות")],
                "theory_md": (
                    "### תכנון לולאות נכונות\n"
                    "- `for (init; cond; step)` אידיאלית כשמספר האיטרציות ידוע; `while` כשעצירה תלויה בתנאי דינמי (למשל קליטה עד `EOF`).\n"
                    "- **שמורת לולאה (Loop Invariant):** טענה שמתקיימת לפני הלולאה ונשמרת אחרי כל איטרציה — הדרך האקדמית להוכיח נכונות קוד."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** קלוט סדרת מספרים חיוביים עד `0` והדפס את המקסימום.\n\n"
                    "```c\nint x, max_val = -1;\nwhile (scanf(\"%d\", &x) == 1 && x != 0) {\n    if (x > max_val) max_val = x;\n}\nprintf(\"%d\\n\", max_val);\n```"
                ),
            },
            {
                "id": "CS-02-U3",
                "order_index": 3,
                "title": "לולאות מקוננות ואלגוריתם אוקלידס לחישוב GCD",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["3.9-3.12"], "לולאות מקוננות ואלגוריתם אוקלידס"), _campus([3], "שבוע 3 חלק ב'")],
                "theory_md": (
                    "### אלגוריתם אוקלידס ל-$\\gcd(a,b)$\n"
                    "נשען על הזהות $\\gcd(a, b) = \\gcd(b, a \\bmod b)$ ו-$\\gcd(a, 0) = a$.\n"
                    "בכל 2 איטרציות לפחות, הערכים קטנים בלפחות חצי ← זמן ריצה $O(\\log(\\min(a,b)))$ (מהיר אקספוננציאלית ממעבר ליניארי!)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מימוש איטרטיבי נקי של GCD:\n\n"
                    "```c\nint gcd(int a, int b) {\n    while (b != 0) {\n        int r = a % b;\n        a = b;\n        b = r;\n    }\n    return a;\n}\n```"
                ),
            },
        ],
    },
    {
        "id": "CS-03",
        "course_id": "02340117",
        "order_index": 3,
        "title_he": "מערכים חד-ממדיים ורב-ממדיים",
        "title_en": "1D and Multidimensional Arrays",
        "core_topics_he": (
            "מערכים בזיכרון רציף, אינדוקס (0..n-1) ומניעת גלישת מערך, מערכי מונים (היסטוגרמות), "
            "נפת ארתוסתנס, מערכים דו-ממדיים (מטריצות) והעברת מערכים לפונקציות."
        ),
        "estimated_hours": 6.5,
        "recommended_week": 3,
        "video_mapping_json": {
            "bar_yehuda": {"playlist_id": "PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf", "units": ["4.1-4.3", "5.2-5.3"]},
            "nabwani": {"playlist_id": "PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE", "videos": [8]},
            "campus_il": {"weeks": [4], "notes": "שבוע 4 — מערכים"},
        },
        "book_mapping_json": {"campus_il_syllabus": "Unit 4"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CS-03-U1",
                "order_index": 1,
                "title": "מערכים חד-ממדיים בזיכרון, אתחול ומניעת Out-of-Bounds",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["4.1-4.2"], "מערכים חד-ממדיים"), _v("nabwani", [8], "תרגול #08 — מערכים"), _campus([4], "שבוע 4")],
                "theory_md": (
                    "### מערכים בזיכרון רציף\n"
                    "`int a[N];` מקצה $N$ תאים רציפים באינדקסים `0 .. N-1`. ב-C **אין בדיקת גבולות** בזמן ריצה — גישה ל-`a[N]` היא **Undefined Behavior**.\n"
                    "- אתחול לאפס: `int hist[26] = {0};` מאפס את כל האיברים."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** בניית היסטוגרמת תדירויות לאותיות קטנות:\n\n"
                    "```c\nint hist[26] = {0};\nchar ch;\nwhile (scanf(\"%c\", &ch) == 1 && ch != '\\n') {\n    if (ch >= 'a' && ch <= 'z') hist[ch - 'a']++;\n}\n```"
                ),
            },
            {
                "id": "CS-03-U2",
                "order_index": 2,
                "title": "אלגוריתם נפת ארתוסתנס ומערכי מונים",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["4.3"], "נפת ארתוסתנס")],
                "theory_md": (
                    "### נפת ארתוסתנס (Sieve of Eratosthenes)\n"
                    "מציאת כל הראשוניים עד $N$ בזמן $O(N \\log\\log N)$: מסמנים מערך בוליאני `is_prime[0..N]`, ועבור כל $p \\le \\sqrt{N}$ ראשוני פוסלים את כל כפולותיו החל מ-$p^2$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** ליבת נפת ארתוסתנס:\n\n"
                    "```c\nfor (int p = 2; p * p <= N; p++) {\n    if (is_prime[p]) {\n        for (int m = p * p; m <= N; m += p) {\n            is_prime[m] = 0;\n        }\n    }\n}\n```"
                ),
            },
            {
                "id": "CS-03-U3",
                "order_index": 3,
                "title": "מערכים רב-ממדיים (מטריצות), Row-Major Order והעברה לפונקציות",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["5.2-5.3"], "מערכים רב-ממדיים ומטריצות")],
                "theory_md": (
                    "### מטריצות ב-C (Row-Major Order)\n"
                    "המערך `int mat[R][C]` נשמר בזיכרון שורה-אחר-שורה: הכתובת של `mat[i][j]` היא `base + (i * C + j) * sizeof(int)`.\n"
                    "- לכן בהעברת מערך דו-ממדי לפונקציה, **חובה לציין את מספר העמודות `C`**: `void f(int mat[][COLS], int rows)`."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** חישוב עקבת (Trace) מטריצה ריבועית:\n\n"
                    "```c\n#define N 4\nint trace(const int mat[][N]) {\n    int sum = 0;\n    for (int i = 0; i < N; i++) sum += mat[i][i];\n    return sum;\n}\n```"
                ),
            },
        ],
    },
    {
        "id": "CS-04",
        "course_id": "02340117",
        "order_index": 4,
        "title_he": "פונקציות, מחסנית הקריאות (Call Stack) ו-Scope",
        "title_en": "Functions, Call Stack, and Variable Scope",
        "core_topics_he": (
            "הצהרה והגדרה (prototypes), העברה לפי ערך (pass by value), מבנה מחסנית הקריאות (Stack Frames), "
            "תחומי הכרה (scope), משתנים לוקליים/סטטיים/גלובליים ופירוק מודולרי."
        ),
        "estimated_hours": 7.0,
        "recommended_week": 4,
        "video_mapping_json": {
            "bar_yehuda": {"playlist_id": "PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf", "units": ["4.4-4.12", "5.1"]},
            "nabwani": {"playlist_id": "PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE", "videos": [6, 9, 10]},
            "campus_il": {"weeks": [5], "notes": "שבוע 5 — פונקציות"},
        },
        "book_mapping_json": {"campus_il_syllabus": "Unit 5", "kr_reference": "K&R Chapter 4"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CS-04-U1",
                "order_index": 1,
                "title": "חתימות פונקציות, Pass-by-Value והעברת מערכים",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["4.4-4.8"], "פונקציות ו-Pass by Value"), _v("nabwani", [6, 9], "מבוא לפונקציות ופונקציות עם מערכים"), _campus([5], "שבוע 5")],
                "theory_md": (
                    "### Pass-by-Value ב-C\n"
                    "ב-C **כל** הפרמטרים מועברים לפי ערך (עותק). שינוי פרמטר רגיל בתוך הפונקציה אינו משפיע על המשתנה בקורא.\n"
                    "- **חריג למראית עין:** כשמעבירים מערך `int a[]`, מועברת בעצם **כתובת התא הראשון** (לפי ערך), ולכן שינוי `a[i]` משנה את המערך המקורי!"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** למה `swap(int x, int y)` לא עובדת (ומה הפתרון ב-`CS-05`)?\n\n"
                    "```c\nvoid bad_swap(int x, int y) { int t = x; x = y; y = t; } // משנה רק עותקים על המחסנית!\n```"
                ),
            },
            {
                "id": "CS-04-U2",
                "order_index": 2,
                "title": "מחסנית הקריאות (Call Stack) ומסגרות זיכרון (Stack Frames)",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["4.9-4.12"], "מחסנית הקריאות וניהול זיכרון לוקלי")],
                "theory_md": (
                    "### מבנה ה-Call Stack (LIFO)\n"
                    "כל קריאה לפונקציה דוחפת **Stack Frame** המכיל: פרמטרים, משתנים לוקליים וכתובת חזרה. בחזרה (`return`) המסגרת משוחררת.\n"
                    "- לכן **אסור להחזיר מצביע למשתנה לוקלי** — הוא נהרס ברגע שהפונקציה חוזרת!"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מעקב מחסנית עבור `main -> f(3) -> g(6)`:\n"
                    "1. `main` פעילה (בתחתית המחסנית).\n"
                    "2. `f(3)` נדחפת מעליה (`x=3`).\n"
                    "3. `g(6)` נדחפת מעל `f`, מחזירה `12` ומשתחררת, ואז `f` משלימה ומחזירה ל-`main`."
                ),
            },
            {
                "id": "CS-04-U3",
                "order_index": 3,
                "title": "תחומי הכרה (Scope), Shadowing ומשתנים סטטיים",
                "estimated_minutes": 40,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["5.1"], "הרצאה 5.1 — Scope"), _v("nabwani", [10], "תרגול #10 — Scope ומשתנים")],
                "theory_md": (
                    "### Scope ו-Lifetime\n"
                    "- **Scope (תחום הכרה):** היכן בקוד השם נראה (בלוק `{...}`, פונקציה, קובץ).\n"
                    "- **Lifetime (זמן חיים):** מתי המשתנה קיים בזיכרון. למשתנה `static` בתוך פונקציה יש Scope לוקלי אך Lifetime לכל אורך הריצה (מאותחל פעם אחת בלבד)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מונה קריאות באמצעות `static`:\n\n"
                    "```c\nint next_id(void) {\n    static int counter = 0;\n    return ++counter;\n} // קריאות עוקבות מחזירות: 1, 2, 3...\n```"
                ),
            },
        ],
    },
    {
        "id": "CS-05",
        "course_id": "02340117",
        "order_index": 5,
        "title_he": "מצביעים (Pointers) וקשר למערכים",
        "title_en": "Pointers, Pointer Arithmetic, and Arrays",
        "core_topics_he": (
            "כתובות זיכרון, אופרטורים & ו-*, העברה לפי כתובת, אריתמטיקת מצביעים, "
            "דעיכת מערך למצביע, const עם מצביעים ומצביעים למצביעים (int**)."
        ),
        "estimated_hours": 8.0,
        "recommended_week": 6,
        "video_mapping_json": {
            "bar_yehuda": {"playlist_id": "PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf", "units": ["6.1-6.6"]},
            "nabwani": {"playlist_id": "PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE", "videos": [13, 14]},
            "campus_il": {"weeks": [6], "notes": "שבוע 6 — מצביעים"},
        },
        "book_mapping_json": {"campus_il_syllabus": "Unit 6", "kr_reference": "K&R Chapter 5"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CS-05-U1",
                "order_index": 1,
                "title": "כתובות זיכרון, אופרטורים & ו-*, והעברה לפי כתובת",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["6.1-6.3"], "מצביעים, כתובות והחלפת משתנים"), _v("nabwani", [13], "תרגול #13 — מצביעים"), _campus([6], "שבוע 6")],
                "theory_md": (
                    "### ליבת המצביעים ב-C\n"
                    "- `int *p = &x;` שומר ב-`p` את כתובת `x`. `*p` (dereference) ניגש לערך בכתובת זו.\n"
                    "- תמיד אתחלו מצביע שאינו מצביע לאובייקט תקין ל-`NULL`, ובדקו `p != NULL` לפני dereference.\n"
                    "- **העברה לפי כתובת** מאפשרת לפונקציה \"להחזיר\" מספר ערכים (למשל `min` ו-`max` יחד)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** `swap` תקין באמצעות מצביעים:\n\n"
                    "```c\nvoid swap(int *pa, int *pb) {\n    int tmp = *pa;\n    *pa = *pb;\n    *pb = tmp;\n}\n```"
                ),
            },
            {
                "id": "CS-05-U2",
                "order_index": 2,
                "title": "אריתמטיקת מצביעים, דעיכת מערך ושיטת שני המצביעים",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["6.4-6.5"], "אריתמטיקת מצביעים וקשר למערכים"), _v("nabwani", [14], "תרגול #14 — מצביעים ומערכים")],
                "theory_md": (
                    "### אריתמטיקת מצביעים\n"
                    "אם `p` הוא `T *`, אז `p + k` מוסיף `k * sizeof(T)` בתים לכתובת! ב-C מתקיים תמיד `a[i] == *(a + i)`.\n"
                    "- חיסור שני מצביעים לאותו מערך `q - p` מחזיר את מספר **האיברים** ביניהם (`ptrdiff_t`)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** היפוך מערך במקום (In-Place) בשיטת שני המצביעים:\n\n"
                    "```c\nvoid reverse(int *arr, int n) {\n    int *left = arr, *right = arr + n - 1;\n    while (left < right) {\n        int t = *left; *left++ = *right; *right-- = t;\n    }\n}\n```"
                ),
            },
            {
                "id": "CS-05-U3",
                "order_index": 3,
                "title": "const עם מצביעים ומצביעים למצביעים (T**)",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["6.6"], "מצביעים למצביעים ו-const")],
                "theory_md": (
                    "### קריאת הצהרות מימין לשמאל\n"
                    "- `const int *p` — מצביע ל-`int` קבוע (אסור לשנות `*p`, מותר לשנות `p`).\n"
                    "- `int * const p` — מצביע קבוע ל-`int` (מותר לשנות `*p`, אסור לשנות `p`).\n"
                    "- `int **pp` — נדרש כשפונקציה צריכה לשנות *לאן* מצביע חיצוני מצביע (או למערך מחרוזות `char **`)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** פונקציה שמעדכנת מצביע חיצוני שיצביע לאיבר המקסימלי במערך:\n\n"
                    "```c\nvoid set_max_ptr(int *arr, int n, int **out_max) {\n    *out_max = arr;\n    for (int i = 1; i < n; i++)\n        if (arr[i] > **out_max) *out_max = arr + i;\n}\n```"
                ),
            },
        ],
    },
    {
        "id": "CS-06",
        "course_id": "02340117",
        "order_index": 6,
        "title_he": "הקצאת זיכרון דינמית (Heap) ומחרוזות (Strings)",
        "title_en": "Dynamic Memory Allocation and C Strings",
        "core_topics_he": (
            "הערימה (Heap) מול המחסנית (Stack), malloc/calloc/realloc/free, מניעת דליפות זיכרון ו-dangling pointers, "
            "מחרוזות ב-C ('\\0'), ספריית <string.h>, מערכי מחרוזות (char**) ועקרונות Debugging."
        ),
        "estimated_hours": 8.0,
        "recommended_week": 7,
        "video_mapping_json": {
            "bar_yehuda": {"playlist_id": "PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf", "units": ["6.7", "6.8"]},
            "nabwani": {"playlist_id": "PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE", "videos": [15, 16, 17]},
            "campus_il": {"weeks": [7], "notes": "שבוע 7 — הקצאה דינמית ומחרוזות"},
        },
        "book_mapping_json": {"campus_il_syllabus": "Unit 7"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CS-06-U1",
                "order_index": 1,
                "title": "זיכרון הערימה (Heap): malloc, calloc, realloc ו-free",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["6.7"], "הקצאה דינמית"), _v("nabwani", [15], "תרגול #15 — הקצאה דינמית"), _campus([7], "שבוע 7 חלק א'")],
                "theory_md": (
                    "### ניהול זיכרון דינמי ללא דליפות\n"
                    "- `int *a = malloc(n * sizeof(*a));` — תמיד בדקו `if (!a)` (הקצאה עלולה להיכשל ולהחזיר `NULL`).\n"
                    "- `calloc(n, sizeof(*a))` גם מאפסת את הבתים; `realloc(ptr, new_size)` משנה גודל (שמרו קודם במצביע זמני `tmp`!).\n"
                    "- כל `malloc` חייב `free` אחד בדיוק — אחרת: **Memory Leak** (לא שוחרר) או **Double Free / Use-After-Free**."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** יצירת עותק דינמי של מערך ושחרור בטוח:\n\n"
                    "```c\nint *clone_array(const int *src, int n) {\n    int *dst = malloc((size_t)n * sizeof(int));\n    if (!dst) return NULL;\n    for (int i = 0; i < n; i++) dst[i] = src[i];\n    return dst; // הקורא אחראי לקרוא free(dst)\n}\n```"
                ),
            },
            {
                "id": "CS-06-U2",
                "order_index": 2,
                "title": "מחרוזות ב-C (Null-Terminated '\\0') וספריית <string.h>",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["6.8"], "מחרוזות ב-C"), _v("nabwani", [16], "תרגול #16 — מחרוזות"), _campus([7], "שבוע 7 חלק ב'")],
                "theory_md": (
                    "### מחרוזות הן מערכי `char` המסתיימים ב-`'\\0'`\n"
                    "- מחרוזת באורך $L$ דורשת **$L + 1$ בתים** בזיכרון (המקום האחרון ל-`'\\0'`).\n"
                    "- **מלכודות נפוצות:** `s1 == s2` משווה *כתובות* ולא תוכן — יש להשתמש ב-`strcmp(s1, s2) == 0`! כמו כן `strlen(s)` עולה $O(|s|)$, לכן אסור לקרוא לה בתנאי לולאה בכל איטרציה."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מימוש עצמי של `my_strlen` ו-`my_strcmp`:\n\n"
                    "```c\nint my_strcmp(const char *a, const char *b) {\n    while (*a && *a == *b) { a++; b++; }\n    return (unsigned char)*a - (unsigned char)*b;\n}\n```"
                ),
            },
            {
                "id": "CS-06-U3",
                "order_index": 3,
                "title": "מערכי מחרוזות (char**), מטריצות דינמיות ועקרונות Debugging",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("nabwani", [17], "תרגול #17 — הקצאות דו-ממדיות ו-Debugging")],
                "theory_md": (
                    "### שחרור דו-שכבתי ודיבוג זיכרון\n"
                    "במערך דינמי של $m$ מחרוזות (`char **words`): מקצים תחילה מערך של $m$ מצביעים ואז כל מחרוזת; בשחרור עובדים **בסדר הפוך**: קודם `free(words[i])` לכל `i`, ורק בסוף `free(words)`.\n"
                    "- שימוש ב-AddressSanitizer (`-fsanitize=address`) מאתר מיד גלישות מערך ודליפות."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** פונקציית שחרור בטוחה למערך מחרוזות:\n\n"
                    "```c\nvoid free_words(char **words, int count) {\n    for (int i = 0; i < count; i++) free(words[i]);\n    free(words);\n}\n```"
                ),
            },
        ],
    },
    {
        "id": "CS-07",
        "course_id": "02340117",
        "order_index": 7,
        "title_he": "ניתוח סיבוכיות, חיפוש בינארי ומיונים בסיסיים",
        "title_en": "Complexity Analysis, Binary Search, and Elementary Sorts",
        "core_topics_he": (
            "סימון אסימפטוטי O(·), סיבוכיות זמן ומקום במקרה גרוע, חיפוש בינארי O(log n) והתאמותיו, "
            "ומיונים איטרטיביים O(n^2) (Bubble, Insertion, Selection / Max-Sort)."
        ),
        "estimated_hours": 8.0,
        "recommended_week": 8,
        "video_mapping_json": {
            "bar_yehuda": {"playlist_id": "PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf", "units": ["5.4", "7.1-7.10", "8.1-8.7"]},
            "nabwani": {"playlist_id": "PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE", "videos": [11, 12, 18, 19, 28]},
            "campus_il": {"weeks": [8], "notes": "שבוע 8 — סיבוכיות וחיפוש בינארי"},
        },
        "book_mapping_json": {"campus_il_syllabus": "Unit 8"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CS-07-U1",
                "order_index": 1,
                "title": "סימון אסימפטוטי O(·), סכומי לולאות וסיבוכיות זמן ומקום",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["7.1-7.10"], "ניתוח סיבוכיות וסימון O"), _v("nabwani", [18, 19, 28], "תרגולי סיבוכיות זמן ומקום"), _campus([8], "שבוע 8")],
                "theory_md": (
                    "### היררכיית קצבי גדילה וניתוח לולאות\n"
                    "$f(n) = O(g(n))$ אם קיימים $c>0, n_0$ כך ש-$f(n) \\le c\\cdot g(n)$ לכל $n \\ge n_0$.\n"
                    "- סדר גדילה: $O(1) \\prec O(\\log n) \\prec O(\\sqrt{n}) \\prec O(n) \\prec O(n\\log n) \\prec O(n^2) \\prec O(2^n)$.\n"
                    "- לולאה שמכפילה/מחלקת אינדקס ב-2 בכל צעד רצה $O(\\log n)$ פעמים; לולאה פנימית מ-`0` עד `i` סוכמת $\\sum_{i=0}^{n-1} i = \\frac{n(n-1)}{2} = O(n^2)$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מה סיבוכיות הזמן של הלולאה הבאה?\n"
                    "```c\nfor (int i = 1; i <= n; i *= 2)\n    for (int j = 0; j < i; j++) sum++;\n```\n"
                    "**פתרון:** סך האיטרציות הפנימיות הוא $1 + 2 + 4 + \\dots + 2^{\\lfloor\\log_2 n\\rfloor} < 2n$, ולכן הסיבוכיות היא **$O(n)$** (טור הנדסי — לא $O(n\\log n)$!)."
                ),
            },
            {
                "id": "CS-07-U2",
                "order_index": 2,
                "title": "חיפוש בינארי O(log n) והתאמותיו (מופע ראשון, מערך מסובב)",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["5.4"], "חיפוש בינארי"), _v("nabwani", [11, 12], "תרגולים #11-12 — חיפוש בינארי ווריאציות")],
                "theory_md": (
                    "### חיפוש בינארי ללא באגים\n"
                    "במערך ממוין (או תנאי מונוטוני `FFF...TTT`), בכל צעד חותכים את מרחב החיפוש בחצי ← $O(\\log n)$.\n"
                    "- **מניעת גלישה בחישוב אמצע:** `int mid = low + (high - low) / 2;`.\n"
                    "- חיפוש בינארי אינו מוגבל למציאת מספר — הוא עובד על **כל פונקציה מונוטונית** (למשל מציאת שורש שלם או מינימום במערך מסובב)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מציאת האינדקס הראשון במערך ממוין שבו `a[i] >= target` (Lower Bound):\n\n"
                    "```c\nint lower_bound(const int *a, int n, int target) {\n    int lo = 0, hi = n;\n    while (lo < hi) {\n        int mid = lo + (hi - lo) / 2;\n        if (a[mid] < target) lo = mid + 1;\n        else hi = mid;\n    }\n    return lo;\n}\n```"
                ),
            },
            {
                "id": "CS-07-U3",
                "order_index": 3,
                "title": "מיונים איטרטיביים O(n²): Bubble, Selection ו-Insertion Sort",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["8.1-8.7"], "מיונים איטרטיביים וניתוח סיבוכיות")],
                "theory_md": (
                    "### השוואת מיונים בסיסיים\n"
                    "- **Selection / Max-Sort:** תמיד $O(n^2)$ השוואות, $O(n)$ החלפות.\n"
                    "- **Insertion Sort:** במקרה גרוע $O(n^2)$, **אך במערך כמעט-ממוין $O(n)$** וכן יציב (Stable) ו-In-Place.\n"
                    "- **Bubble Sort:** עם דגל `swapped`, מסיים ב-$O(n)$ אם המערך כבר ממוין."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מימוש נקי של Insertion Sort:\n\n"
                    "```c\nvoid insertion_sort(int *a, int n) {\n    for (int i = 1; i < n; i++) {\n        int key = a[i], j = i - 1;\n        while (j >= 0 && a[j] > key) { a[j + 1] = a[j]; j--; }\n        a[j + 1] = key;\n    }\n}\n```"
                ),
            },
        ],
    },
    {
        "id": "CS-08",
        "course_id": "02340117",
        "order_index": 8,
        "title_he": "רקורסיה (Recursion)",
        "title_en": "Recursion and Recursive Problem Solving",
        "core_topics_he": (
            "תנאי עצירה, הנחת האינדוקציה הרקורסיבית, מעקב מחסנית ועץ קריאות, רקורסיה על מערכים/מחרוזות, "
            "מגדלי האנוי, חיפוש בינארי רקורסיבי וסיבוכיות זמן ומקום של רקורסיה."
        ),
        "estimated_hours": 8.0,
        "recommended_week": 9,
        "video_mapping_json": {
            "bar_yehuda": {"playlist_id": "PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf", "units": ["9.1-9.7"]},
            "nabwani": {"playlist_id": "PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE", "videos": [20, 21]},
            "campus_il": {"weeks": [9], "notes": "שבוע 9 — רקורסיה"},
        },
        "book_mapping_json": {"campus_il_syllabus": "Unit 9"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CS-08-U1",
                "order_index": 1,
                "title": "חשיבה אינדוקטיבית ברקורסיה, תנאי עצירה ועומק מחסנית",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["9.1-9.3"], "מבוא לרקורסיה, עצרת ומעקב"), _v("nabwani", [20], "תרגול #20 — רקורסיה בסיסית"), _campus([9], "שבוע 9")],
                "theory_md": (
                    "### אנטומיה של פונקציה רקורסיבית תקינה\n"
                    "1. **תנאי עצירה (Base Case):** מקרה קטן הנפתר ישירות ללא קריאה רקורסיבית.\n"
                    "2. **התקדמות מובטחת:** כל קריאה מקטינה גודל קלט לעבר תנאי העצירה.\n"
                    "3. **סיבוכיות מקום:** עומק המחסנית המרבי (ולא סך הקריאות!). לדוגמה, `fib(n)` הנאיבי עולה $O(2^n)$ זמן אך $O(n)$ מקום."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** העלאה בחזקה מהירה (Exponentiation by Squaring) בזמן $O(\\log n)$:\n\n"
                    "```c\ndouble fast_pow(double x, int n) {\n    if (n == 0) return 1.0;\n    double half = fast_pow(x, n / 2);\n    return (n % 2 == 0) ? half * half : half * half * x;\n}\n```"
                ),
            },
            {
                "id": "CS-08-U2",
                "order_index": 2,
                "title": "רקורסיה על מערכים, מחרוזות ופונקציות עזר (Wrappers)",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["9.4-9.5"], "רקורסיה על מערכים ומחרוזות"), _v("nabwani", [21], "תרגול #21 — רקורסיה מתקדמת")],
                "theory_md": (
                    "### דפוס Wrapper Function\n"
                    "כאשר החתימה הנדרשת במבחן אינה כוללת אינדקסים (למשל `int is_palindrome(const char *s)`), כותבים פונקציית עזר רקורסיבית עם `left, right` (או מצמצמים מצביע `s + 1` ואורך `n - 2`)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** בדיקת פלינדרום רקורסיבית בזמן $O(n)$:\n\n"
                    "```c\nint is_pal_rec(const char *s, int len) {\n    if (len <= 1) return 1;\n    if (s[0] != s[len - 1]) return 0;\n    return is_pal_rec(s + 1, len - 2);\n}\n```"
                ),
            },
            {
                "id": "CS-08-U3",
                "order_index": 3,
                "title": "מגדלי האנוי וניתוח נוסחאות נסיגה (Recurrence Relations)",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["9.6-9.7"], "מגדלי האנוי וסיבוכיות רקורסיה")],
                "theory_md": (
                    "### מגדלי האנוי ונוסחאות נסיגה נפוצות\n"
                    "- מגדלי האנוי: $T(n) = 2T(n-1) + 1 \\implies T(n) = 2^n - 1 = O(2^n)$.\n"
                    "- חיפוש בינארי: $T(n) = T(n/2) + O(1) \\implies O(\\log n)$.\n"
                    "- הפרד ומשול מלא (Merge Sort): $T(n) = 2T(n/2) + O(n) \\implies O(n\\log n)$."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** פתרון מגדלי האנוי:\n\n"
                    "```c\nvoid hanoi(int n, char from, char to, char aux) {\n    if (n == 0) return;\n    hanoi(n - 1, from, aux, to);\n    printf(\"%c -> %c\\n\", from, to);\n    hanoi(n - 1, aux, to, from);\n}\n```"
                ),
            },
        ],
    },
    {
        "id": "CS-09",
        "course_id": "02340117",
        "order_index": 9,
        "title_he": "אלגוריתמי מיון מתקדמים (Merge, Quick, Bucket/Counting)",
        "title_en": "Advanced Sorting (Merge Sort, Quick Sort, Bucket/Counting Sort)",
        "core_topics_he": (
            "הפרד ומשול, Merge Sort (O(n log n) תמיד, מיזוג מערכים וזיכרון עזר), Quick Sort "
            "(חלוקה/Partition, בחירת Pivot, ממוצע מול מקרה גרוע), ומיון ליניארי Bucket/Counting Sort O(n+k)."
        ),
        "estimated_hours": 8.0,
        "recommended_week": 10,
        "video_mapping_json": {
            "bar_yehuda": {"playlist_id": "PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf", "units": ["10.1-10.9"]},
            "nabwani": {"playlist_id": "PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE", "videos": [24, 25]},
            "campus_il": {"weeks": [10], "notes": "שבוע 10 — מיונים יעילים"},
        },
        "book_mapping_json": {"campus_il_syllabus": "Unit 10"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CS-09-U1",
                "order_index": 1,
                "title": "Merge Sort (מיון מיזוג): הפרד ומשול, יציבות וסיבוכיות O(n log n)",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["10.1-10.4"], "Merge Sort ומיזוג מערכים"), _v("nabwani", [24], "תרגול #24 — Merge Sort"), _campus([10], "שבוע 10")],
                "theory_md": (
                    "### Merge Sort\n"
                    "מחלקים לשני חצאים, ממיינים רקורסיבית וממזגים בזמן $O(n)$.\n"
                    "- **זמן:** $O(n\\log n)$ בכל מקרה (גם במקרה הגרוע!).\n"
                    "- **מקום:** $O(n)$ מערך עזר (הקצו פעם אחת לפני הרקורסיה כדי למנוע הקצאות חוזרות!). יציב (Stable)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מיזוג שני תתי-מערכים ממוינים `[l..m]` ו-`[m+1..r]`:\n\n"
                    "```c\nvoid merge(int *a, int *tmp, int l, int m, int r) {\n    int i = l, j = m + 1, k = l;\n    while (i <= m && j <= r) tmp[k++] = (a[i] <= a[j]) ? a[i++] : a[j++];\n    while (i <= m) tmp[k++] = a[i++];\n    while (j <= r) tmp[k++] = a[j++];\n    for (i = l; i <= r; i++) a[i] = tmp[i];\n}\n```"
                ),
            },
            {
                "id": "CS-09-U2",
                "order_index": 2,
                "title": "Quick Sort (מיון מהיר): Partition, בחירת Pivot ומקרה גרוע",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["10.5-10.7"], "Quick Sort ו-Partition"), _v("nabwani", [25], "תרגול #25 — Quick Sort ומיונים ליניאריים")],
                "theory_md": (
                    "### Quick Sort ו-Partition\n"
                    "בוחרים **Pivot**, מסדרים את כל הקטנים משמאלו והגדולים מימינו ב-$O(n)$ (In-Place!), וממיינים רקורסיבית את שני הצדדים.\n"
                    "- **ממוצע:** $O(n\\log n)$ זמן, $O(\\log n)$ מחסנית.\n"
                    "- **מקרה גרוע:** $O(n^2)$ (למשל מערך ממוין כשבוחרים Pivot קיצוני)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** Partition בשיטת Lomuto:\n\n"
                    "```c\nint partition(int *a, int lo, int hi) {\n    int pivot = a[hi], i = lo;\n    for (int j = lo; j < hi; j++) {\n        if (a[j] <= pivot) { int t = a[i]; a[i] = a[j]; a[j] = t; i++; }\n    }\n    int t = a[i]; a[i] = a[hi]; a[hi] = t;\n    return i;\n}\n```"
                ),
            },
            {
                "id": "CS-09-U3",
                "order_index": 3,
                "title": "חסם תחתון Ω(n log n) ומיון ליניארי (Bucket / Counting Sort)",
                "estimated_minutes": 45,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["10.8-10.9"], "Bucket/Counting Sort"), _v("nabwani", [25], "תרגול מיון ליניארי")],
                "theory_md": (
                    "### שבירת חסם $O(n\\log n)$ בעזרת הנחות על תחום הערכים\n"
                    "כל מיון מבוסס-השוואות דורש לפחות $\\Omega(n\\log n)$ השוואות. אך אם הערכים הם שלמים בטווח ידוע $[0..k-1]$:\n"
                    "- **Counting / Bucket Sort** סופר מופעים במערך היסטוגרמה בגודל $k$ ומשחזר את המערך בזמן **$O(n + k)$** ובמקום $O(k)$!"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** מיון מערך ציונים (`0..100`) ב-$O(n)$:\n\n"
                    "```c\nvoid sort_grades(int *a, int n) {\n    int cnt[101] = {0};\n    for (int i = 0; i < n; i++) cnt[a[i]]++;\n    for (int v = 0, idx = 0; v <= 100; v++)\n        while (cnt[v]-- > 0) a[idx++] = v;\n}\n```"
                ),
            },
        ],
    },
    {
        "id": "CS-10",
        "course_id": "02340117",
        "order_index": 10,
        "title_he": "חיפוש עם חזרה אחורה (Backtracking) וחזרה למבחן",
        "title_en": "Backtracking, Pruning, and Exam Review",
        "core_topics_he": (
            "עצי החלטה וחיפוש ממצה, תבנית Choose-Explore-Unchoose, גיזום (Pruning), בעיית N המלכות, "
            "מבוכים ותת-קבוצות/פרמוטציות, ושאלות מבחן מסכמות בטכניון."
        ),
        "estimated_hours": 9.0,
        "recommended_week": 12,
        "video_mapping_json": {
            "bar_yehuda": {"playlist_id": "PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf", "units": ["11.1-11.6"]},
            "nabwani": {"playlist_id": "PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE", "videos": [22, 23, 26, 27, 29], "notes": "22-23 + 29 Backtracking; 26-27 חזרה למבחן"},
            "campus_il": {"weeks": [11], "notes": "שבוע 11 — Backtracking"},
        },
        "book_mapping_json": {"campus_il_syllabus": "Unit 11"},
        "has_gap_filler": False,
        "gap_notes": None,
        "is_optional_enrichment": False,
        "units": [
            {
                "id": "CS-10-U1",
                "order_index": 1,
                "title": "תבנית Choose-Explore-Unchoose, תת-קבוצות ופרמוטציות",
                "estimated_minutes": 50,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["11.1-11.3"], "מבוא ל-Backtracking ותתי-קבוצות"), _v("nabwani", [22], "תרגול #22 — Backtracking"), _campus([11], "שבוע 11")],
                "theory_md": (
                    "### תבנית העל של Backtracking\n"
                    "בכל צומת בעץ החיפוש:\n"
                    "1. אם הגענו לפתרון מלא — מטפלים/סופרים ומחזירים.\n"
                    "2. לכל אפשרות חוקית בצעד הנוכחי: **בחר** (סמן/עדכן מצב) ← **חקור רקורסיבית** ← **בטל בחירה** (שחזר מצב בדיוק לקדמותו!)."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** ספירת תתי-קבוצות שסכומן בדיוק `target` (Subset Sum):\n\n"
                    "```c\nint count_subsets(const int *a, int n, int target) {\n    if (target == 0) return 1;\n    if (n == 0 || target < 0) return 0; // גיזום למספרים חיוביים\n    return count_subsets(a + 1, n - 1, target - a[0])\n         + count_subsets(a + 1, n - 1, target);\n}\n```"
                ),
            },
            {
                "id": "CS-10-U2",
                "order_index": 2,
                "title": "בעיות קלאסיות: מבוכים (2D Grid), N המלכות וגיזום (Pruning)",
                "estimated_minutes": 55,
                "checkpoint_type": "core",
                "video_resources_json": [_v("bar_yehuda", ["11.4-11.6"], "מבוכים, N המלכות וגיזום"), _v("nabwani", [23, 29], "תרגולים #23 ו-#29 — מבוכים ו-Backtracking מתקדם")],
                "theory_md": (
                    "### מבוכים ו-N המלכות\n"
                    "- במבוך דו-ממדי: מסמנים תא כמבוקר (`visited[r][c] = 1`) לפני הקריאה ל-4 השכנים, ומנקים (`0`) בחזרה אם מחפשים מסלול קצר/כל המסלולים.\n"
                    "- **גיזום (Pruning):** בדיקת חוקיות *לפני* הכניסה לקריאה הרקורסיבית חוסכת ענפים אקספוננציאליים שלמים."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** בדיקת תקינות להנחת מלכה בשורה `row`, עמודה `col` (כש-`queens[i]` היא עמודת המלכה בשורה `i`):\n\n"
                    "```c\nint is_safe(const int *queens, int row, int col) {\n    for (int r = 0; r < row; r++) {\n        int c = queens[r];\n        if (c == col || (row - r) == (col > c ? col - c : c - col)) return 0;\n    }\n    return 1;\n}\n```"
                ),
            },
            {
                "id": "CS-10-U3",
                "order_index": 3,
                "title": "אינטגרציה וחזרה למבחן 02340117 (שילוב מצביעים, סיבוכיות ורקורסיה)",
                "estimated_minutes": 50,
                "checkpoint_type": "review",
                "video_resources_json": [_v("nabwani", [26, 27], "תרגולים #26-27 — חזרה כוללת למבחן הטכניון")],
                "theory_md": (
                    "### אסטרטגיית פתרון מבחן `02340117`\n"
                    "מבחני הטכניון משלבים לרוב 3 שאלות קבועות: (1) מעקב זיכרון ומצביעים / ניתוח סיבוכיות, (2) שאלת מערכים/מחרוזות בדרישת זמן $O(n)$ או $O(n\\log n)$ ומקום $O(1)$, (3) שאלת רקורסיה/Backtracking עם חתימה קשיחה.\n"
                    "- תמיד בדקו מקרי קצה: `n == 0`, `n == 1`, מחרוזת ריקה `\"\"`, ומספרים שליליים."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה (דפוס מבחן):** מצא אם קיימים שני איברים במערך ממוין שסכומם `S` בזמן $O(n)$ ומקום $O(1)$:\n\n"
                    "```c\nint two_sum_sorted(const int *a, int n, int S) {\n    int l = 0, r = n - 1;\n    while (l < r) {\n        int sum = a[l] + a[r];\n        if (sum == S) return 1;\n        if (sum < S) l++; else r--;\n    }\n    return 0;\n}\n```"
                ),
            },
        ],
    },
    {
        "id": "CS-11",
        "course_id": "02340117",
        "order_index": 11,
        "title_he": "[פער סילבוס / גשר] מבנים (struct), typedef, רשימות מקושרות וקבצים",
        "title_en": "[Gap Filler / Bridge] Structs, Typedef, Linked Lists & Files",
        "core_topics_he": (
            "הגדרת struct ו-typedef, גישה לשדות (. ו-->), מערכי מבנים והקצאה דינמית של מבנים, "
            "מבוא לרשימות מקושרות (Node, הוספה/מעבר/שחרור) ועבודה בסיסית עם קבצי טקסט (FILE*)."
        ),
        "estimated_hours": 5.0,
        "recommended_week": 13,
        "video_mapping_json": {
            "gap_notice": "אינו מופיע בבר-יהודה, נבואני או קמפוס IL — מודול השלמה ייעודי וגשר חיוני למת\"מ / 02340124",
            "supplementary_references": ["CS50 Week 4-5 (Memory & Data Structures)", "K&R Chapter 6 (Structures) & Ch. 7.5 (Files)"],
        },
        "book_mapping_json": {"kr_reference": "K&R Chapter 6 & Section 7.5"},
        "has_gap_filler": True,
        "gap_notes": "מודול CS-11 (struct ומבני נתונים מותאמים) נעדר מכל 3 מקורות הווידאו של 02340117 והוקם במלואו כמודול Gap Filler + תרגילי C באפליקציה.",
        "is_optional_enrichment": True,
        "units": [
            {
                "id": "CS-11-U1",
                "order_index": 1,
                "title": "[השלמת פער] הגדרת struct, typedef ואופרטור החץ (->)",
                "estimated_minutes": 45,
                "checkpoint_type": "gap_filler",
                "video_resources_json": [],
                "theory_md": (
                    "### מבנים (Structures) ב-C\n"
                    "`struct` מאגד שדות מטיפוסים שונים לאובייקט לוגי אחד. עם `typedef` נותנים לו שם נקי:\n"
                    "```c\ntypedef struct { double re; double im; } Complex;\n```\n"
                    "- גישה דרך ערך: `z.re`; גישה דרך מצביע `Complex *p`: `p->re` (שקול ל-`(*p).re`).\n"
                    "- העברת `const Complex *p` חוסכת העתקה מיותרת של מבנים גדולים על המחסנית."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** כפל שני מספרים מרוכבים באמצעות `struct`:\n\n"
                    "```c\ntypedef struct { double re; double im; } Complex;\n\nComplex mul(const Complex *a, const Complex *b) {\n    Complex res = { a->re * b->re - a->im * b->im,\n                    a->re * b->im + a->im * b->re };\n    return res;\n}\n```"
                ),
            },
            {
                "id": "CS-11-U2",
                "order_index": 2,
                "title": "[השלמת פער] מבוא לרשימה מקושרת (Linked List Node)",
                "estimated_minutes": 50,
                "checkpoint_type": "gap_filler",
                "video_resources_json": [],
                "theory_md": (
                    "### רשימה מקושרת חד-כיוונית\n"
                    "מבנה עצמי-התייחסותי (`struct Node { int val; struct Node *next; };`) מאפשר הוספה בראש הרשימה בזמן $O(1)$ ללא צורך בזיכרון רציף.\n"
                    "- בשחרור רשימה, **חובה לשמור את `curr->next` במשתנה זמני** לפני `free(curr)`!"
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** הוספה לראש רשימה ושחרור מלא ללא דליפות:\n\n"
                    "```c\ntypedef struct Node { int val; struct Node *next; } Node;\n\nNode *push_front(Node *head, int val) {\n    Node *node = malloc(sizeof(Node));\n    if (!node) return head;\n    node->val = val; node->next = head;\n    return node;\n}\n\nvoid free_list(Node *head) {\n    while (head) { Node *next = head->next; free(head); head = next; }\n}\n```"
                ),
            },
            {
                "id": "CS-11-U3",
                "order_index": 3,
                "title": "[השלמת פער] עבודה בסיסית עם קבצי טקסט (FILE*, fopen, fscanf, fclose)",
                "estimated_minutes": 40,
                "checkpoint_type": "gap_filler",
                "video_resources_json": [],
                "theory_md": (
                    "### קלט/פלט מקבצים ב-`<stdio.h>`\n"
                    "- `FILE *fp = fopen(\"data.txt\", \"r\");` — תמיד בודקים `if (!fp)`.\n"
                    "- `fscanf(fp, ...)`, `fprintf(fp, ...)`, `fgets(buf, sizeof(buf), fp)` עובדות בדיוק כמו `scanf`/`printf`.\n"
                    "- בסיום חובה לסגור עם `fclose(fp);`."
                ),
                "worked_example_md": (
                    "**דוגמה פתורה:** סכימת שלמים מקובץ טקסט:\n\n"
                    "```c\nFILE *fp = fopen(\"nums.txt\", \"r\");\nif (!fp) return 1;\nint x, sum = 0;\nwhile (fscanf(fp, \"%d\", &x) == 1) sum += x;\nfclose(fp);\nprintf(\"%d\\n\", sum);\n```"
                ),
            },
        ],
    },
]
