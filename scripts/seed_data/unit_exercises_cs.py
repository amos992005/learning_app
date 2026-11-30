"""
99 Strictly Unit-Scoped 3-Tier Exercises for Intro to CS in C (CS-01..CS-11).
33 Atomic Units x 3 Tiers = 99 exercises (Zero Forward-Reference Guarantee).

Re-homes all 24 legacy GCC-verified C99 exercises onto their exact matching atomic units
and adds 17 fresh GCC-verified standalone C99 stdin/stdout challenges (total 41 C99 exercises,
all verified under `gcc -std=c99 -O2 -Wall -Wextra -Werror -pedantic-errors -lm`) plus
targeted multiple-choice, trace, complexity, and proof exercises.
"""

from .starter_exercises import STARTER_EXERCISES
from .exercises_cs import EXERCISES_CS

_LEGACY_BY_ID = {
    e["id"]: e for e in (STARTER_EXERCISES + EXERCISES_CS) if e["module_id"].startswith("CS-")
}


def _rehome(legacy_id: str, uid: str, tier: int, title_override: str | None = None, gap: bool | None = None):
    src = dict(_LEGACY_BY_ID[legacy_id])
    mod = "-".join(uid.split("-")[:2])
    src["id"] = f"EX-{uid}-T{tier}"
    src["module_id"] = mod
    src["atomic_unit_id"] = uid
    src["tier"] = tier
    if title_override is not None:
        src["title"] = title_override
    if gap is not None:
        src["is_gap_filler"] = gap
    return src


def _ex(
    uid: str,
    tier: int,
    etype: str,
    title: str,
    prompt: str,
    hints: list[str],
    solution: str,
    rubric: str,
    options=None,
    starter_code=None,
    reference_solution=None,
    test_cases=None,
    gap: bool = False,
):
    mod = "-".join(uid.split("-")[:2])
    obj = {
        "id": f"EX-{uid}-T{tier}",
        "module_id": mod,
        "atomic_unit_id": uid,
        "tier": tier,
        "exercise_type": etype,
        "title": title,
        "prompt_md": prompt,
        "options_json": options,
        "hints_json": hints,
        "official_solution_md": solution,
        "grading_rubric": rubric,
        "is_gap_filler": gap,
    }
    if etype == "c_code":
        obj["starter_code"] = starter_code
        obj["reference_solution"] = reference_solution
        obj["test_cases_json"] = test_cases
    return obj


UNIT_EXERCISES_CS = [
    # --- CS-01-U1: ארכיטקטורת מחשב, ייצוג בינארי, קומפילציה ותוכנית C ראשונה ---
    _ex(
        "CS-01-U1", 1, "multiple_choice",
        "חימום: שלבי הקומפילציה ב-C וייצוג בינארי",
        "מהו סדר השלבים הנכון מרגע כתיבת קובץ מקור `main.c` ועד ליצירת קובץ הרצה (Executable), ומהו המספר העשרוני $13$ בבסיס בינארי?",
        ["קדם-מעבד (`#include`) ← קומפילציה (לאסמבלי/אובייקט) ← קישור (`Linker` לספריות).", "$13 = 8 + 4 + 1 = 2^3 + 2^2 + 2^0$."],
        "**תשובה נכונה: A.** Preprocessing → Compilation → Linking, והמספר $13_{10} = 1101_2$.",
        "בחירה נכונה באפשרות A — שלבי קומפילציה וייצוג 1101 (100%).",
        options=[
            {"id": "A", "label": r"Preprocessing → Compilation → Linking; ו-$13_{10} = 1101_2$", "is_correct": True},
            {"id": "B", "label": r"Linking → Compilation → Preprocessing; ו-$13_{10} = 1101_2$", "is_correct": False},
            {"id": "C", "label": r"Preprocessing → Compilation → Linking; ו-$13_{10} = 1011_2$", "is_correct": False},
            {"id": "D", "label": r"Compilation → Preprocessing → Linking; ו-$13_{10} = 1110_2$", "is_correct": False},
        ],
    ),
    _ex(
        "CS-01-U1", 2, "math_calc",
        "ייצוג משלים ל-2 (Two's Complement) ב-8 ביטים",
        "עבור ייצוג **משלים ל-2** (Two's Complement) בגודל $8$ ביטים (טווח $[-128, 127]$):\n"
        "1. מצא את הייצוג הבינארי של $-25$.\n"
        "2. מהו הערך העשרוני של הרצף הבינארי המסומן `11110110`?",
        ["כדי לייצג $-25$: כתוב $+25$ ב-8 ביטים (`00011001`), הפוך את כל הביטים והוסף $1$.", "הביט העליון של `11110110` הוא $1$ (שלילי!) — הפוך ביטים והוסף $1$ כדי למצוא את הערך המוחלט."],
        "1. $+25 = \\texttt{00011001}$. היפוך ביטים: $\\texttt{11100110}$. הוספת $1$: **$\\texttt{11100111}$**.\n"
        "2. `11110110` מתחיל ב-`1` (שלילי). היפוך: `00001001`, ועוד $1$: `00001010` $= 10$, לכן הערך הוא **$-10$**. $\\blacksquare$",
        "המרת -25 ל-11100111 (50%), המרת 11110110 ל--10 (50%).",
    ),
    _rehome("EX-CS-01-T3-01", "CS-01-U1", 3),

    # --- CS-01-U2: טיפוסי נתונים (int, double, char), טבלת ASCII וגלישה (Overflow) ---
    _ex(
        "CS-01-U2", 1, "multiple_choice",
        "חימום: טבלת ASCII ואריתמטיקה על תווים (`char`)",
        "ב-C99, האותיות `'a'..'z'` והאותיות `'A'..'Z'` מסודרות ברצף בטבלת ASCII (`'A'=65`, `'a'=97`). מה מדפיס הקוד:\n"
        "```c\nchar c = 'd';\nprintf(\"%c\", c - 'a' + 'A');\n```",
        ["`c - 'a'` מחזיר את מיקום האות `'d'` באלפבית ($3$).", "הוספת `'A'` ממירה לאות הגדולה המקבילה!"],
        "**תשובה נכונה: B.** `'d' - 'a' = 3`, ו-`3 + 'A' = 'D'`.",
        "בחירה נכונה באפשרות B — המרת אות קטנה לגדולה דרך ASCII (100%).",
        options=[
            {"id": "A", "label": r"`d`", "is_correct": False},
            {"id": "B", "label": r"`D`", "is_correct": True},
            {"id": "C", "label": r"`3`", "is_correct": False},
            {"id": "D", "label": r"שגיאת קומפילציה כי אסור לחסר `char`", "is_correct": False},
        ],
    ),
    _ex(
        "CS-01-U2", 2, "math_calc",
        "גלישת שלמים (Integer Overflow) וייצוג `double` מול `int`",
        "1. נתון משתנה `unsigned char x = 250;`. מה יהיה ערכו של `x` לאחר `x = x + 10;`? הסבר מדוע.\n"
        "2. מדוע ב-C אסור להשוות שני משתני `double` בעזרת `if (0.1 + 0.2 == 0.3)` ואיך משווים נכון?",
        ["`unsigned char` הוא 8 ביטים, ולכן אריתמטיקה עליו היא מודולו $2^8 = 256$.", "בייצוג בינארי צף (IEEE-754) למספרים כמו $0.1$ יש שגיאת עיגול זעירה; משווים עם `fabs(a - b) < 1e-9`."],
        "1. `unsigned char` עובד מודולו $256$: $(250 + 10) \\bmod 256 = 260 \\bmod 256 = \\mathbf{4}$.\n"
        "2. $0.1$ ו-$0.2$ הם שברים מחזוריים אינסופיים בבסיס $2$, ולכן `0.1 + 0.2` ב-`double` יוצא כ-`0.30000000000000004 != 0.3`. משווים באמצעות טולרנס `fabs(a - b) < EPS` (למשל `1e-9`). $\\blacksquare$",
        "חישוב גלישה unsigned char=4 (50%), הסבר שגיאת ייצוג IEEE-754 והשוואה עם fabs<EPS (50%).",
    ),
    _ex(
        "CS-01-U2", 3, "c_code",
        "קוד C (רמת מבחן): הזזה מעגלית של תו (צופן קיסר) עם אריתמטיקת ASCII",
        "כתוב תוכנית C99 הקולטת תו אחד `c` ומספר שלם `k` (שיכול להיות שלילי או גדול מ-26!), ומדפיסה את התו המוזז:\n"
        "- אם `c` אות אנגלית קטנה (`'a'..'z'`), הזז מעגלית ב-`k` מקומות.\n"
        "- אם `c` אות אנגלית גדולה (`'A'..'Z'`), הזז מעגלית ב-`k` מקומות.\n"
        "- לכל תו אחר (ספרה וכו'), הדפס `c` ללא שינוי.",
        ["זהירות ממודולו שלילי ב-C! נרמל את ההזזה: `int s = ((k % 26) + 26) % 26;`.", "עבור אות קטנה: `(char)('a' + (c - 'a' + s) % 26)`."],
        "נרמול הזזה מעגלית לטווח `[0,25]` והזזה לפי טווח ה-ASCII המתאים.",
        "טיפול באותיות קטנות וגדולות (40%), נרמול מודולו לשליליים (40%), שמירה על תווים אחרים (20%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    char c = 0;\n"
            "    int k = 0;\n"
            "    if (scanf(\" %c %d\", &c, &k) != 2) return 1;\n"
            "    /* TODO: compute circular ASCII shift */\n"
            "    printf(\"%c\\n\", c);\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    char c = 0;\n"
            "    int k = 0;\n"
            "    if (scanf(\" %c %d\", &c, &k) != 2) return 1;\n"
            "    int s = ((k % 26) + 26) % 26;\n"
            "    if (c >= 'a' && c <= 'z') {\n"
            "        c = (char)('a' + (c - 'a' + s) % 26);\n"
            "    } else if (c >= 'A' && c <= 'Z') {\n"
            "        c = (char)('A' + (c - 'A' + s) % 26);\n"
            "    }\n"
            "    printf(\"%c\\n\", c);\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "x 5\n", "expected_output": "c\n", "description": "גלישה מעגלית מעבר ל-'z'"},
            {"input": "B -3\n", "expected_output": "Y\n", "description": "הזזה שלילית על אות גדולה"},
            {"input": "7 10\n", "expected_output": "7\n", "description": "ספרה נשארת ללא שינוי"},
        ],
    ),

    # --- CS-01-U3: אופרטורים, חלוקת שלמים, מודולו (%) והמרות טיפוסים (Casting) ---
    _rehome("EX-CS-01-T1-01", "CS-01-U3", 1),
    _rehome("EX-CS-01-T2-01", "CS-01-U3", 2),
    _ex(
        "CS-01-U3", 3, "math_calc",
        "רמת מבחן: קדימות אופרטורים, `++i` מול `i++` וחלוקת שלמים ב-C99",
        "עקוב בקפידה אחר קטע הקוד הבא ב-C99 וכתוב את הפלט המדויק של `printf`:\n"
        "```c\nint a = 7, b = 2;\ndouble r1 = a / b;\ndouble r2 = (double)a / b;\nint c = ++b * 4 + a % 3;\nprintf(\"%.1f %.1f %d %d\\n\", r1, r2, b, c);\n```",
        ["`a / b` מחשב קודם חלוקת שלמים (`7 / 2 == 3`) ורק אחר כך ממיר ל-`double` (`3.0`)!", "`++b` מגדיל את `b` ל-`3` **לפני** הכפל ב-`4`, ו-`7 % 3 == 1`."],
        "- `r1 = 3.0`, `r2 = 3.5`, `++b` מעדכן `b = 3`, `c = 3 * 4 + 1 = 13`.\n"
        "**פלט מדויק:** `3.0 3.5 3 13`. $\\blacksquare$",
        "זיהוי r1=3.0 (30%), r2=3.5 (25%), מעקב b=3 ו-c=13 (45%).",
    ),

    # --- CS-02-U1: לוגיקה בוליאנית, Short-Circuit ומשפטי תנאי (if/else/switch) ---
    _ex(
        "CS-02-U1", 1, "multiple_choice",
        "חימום: הערכה קצרה (Short-Circuit Evaluation) ב-`&&` וב-`||`",
        "נתון `int x = 0, y = 5;` והתנאי `if (x != 0 && (y / x > 2))`. מה קורה בזמן ריצה?",
        ["באופרטור `&&`, אם צד שמאל הוא `false` (0), צד ימין **לא מחושב כלל**!"],
        "**תשובה נכונה: A.** בזכות Short-Circuit Evaluation של `&&`, צד ימין לא מוערך ואין חלוקה באפס.",
        "בחירה נכונה באפשרות A — הבנת Short-Circuit Evaluation (100%).",
        options=[
            {"id": "A", "label": r"התנאי נכשל בבטחה ללא חלוקה באפס (Short-Circuit)", "is_correct": True},
            {"id": "B", "label": r"התוכנית קורסת בחלוקה באפס (`SIGFPE`)", "is_correct": False},
            {"id": "C", "label": r"התנאי מתקיים כי `y > 2`", "is_correct": False},
            {"id": "D", "label": r"שגיאת קומפילציה", "is_correct": False},
        ],
    ),
    _ex(
        "CS-02-U1", 2, "math_calc",
        "מלכודת `fall-through` במשפט `switch` ותפקיד `break`",
        "עקוב אחר קטע הקוד הבא ורשום מה הוא מדפיס ומדוע:\n"
        "```c\nint x = 2, sum = 0;\nswitch (x) {\n    case 1: sum += 10;\n    case 2: sum += 20;\n    case 3: sum += 30; break;\n    default: sum += 100;\n}\nprintf(\"%d\\n\", sum);\n```",
        ["ב-`switch` ב-C, מרגע שנכנסים ל-`case 2` הריצה ממשיכה (fall-through) גם ל-`case 3` עד `break;`!"],
        "הביצוע נכנס ב-`case 2` (`sum = 20`), ממשיך ללא `break` אל `case 3` (`sum = 50`), ועוצר ב-`break;`. **פלט:** `50`. $\\blacksquare$",
        "מעקב fall-through לתוצאה 50 (65%), הסבר תפקיד break (35%).",
    ),
    _ex(
        "CS-02-U1", 3, "c_code",
        "קוד C (רמת מבחן): מספר ימים בחודש ושנה מעוברת (`switch` + לוגיקה בוליאנית)",
        "כתוב תוכנית C99 הקולטת `year` ו-`month` ומדפיסה את מספר הימים בחודש (או `-1` אם `month` אינו ב-`1..12`).\n"
        "שנה מעוברת: מתחלקת ב-400, **או** מתחלקת ב-4 ואינה מתחלקת ב-100.",
        ["`int leap = (year % 400 == 0) || (year % 4 == 0 && year % 100 != 0);`", "השתמש ב-`switch (month)` עם קיבוץ חודשי 31 ו-30 וטיפול בפברואר."],
        "בדיקת תנאי שנה מעוברת ובחירה ב-`switch`.",
        "נוסחת שנה מעוברת (40%), סיווג 12 חודשים (40%), קלט לא חוקי -1 (20%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int year = 0, month = 0;\n"
            "    if (scanf(\"%d %d\", &year, &month) != 2) return 1;\n"
            "    /* TODO: print number of days in month, or -1 if invalid */\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int year = 0, month = 0;\n"
            "    if (scanf(\"%d %d\", &year, &month) != 2) return 1;\n"
            "    int leap = (year % 400 == 0) || (year % 4 == 0 && year % 100 != 0);\n"
            "    int days = -1;\n"
            "    switch (month) {\n"
            "        case 1: case 3: case 5: case 7: case 8: case 10: case 12:\n"
            "            days = 31; break;\n"
            "        case 4: case 6: case 9: case 11:\n"
            "            days = 30; break;\n"
            "        case 2:\n"
            "            days = leap ? 29 : 28; break;\n"
            "        default:\n"
            "            days = -1; break;\n"
            "    }\n"
            "    printf(\"%d\\n\", days);\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "2000 2\n", "expected_output": "29\n", "description": "מאה מתחלקת ב-400 (מעוברת)"},
            {"input": "1900 2\n", "expected_output": "28\n", "description": "מאה לא מתחלקת ב-400 (לא מעוברת)"},
            {"input": "2025 13\n", "expected_output": "-1\n", "description": "חודש לא חוקי"},
        ],
    ),

    # --- CS-02-U2: לולאות while, for, do-while ושמורת לולאה (Loop Invariant) ---
    _ex(
        "CS-02-U2", 1, "multiple_choice",
        "חימום: ההבדל בין `while` ל-`do-while`",
        "כמה פעמים מתבצע גוף הלולאה ב-`int i = 10; do { i++; } while (i < 5);` לעומת `int j = 10; while (j < 5) { j++; }`?",
        ["`do-while` בודקת את התנאי בסוף ולכן רצה לפחות פעם אחת."],
        "**תשובה נכונה: B.** `do-while` מתבצעת פעם אחת (`i=11`), `while` מתבצעת 0 פעמים (`j=10`).",
        "בחירה נכונה באפשרות B — while מול do-while (100%).",
        options=[
            {"id": "A", "label": r"שתיהן 0 פעמים", "is_correct": False},
            {"id": "B", "label": r"`do-while` פעם אחת, `while` אפס פעמים", "is_correct": True},
            {"id": "C", "label": r"שתיהן פעם אחת", "is_correct": False},
            {"id": "D", "label": r"`do-while` בלולאה אינסופית", "is_correct": False},
        ],
    ),
    _rehome("EX-CS-02-T2-01", "CS-02-U2", 2),
    _ex(
        "CS-02-U2", 3, "math_proof",
        "רמת מבחן: הוכחת נכונות אלגוריתם חזקה בלולאה בעזרת שמורת לולאה (Loop Invariant)",
        "נתונה הלולאה לחישוב $a^b$ ($a, b \\ge 0$):\n"
        "```c\nint res = 1, base = a, exp = b;\nwhile (exp > 0) {\n    if (exp % 2 == 1) res *= base;\n    base *= base;\n    exp /= 2;\n}\n```\n"
        "נסח והוכח את **שמורת הלולאה** המוכיחה שבתום הלולאה `res == a^b`, והוכח עצירה.",
        ["השמורה: `res * (base ^ exp) == a ^ b` בתחילת כל איטרציה!", "בדוק אתחול, שימור (זוגי ואי-זוגי), ועצירה (`exp` קטן ממש עד `0`)."],
        "**שמורה:** $I:\\ \\text{res} \\cdot \\text{base}^{\\text{exp}} = a^b$.\n"
        "1. **אתחול:** $1 \\cdot a^b = a^b$ ✓.\n"
        "2. **שימור:** ל-$\\text{exp}=2k$: $\\text{res}\\cdot(\\text{base}^2)^k = a^b$. ל-$\\text{exp}=2k+1$: $(\\text{res}\\cdot\\text{base})(\\text{base}^2)^k = \\text{res}\\cdot\\text{base}^{2k+1} = a^b$ ✓.\n"
        "3. **עצירה וסיום:** `exp` שלם אי-שלילי הקטן ממש בכל איטרציה עד `0`, ואז $\\text{res}\\cdot\\text{base}^0 = \\text{res} = a^b$. $\\blacksquare$",
        "ניסוח השמורה (35%), אתחול ושימור (45%), עצירה וסיום (20%).",
    ),

    # --- CS-02-U3: לולאות מקוננות ואלגוריתם אוקלידס לחישוב GCD ---
    _ex(
        "CS-02-U3", 1, "multiple_choice",
        "חימום: מעקב ידני אחר אלגוריתם אוקלידס לחישוב $\\gcd(48, 18)$",
        "מהי סדרת השאריות באלגוריתם אוקלידס למציאת $\\gcd(48, 18)$, ומה התוצאה?",
        ["בכל צעד `(a, b) -> (b, a % b)` עד `b == 0`."],
        "**תשובה נכונה: C.** $(48, 18) \\to (18, 12) \\to (12, 6) \\to (6, 0)$, ולכן $\\gcd(48, 18) = 6$.",
        "בחירה נכונה באפשרות C — מעקב אוקלידס (100%).",
        options=[
            {"id": "A", "label": r"$(48,18) \to (18,6) \to (6,0)$, תוצאה $6$", "is_correct": False},
            {"id": "B", "label": r"$(48,18) \to (30,18) \to (12,6)$, תוצאה $12$", "is_correct": False},
            {"id": "C", "label": r"$(48,18) \to (18,12) \to (12,6) \to (6,0)$, תוצאה $6$", "is_correct": True},
            {"id": "D", "label": r"$(48,18) \to (18,12) \to (12,0)$, תוצאה $12$", "is_correct": False},
        ],
    ),
    _rehome("EX-CS-02-T1-01", "CS-02-U3", 2),
    _rehome("EX-CS-02-T3-01", "CS-02-U3", 3),

    # --- CS-03-U1: מערכים חד-ממדיים בזיכרון, אתחול ומניעת Out-of-Bounds ---
    _ex(
        "CS-03-U1", 1, "multiple_choice",
        "חימום: אתחול חלקי של מערך ב-C ומניעת Out-of-Bounds",
        "נתונה ההגדרה `int a[5] = {2, 7};` ב-C99. מהם ערכי `a[2]`, `a[4]`, ומה קורה אם ניגשים ל-`a[5]`?",
        ["באתחול חלקי שאר האיברים מאותחלים ל-`0`; `a[5]` חורג מגבולות המערך (`0..4`)."],
        "**תשובה נכונה: A.** `a[2] = 0`, `a[4] = 0`, וגישה ל-`a[5]` היא Undefined Behavior.",
        "בחירה נכונה באפשרות A — אתחול חלקי ו-Out-of-Bounds (100%).",
        options=[
            {"id": "A", "label": r"`a[2]=0, a[4]=0`, וגישה ל-`a[5]` היא Undefined Behavior", "is_correct": True},
            {"id": "B", "label": r"`a[2]` ו-`a[4]` מכילים ערכי זבל, ו-`a[5]` מחזיר `0`", "is_correct": False},
            {"id": "C", "label": r"`a[2]=7, a[4]=7`, ו-`a[5]` זורק Exception אוטומטי", "is_correct": False},
            {"id": "D", "label": r"שגיאת קומפילציה כי סיפקנו רק 2 ערכים", "is_correct": False},
        ],
    ),
    _ex(
        "CS-03-U1", 2, "c_code",
        "קוד C: סיבוב מעגלי (Rotate Right) של מערך חד-ממדי במקום ב-$O(n)$",
        "כתוב תוכנית C99 הקולטת `n` ($1 \\le n \\le 100$) ו-`k`, ואז `n` שלמים למערך `a`, מסובבת את המערך ימינה ב-`k` מקומות **במקום** ($O(1)$ מקום עזר), ומדפיסה את המערך המוזז.",
        ["נרמל `k = ((k % n) + n) % n;`.", "טריק 3 ההיפוכים: הפוך `[0..n-1]`, הפוך `[0..k-1]`, והפוך `[k..n-1]`!"],
        "שלושה היפוכים במקום מסובבים מערך ימינה ב-`k` מקומות בזמן $O(n)$ ובמקום $O(1)$.",
        "נרמול k (25%), היפוך משולש במקום ללא מערך עזר (50%), הדפסה ללא חריגות (25%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int n = 0, k = 0, a[100];\n"
            "    if (scanf(\"%d %d\", &n, &k) != 2) return 1;\n"
            "    for (int i = 0; i < n; i++) scanf(\"%d\", &a[i]);\n"
            "    /* TODO: rotate a[0..n-1] right by k in-place */\n"
            "    for (int i = 0; i < n; i++) printf(\"%d%c\", a[i], i + 1 == n ? '\\n' : ' ');\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "static void rev(int a[], int l, int r) {\n"
            "    while (l < r) {\n"
            "        int t = a[l];\n"
            "        a[l] = a[r];\n"
            "        a[r] = t;\n"
            "        l++;\n"
            "        r--;\n"
            "    }\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0, k = 0, a[100];\n"
            "    if (scanf(\"%d %d\", &n, &k) != 2) return 1;\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 1;\n"
            "    }\n"
            "    if (n > 1) {\n"
            "        k = ((k % n) + n) % n;\n"
            "        if (k > 0) {\n"
            "            rev(a, 0, n - 1);\n"
            "            rev(a, 0, k - 1);\n"
            "            rev(a, k, n - 1);\n"
            "        }\n"
            "    }\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        printf(\"%d%c\", a[i], i + 1 == n ? '\\n' : ' ');\n"
            "    }\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "5 2\n1 2 3 4 5\n", "expected_output": "4 5 1 2 3\n", "description": "סיבוב ימינה ב-2"},
            {"input": "5 7\n1 2 3 4 5\n", "expected_output": "4 5 1 2 3\n", "description": "k > n (נרמול מודולו)"},
            {"input": "4 0\n9 8 7 6\n", "expected_output": "9 8 7 6\n", "description": "סיבוב ב-0 ללא שינוי"},
        ],
    ),
    _rehome("EX-CS-03-T2-01", "CS-03-U1", 3),

    # --- CS-03-U2: אלגוריתם נפת ארתוסתנס ומערכי מונים ---
    _ex(
        "CS-03-U2", 1, "multiple_choice",
        "חימום: למה בנפת ארתוסתנס מתחילים לסמן כפולות של $p$ מ-$p^2$?",
        "בנפת ארתוסתנס למציאת ראשוניים עד $N$, מדוע כשמגיעים לראשוני $p$ מספיק להתחיל למחוק כפולות מ-$p^2$?",
        ["כל כפולה $k \\cdot p$ עם $2 \\le k < p$ כבר נמחקה בשלב של גורם ראשוני קטן מ-$p$!"],
        "**תשובה נכונה: B.** כל כפולה $k \\cdot p$ עם $k < p$ כבר סומנה קודם על ידי גורם ראשוני קטן מ-$p$.",
        "בחירה נכונה באפשרות B — אופטימיזציית p² בנפה (100%).",
        options=[
            {"id": "A", "label": r"כי $2p, \dots, (p-1)p$ הם כולם ראשוניים", "is_correct": False},
            {"id": "B", "label": r"כי כל כפולה $k \cdot p$ עם $k < p$ כבר סומנה קודם על ידי גורם ראשוני קטן מ-$p$", "is_correct": True},
            {"id": "C", "label": r"כדי לחסוך בזיכרון המערך", "is_correct": False},
            {"id": "D", "label": r"כי אין מספרים פריקים מתחת ל-$p^2$", "is_correct": False},
        ],
    ),
    _ex(
        "CS-03-U2", 2, "c_code",
        "קוד C: מערך מונים — הספרה הנפוצה ביותר במערך מספרים אי-שליליים",
        "כתוב תוכנית C99 הקולטת `n` ($1 \\le n \\le 100$) ו-`n` שלמים אי-שליליים, ומדפיסה את הספרה (`0..9`) המופיעה הכי הרבה פעמים בסך הכל (בשוויון — את הספרה הקטנה יותר; המספר `0` תורם הופעה אחת של הספרה `0`).",
        ["הגדר `int cnt[10] = {0};` והשתמש ב-`do { cnt[x % 10]++; x /= 10; } while (x > 0);` כדי שגם `0` ייספר!"],
        "מערך מונים בגודל 10 סופר כל ספרה בזמן $O(\\text{digits})$ ומכריע שוויון לטובת הספרה הקטנה.",
        "מערך מונים cnt[10] (40%), טיפול ב-0 עם do-while (35%), שבירת שוויון לספרה הקטנה (25%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    /* TODO: count digits 0..9 across n integers and print most frequent */\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    int cnt[10] = {0};\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        int x = 0;\n"
            "        if (scanf(\"%d\", &x) != 1) return 1;\n"
            "        do {\n"
            "            cnt[x % 10]++;\n"
            "            x /= 10;\n"
            "        } while (x > 0);\n"
            "    }\n"
            "    int best = 0;\n"
            "    for (int d = 1; d < 10; d++) {\n"
            "        if (cnt[d] > cnt[best]) best = d;\n"
            "    }\n"
            "    printf(\"%d\\n\", best);\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "4\n120 305 0 42\n", "expected_output": "0\n", "description": "הספרה 0 מופיעה 3 פעמים"},
            {"input": "3\n77 33 55\n", "expected_output": "3\n", "description": "שבירת שוויון לספרה הקטנה (3)"},
            {"input": "2\n999 12\n", "expected_output": "9\n", "description": "ספרה מובהקת 9"},
        ],
    ),
    _ex(
        "CS-03-U2", 3, "c_code",
        "קוד C (רמת מבחן): נפת ארתוסתנס לספירת ראשוניים בטווח $[2, n]$",
        "כתוב תוכנית C99 הקולטת שלם `n` ($0 \\le n \\le 10000$) ומדפיסה את מספר המספרים הראשוניים בטווח $[2, n]$ באמצעות **נפת ארתוסתנס**.",
        ["אתחל `unsigned char is_comp[10001] = {0};` וסמן `is_comp[m] = 1` מ-`m = p * p` בקפיצות של `p`."],
        "נפת ארתוסתנס בסיבוכיות $O(n \\log \\log n)$ עם מערך ביטים/בתים.",
        "נפה מ-p*p (55%), מקרה קצה n<2 (20%), ספירה מדויקת (25%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    /* TODO: Sieve of Eratosthenes up to n <= 10000 */\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    if (n < 2) {\n"
            "        printf(\"0\\n\");\n"
            "        return 0;\n"
            "    }\n"
            "    unsigned char is_comp[10001] = {0};\n"
            "    for (int p = 2; p * p <= n; p++) {\n"
            "        if (!is_comp[p]) {\n"
            "            for (int m = p * p; m <= n; m += p) {\n"
            "                is_comp[m] = 1;\n"
            "            }\n"
            "        }\n"
            "    }\n"
            "    int cnt = 0;\n"
            "    for (int i = 2; i <= n; i++) {\n"
            "        if (!is_comp[i]) cnt++;\n"
            "    }\n"
            "    printf(\"%d\\n\", cnt);\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "1\n", "expected_output": "0\n", "description": "אין ראשוניים עד 1"},
            {"input": "10\n", "expected_output": "4\n", "description": "ראשוניים עד 10: 2,3,5,7"},
            {"input": "1000\n", "expected_output": "168\n", "description": "168 ראשוניים עד 1000"},
        ],
    ),

    # --- CS-03-U3: מערכים רב-ממדיים (מטריצות), Row-Major Order והעברה לפונקציות ---
    _rehome("EX-CS-03-T1-01", "CS-03-U3", 1),
    _ex(
        "CS-03-U3", 2, "math_calc",
        "חישוב כתובת בזיכרון ב-Row-Major Order וחתימת פונקציה למטריצה",
        "נתונה מטריצה `int M[4][6];` שכתובת ההתחלה שלה היא `1000`, וגודל `int` הוא $4$ בתים.\n"
        "1. מהי כתובת התא `M[2][5]` בזיכרון (Row-Major Order)?\n"
        "2. מדוע בחתימת פונקציה ב-C חובה לציין את מספר העמודות `void f(int M[][6], int rows)`?",
        ["`offset = (i * COLS + j) * sizeof(int)`.", "כדי לחשב `i * COLS + j` הקומפיילר חייב לדעת את `COLS`!"],
        "1. היסט: $(2 \\cdot 6 + 5) \\cdot 4 = 17 \\cdot 4 = 68$ ← כתובת **$1068$**.\n"
        "2. הקומפיילר זקוק ל-`COLS` כדי לחשב את ההיסט `(i * COLS + j)` בזמן קומפילציה. $\\blacksquare$",
        "חישוב כתובת 1068 (50%), הסבר הנחיצות של COLS (50%).",
    ),
    _rehome("EX-CS-03-T3-01", "CS-03-U3", 3),

    # --- CS-04-U1: חתימות פונקציות, Pass-by-Value והעברת מערכים ---
    _rehome("EX-CS-04-T1-01", "CS-04-U1", 1),
    _rehome("EX-CS-04-T2-01", "CS-04-U1", 2),
    _rehome("EX-CS-04-T3-01", "CS-04-U1", 3),

    # --- CS-04-U2: מחסנית הקריאות (Call Stack) ומסגרות זיכרון (Stack Frames) ---
    _ex(
        "CS-04-U2", 1, "multiple_choice",
        "חימום: אורך חיים של משתנה מקומי במסגרת המחסנית (Stack Frame)",
        "מדוע אסור להחזיר מפונקציה כתובת של משתנה מקומי שהוגדר בתוכה (`int x = 5; return &x;`)?",
        ["בסיום הפונקציה מסגרת המחסנית שלה משתחררת!"],
        "**תשובה נכונה: C.** מסגרת המחסנית של הפונקציה משוחררת בחזרה והכתובת הופכת ל-Dangling Pointer.",
        "בחירה נכונה באפשרות C — אורך חיים של Stack Frame (100%).",
        options=[
            {"id": "A", "label": r"כי אסור להשתמש ב-`&` בתוך פונקציה", "is_correct": False},
            {"id": "B", "label": r"כי ערך `x` נשמר ב-Heap ודולף זיכרון", "is_correct": False},
            {"id": "C", "label": r"כי מסגרת המחסנית משוחררת בחזרה והכתובת אינה תקפה יותר", "is_correct": True},
            {"id": "D", "label": r"כי ניתן להחזיר רק `int` מפונקציה", "is_correct": False},
        ],
    ),
    _ex(
        "CS-04-U2", 2, "math_calc",
        "מעקב מסגרות מחסנית (Call Stack Trace) על שרשרת קריאות",
        "עקוב אחר מחסנית הקריאות וכתוב את הפלט המדויק:\n"
        "```c\nint f(int x) { x += 2; printf(\"f:%d \", x); return x * 3; }\nint g(int x) { int y = f(x + 1); printf(\"g:%d \", x); return y - x; }\nint main(void) {\n    int x = 4; int z = g(x);\n    printf(\"m:%d,%d\\n\", x, z);\n    return 0;\n}\n```",
        ["בכל פונקציה יש עותק נפרד משלה של `x` (Pass-by-Value)!", "סדר החזרה הוא LIFO: `f` ואז `g` ואז `main`."],
        "`f(5)` משנה את ה-`x` שלו ל-`7`, מדפיס `f:7 ` ומחזיר `21`. `g` מדפיס `g:4 ` ומחזיר `17`. `main` מדפיס `m:4,17`.\n"
        "**פלט מדויק:** `f:7 g:4 m:4,17`. $\\blacksquare$",
        "מעקב הפרדת מסגרות המחסנית (50%), פלט מדויק f:7 g:4 m:4,17 (50%).",
    ),
    _ex(
        "CS-04-U2", 3, "math_proof",
        "רמת מבחן: חישוב צריכת מחסנית (Stack Overflow) והעברת מערך לפונקציה",
        "פונקציה מגדירה מערך מקומי `double buf[10000];` ($8$ בתים ל-`double`) וקוראת לעצמה בעומק $120$ קריאות.\n"
        "1. מהו נפח המחסנית הנדרש ומדוע תתרחש קריסת Stack Overflow במחסנית של $8\\text{ MB}$?\n"
        "2. מה קורה לצריכת המחסנית אם במקום להגדיר את המערך בפנים, מעבירים אותו כפרמטר `double buf[]`?",
        ["כל מסגרת צורכת לפחות `80,000` בתים; הכפל ב-120!", "מערך שמועבר כפרמטר דועך למצביע (8 בתים בלבד, לא מועתק!)."],
        "1. $120 \\times 80{,}000 = 9.6\\times 10^6\\text{ B} \\approx 9.16\\text{ MB} > 8\\text{ MB}$ ← **Stack Overflow**.\n"
        "2. בהעברת `double buf[]` מועברת רק כתובת ההתחלה (8 בתים ב-64-bit) ללא שכפול המערך על המחסנית. $\\blacksquare$",
        "חישוב נפח 9.6MB > 8MB (55%), הסבר דעיכת מערך לכתובת (45%).",
    ),

    # --- CS-04-U3: תחומי הכרה (Scope), Shadowing ומשתנים סטטיים ---
    _ex(
        "CS-04-U3", 1, "multiple_choice",
        "חימום: משתנה מקומי `static` בתוך פונקציה",
        "נתונה הפונקציה `int counter(void) { static int c = 0; c += 2; return c; }`. אילו ערכים היא מחזירה בשלוש קריאות עוקבות?",
        ["משתנה מקומי `static` מאותחל פעם אחת ושומר על ערכו בין קריאות."],
        "**תשובה נכונה: C.** הקריאות מחזירות `2`, `4`, `6` (ערכו של `c` נשמר בזיכרון הסטטי אך תחום ההכרה שלו נשאר פנימי לפונקציה).",
        "בחירה נכונה באפשרות C — התמדת ערך במשתנה static (100%).",
        options=[
            {"id": "A", "label": r"`2`, `2`, `2`", "is_correct": False},
            {"id": "B", "label": r"`0`, `0`, `0`", "is_correct": False},
            {"id": "C", "label": r"`2`, `4`, `6` (נשמר בין קריאות, אך נגיש רק בתוך הפונקציה)", "is_correct": True},
            {"id": "D", "label": r"שגיאת קומפילציה", "is_correct": False},
        ],
    ),
    _ex(
        "CS-04-U3", 2, "math_calc",
        "מעקב Shadowing ותחומי הכרה (Block Scope vs File Scope)",
        "עקוב וכתוב את הפלט המדויק:\n"
        "```c\nint x = 10;\nint main(void) {\n    int x = 20;\n    { int x = 30; printf(\"%d \", x); }\n    printf(\"%d\\n\", x);\n    return 0;\n}\n```",
        ["המשתנה בבלוק הפנימי מסתיר את החיצוניים ומושמד עם סגירת `{ ... }`."],
        "בבלוק הפנימי מודפס `30`, לאחר היציאה ממנו חוזר `x = 20` של `main`. **פלט:** `30 20`. $\\blacksquare$",
        "מעקב Shadowing (60%), פלט 30 20 (40%).",
    ),
    _ex(
        "CS-04-U3", 3, "c_code",
        "קוד C (רמת מבחן): מעקב מקסימום מצטבר עם `static` מקומי (ללא גלובליים!)",
        "כתוב תוכנית C99 המגדירה פונקציה `int running_max(int x, int reset)` בעזרת משתנים מקומיים `static` בלבד (ללא משתנים גלובליים): "
        "אם `reset != 0` מאתחלת את המקסימום ל-`x`, אחרת מעדכנת אם `x` גדול מהמקסימום ומחזירה את המקסימום המצטבר. "
        "התוכנית קולטת `n` זוגות `(x, reset)` ומדפיסה את הערך המוחזר מכל קריאה.",
        ["הגדר `static int cur_max = 0;` ו-`static int init = 0;` בתוך `running_max`."],
        "שמירת מצב פנימי בעזרת `static` מקומי כולל תמיכה בערכים שליליים.",
        "שימוש ב-static ללא גלובליים (45%), טיפול בשליליים וב-reset (35%), עדכון מקסימום תקין (20%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "int running_max(int x, int reset) {\n"
            "    /* TODO: maintain running max using static local variables only */\n"
            "    return x;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        int x = 0, r = 0;\n"
            "        if (scanf(\"%d %d\", &x, &r) != 2) return 1;\n"
            "        printf(\"%d%c\", running_max(x, r), i + 1 == n ? '\\n' : ' ');\n"
            "    }\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "int running_max(int x, int reset) {\n"
            "    static int cur_max = 0;\n"
            "    static int initialized = 0;\n"
            "    if (reset || !initialized) {\n"
            "        cur_max = x;\n"
            "        initialized = 1;\n"
            "    } else if (x > cur_max) {\n"
            "        cur_max = x;\n"
            "    }\n"
            "    return cur_max;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        int x = 0, r = 0;\n"
            "        if (scanf(\"%d %d\", &x, &r) != 2) return 1;\n"
            "        printf(\"%d%c\", running_max(x, r), i + 1 == n ? '\\n' : ' ');\n"
            "    }\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "5\n-10 1\n-3 0\n-7 0\n5 1\n2 0\n", "expected_output": "-10 -3 -3 5 5\n", "description": "ערכים שליליים + איפוס reset"},
            {"input": "3\n4 0\n9 0\n1 0\n", "expected_output": "4 9 9\n", "description": "אתחול אוטומטי בקריאה ראשונה"},
            {"input": "3\n8 1\n-2 1\n-5 0\n", "expected_output": "8 -2 -2\n", "description": "איפוס לערך שלילי"},
        ],
    ),

    # --- CS-05-U1: כתובות זיכרון, אופרטורים & ו-*, והעברה לפי כתובת ---
    _ex(
        "CS-05-U1", 1, "multiple_choice",
        "חימום: אופרטור הכתובת (`&`) ואופרטור הגישה לערך (`*`)",
        "נתון:\n```c\nint a = 10, b = 20;\nint *p = &a; *p = 35;\np = &b; *p += a;\n```\nמהם הערכים הסופיים של `a` ו-`b`?",
        ["`*p = 35` משנה את `a` ל-`35`; אחר כך `p` מצביע ל-`b` ו-`*p += a` מוסיף `35` ל-`b`."],
        "**תשובה נכונה: B.** `a = 35`, ו-`b = 20 + 35 = 55`.",
        "בחירה נכונה באפשרות B — מעקב מצביעים a=35, b=55 (100%).",
        options=[
            {"id": "A", "label": r"`a = 10, b = 30`", "is_correct": False},
            {"id": "B", "label": r"`a = 35, b = 55`", "is_correct": True},
            {"id": "C", "label": r"`a = 55, b = 20`", "is_correct": False},
            {"id": "D", "label": r"`a = 35, b = 30`", "is_correct": False},
        ],
    ),
    _ex(
        "CS-05-U1", 2, "c_code",
        "קוד C: החלפת משתנים (`swap`) ומיון שלושה מספרים לפי כתובת (`sort3`)",
        "כתוב תוכנית C99 המגדירה `void sort3(int *a, int *b, int *c)` (באמצעות פונקציית עזר `swap` והעברה לפי כתובת) שממיינת שלושה שלמים מהקלט כך ש-`a <= b <= c` ומדפיסה אותם.",
        ["שלוש השוואות עם `swap`: `(a, b)`, `(b, c)`, ושוב `(a, b)`!"],
        "מיון 3 משתנים לפי כתובת באמצעות 3 השוואות ו-`swap`.",
        "מימוש swap לפי כתובת (40%), מיון מדויק לכל 6 הפרמוטציות (60%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "void sort3(int *a, int *b, int *c) {\n"
            "    /* TODO: sort *a <= *b <= *c using pointer swap */\n"
            "}\n\n"
            "int main(void) {\n"
            "    int x = 0, y = 0, z = 0;\n"
            "    if (scanf(\"%d %d %d\", &x, &y, &z) != 3) return 1;\n"
            "    sort3(&x, &y, &z);\n"
            "    printf(\"%d %d %d\\n\", x, y, z);\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "static void swap(int *x, int *y) {\n"
            "    int t = *x;\n"
            "    *x = *y;\n"
            "    *y = t;\n"
            "}\n\n"
            "void sort3(int *a, int *b, int *c) {\n"
            "    if (*a > *b) swap(a, b);\n"
            "    if (*b > *c) swap(b, c);\n"
            "    if (*a > *b) swap(a, b);\n"
            "}\n\n"
            "int main(void) {\n"
            "    int x = 0, y = 0, z = 0;\n"
            "    if (scanf(\"%d %d %d\", &x, &y, &z) != 3) return 1;\n"
            "    sort3(&x, &y, &z);\n"
            "    printf(\"%d %d %d\\n\", x, y, z);\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "9 2 5\n", "expected_output": "2 5 9\n", "description": "סדר אקראי"},
            {"input": "4 1 4\n", "expected_output": "1 4 4\n", "description": "ערכים כפולים"},
            {"input": "-1 -5 -3\n", "expected_output": "-5 -3 -1\n", "description": "מספרים שליליים"},
        ],
    ),
    _rehome("EX-CS-05-T2-01", "CS-05-U1", 3),

    # --- CS-05-U2: אריתמטיקת מצביעים, דעיכת מערך ושיטת שני המצביעים ---
    _rehome("EX-CS-05-T1-01", "CS-05-U2", 1),
    _ex(
        "CS-05-U2", 2, "math_calc",
        "אריתמטיקת מצביעים וחיסור מצביעים (`q - p`)",
        "נתון `int arr[6] = {10, 20, 30, 40, 50, 60};`, `int *p = arr + 1;`, `int *q = &arr[5];`.\n"
        "חשב: (1) `*(p + 2)`, (2) `q - p`, (3) `p[-1]` (האם תקין ב-C ומדוע?).",
        ["חיסור מצביעים מחזיר הפרש ב**איברים** (לא בבתים!). `p[-1]` שקול ל-`*(p - 1)`."],
        "1. `*(p + 2) = arr[3] = 40`.\n2. `q - p = 4` (באיברים).\n3. `p[-1] = *(p - 1) = arr[0] = 10` — תקין לחלוטין כי הוא בתוך גבולות `arr`. $\\blacksquare$",
        "חישוב 40 (30%), q-p=4 (35%), p[-1]=10 ונימוק (35%).",
    ),
    _rehome("EX-CS-05-T3-01", "CS-05-U2", 3),

    # --- CS-05-U3: const עם מצביעים ומצביעים למצביעים (T**) ---
    _ex(
        "CS-05-U3", 1, "multiple_choice",
        "חימום: ההבדל בין `const int *p` לבין `int * const q`",
        "מה מותר ומה אסור עבור `const int *p` לעומת `int * const q`?",
        ["קרא מימין לשמאל: ב-`const int *p` הערך קבוע; ב-`int * const q` הכתובת קבועה."],
        "**תשובה נכונה: B.** ב-`const int *p` הערך המוצבע קבוע והכתובת משתנה; ב-`int * const q` הכתובת קבועה והערך משתנה.",
        "בחירה נכונה באפשרות B — const pointer vs pointer to const (100%).",
        options=[
            {"id": "A", "label": r"שניהם זהים — אסור לשנות גם את המצביע וגם את הערך", "is_correct": False},
            {"id": "B", "label": r"ב-`const int *p` הערך קבוע והכתובת משתנה; ב-`int * const q` הכתובת קבועה והערך משתנה", "is_correct": True},
            {"id": "C", "label": r"ב-`const int *p` הכתובת קבועה והערך משתנה", "is_correct": False},
            {"id": "D", "label": r"ב-`int * const q` אסור לשנות את `*q`", "is_correct": False},
        ],
    ),
    _ex(
        "CS-05-U3", 2, "c_code",
        "קוד C: עדכון מצביע דרך מצביע למצביע (`const int **out_max`)",
        "כתוב תוכנית C99 המגדירה `void point_to_max(const int *arr, int n, const int **out_max)` שמעדכנת את `*out_max` שיצביע למופע הראשון של האיבר המקסימלי במערך, וקולטת `n` ($1 \\le n \\le 100$) שלמים ומדפיסה את הערך המקסימלי ואת האינדקס שלו (`p - arr`).",
        ["שמור `const int *best = arr;`, השווה `arr[i] > *best` (גדול ממש כדי לשמור על המופע הראשון!), ועדכן `*out_max = best;`."],
        "העברת כתובת מצביע (`&p`) לפרמטר `const int **` מאפשרת לפונקציה לשנות לאן `p` מצביע.",
        "שימוש ב-const int** ועדכון *out_max (55%), מציאת מופע ראשון של מקסימום (45%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "void point_to_max(const int *arr, int n, const int **out_max) {\n"
            "    /* TODO: point *out_max to first maximum element in arr */\n"
            "    *out_max = arr;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0, a[100];\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    for (int i = 0; i < n; i++) scanf(\"%d\", &a[i]);\n"
            "    const int *p = NULL;\n"
            "    point_to_max(a, n, &p);\n"
            "    printf(\"%d %ld\\n\", *p, (long)(p - a));\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "void point_to_max(const int *arr, int n, const int **out_max) {\n"
            "    const int *best = arr;\n"
            "    for (int i = 1; i < n; i++) {\n"
            "        if (arr[i] > *best) best = &arr[i];\n"
            "    }\n"
            "    *out_max = best;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0, a[100];\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 1;\n"
            "    }\n"
            "    const int *p = NULL;\n"
            "    point_to_max(a, n, &p);\n"
            "    printf(\"%d %ld\\n\", *p, (long)(p - a));\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "5\n3 9 4 9 1\n", "expected_output": "9 1\n", "description": "מופע ראשון של מקסימום כפול"},
            {"input": "3\n-5 -2 -8\n", "expected_output": "-2 1\n", "description": "מערך שלילי"},
            {"input": "1\n42\n", "expected_output": "42 0\n", "description": "איבר יחיד"},
        ],
    ),
    _ex(
        "CS-05-U3", 3, "math_calc",
        "רמת מבחן: מעקב מצביע למצביע (`int **`) והחלפת מצביעים",
        "עקוב אחר הקוד הבא והסבר מדוע `swap_bad` נכשלת בעוד `swap_ptrs` מצליחה; מה הפלט המדויק?\n"
        "```c\nvoid swap_bad(int *p, int *q) { int *t = p; p = q; q = t; }\nvoid swap_ptrs(int **pp, int **qq) { int *t = *pp; *pp = *qq; *qq = t; }\nint main(void) {\n    int a = 1, b = 2; int *pa = &a, *pb = &b;\n    swap_bad(pa, pb); printf(\"%d %d | \", *pa, *pb);\n    swap_ptrs(&pa, &pb); printf(\"%d %d\\n\", *pa, *pb);\n}\n```",
        ["`swap_bad` מחליפה רק עותקים מקומיים של המצביעים; `swap_ptrs` מקבלת `&pa, &pb` (`int **`) ומחליפה את המשתנים `pa, pb` עצמם!"],
        "`swap_bad` לא משנה את `pa, pb` (`1 2`); `swap_ptrs` מחליפה אותם (`2 1`). **פלט:** `1 2 | 2 1`. $\\blacksquare$",
        "הסבר כישלון swap_bad (45%), הסבר הצלחת int** (35%), פלט 1 2 | 2 1 (20%).",
    ),

    # --- CS-06-U1: זיכרון הערימה (Heap): malloc, calloc, realloc ו-free ---
    _ex(
        "CS-06-U1", 1, "multiple_choice",
        "חימום: ההבדל בין `malloc` ל-`calloc` ובדיקת `NULL`",
        "מהו ההבדל העיקרי בין `malloc(n * sizeof(int))` לבין `calloc(n, sizeof(int))`?",
        ["`calloc` גם מקצה וגם מאפס את כל הבתים ל-`0`!"],
        "**תשובה נכונה: C.** `calloc` מאפס את הזיכרון המוקצה ל-0, בעוד `malloc` משאיר ערכי זבל; בשניהם חובה לבדוק `!= NULL` ולשחרר עם `free`.",
        "בחירה נכונה באפשרות C — calloc מאפס זיכרון (100%).",
        options=[
            {"id": "A", "label": r"`calloc` מקצה על ה-Stack ו-`malloc` על ה-Heap", "is_correct": False},
            {"id": "B", "label": r"זיכרון מ-`calloc` לא דורש `free`", "is_correct": False},
            {"id": "C", "label": r"`calloc` מאפס את הזיכרון המוקצה ל-0, בעוד `malloc` משאיר ערכי זבל", "is_correct": True},
            {"id": "D", "label": r"`calloc` לעולם לא מחזיר `NULL`", "is_correct": False},
        ],
    ),
    _ex(
        "CS-06-U1", 2, "math_proof",
        "זיהוי ותיקון באג קלאסי ב-`realloc` ודליפת זיכרון (Memory Leak)",
        "מדוע השורה `p = realloc(p, new_size * sizeof(int));` היא באג חמור ב-C, ואיך כותבים אותה נכון?",
        ["אם `realloc` נכשל הוא מחזיר `NULL` אך הבלוק הישן נשאר מוקצה — ודרסנו את המצביע היחיד אליו!"],
        "דריסה ישירה של `p` גורמת ל-Memory Leak בכישלון `realloc`. תיקון: שמירה במצביע זמני `int *tmp = realloc(p, ...); if (!tmp) { free(p); return NULL; } p = tmp;`. $\\blacksquare$",
        "זיהוי דליפת זיכרון (50%), תיקון דרך tmp ו-free(p) (50%).",
    ),
    _ex(
        "CS-06-U1", 3, "c_code",
        "קוד C (רמת מבחן): סינון מספרים זוגיים למערך דינמי ב-Heap (`malloc` + `free`)",
        "כתוב תוכנית C99 הקולטת `n` ($0 \\le n \\le 100$) ו-`n` שלמים, מסננת את הזוגיים למערך דינמי חדש ב-Heap דרך הפונקציה `int *filter_even(const int *a, int n, int *out_len)`, מדפיסה את הכמות ואת הזוגיים, ומשחררת את כל הזיכרון עם `free`.",
        ["ספור תחילה את כמות הזוגיים `cnt`, הקצה `malloc((size_t)cnt * sizeof(int))`, מלא, והחזר `NULL` אם `cnt == 0`."],
        "הקצאה דינמית בגודל מדויק ב-Heap ושחרור מלא ללא דליפות.",
        "הקצאה מדויקת ב-Heap (45%), טיפול ב-cnt==0 ו-NULL (25%), מילוי ושחרור free (30%).",
        starter_code=(
            "#include <stdio.h>\n#include <stdlib.h>\n\n"
            "int *filter_even(const int *a, int n, int *out_len) {\n"
            "    /* TODO: allocate and return array of even elements */\n"
            "    *out_len = 0;\n"
            "    return NULL;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0, a[100];\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    for (int i = 0; i < n; i++) scanf(\"%d\", &a[i]);\n"
            "    int len = 0;\n"
            "    int *ev = filter_even(a, n, &len);\n"
            "    printf(\"%d\", len);\n"
            "    for (int i = 0; i < len; i++) printf(\" %d\", ev[i]);\n"
            "    printf(\"\\n\");\n"
            "    free(ev);\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n#include <stdlib.h>\n\n"
            "int *filter_even(const int *a, int n, int *out_len) {\n"
            "    int cnt = 0;\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        if (a[i] % 2 == 0) cnt++;\n"
            "    }\n"
            "    *out_len = cnt;\n"
            "    if (cnt == 0) return NULL;\n"
            "    int *res = malloc((size_t)cnt * sizeof(int));\n"
            "    if (!res) {\n"
            "        *out_len = 0;\n"
            "        return NULL;\n"
            "    }\n"
            "    int j = 0;\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        if (a[i] % 2 == 0) res[j++] = a[i];\n"
            "    }\n"
            "    return res;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0, a[100];\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 1;\n"
            "    }\n"
            "    int len = 0;\n"
            "    int *ev = filter_even(a, n, &len);\n"
            "    printf(\"%d\", len);\n"
            "    for (int i = 0; i < len; i++) printf(\" %d\", ev[i]);\n"
            "    printf(\"\\n\");\n"
            "    free(ev);\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "6\n3 8 5 0 -4 7\n", "expected_output": "3 8 0 -4\n", "description": "כולל אפס וזוגי שלילי"},
            {"input": "3\n1 3 5\n", "expected_output": "0\n", "description": "אין איברים זוגיים (NULL)"},
            {"input": "2\n2 4\n", "expected_output": "2 2 4\n", "description": "כולם זוגיים"},
        ],
    ),

    # --- CS-06-U2: מחרוזות ב-C (Null-Terminated '\0') וספריית <string.h> ---
    _rehome("EX-CS-06-T1-01", "CS-06-U2", 1),
    _rehome("EX-CS-06-T2-01", "CS-06-U2", 2),
    _ex(
        "CS-06-U2", 3, "c_code",
        "קוד C (רמת מבחן): היפוך סדר המילים במחרוזת במקום ($O(n)$ זמן, $O(1)$ זיכרון)",
        "כתוב תוכנית C99 הקולטת שורת טקסט (`fgets`, מילים מופרדות ברווח יחיד ללא רווחי קצה), הופכת את סדר המילים **במקום** ומדפיסה את המחרוזת ההפוכה.\n"
        "למשל `technion ee rules` → `rules ee technion`.",
        ["הסר `'\\n'` בסוף הקלט.", "הפוך את כל המחרוזת, ואז הפוך כל מילה בנפרד!"],
        "היפוך כולל + היפוך כל מילה נותן היפוך סדר מילים במקום ב-$O(n)$.",
        "הסרת \\n והיפוך כולל (40%), היפוך כל מילה ושמירת '\\0' (60%).",
        starter_code=(
            "#include <stdio.h>\n#include <string.h>\n\n"
            "void reverse_words(char *s) {\n"
            "    /* TODO: reverse order of words in-place */\n"
            "}\n\n"
            "int main(void) {\n"
            "    char buf[256];\n"
            "    if (!fgets(buf, sizeof(buf), stdin)) return 1;\n"
            "    size_t len = strlen(buf);\n"
            "    if (len > 0 && buf[len - 1] == '\\n') buf[len - 1] = '\\0';\n"
            "    reverse_words(buf);\n"
            "    printf(\"%s\\n\", buf);\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n#include <string.h>\n\n"
            "static void rev_span(char *l, char *r) {\n"
            "    while (l < r) {\n"
            "        char t = *l;\n"
            "        *l++ = *r;\n"
            "        *r-- = t;\n"
            "    }\n"
            "}\n\n"
            "void reverse_words(char *s) {\n"
            "    size_t n = strlen(s);\n"
            "    if (n == 0) return;\n"
            "    rev_span(s, s + n - 1);\n"
            "    char *p = s;\n"
            "    while (*p) {\n"
            "        char *start = p;\n"
            "        while (*p && *p != ' ') p++;\n"
            "        rev_span(start, p - 1);\n"
            "        if (*p == ' ') p++;\n"
            "    }\n"
            "}\n\n"
            "int main(void) {\n"
            "    char buf[256];\n"
            "    if (!fgets(buf, sizeof(buf), stdin)) return 1;\n"
            "    size_t len = strlen(buf);\n"
            "    if (len > 0 && buf[len - 1] == '\\n') buf[len - 1] = '\\0';\n"
            "    reverse_words(buf);\n"
            "    printf(\"%s\\n\", buf);\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "technion ee rules\n", "expected_output": "rules ee technion\n", "description": "שלוש מילים"},
            {"input": "hello\n", "expected_output": "hello\n", "description": "מילה יחידה"},
            {"input": "a b c d\n", "expected_output": "d c b a\n", "description": "ארבע אותיות"},
        ],
    ),

    # --- CS-06-U3: מערכי מחרוזות (char**), מטריצות דינמיות ועקרונות Debugging ---
    _ex(
        "CS-06-U3", 1, "multiple_choice",
        "חימום: שחרור נכון של מטריצה דינמית `int **mat` ללא דליפות זיכרון",
        "הקצית מטריצה דינמית `int **mat` של `R` שורות (`mat` ומערך לכל `mat[i]`). מהו סדר השחרור הנכון?",
        ["אם תשחרר את `mat` לפני השורות `mat[i]`, תאבד את הכתובות לשורות!"],
        "**תשובה נכונה: B.** קודם `free(mat[i])` לכל `0 <= i < R`, ורק בסוף `free(mat)`.",
        "בחירה נכונה באפשרות B — שחרור שורות לפני מערך המצביעים (100%).",
        options=[
            {"id": "A", "label": r"`free(mat);` בלבד — C משחררת את השורות אוטומטית", "is_correct": False},
            {"id": "B", "label": r"קודם `free(mat[i])` לכל `0 <= i < R`, ורק בסוף `free(mat)`", "is_correct": True},
            {"id": "C", "label": r"קודם `free(mat)`, ואז `free(mat[i])`", "is_correct": False},
            {"id": "D", "label": r"`free(*mat)` בלבד", "is_correct": False},
        ],
    ),
    _ex(
        "CS-06-U3", 2, "math_proof",
        "עקרונות Debugging: ניקוי Rollback בכישלון חלקי של הקצאת מטריצה דינמית",
        "כתוב פונקציה `int **alloc_matrix(int r, int c)` שמשחררת בצורה נקייה את כל השורות `0..i-1` ואת `mat` אם `malloc` נכשל בשורה `i`.",
        ["אם `!mat[i]`: רוץ `for (int j = 0; j < i; j++) free(mat[j]); free(mat); return NULL;`."],
        "```c\nint **alloc_matrix(int r, int c) {\n    int **mat = malloc((size_t)r * sizeof(int *));\n    if (!mat) return NULL;\n    for (int i = 0; i < r; i++) {\n        mat[i] = calloc((size_t)c, sizeof(int));\n        if (!mat[i]) {\n            for (int j = 0; j < i; j++) free(mat[j]);\n            free(mat);\n            return NULL;\n        }\n    }\n    return mat;\n}\n```",
        "בדיקת mat==NULL (25%), הקצאת שורות ובדיקת כישלון (30%), Rollback לכל 0..i-1 ו-free(mat) (45%).",
    ),
    _rehome("EX-CS-06-T3-01", "CS-06-U3", 3),

    # --- CS-07-U1: סימון אסימפטוטי O(·), סכומי לולאות וסיבוכיות זמן ומקום ---
    _rehome("EX-CS-07-T1-01", "CS-07-U1", 1),
    _ex(
        "CS-07-U1", 2, "math_calc",
        "ניתוח סיבוכיות זמן מדויק $\\Theta(\\cdot)$ של 3 תבניות לולאות קלאסיות",
        "קבע את סיבוכיות הזמן ההדוקה $\\Theta(\\cdot)$ של כל קטע ונמק:\n"
        "1. `for (int i = 0; i < n; i++) for (int j = i; j < n; j++) sum++;`\n"
        "2. `for (int i = 1; i <= n; i *= 2) for (int j = 0; j < i; j++) sum++;`\n"
        "3. `for (int i = 1; i <= n; i++) for (int j = i; j <= n; j += i) sum++;`",
        ["ב-1: סכום חשבוני; ב-2: טור הנדסי $1+2+\\dots+n < 2n$; ב-3: טור הרמוני $n H_n$."],
        "1. **$\\Theta(n^2)$**. 2. **$\\Theta(n)$** (טור הנדסי!). 3. **$\\Theta(n \\log n)$** (טור הרמוני). $\\blacksquare$",
        "סעיף 1 Θ(n²) (30%), סעיף 2 Θ(n) (35%), סעיף 3 Θ(n log n) (35%).",
    ),
    _ex(
        "CS-07-U1", 3, "math_proof",
        "רמת מבחן: הוכחת $3n^2 + 5n + 7 = O(n^2)$ לפי הגדרה ושלילת $2^{2n} = O(2^n)$",
        "1. הוכח ישירות לפי ההגדרה הפורמלית כי $3n^2 + 5n + 7 = O(n^2)$.\n"
        "2. הוכח בשלילה כי $2^{2n} \\ne O(2^n)$.",
        ["ב-1: בחר $c=15, n_0=1$. ב-2: חלק ב-$2^n$ וקבל $2^n \\le c$ — סתירה!"],
        "1. ל-$c=15, n_0=1$: לכל $n \\ge 1$, $3n^2+5n+7 \\le 15n^2$.\n"
        "2. נניח $2^{2n} \\le c\\cdot 2^n$ לכל $n \\ge n_0 \\implies 2^n \\le c$ לכל $n \\ge n_0$ — סתירה כי $2^n \\to \\infty$. $\\blacksquare$",
        "הוכחת O(n²) עם c,n0 (45%), הפרכת 2^(2n)=O(2^n) בשלילה (55%).",
    ),

    # --- CS-07-U2: חיפוש בינארי O(log n) והתאמותיו (מופע ראשון, מערך מסובב) ---
    _ex(
        "CS-07-U2", 1, "multiple_choice",
        "חימום: מניעת גלישת `int` בחישוב `mid` בחיפוש בינארי",
        "מדוע ב-C נהוג לכתוב `int mid = low + (high - low) / 2;` במקום `(low + high) / 2`?",
        ["מה קורה אם `low + high > INT_MAX`?!"],
        "**תשובה נכונה: A.** כדי למנוע Signed Integer Overflow כאשר `low + high > INT_MAX`.",
        "בחירה נכונה באפשרות A — מניעת Overflow ב-mid (100%).",
        options=[
            {"id": "A", "label": r"כדי למנוע Integer Overflow כאשר `low + high > INT_MAX`", "is_correct": True},
            {"id": "B", "label": r"כדי לשפר את הסיבוכיות ל-$O(1)$", "is_correct": False},
            {"id": "C", "label": r"כי `(low + high) / 2` מחזיר `double`", "is_correct": False},
            {"id": "D", "label": r"כדי לעבוד גם על מערך לא ממוין", "is_correct": False},
        ],
    ),
    _rehome("EX-CS-07-T2-01", "CS-07-U2", 2),
    _rehome("EX-CS-07-T3-01", "CS-07-U2", 3),

    # --- CS-07-U3: מיונים איטרטיביים O(n²): Bubble, Selection ו-Insertion Sort ---
    _ex(
        "CS-07-U3", 1, "multiple_choice",
        "חימום: מיון הכנסה (Insertion Sort) מול Selection Sort",
        "איזה מבין המיונים האיטרטיביים רץ ב-$O(n)$ על מערך ממוין והוא יציב, והאם Selection Sort יציב?",
        ["ב-Insertion Sort הלולאה הפנימית עוצרת מיד על מערך ממוין ($O(n)$) והוא יציב; Selection Sort אינו יציב!"],
        "**תשובה נכונה: B.** Insertion Sort הוא $O(n)$ על מערך ממוין ויציב; Selection Sort תמיד $\\Theta(n^2)$ ולא יציב.",
        "בחירה נכונה באפשרות B — Insertion vs Selection Sort (100%).",
        options=[
            {"id": "A", "label": r"Selection Sort רץ ב-$O(n)$ והוא יציב", "is_correct": False},
            {"id": "B", "label": r"Insertion Sort רץ ב-$O(n)$ והוא יציב; Selection Sort תמיד $\Theta(n^2)$ ואינו יציב", "is_correct": True},
            {"id": "C", "label": r"שניהם רצים ב-$O(n \log n)$", "is_correct": False},
            {"id": "D", "label": r"Bubble Sort (ללא דגל) רץ ב-$O(n)$", "is_correct": False},
        ],
    ),
    _ex(
        "CS-07-U3", 2, "c_code",
        "קוד C: מימוש Insertion Sort ומניית מספר ההזזות (Shifts)",
        "כתוב תוכנית C99 הקולטת `n` ($1 \\le n \\le 100$) ו-`n` שלמים, ממיינת בעזרת **Insertion Sort**, ומדפיסה את מספר ההזזות (`a[j+1] = a[j]`) בשורה ראשונה ואת המערך הממוין בשורה שנייה.",
        ["שמור `key = a[i]`, וכל עוד `j >= 0 && a[j] > key`, בצע `a[j+1] = a[j]; j--; shifts++;`."],
        "Insertion Sort יציב שסופר את מספר ההזזות (השווה למספר ההיפוכים במערך!).",
        "מימוש Insertion Sort תקין (60%), ספירה מדויקת של ההזזות (40%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int n = 0, a[100];\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    for (int i = 0; i < n; i++) scanf(\"%d\", &a[i]);\n"
            "    /* TODO: Insertion Sort + print shift count on line 1 and sorted array on line 2 */\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int n = 0, a[100];\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 1;\n"
            "    }\n"
            "    int shifts = 0;\n"
            "    for (int i = 1; i < n; i++) {\n"
            "        int key = a[i];\n"
            "        int j = i - 1;\n"
            "        while (j >= 0 && a[j] > key) {\n"
            "            a[j + 1] = a[j];\n"
            "            j--;\n"
            "            shifts++;\n"
            "        }\n"
            "        a[j + 1] = key;\n"
            "    }\n"
            "    printf(\"%d\\n\", shifts);\n"
            "    for (int i = 0; i < n; i++) printf(\"%d%c\", a[i], i + 1 == n ? '\\n' : ' ');\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "4\n4 1 3 2\n", "expected_output": "4\n1 2 3 4\n", "description": "4 הזזות"},
            {"input": "4\n1 2 3 4\n", "expected_output": "0\n1 2 3 4\n", "description": "כבר ממוין — 0 הזזות"},
            {"input": "4\n4 3 2 1\n", "expected_output": "6\n1 2 3 4\n", "description": "ממוין הפוך — n(n-1)/2=6 הזזות"},
        ],
    ),
    _ex(
        "CS-07-U3", 3, "math_proof",
        "רמת מבחן: דוגמה נגדית לאי-יציבות Selection Sort ושמורת Insertion Sort",
        "1. תן מערך בן 3 איברים המוכיח ש-Selection Sort **אינו יציב**.\n"
        "2. נסח את שמורת הלולאה של Insertion Sort והוכח שבמערך יורד ממש יש $\\frac{n(n-1)}{2}$ הזזות.",
        ["ב-`[2a, 2b, 1]`, ההחלפה הראשונה שמה את `2a` אחרי `2b`!"],
        "1. על `[2a, 2b, 1]`: Selection Sort מחליף `a[0]=2a` עם המינימום `1` ← `[1, 2b, 2a]`, סדר `2a, 2b` התהפך ← **לא יציב**.\n"
        "2. שמורת Insertion Sort: `a[0..i-1]` ממוין. במערך יורד ממש `a[i]` מוזז `i` פעמים ← $\\sum_{i=1}^{n-1} i = \\frac{n(n-1)}{2}$. $\\blacksquare$",
        "דוגמה נגדית לאי-יציבות Selection Sort (50%), שמורה וסכום n(n-1)/2 (50%).",
    ),

    # --- CS-08-U1: חשיבה אינדוקטיבית ברקורסיה, תנאי עצירה ועומק מחסנית ---
    _rehome("EX-CS-08-T1-01", "CS-08-U1", 1),
    _ex(
        "CS-08-U1", 2, "c_code",
        "קוד C: סכום ספרות רקורסיבי (ללא לולאות!)",
        "כתוב תוכנית C99 הקולטת שלם אי-שלילי `n` ומדפיסה את סכום ספרותיו באמצעות פונקציה **רקורסיבית** `int sum_digits(int n)` (ללא לולאות!).",
        ["תנאי עצירה: `if (n < 10) return n;`.", "צעד רקורסיבי: `(n % 10) + sum_digits(n / 10)`."],
        "רקורסיה ישירה על חלוקה ב-10 עם תנאי עצירה `n < 10`.",
        "תנאי עצירה n<10 (35%), צעד רקורסיבי ללא לולאות (65%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "int sum_digits(int n) {\n"
            "    /* TODO: recursively return sum of digits of n >= 0 */\n"
            "    return 0;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    printf(\"%d\\n\", sum_digits(n));\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "int sum_digits(int n) {\n"
            "    if (n < 10) return n;\n"
            "    return (n % 10) + sum_digits(n / 10);\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    printf(\"%d\\n\", sum_digits(n));\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "0\n", "expected_output": "0\n", "description": "מקרה בסיס 0"},
            {"input": "9\n", "expected_output": "9\n", "description": "ספרה אחת"},
            {"input": "20495\n", "expected_output": "20\n", "description": "מספר מרובה ספרות"},
        ],
    ),
    _rehome("EX-CS-08-T2-01", "CS-08-U1", 3),

    # --- CS-08-U2: רקורסיה על מערכים, מחרוזות ופונקציות עזר (Wrappers) ---
    _ex(
        "CS-08-U2", 1, "multiple_choice",
        "חימום: למה משתמשים בפונקציית מעטפת (Wrapper) ברקורסיה על מערכים?",
        "מדוע ב-C נהוג לממש רקורסיה על מערך או מחרוזת עם פונקציית Wrapper ו-Helper פנימית?",
        ["ה-Wrapper שומרת על ממשק נקי ומעבירה ל-Helper אינדקסים `lo, hi` ב-$O(1)$ בלי לשכפל את המערך!"],
        "**תשובה נכונה: A.** לשמירה על חתימה נקייה ולהעברת אינדקסים/מצביעים ל-Helper בלי להעתיק מערכים.",
        "בחירה נכונה באפשרות A — תפקיד Wrapper ו-Helper (100%).",
        options=[
            {"id": "A", "label": r"כדי לשמור על חתימה נקייה ולהעביר ל-Helper אינדקסים/מצביעים בלי לשכפל את המערך", "is_correct": True},
            {"id": "B", "label": r"כי ב-C אסור לפונקציה לקרוא לעצמה ישירות", "is_correct": False},
            {"id": "C", "label": r"כי Wrapper מבטל את ה-Call Stack", "is_correct": False},
            {"id": "D", "label": r"רק עבור מערכים דו-ממדיים", "is_correct": False},
        ],
    ),
    _ex(
        "CS-08-U2", 2, "c_code",
        "קוד C: חיפוש בינארי רקורסיבי עם Wrapper על מערך ממוין",
        "כתוב תוכנית C99 הקולטת `n` ($0 \\le n \\le 100$), `target`, ו-`n` שלמים ממוינים עולה, ומדפיסה את האינדקס של `target` (או `-1`) בעזרת פונקציית מעטפת `bsearch_rec` ופונקציית עזר רקורסיבית `bs_help(a, lo, hi, target)`.",
        ["תנאי עצירה: `if (lo > hi) return -1;`.", "`mid = lo + (hi - lo) / 2` ופנייה רקורסיבית לחצי המתאים."],
        "חיפוש בינארי רקורסיבי עם Wrapper בעומק מחסנית $O(\\log n)$.",
        "Wrapper + Helper רקורסיבי (45%), תנאי עצירה ו-mid (35%), טיפול באי-מציאה ומערך ריק (20%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "int bsearch_rec(const int a[], int n, int target) {\n"
            "    /* TODO: call recursive helper(a, 0, n - 1, target) */\n"
            "    return -1;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0, t = 0, a[100];\n"
            "    if (scanf(\"%d %d\", &n, &t) != 2) return 1;\n"
            "    for (int i = 0; i < n; i++) scanf(\"%d\", &a[i]);\n"
            "    printf(\"%d\\n\", bsearch_rec(a, n, t));\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "static int bs_help(const int a[], int lo, int hi, int t) {\n"
            "    if (lo > hi) return -1;\n"
            "    int mid = lo + (hi - lo) / 2;\n"
            "    if (a[mid] == t) return mid;\n"
            "    if (a[mid] < t) return bs_help(a, mid + 1, hi, t);\n"
            "    return bs_help(a, lo, mid - 1, t);\n"
            "}\n\n"
            "int bsearch_rec(const int a[], int n, int target) {\n"
            "    return bs_help(a, 0, n - 1, target);\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0, t = 0, a[100];\n"
            "    if (scanf(\"%d %d\", &n, &t) != 2) return 1;\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 1;\n"
            "    }\n"
            "    printf(\"%d\\n\", bsearch_rec(a, n, t));\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "5 14\n2 5 9 14 21\n", "expected_output": "3\n", "description": "מציאה בחצי ימני"},
            {"input": "5 2\n2 5 9 14 21\n", "expected_output": "0\n", "description": "קצה שמאלי"},
            {"input": "5 10\n2 5 9 14 21\n", "expected_output": "-1\n", "description": "איבר לא קיים"},
        ],
    ),
    _rehome("EX-CS-08-T3-01", "CS-08-U2", 3),

    # --- CS-08-U3: מגדלי האנוי וניתוח נוסחאות נסיגה (Recurrence Relations) ---
    _ex(
        "CS-08-U3", 1, "multiple_choice",
        "חימום: נוסחת הנסיגה והפתרון של מגדלי האנוי (Towers of Hanoi)",
        "עבור מגדלי האנוי עם $n$ דיסקיות, מהי נוסחת הנסיגה למספר הצעדים המינימלי $T(n)$ ומה הפתרון הסגור?",
        ["מעבירים $n-1$ דיסקיות לעזר, אחת ליעד, ועוד $n-1$ ליעד."],
        "**תשובה נכונה: B.** $T(n) = 2T(n-1) + 1$, פתרון סגור $2^n - 1 = \\Theta(2^n)$.",
        "בחירה נכונה באפשרות B — מגדלי האנוי 2^n-1 (100%).",
        options=[
            {"id": "A", "label": r"$T(n) = T(n-1) + n$, פתרון $\Theta(n^2)$", "is_correct": False},
            {"id": "B", "label": r"$T(n) = 2T(n-1) + 1$, פתרון $2^n - 1 = \Theta(2^n)$", "is_correct": True},
            {"id": "C", "label": r"$T(n) = 2T(n/2) + 1$, פתרון $\Theta(n)$", "is_correct": False},
            {"id": "D", "label": r"$T(n) = 2T(n-1) + n$, פתרון $n^2$", "is_correct": False},
        ],
    ),
    _ex(
        "CS-08-U3", 2, "math_calc",
        "פתרון 3 נוסחאות נסיגה קלאסיות בפרישה ($n = 2^k, T(1) = 1$)",
        "מצא $\\Theta(\\cdot)$ עבור: (1) $T(n) = T(n/2) + 1$; (2) $T(n) = 2T(n/2) + 1$; (3) $T(n) = 2T(n/2) + n$.",
        ["פרוש $k = \\log_2 n$ רמות; שים לב שב-(2) העלים שולטים ($2n - 1 = \\Theta(n)$) וב-(3) כל רמה תורמת $n$!"],
        "1. $\\Theta(\\log n)$. 2. $2n - 1 = \\Theta(n)$. 3. $n + n\\log_2 n = \\Theta(n \\log n)$. $\\blacksquare$",
        "נסיגה 1 Θ(log n) (30%), נסיגה 2 Θ(n) (35%), נסיגה 3 Θ(n log n) (35%).",
    ),
    _ex(
        "CS-08-U3", 3, "math_proof",
        "רמת מבחן: זמן אקספוננציאלי מול מקום ליניארי ($\\Theta(n)$) במגדלי האנוי ובפיבונאצ'י",
        "1. הסבר מדוע מגדלי האנוי רצים בזמן $\\Theta(2^n)$ אך צורכים **זיכרון מחסנית $\\Theta(n)$ בלבד**.\n"
        "2. הוכח כי פיבונאצ'י נאיבי $T(n) = T(n-1) + T(n-2) + 1$ מקיים $T(n) \\ge 2^{\\lfloor n/2 \\rfloor}$.",
        ["זיכרון המחסנית שווה לגובה מסלול אחד פעיל בעץ הקריאות!", "$T(n) > 2T(n-2)$."],
        "1. בכל רגע קיים על ה-Call Stack רק מסלול אחד מהשורש לעלה בעומק $\\le n$, כי מסגרת הקריאה השמאלית משוחררת לפני הקריאה הימנית ← מקום $\\Theta(n)$.\n"
        "2. $T(n) > 2T(n-2) > 4T(n-4) > \\dots \\ge 2^{\\lfloor n/2 \\rfloor}$. $\\blacksquare$",
        "הבחנת זמן מול עומק מחסנית Θ(n) (55%), חסם אקספוננציאלי לפיבונאצ'י (45%).",
    ),

    # --- CS-09-U1: Merge Sort (מיון מיזוג): הפרד ומשול, יציבות וסיבוכיות O(n log n) ---
    _ex(
        "CS-09-U1", 1, "multiple_choice",
        "חימום: יציבות, זמן ומקום עזר של Merge Sort",
        "מהן התכונות המדויקות של **Merge Sort** (על מערך בגודל $n$) במקרה הגרוע?",
        ["חלוקה תמיד לחצי ← $\\Theta(n\\log n)$ תמיד; מיזוג דורש $\\Theta(n)$ זיכרון עזר והשוואת `<=` שומרת על יציבות."],
        "**תשובה נכונה: A.** זמן $\\Theta(n \\log n)$ תמיד, מקום עזר $\\Theta(n)$, ומיון יציב.",
        "בחירה נכונה באפשרות A — תכונות Merge Sort (100%).",
        options=[
            {"id": "A", "label": r"זמן $\Theta(n \log n)$ תמיד, מקום עזר $\Theta(n)$, יציב", "is_correct": True},
            {"id": "B", "label": r"זמן $\Theta(n^2)$ במקרה הגרוע, מקום עזר $O(1)$", "is_correct": False},
            {"id": "C", "label": r"זמן $\Theta(n \log n)$, מקום עזר $O(1)$, לא יציב", "is_correct": False},
            {"id": "D", "label": r"זמן $\Theta(n)$ על מערך ממוין", "is_correct": False},
        ],
    ),
    _rehome("EX-CS-09-T2-01", "CS-09-U1", 2),
    _rehome("EX-CS-09-T3-01", "CS-09-U1", 3),

    # --- CS-09-U2: Quick Sort (מיון מהיר): Partition, בחירת Pivot ומקרה גרוע ---
    _rehome("EX-CS-09-T1-01", "CS-09-U2", 1),
    _ex(
        "CS-09-U2", 2, "c_code",
        "קוד C: מימוש Lomuto Partition ו-Quick Sort מלא במקום",
        "כתוב תוכנית C99 הקולטת `n` ($1 \\le n \\le 100$) ו-`n` שלמים, ממיינת אותם במקום באמצעות **Quick Sort** (עם `partition`), ומדפיסה את המערך הממוין.",
        ["ב-Lomuto Partition: `pivot = a[hi]`, סרוק `j = lo..hi-1`, אם `a[j] <= pivot` החלף `a[i++]` ו-`a[j]`; בסוף החלף `a[i]` עם `a[hi]` והחזר `i`."],
        "Quick Sort במקום עם Lomuto Partition ורקורסיה על שני החצאים.",
        "מימוש Partition במקום (55%), רקורסיה עם lo>=hi (45%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "void quick_sort(int a[], int n) {\n"
            "    /* TODO: implement in-place Quick Sort with Partition */\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0, a[100];\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    for (int i = 0; i < n; i++) scanf(\"%d\", &a[i]);\n"
            "    quick_sort(a, n);\n"
            "    for (int i = 0; i < n; i++) printf(\"%d%c\", a[i], i + 1 == n ? '\\n' : ' ');\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "static void sw(int *x, int *y) {\n"
            "    int t = *x;\n"
            "    *x = *y;\n"
            "    *y = t;\n"
            "}\n\n"
            "static int partition(int a[], int lo, int hi) {\n"
            "    int pivot = a[hi];\n"
            "    int i = lo;\n"
            "    for (int j = lo; j < hi; j++) {\n"
            "        if (a[j] <= pivot) {\n"
            "            sw(&a[i], &a[j]);\n"
            "            i++;\n"
            "        }\n"
            "    }\n"
            "    sw(&a[i], &a[hi]);\n"
            "    return i;\n"
            "}\n\n"
            "static void qs(int a[], int lo, int hi) {\n"
            "    if (lo >= hi) return;\n"
            "    int p = partition(a, lo, hi);\n"
            "    qs(a, lo, p - 1);\n"
            "    qs(a, p + 1, hi);\n"
            "}\n\n"
            "void quick_sort(int a[], int n) {\n"
            "    if (n > 1) qs(a, 0, n - 1);\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0, a[100];\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 1;\n"
            "    }\n"
            "    quick_sort(a, n);\n"
            "    for (int i = 0; i < n; i++) printf(\"%d%c\", a[i], i + 1 == n ? '\\n' : ' ');\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "7\n9 -2 5 5 0 12 1\n", "expected_output": "-2 0 1 5 5 9 12\n", "description": "מערך עם שליליים וכפילויות"},
            {"input": "4\n4 3 2 1\n", "expected_output": "1 2 3 4\n", "description": "ממוין הפוך"},
            {"input": "1\n7\n", "expected_output": "7\n", "description": "איבר יחיד"},
        ],
    ),
    _ex(
        "CS-09-U2", 3, "math_proof",
        "רמת מבחן: מקרה גרוע של Quick Sort ($\\Theta(n^2)$) וניתוח חלוקת 90/10",
        "1. תאר קלט שגורם ל-Quick Sort (עם `pivot = a[hi]`) לרוץ ב-$\\Theta(n^2)$ ובעומק מחסנית $\\Theta(n)$.\n"
        "2. מהי סיבוכיות $T(n) = T(n/10) + T(9n/10) + n$ (חלוקה ביחס קבוע $1:9$)? נמק באמצעות עץ הרקורסיה!",
        ["ב-1: מערך ממוין עולה/יורד נותן $T(n) = T(n-1) + n$.", "ב-2: גובה המסלול הארוך הוא $\\log_{10/9} n = \\Theta(\\log n)$, ובכל רמה העבודה $\\le n$!"],
        "1. מערך ממוין (עולה או יורד) נותן חלוקה $0$ ו-$n-1$: $T(n) = T(n-1) + \\Theta(n) = \\Theta(n^2)$, עומק מחסנית $\\Theta(n)$.\n"
        "2. בעץ הרקורסיה עבודה בכל רמה $\\le n$, וגובה העץ $\\log_{10/9} n = \\Theta(\\log n)$ ← ולכן עדיין **$\\Theta(n \\log n)$**! $\\blacksquare$",
        "מקרה גרוע ממוין Θ(n²) (45%), ניתוח עץ 90/10 והסקת Θ(n log n) (55%).",
    ),

    # --- CS-09-U3: חסם תחתון Ω(n log n) ומיון ליניארי (Bucket / Counting Sort) ---
    _ex(
        "CS-09-U3", 1, "multiple_choice",
        "חימום: איך Counting Sort \"עוקף\" את החסם התחתון $\\Omega(n \\log n)$?",
        "מדוע אין סתירה בין החסם התחתון $\\Omega(n \\log n)$ לבין זמן הריצה $O(n + k)$ של Counting Sort?",
        ["החסם $\\Omega(n \\log n)$ חל על מיון מבוסס **השוואות** בלבד!"],
        "**תשובה נכונה: C.** $\\Omega(n \\log n)$ תקף רק למיון מבוסס השוואות; Counting Sort מנצל טווח ערכים שלמים $[0, k]$ כאינדקסים ללא השוואות.",
        "בחירה נכונה באפשרות C — מיון השוואות מול מיון ליניארי (100%).",
        options=[
            {"id": "A", "label": r"יש סתירה מתמטית", "is_correct": False},
            {"id": "B", "label": r"Counting Sort בעצם רץ ב-$O(n \log n)$", "is_correct": False},
            {"id": "C", "label": r"אין סתירה: $\Omega(n \log n)$ חל רק על מיון השוואות, ו-Counting Sort מנצל טווח שלמים $[0, k]$ ללא השוואות", "is_correct": True},
            {"id": "D", "label": r"Counting Sort עובד רק על מערכים ממוינים", "is_correct": False},
        ],
    ),
    _ex(
        "CS-09-U3", 2, "c_code",
        "קוד C: מימוש Counting Sort ב-$O(n + k)$ לטווח ציונים $[0, 100]$",
        "כתוב תוכנית C99 הקולטת `n` ($1 \\le n \\le 100$) ו-`n` ציונים בטווח `[0, 100]`, ממיינת אותם ב-$O(n + 101)$ באמצעות **Counting Sort** ומדפיסה אותם.",
        ["הגדר `int cnt[101] = {0};`, ספור כל ציון, ומלא חזרה מ-0 עד 100."],
        "Counting Sort ליניארי ללא השוואות בין איברים.",
        "מערך מונים cnt[101] (40%), מילוי והדפסה ב-O(n+k) (60%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int n = 0, a[100];\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    for (int i = 0; i < n; i++) scanf(\"%d\", &a[i]);\n"
            "    /* TODO: Counting Sort for values in [0, 100] */\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int n = 0, a[100];\n"
            "    if (scanf(\"%d\", &n) != 1) return 1;\n"
            "    int cnt[101] = {0};\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 1;\n"
            "        cnt[a[i]]++;\n"
            "    }\n"
            "    int idx = 0;\n"
            "    for (int v = 0; v <= 100; v++) {\n"
            "        while (cnt[v] > 0) {\n"
            "            a[idx++] = v;\n"
            "            cnt[v]--;\n"
            "        }\n"
            "    }\n"
            "    for (int i = 0; i < n; i++) printf(\"%d%c\", a[i], i + 1 == n ? '\\n' : ' ');\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "7\n100 75 0 88 75 92 0\n", "expected_output": "0 0 75 75 88 92 100\n", "description": "ציונים כולל 0 ו-100 וכפילויות"},
            {"input": "3\n50 50 50\n", "expected_output": "50 50 50\n", "description": "כל הציונים שווים"},
            {"input": "2\n99 1\n", "expected_output": "1 99\n", "description": "שני ציונים הפוכים"},
        ],
    ),
    _ex(
        "CS-09-U3", 3, "math_proof",
        "רמת מבחן: הוכחת החסם התחתון $\\Omega(n \\log n)$ למיון השוואות בעץ החלטות",
        "הוכח כי כל מיון מבוסס השוואות על $n$ איברים שונים דורש לפחות $\\Omega(n \\log n)$ השוואות במקרה הגרוע (עץ החלטות בינארי + $n! \\ge (n/2)^{n/2}$).",
        ["לעץ החלטות בינארי בגובה $h$ יש $\\le 2^h$ עלים, וחייבים להיות לפחות $n!$ עלים."],
        "למיון $n$ איברים שונים יש $n!$ תוצאות אפשריות, ולכן לפחות $n!$ עלים בעץ ההחלטות הבינארי: $2^h \\ge n! \\implies h \\ge \\log_2(n!) \\ge \\frac{n}{2}\\log_2(n/2) = \\Omega(n \\log n)$. $\\blacksquare$",
        "מודל עץ החלטות ו-n! עלים (40%), קשר 2^h≥n! (25%), חסם Ω(n log n) (35%).",
    ),

    # --- CS-10-U1: תבנית Choose-Explore-Unchoose, תת-קבוצות ופרמוטציות ---
    _rehome("EX-CS-10-T1-01", "CS-10-U1", 1),
    _ex(
        "CS-10-U1", 2, "c_code",
        "קוד C: ספירת תת-קבוצות בגודל מדויק $k$ עם סכום `target` ב-Backtracking",
        "כתוב תוכנית C99 הקולטת `n` ($1 \\le n \\le 20$), `k`, `target` ו-`n` שלמים, ומדפיסה כמה תת-קבוצות בגודל **בדיוק `k`** סכומן שווה ל-`target`.",
        ["רקורסיה על `(i, k, rem)`: אם `k == 0` החזר `rem == 0`; אם `i == n || n - i < k` החזר `0`; אחרת קח `a[i]` + דלג על `a[i]`."],
        "Backtracking עם גיזום לפי מספר האיברים שנותרו (`n - i < k`).",
        "תנאי עצירה וגיזום n-i<k (45%), פיצול Choose/Skip (55%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int n = 0, k = 0, target = 0, a[25];\n"
            "    if (scanf(\"%d %d %d\", &n, &k, &target) != 3) return 1;\n"
            "    for (int i = 0; i < n; i++) scanf(\"%d\", &a[i]);\n"
            "    /* TODO: count subsets of exact size k summing to target */\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "static int bt(const int a[], int n, int i, int k, int rem) {\n"
            "    if (k == 0) return rem == 0 ? 1 : 0;\n"
            "    if (i == n || n - i < k) return 0;\n"
            "    return bt(a, n, i + 1, k - 1, rem - a[i]) + bt(a, n, i + 1, k, rem);\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0, k = 0, target = 0, a[25];\n"
            "    if (scanf(\"%d %d %d\", &n, &k, &target) != 3) return 1;\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 1;\n"
            "    }\n"
            "    printf(\"%d\\n\", bt(a, n, 0, k, target));\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "5 2 6\n1 2 3 4 5\n", "expected_output": "2\n", "description": "{1,5} ו-{2,4}"},
            {"input": "5 3 9\n1 2 3 4 5\n", "expected_output": "2\n", "description": "{1,3,5} ו-{2,3,4}"},
            {"input": "4 3 100\n1 2 3 4\n", "expected_output": "0\n", "description": "אין פתרון"},
        ],
    ),
    _rehome("EX-CS-10-T3-01", "CS-10-U1", 3),

    # --- CS-10-U2: בעיות קלאסיות: מבוכים (2D Grid), N המלכות וגיזום (Pruning) ---
    _ex(
        "CS-10-U2", 1, "multiple_choice",
        "חימום: למה חייבים לסמן `visited` ולנקות אותו (Unchoose) במבוך 2D?",
        "בחיפוש מסלולים פשוטים במבוך 2D ב-Backtracking, מה יקרה אם (א) לא נסמן `visited = 1` בכניסה, או (ב) לא ננקה `visited = 0` ביציאה?",
        ["בלי סימון ← מעגל אינסופי; בלי ניקוי ביציאה ← מפספסים מסלולים חלופיים!"],
        "**תשובה נכונה: A.** בלי סימון ← רקורסיה אינסופית (מעגלים); בלי איפוס ביציאה ← מפספסים מסלולים חוקיים אחרים.",
        "בחירה נכונה באפשרות A — תפקיד visited ו-Unchoose (100%).",
        options=[
            {"id": "A", "label": r"בלי סימון ← רקורסיה אינסופית (מעגלים); בלי איפוס ביציאה ← מפספסים מסלולים חוקיים אחרים", "is_correct": True},
            {"id": "B", "label": r"אין צורך ב-`visited` כי מבוך הוא עץ", "is_correct": False},
            {"id": "C", "label": r"אסור לאפס `visited` ביציאה", "is_correct": False},
            {"id": "D", "label": r"רק ב-N-Queens נדרש Unchoose", "is_correct": False},
        ],
    ),
    _ex(
        "CS-10-U2", 2, "c_code",
        "קוד C: בדיקת קיום מסלול במבוך $4 \\times 4$ (`0` פתוח, `1` קיר) עם Backtracking",
        "כתוב תוכנית C99 הקולטת מטריצת מבוך $4 \\times 4$ של `0` (פתוח) ו-`1` (קיר) ומדפיסה `1` אם קיים מסלול ב-4 כיוונים מ-`(0,0)` ל-`(3,3)`, או `0` אחרת (תוך שחזור המטריצה ב-Unchoose!).",
        ["אם `r,c` מחוץ לגבולות או `grid[r][c] != 0` החזר `0`; אם `r==3 && c==3` החזר `1`; סמן `2`, חפש ב-4 כיוונים, והחזר `0`!"],
        "Backtracking על גריד 2D עם סימון זמני ו-Unchoose.",
        "בדיקת גבולות וקירות (30%), סימון ו-Unchoose (40%), רקורסיה ל-4 כיוונים (30%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "int has_path(int g[4][4], int r, int c) {\n"
            "    /* TODO: 4-direction maze backtracking with unchoose */\n"
            "    return 0;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int g[4][4];\n"
            "    for (int r = 0; r < 4; r++)\n"
            "        for (int c = 0; c < 4; c++)\n"
            "            if (scanf(\"%d\", &g[r][c]) != 1) return 1;\n"
            "    printf(\"%d\\n\", has_path(g, 0, 0));\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "int has_path(int g[4][4], int r, int c) {\n"
            "    if (r < 0 || r >= 4 || c < 0 || c >= 4 || g[r][c] != 0) return 0;\n"
            "    if (r == 3 && c == 3) return 1;\n"
            "    g[r][c] = 2;\n"
            "    int ok = has_path(g, r + 1, c) || has_path(g, r - 1, c) ||\n"
            "             has_path(g, r, c + 1) || has_path(g, r, c - 1);\n"
            "    g[r][c] = 0;\n"
            "    return ok;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int g[4][4];\n"
            "    for (int r = 0; r < 4; r++) {\n"
            "        for (int c = 0; c < 4; c++) {\n"
            "            if (scanf(\"%d\", &g[r][c]) != 1) return 1;\n"
            "        }\n"
            "    }\n"
            "    printf(\"%d\\n\", has_path(g, 0, 0));\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "0 1 0 0\n0 0 0 1\n1 1 0 1\n0 0 0 0\n", "expected_output": "1\n", "description": "קיים מסלול מפותל"},
            {"input": "0 1 0 0\n0 1 0 0\n0 1 0 0\n0 1 0 0\n", "expected_output": "0\n", "description": "קיר חוסם מלא"},
            {"input": "0 0 1 0\n1 0 1 0\n0 0 0 0\n0 1 1 0\n", "expected_output": "1\n", "description": "מסלול עם צעד שמאלה"},
        ],
    ),
    _rehome("EX-CS-10-T2-01", "CS-10-U2", 3),

    # --- CS-10-U3: אינטגרציה וחזרה למבחן 02340117 (שילוב מצביעים, סיבוכיות ורקורסיה) ---
    _ex(
        "CS-10-U3", 1, "multiple_choice",
        "חימום חזרה למבחן: מציאת זוג בסכום נתון במערך ממוין ב-$O(n)$ ו-$O(1)$ מקום",
        "נתון מערך ממוין של $n$ שלמים, ורוצים לבדוק האם קיים זוג שסכומו $S$ ב-$O(n)$ זמן ו-$O(1)$ מקום. מהי השיטה?",
        ["שני מצביעים מהקצוות (`left = 0, right = n - 1`)."],
        "**תשובה נכונה: C.** שיטת שני המצביעים מתכנסת ב-$O(n)$ זמן ו-$O(1)$ מקום.",
        "בחירה נכונה באפשרות C — Two Pointers ב-O(n) ו-O(1) (100%).",
        options=[
            {"id": "A", "label": r"שתי לולאות מקוננות — $O(n)$ זמן", "is_correct": False},
            {"id": "B", "label": r"חיפוש בינארי לכל איבר — $O(n)$ זמן", "is_correct": False},
            {"id": "C", "label": r"שני מצביעים מהקצוות (`left=0, right=n-1`) — $O(n)$ זמן ו-$O(1)$ מקום", "is_correct": True},
            {"id": "D", "label": r"Backtracking — $O(n)$ זמן", "is_correct": False},
        ],
    ),
    _ex(
        "CS-10-U3", 2, "c_code",
        "קוד C (אינטגרציית מבחן): איחוד שני מערכים ממוינים ללא כפילויות ב-$O(n_a + n_b)$ לתוך Heap",
        "כתוב תוכנית C99 הקולטת `na`, `na` שלמים ממוינים, `nb`, ו-`nb` שלמים ממוינים, מאחדת אותם למערך ממוין **ללא כפילויות** ב-Heap בזמן $O(n_a + n_b)$, מדפיסה את התוצאה ומשחררת זיכרון.",
        ["השתמש במיזוג שני מצביעים `i, j` והוסף ערך `v` רק אם `k == 0 || res[k - 1] != v`!"],
        "שילוב מצביעים, הקצאה ב-Heap ומיזוג ליניארי ללא כפילויות.",
        "מיזוג שני מצביעים ב-O(na+nb) (45%), סינון כפילויות (30%), הקצאה ושחרור Heap (25%).",
        starter_code=(
            "#include <stdio.h>\n#include <stdlib.h>\n\n"
            "int main(void) {\n"
            "    int na = 0, nb = 0, a[100], b[100];\n"
            "    if (scanf(\"%d\", &na) != 1) return 1;\n"
            "    for (int i = 0; i < na; i++) scanf(\"%d\", &a[i]);\n"
            "    if (scanf(\"%d\", &nb) != 1) return 1;\n"
            "    for (int i = 0; i < nb; i++) scanf(\"%d\", &b[i]);\n"
            "    /* TODO: merge unique into heap array, print count and elements, free */\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n#include <stdlib.h>\n\n"
            "int main(void) {\n"
            "    int na = 0, nb = 0, a[100], b[100];\n"
            "    if (scanf(\"%d\", &na) != 1) return 1;\n"
            "    for (int i = 0; i < na; i++) if (scanf(\"%d\", &a[i]) != 1) return 1;\n"
            "    if (scanf(\"%d\", &nb) != 1) return 1;\n"
            "    for (int i = 0; i < nb; i++) if (scanf(\"%d\", &b[i]) != 1) return 1;\n"
            "    if (na + nb == 0) {\n"
            "        printf(\"0\\n\");\n"
            "        return 0;\n"
            "    }\n"
            "    int *res = malloc((size_t)(na + nb) * sizeof(int));\n"
            "    if (!res) return 1;\n"
            "    int i = 0, j = 0, k = 0;\n"
            "    while (i < na || j < nb) {\n"
            "        int v = (j >= nb || (i < na && a[i] <= b[j])) ? a[i++] : b[j++];\n"
            "        if (k == 0 || res[k - 1] != v) res[k++] = v;\n"
            "    }\n"
            "    printf(\"%d\", k);\n"
            "    for (int m = 0; m < k; m++) printf(\" %d\", res[m]);\n"
            "    printf(\"\\n\");\n"
            "    free(res);\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "5\n1 2 2 5 8\n4\n2 3 5 9\n", "expected_output": "6 1 2 3 5 8 9\n", "description": "כפילויות פנימיות ומשותפות"},
            {"input": "3\n4 4 4\n2\n4 4\n", "expected_output": "1 4\n", "description": "כולם שווים"},
            {"input": "0\n3\n-2 0 7\n", "expected_output": "3 -2 0 7\n", "description": "מערך אחד ריק"},
        ],
    ),
    _ex(
        "CS-10-U3", 3, "math_proof",
        "רמת מבחן 02340117: איבר רוב (Majority Element) ב-$O(n)$ ו-$O(1)$ מקום (Boyer-Moore)",
        "נתון מערך `a` באורך $n$. תאר אלגוריתם ב-$O(n)$ זמן ו-$O(1)$ מקום למציאת איבר רוב (מופיע $> n/2$ פעמים) אם קיים, והוכח את נכונותו!",
        ["ביטול זוגות שונים (`cand, cnt`) במעבר 1 + מעבר 2 לאימות ספירה $> n/2$!"],
        "1. **מעבר 1:** `cnt=0`; לכל `x`, אם `cnt==0` אז `cand=x, cnt=1`; אחרת אם `x==cand` אז `cnt++`, אחרת `cnt--`.\n"
        "2. **מעבר 2:** ספור הופעות `cand`; אם $> n/2$ החזר `cand`, אחרת לא קיים.\n"
        "**נכונות:** כל הורדה של `cnt` מבטלת זוג ערכים שונים; איבר המופיע $> n/2$ פעמים אינו יכול להתבטל במלואו ויישאר `cand`. זמן $O(n)$, מקום $O(1)$. $\\blacksquare$",
        "תיאור Boyer-Moore (40%), חובת מעבר אימות (25%), הוכחת ביטול זוגות וסיבוכיות (35%).",
    ),

    # --- CS-11-U1: [השלמת פער] הגדרת struct, typedef ואופרטור החץ (->) ---
    _ex(
        "CS-11-U1", 1, "multiple_choice",
        "[השלמת פער] חימום: אופרטור הנקודה (`.`) מול אופרטור החץ (`->`)",
        "נתונה `typedef struct { double x, y; } Point;` והמצביע `Point *ptr = &p;`. איזה ביטוי שקול ל-`ptr->x`?",
        ["`ptr->field` הוא קיצור תחבירי ל-`(*ptr).field` (עם סוגריים בגלל קדימות אופרטורים!)."],
        "**תשובה נכונה: C.** `ptr->x` שקול במדויק ל-`(*ptr).x`.",
        "בחירה נכונה באפשרות C — שקילות ptr->x ו-(*ptr).x (100%).",
        options=[
            {"id": "A", "label": r"`*ptr.x`", "is_correct": False},
            {"id": "B", "label": r"`&ptr.x`", "is_correct": False},
            {"id": "C", "label": r"`(*ptr).x`", "is_correct": True},
            {"id": "D", "label": r"`p->x`", "is_correct": False},
        ],
        gap=True,
    ),
    _rehome("EX-CS-11-T1-01", "CS-11-U1", 2, gap=True),
    _ex(
        "CS-11-U1", 3, "c_code",
        "[השלמת פער] קוד C (רמת מבחן): מערך מבנים `Student` ומציאת מצטיין דרך מצביע (`->`)",
        "כתוב תוכנית C99 עם `typedef struct { int id; double avg; } Student;` והפונקציה `const Student *best_student(const Student *arr, int n)` המחזירה מצביע למצטיין (ממוצע הגבוה ביותר; בשוויון — `id` הקטן יותר). קלוט `n` סטודנטים והדפס `id` ו-`avg` (ספרה אחת אחרי הנקודה) בעזרת `->`.",
        ["השווה `arr[i].avg > best->avg || (arr[i].avg == best->avg && arr[i].id < best->id)`."],
        "עבודה עם מערך מבנים, `typedef`, וגישה דרך מצביע `best->id`, `best->avg`.",
        "הגדרת typedef struct ו-const Student* (45%), שבירת שוויון לפי id (35%), הדפסה דרך `->` (20%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "typedef struct { int id; double avg; } Student;\n\n"
            "const Student *best_student(const Student *arr, int n) {\n"
            "    /* TODO: return pointer to highest avg (smallest id on tie) */\n"
            "    return arr;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    Student s[100];\n"
            "    if (scanf(\"%d\", &n) != 1 || n <= 0) return 1;\n"
            "    for (int i = 0; i < n; i++) scanf(\"%d %lf\", &s[i].id, &s[i].avg);\n"
            "    const Student *b = best_student(s, n);\n"
            "    printf(\"%d %.1f\\n\", b->id, b->avg);\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "typedef struct { int id; double avg; } Student;\n\n"
            "const Student *best_student(const Student *arr, int n) {\n"
            "    if (n <= 0) return NULL;\n"
            "    const Student *best = &arr[0];\n"
            "    for (int i = 1; i < n; i++) {\n"
            "        if (arr[i].avg > best->avg ||\n"
            "            (arr[i].avg == best->avg && arr[i].id < best->id)) {\n"
            "            best = &arr[i];\n"
            "        }\n"
            "    }\n"
            "    return best;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    Student s[100];\n"
            "    if (scanf(\"%d\", &n) != 1 || n <= 0) return 1;\n"
            "    for (int i = 0; i < n; i++) {\n"
            "        if (scanf(\"%d %lf\", &s[i].id, &s[i].avg) != 2) return 1;\n"
            "    }\n"
            "    const Student *b = best_student(s, n);\n"
            "    printf(\"%d %.1f\\n\", b->id, b->avg);\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "4\n105 92.5\n102 95.0\n101 95.0\n109 88.0\n", "expected_output": "101 95.0\n", "description": "שבירת שוויון לפי id קטן"},
            {"input": "2\n200 70.0\n150 85.5\n", "expected_output": "150 85.5\n", "description": "מצטיין מובהק"},
            {"input": "1\n7 100.0\n", "expected_output": "7 100.0\n", "description": "סטודנט יחיד"},
        ],
        gap=True,
    ),

    # --- CS-11-U2: [השלמת פער] מבוא לרשימה מקושרת (Linked List Node) ---
    _ex(
        "CS-11-U2", 1, "multiple_choice",
        "[השלמת פער] חימום: השוואת מערך מול רשימה מקושרת (Linked List)",
        "ברשימה מקושרת חד-כיוונית (עם `head` בלבד), מהן הסיבוכויות של הוספה בראש הרשימה ושל גישה לאיבר ה-$i$?",
        ["הוספה בראש היא שינוי שני מצביעים ($O(1)$); גישה לאיבר ה-$i$ מחייבת מעבר על צמתים ($O(n)$)."],
        "**תשובה נכונה: B.** הוספה בראש $O(1)$, גישה לאיבר ה-$i$ היא $O(n)$.",
        "בחירה נכונה באפשרות B — סיבוכיות רשימה מקושרת (100%).",
        options=[
            {"id": "A", "label": r"הוספה בראש $O(n)$, גישה לאיבר ה-$i$ היא $O(1)$", "is_correct": False},
            {"id": "B", "label": r"הוספה בראש $O(1)$, גישה לאיבר ה-$i$ היא $O(n)$", "is_correct": True},
            {"id": "C", "label": r"שתיהן $O(1)$", "is_correct": False},
            {"id": "D", "label": r"שתיהן $O(\log n)$", "is_correct": False},
        ],
        gap=True,
    ),
    _rehome("EX-CS-11-T2-01", "CS-11-U2", 2, gap=True),
    _rehome("EX-CS-11-T3-01", "CS-11-U2", 3, gap=True),

    # --- CS-11-U3: [השלמת פער] עבודה בסיסית עם קבצי טקסט (FILE*, fopen, fscanf, fclose) ---
    _ex(
        "CS-11-U3", 1, "multiple_choice",
        "[השלמת פער] חימום: פתיחה, בדיקת `NULL` וקריאה בטוחה מ-`FILE*`",
        "מהו הדפוס הנכון והבטוח ביותר לקריאת שלמים מקובץ טקסט עד סופו באמצעות `fscanf`?",
        ["אסור להשתמש ב-`while (!feof(fp))` (קורא את המספר האחרון פעמיים!). בודקים את הערך המוחזר של `fscanf == 1`!"],
        "**תשובה נכונה: B.** בודקים `fp != NULL`, קוראים עם `while (fscanf(fp, \"%d\", &x) == 1)`, ובסוף סוגרים `fclose(fp)`.",
        "בחירה נכונה באפשרות B — דפוס fscanf==1 ו-fclose (100%).",
        options=[
            {"id": "A", "label": r"`while (!feof(fp)) { fscanf(fp, \"%d\", &x); ... }`", "is_correct": False},
            {"id": "B", "label": r"בדיקת `fp != NULL`, לולאת `while (fscanf(fp, \"%d\", &x) == 1)` ובסוף `fclose(fp)`", "is_correct": True},
            {"id": "C", "label": r"אין צורך ב-`fclose(fp)` בפתיחה לקריאה (`\"r\"`)", "is_correct": False},
            {"id": "D", "label": r"פתיחה ב-`\"w\"` שומרת על התוכן הקודם של הקובץ", "is_correct": False},
        ],
        gap=True,
    ),
    _ex(
        "CS-11-U3", 2, "math_proof",
        "[השלמת פער] מצבי `fopen` (`\"r\"`, `\"w\"`, `\"a\"`) ומדוע `while (!feof(fp))` הוא באג",
        "1. הסבר את ההבדל בין מצבי הפתיחה `\"r\"`, `\"w\"` ו-`\"a\"`.\n"
        "2. הדגם מדוע קובץ המכיל `10 20` יגרום ללולאה `while (!feof(fp)) { fscanf(fp, \"%d\", &x); sum += x; }` להחזיר `50` במקום `30`.",
        ["דגל `EOF` נדלק רק **אחרי** שניסיון קריאה נכשל בפועל!"],
        "1. `\"r\"` קריאה (`NULL` אם לא קיים), `\"w\"` כתיבה (מוחק תוכן קיים!), `\"a\"` הוספה לסוף.\n"
        "2. אחרי קריאת `20` דגל EOF עדיין כבוי → נכנסים שוב → `fscanf` נכשל ומשאיר `x == 20` → מוסיפים `20` שוב (`10+20+20=50`). תיקון: `while (fscanf(fp, \"%d\", &x) == 1)`. $\\blacksquare$",
        "הבחנת r/w/a (45%), הסבר מדויק של באג feof והסכום 50 (55%).",
        gap=True,
    ),
    _ex(
        "CS-11-U3", 3, "c_code",
        "[השלמת פער] קוד C (רמת מבחן): כתיבה לקובץ זמני (`tmpfile`, `fprintf`), `rewind` וקריאה עם `fscanf`",
        "כתוב תוכנית C99 הקולטת רצף שלמים מ-`stdin` (עד `EOF`), כותבת אותם לקובץ זמני `FILE *fp = tmpfile();` באמצעות `fprintf`, מחזירה את סמן הקובץ להתחלה (`rewind(fp)`), קוראת אותם חזרה דרך `sum_positive_from_stream(fp)` באמצעות `while (fscanf(fp, \"%d\", &x) == 1)` ומדפיסה את סכום המספרים החיוביים בלבד, ולבסוף סוגרת `fclose(fp)`.",
        ["בדוק `if (!fp) return 1;`, כתוב עם `fprintf(fp, \"%d \", x)`, קרא `rewind(fp)`, ובפונקציה בדוק `while (fscanf(fp, \"%d\", &x) == 1)`."],
        "תרגול מלא של `FILE*`, `tmpfile`, `fprintf`, `rewind`, `fscanf == 1` ו-`fclose`.",
        "בדיקת fp==NULL ושימוש ב-fprintf/rewind/fclose (50%), לולאת fscanf==1 בטוחה וסכימת חיוביים (50%).",
        starter_code=(
            "#include <stdio.h>\n\n"
            "int sum_positive_from_stream(FILE *fp) {\n"
            "    /* TODO: read ints via fscanf and sum positive values */\n"
            "    return 0;\n"
            "}\n\n"
            "int main(void) {\n"
            "    FILE *fp = tmpfile();\n"
            "    if (!fp) return 1;\n"
            "    int x = 0;\n"
            "    while (scanf(\"%d\", &x) == 1) fprintf(fp, \"%d \", x);\n"
            "    rewind(fp);\n"
            "    printf(\"%d\\n\", sum_positive_from_stream(fp));\n"
            "    fclose(fp);\n"
            "    return 0;\n"
            "}\n"
        ),
        reference_solution=(
            "#include <stdio.h>\n\n"
            "int sum_positive_from_stream(FILE *fp) {\n"
            "    if (!fp) return 0;\n"
            "    int x = 0, sum = 0;\n"
            "    while (fscanf(fp, \"%d\", &x) == 1) {\n"
            "        if (x > 0) sum += x;\n"
            "    }\n"
            "    return sum;\n"
            "}\n\n"
            "int main(void) {\n"
            "    FILE *fp = tmpfile();\n"
            "    if (!fp) return 1;\n"
            "    int x = 0;\n"
            "    while (scanf(\"%d\", &x) == 1) {\n"
            "        fprintf(fp, \"%d \", x);\n"
            "    }\n"
            "    rewind(fp);\n"
            "    printf(\"%d\\n\", sum_positive_from_stream(fp));\n"
            "    fclose(fp);\n"
            "    return 0;\n"
            "}\n"
        ),
        test_cases=[
            {"input": "12 -5 0 8 -100 3\n", "expected_output": "23\n", "description": "שילוב חיוביים, אפס ושליליים"},
            {"input": "-1 -2 -3\n", "expected_output": "0\n", "description": "רק שליליים"},
            {"input": "\n", "expected_output": "0\n", "description": "קובץ ריק"},
        ],
        gap=True,
    ),
]
