"""
Sprint 4 Exercise Expansion — Intro to CS in C (02340117, CS-01..11).
Completes 100% Tier 1 / Tier 2 / Tier 3 coverage across all 11 CS modules, with
every c_code exercise strictly verified under:
  gcc -std=c99 -O2 -Wall -Wextra -Werror -pedantic-errors -lm
and extra deep coverage on gap-filler CS-11 (structs, typedef, linked lists, bitwise masks).
"""

EXERCISES_CS = [
    # =========================================================================
    # CS-01 -> T1 (MCQ), T2 (c_code), T3 (c_code)
    # =========================================================================
    {
        "id": "EX-CS-01-T1-01",
        "module_id": "CS-01",
        "atomic_unit_id": "CS-01-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: חילוק שלמים והמרת טיפוסים (Casting) בשפת C99",
        "prompt_md": (
            "מה יודפס בקטע הקוד הבא בשפת C99?\n"
            "```c\nint a = 7, b = 2;\ndouble r1 = a / b;\ndouble r2 = (double)a / b;\nprintf(\"%.1f %.1f\\n\", r1, r2);\n```"
        ),
        "options_json": [
            {"id": "A", "label": "`3.0 3.5` — כי `a / b` הוא חילוק שלמים (`3`) המומר ל-`double` רק לאחר החישוב.", "is_correct": True},
            {"id": "B", "label": "`3.5 3.5` — כי המשתנה `r1` הוא מטיפוס `double`.", "is_correct": False},
            {"id": "C", "label": "`3.0 3.0` — כי `b` הוא `int`.", "is_correct": False},
            {"id": "D", "label": "שגיאת קומפילציה בגלל חוסר התאמת טיפוסים.", "is_correct": False},
        ],
        "hints_json": ["בשפת C סוג הפעולה נקבע לפי טיפוסי האופרנדים משמאל ומימין ל-`/`, ולא לפי טיפוס משתנה היעד."],
        "official_solution_md": "התשובה הנכונה היא **A**. ב-`a / b` שני האופרנדים `int` ולכן מתבצע חילוק שלמים (`3`), ורק בהשמה הוא הופך ל-`3.0`. ב-`(double)a / b` מתבצע קידום אוטומטי של `b` ל-`double` ומתקבל `3.5`.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-01-T2-01",
        "module_id": "CS-01",
        "atomic_unit_id": "CS-01-U2",
        "tier": 2,
        "exercise_type": "c_code",
        "title": "קוד C: המרת שניות לפורמט HH:MM:SS באמצעות חילוק ושארית",
        "prompt_md": (
            "כתוב תוכנית C99 הקולטת מספר שלם לא-שלילי `total` (מספר שניות) "
            "ומדפיסה אותו בפורמט `HH:MM:SS` עם ריפוד אפסים (למשל `01:01:05`)."
        ),
        "hints_json": [
            "חשב `hours = total / 3600`, `mins = (total % 3600) / 60`, `secs = total % 60`.",
            "השתמש ב-`printf(\"%02d:%02d:%02d\\n\", hours, mins, secs);`.",
        ],
        "official_solution_md": "שימוש ב-`/` ו-`%` ב-`3600` ו-`60`, והדפסה עם פורמט `%02d`.",
        "grading_rubric": "קליטה תקינה, חישוב מדויק של שעות/דקות/שניות ופורמט ריפוד אפסים (100%).",
        "starter_code": (
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int total = 0;\n"
            "    if (scanf(\"%d\", &total) != 1) return 0;\n"
            "    /* TODO: compute hours, mins, secs and print HH:MM:SS */\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int total = 0;\n"
            "    if (scanf(\"%d\", &total) != 1) return 0;\n"
            "    int hours = total / 3600;\n"
            "    int mins = (total % 3600) / 60;\n"
            "    int secs = total % 60;\n"
            "    printf(\"%02d:%02d:%02d\\n\", hours, mins, secs);\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "3665\n", "expected_output": "01:01:05\n", "is_hidden": False},
            {"input": "0\n", "expected_output": "00:00:00\n", "is_hidden": False},
            {"input": "59\n", "expected_output": "00:00:59\n", "is_hidden": False},
            {"input": "86399\n", "expected_output": "23:59:59\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-01-T3-01",
        "module_id": "CS-01",
        "atomic_unit_id": "CS-01-U3",
        "tier": 3,
        "exercise_type": "c_code",
        "title": "קוד C (רמת מבחן): המרת מספר עשרוני לייצוג בינארי (8 ביטים משלים ל-2)",
        "prompt_md": (
            "כתוב תוכנית C99 הקולטת שלם `x` בתחום $[-128, 127]$ ומדפיסה את הייצוג הבינארי המדויק שלו "
            "ב-8 סיביות (שיטת המשלים ל-2 — Two's Complement), מהסיבית המשמעותית (MSB) לפחות משמעותית (LSB)."
        ),
        "hints_json": [
            "המר את `x` ל-`unsigned char u = (unsigned char)x;` כדי להימנע מהזזת סיביות על מספר שלילי (UB).",
            "בלולאה מ-`i = 7` עד `0`, הדפס `(u >> i) & 1U`.",
        ],
        "official_solution_md": "המרה ל-`unsigned char` משמרת את דפוס 8 הביטים בשיטת משלים ל-2 באופן מוגדר היטב בתקן C99.",
        "grading_rubric": "המרה בטוחה ל-unsigned, לולאת 8 ביטים מ-MSB ל-LSB וטיפול במספרים שליליים (-1, -128) (100%).",
        "starter_code": (
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int x = 0;\n"
            "    if (scanf(\"%d\", &x) != 1) return 0;\n"
            "    /* TODO: print 8-bit two's complement representation */\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int x = 0;\n"
            "    if (scanf(\"%d\", &x) != 1) return 0;\n"
            "    unsigned char u = (unsigned char)x;\n"
            "    for (int i = 7; i >= 0; --i) {\n"
            "        putchar(((u >> i) & 1U) ? '1' : '0');\n"
            "    }\n"
            "    putchar('\\n');\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "5\n", "expected_output": "00000101\n", "is_hidden": False},
            {"input": "-1\n", "expected_output": "11111111\n", "is_hidden": False},
            {"input": "-128\n", "expected_output": "10000000\n", "is_hidden": False},
            {"input": "0\n", "expected_output": "00000000\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    # =========================================================================
    # CS-02 (existing: T1-01 c_code) -> add T2-01 (c_code), T3-01 (c_code)
    # =========================================================================
    {
        "id": "EX-CS-02-T2-01",
        "module_id": "CS-02",
        "atomic_unit_id": "CS-02-U2",
        "tier": 2,
        "exercise_type": "c_code",
        "title": "קוד C: בדיקת מספר פלינדרום ללא מערכים (לולאה + היפוך ספרות)",
        "prompt_md": (
            "כתוב תוכנית C99 הקולטת שלם `n` ומדפיסה `YES` אם הוא פלינדרום (נקרא זהה משמאל לימין ומימין לשמאל) ו-`NO` אחרת. "
            "מספרים שליליים אינם פלינדרומים. אין להשתמש במחרוזות או במערכים."
        ),
        "hints_json": [
            "שמור עותק `orig = n` ובנה `rev = rev * 10 + (n % 10)` (השתמש ב-`long long` למניעת גלישה).",
            "החזר `NO` מידית אם `n < 0`.",
        ],
        "official_solution_md": "היפוך ספרות אריתמטי בלולאת `while (tmp > 0)` תוך שימוש ב-`long long` למניעת overflow.",
        "grading_rubric": "טיפול בשליליים, 0, והיפוך ספרות תקין ללא מערכים (100%).",
        "starter_code": (
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    long long n = 0;\n"
            "    if (scanf(\"%lld\", &n) != 1) return 0;\n"
            "    /* TODO: print YES if palindrome, else NO */\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    long long n = 0;\n"
            "    if (scanf(\"%lld\", &n) != 1) return 0;\n"
            "    if (n < 0) {\n"
            "        printf(\"NO\\n\");\n"
            "        return 0;\n"
            "    }\n"
            "    long long orig = n, rev = 0;\n"
            "    while (n > 0) {\n"
            "        rev = rev * 10 + (n % 10);\n"
            "        n /= 10;\n"
            "    }\n"
            "    printf(\"%s\\n\", (rev == orig) ? \"YES\" : \"NO\");\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "12321\n", "expected_output": "YES\n", "is_hidden": False},
            {"input": "1234\n", "expected_output": "NO\n", "is_hidden": False},
            {"input": "-121\n", "expected_output": "NO\n", "is_hidden": False},
            {"input": "0\n", "expected_output": "YES\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-02-T3-01",
        "module_id": "CS-02",
        "atomic_unit_id": "CS-02-U3",
        "tier": 3,
        "exercise_type": "c_code",
        "title": "קוד C (רמת מבחן): פירוק מספר לגורמים ראשוניים ב-$O(\\sqrt{n})$",
        "prompt_md": (
            "כתוב תוכנית C99 הקולטת שלם $n \\ge 2$ ומדפיסה את כל גורמיו הראשוניים בסדר עולה "
            "(כולל ריבויים), מופרדים ברווח יחיד."
        ),
        "hints_json": [
            "רוץ עם `d` מ-2 כל עוד `d * d <= n`, וכל עוד `n % d == 0` הדפס `d` וחלק את `n` ב-`d`.",
            "אם בסיום הלולאה נותר `n > 1`, אז `n` עצמו הוא גורם ראשוני!",
        ],
        "official_solution_md": "חלוקה חוזרת עד $\\sqrt{n}$ מבטיחה שכל גורם שנמצא הוא ראשוני ושהשארית בסוף (אם גדולה מ-1) ראשונית אף היא.",
        "grading_rubric": "סיבוכיות $O(\\sqrt{n})$, טיפול בראשוני ובחזקות של 2, פורמט רווחים תקין (100%).",
        "starter_code": (
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    long long n = 0;\n"
            "    if (scanf(\"%lld\", &n) != 1) return 0;\n"
            "    /* TODO: print prime factors in non-decreasing order separated by single spaces */\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    long long n = 0;\n"
            "    if (scanf(\"%lld\", &n) != 1) return 0;\n"
            "    int first = 1;\n"
            "    for (long long d = 2; d * d <= n; ++d) {\n"
            "        while (n % d == 0) {\n"
            "            if (!first) putchar(' ');\n"
            "            printf(\"%lld\", d);\n"
            "            first = 0;\n"
            "            n /= d;\n"
            "        }\n"
            "    }\n"
            "    if (n > 1) {\n"
            "        if (!first) putchar(' ');\n"
            "        printf(\"%lld\", n);\n"
            "    }\n"
            "    putchar('\\n');\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "360\n", "expected_output": "2 2 2 3 3 5\n", "is_hidden": False},
            {"input": "97\n", "expected_output": "97\n", "is_hidden": False},
            {"input": "16\n", "expected_output": "2 2 2 2\n", "is_hidden": False},
            {"input": "1001\n", "expected_output": "7 11 13\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    # =========================================================================
    # CS-03 -> T1 (MCQ), T2 (c_code), T3 (c_code)
    # =========================================================================
    {
        "id": "EX-CS-03-T1-01",
        "module_id": "CS-03",
        "atomic_unit_id": "CS-03-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: סידור מערך דו-ממדי בזיכרון (Row-Major) וגבולות מערך",
        "prompt_md": "נתונה מטריצה `int M[3][4]` בשפת C99. איזה ביטוי מתאר נכונה את סדר האיברים הרציף בזיכרון?",
        "options_json": [
            {"id": "A", "label": "סדר שורות (Row-Major): `M[0][0], M[0][1], M[0][2], M[0][3], M[1][0], ...`", "is_correct": True},
            {"id": "B", "label": "סדר עמודות (Column-Major): `M[0][0], M[1][0], M[2][0], M[0][1], ...`", "is_correct": False},
            {"id": "C", "label": "גישה ל-`M[3][0]` מוגדרת ומחזירה `0`.", "is_correct": False},
            {"id": "D", "label": "כל שורה מוקצית בכתובת אקראית ב-Heap.", "is_correct": False},
        ],
        "hints_json": ["בשפת C האינדקס הימני ביותר משתנה הכי מהר בזיכרון."],
        "official_solution_md": "התשובה הנכונה היא **A**. מערכים דו-ממדיים סטטיים ב-C מאוחסנים בבלוק רציף יחיד לפי Row-Major, ואינדקסים תקינים הם `0..2` ו-`0..3`.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-03-T2-01",
        "module_id": "CS-03",
        "atomic_unit_id": "CS-03-U2",
        "tier": 2,
        "exercise_type": "c_code",
        "title": "קוד C: סכום תת-מערך רציף מקסימלי (אלגוריתם קדאנה $O(n)$)",
        "prompt_md": (
            "כתוב תוכנית C99 הקולטת $n$ ($1 \\le n \\le 1000$) ולאחריו $n$ שלמים (ייתכנו גם שליליים), "
            "ומדפיסה את הסכום המקסימלי של תת-מערך רציף לא-ריק."
        ),
        "hints_json": [
            "אתחל `cur = a[0]` ו-`best = a[0]` (לא 0! מה אם כל האיברים שליליים?).",
            "בכל צעד `i >= 1`: `cur = (cur + a[i] > a[i]) ? cur + a[i] : a[i]`, ועדכן `best`.",
        ],
        "official_solution_md": "אלגוריתם קדאנה פועל בזמן $O(n)$ ובמקום $O(1)$ ומטפל נכונה גם במערך שכולו שלילי.",
        "grading_rubric": "טיפול במערך שלילי לחלוטין, איבר יחיד וסיבוכיות ליניארית (100%).",
        "starter_code": (
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1 || n <= 0) return 0;\n"
            "    int a[1000];\n"
            "    for (int i = 0; i < n; ++i) {\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 0;\n"
            "    }\n"
            "    /* TODO: Kadane's algorithm */\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1 || n <= 0) return 0;\n"
            "    int a[1000];\n"
            "    for (int i = 0; i < n; ++i) {\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 0;\n"
            "    }\n"
            "    int cur = a[0], best = a[0];\n"
            "    for (int i = 1; i < n; ++i) {\n"
            "        cur = (cur + a[i] > a[i]) ? (cur + a[i]) : a[i];\n"
            "        if (cur > best) best = cur;\n"
            "    }\n"
            "    printf(\"%d\\n\", best);\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "9\n-2 1 -3 4 -1 2 1 -5 4\n", "expected_output": "6\n", "is_hidden": False},
            {"input": "4\n-5 -2 -9 -3\n", "expected_output": "-2\n", "is_hidden": False},
            {"input": "1\n42\n", "expected_output": "42\n", "is_hidden": False},
            {"input": "5\n5 -1 5 -1 5\n", "expected_output": "13\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-03-T3-01",
        "module_id": "CS-03",
        "atomic_unit_id": "CS-03-U3",
        "tier": 3,
        "exercise_type": "c_code",
        "title": "קוד C (רמת מבחן): סיבוב מטריצה ריבועית $n\\times n$ ב-$90^\\circ$ עם כיוון השעון במקום",
        "prompt_md": (
            "כתוב תוכנית C99 הקולטת $n$ ($1 \\le n \\le 50$) ומטריצה $n \\times n$ של שלמים, "
            "מסובבת אותה ב-$90^\\circ$ עם כיוון השעון **במקום** (In-Place, ללא מטריצת עזר) ומדפיסה אותה."
        ),
        "hints_json": [
            "סיבוב ב-$90^\\circ$ עם כיוון השעון שקול לשחלוף (Transpose: החלפת `m[i][j]` עם `m[j][i]` ל-`j > i`) ולאחריו היפוך כל שורה!",
        ],
        "official_solution_md": "שחלוף במקום ואז היפוך שורות מעביר `(i, j) -> (j, i) -> (j, n-1-i)` שהוא בדיוק סיבוב $90^\\circ$ עם כיוון השעון.",
        "grading_rubric": "אלגוריתם In-Place תקין (שחלוף + היפוך שורות) ופורמט הדפסה נקי (100%).",
        "starter_code": (
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 0;\n"
            "    int m[50][50];\n"
            "    for (int i = 0; i < n; ++i)\n"
            "        for (int j = 0; j < n; ++j)\n"
            "            if (scanf(\"%d\", &m[i][j]) != 1) return 0;\n"
            "    /* TODO: rotate 90 deg clockwise in-place and print */\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 0;\n"
            "    int m[50][50];\n"
            "    for (int i = 0; i < n; ++i)\n"
            "        for (int j = 0; j < n; ++j)\n"
            "            if (scanf(\"%d\", &m[i][j]) != 1) return 0;\n"
            "    for (int i = 0; i < n; ++i) {\n"
            "        for (int j = i + 1; j < n; ++j) {\n"
            "            int tmp = m[i][j];\n"
            "            m[i][j] = m[j][i];\n"
            "            m[j][i] = tmp;\n"
            "        }\n"
            "    }\n"
            "    for (int i = 0; i < n; ++i) {\n"
            "        for (int j = 0; j < n / 2; ++j) {\n"
            "            int tmp = m[i][j];\n"
            "            m[i][j] = m[i][n - 1 - j];\n"
            "            m[i][n - 1 - j] = tmp;\n"
            "        }\n"
            "    }\n"
            "    for (int i = 0; i < n; ++i) {\n"
            "        for (int j = 0; j < n; ++j) {\n"
            "            printf(\"%d%s\", m[i][j], (j + 1 == n) ? \"\" : \" \");\n"
            "        }\n"
            "        putchar('\\n');\n"
            "    }\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "3\n1 2 3\n4 5 6\n7 8 9\n", "expected_output": "7 4 1\n8 5 2\n9 6 3\n", "is_hidden": False},
            {"input": "2\n1 2\n3 4\n", "expected_output": "3 1\n4 2\n", "is_hidden": False},
            {"input": "1\n9\n", "expected_output": "9\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    # =========================================================================
    # CS-04 -> T1 (MCQ), T2 (c_code), T3 (c_code)
    # =========================================================================
    {
        "id": "EX-CS-04-T1-01",
        "module_id": "CS-04",
        "atomic_unit_id": "CS-04-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: העברה לפי ערך (Pass by Value) ומחסנית הקריאות",
        "prompt_md": (
            "מה יודפס בקוד הבא?\n"
            "```c\nvoid inc(int x) { x += 10; }\nint main(void) {\n    int a = 5;\n    inc(a);\n    printf(\"%d\\n\", a);\n    return 0;\n}\n```"
        ),
        "options_json": [
            {"id": "A", "label": "`5` — כי ב-C פרמטרים מועברים לפי ערך (עותק מקומי במחסנית הקריאה של `inc`).", "is_correct": True},
            {"id": "B", "label": "`15` — כי `inc` משנה ישירות את המשתנה `a`.", "is_correct": False},
            {"id": "C", "label": "ערך זבל (Undefined Behavior).", "is_correct": False},
            {"id": "D", "label": "`10` — כי `a` מתאפס לפני הקריאה.", "is_correct": False},
        ],
        "hints_json": ["כדי לשנות משתנה של הפונקציה הקוראת יש להעביר מצביע (`int *p`)."],
        "official_solution_md": "התשובה הנכונה היא **A**. ל-`inc` מוקצה Stack Frame משלו עם עותק `x=5`, ולכן `a` ב-`main` נותר `5`.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-04-T2-01",
        "module_id": "CS-04",
        "atomic_unit_id": "CS-04-U2",
        "tier": 2,
        "exercise_type": "c_code",
        "title": "קוד C: פירוק מודולרי לפונקציות — ספירת ראשוניים בטווח $[L, R]$",
        "prompt_md": (
            "ממש פונקציית עזר `int is_prime(int x)` וכתוב תוכנית C99 הקולטת שני שלמים `L R` "
            "ומדפיסה כמה מספרים ראשוניים קיימים בטווח הסגור $[L, R]$."
        ),
        "hints_json": [
            "טפל נכונה ב-`x < 2` (אינו ראשוני) וב-`x == 2` (ראשוני).",
            "בדוק מחלקים מ-`2` עד `d * d <= x`.",
        ],
        "official_solution_md": "הפרדת לוגיקת הבדיקה לפונקציה טהורה `is_prime(int x)` מאפשרת קוד קריא, נקי ובדיק.",
        "grading_rubric": "פונקציית is_prime תקינה (כולל x<2), מעבר על [L,R] וספירה מדויקת (100%).",
        "starter_code": (
            "#include <stdio.h>\n\n"
            "int is_prime(int x) {\n"
            "    /* TODO */\n"
            "    (void)x;\n"
            "    return 0;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int L = 0, R = 0;\n"
            "    if (scanf(\"%d %d\", &L, &R) != 2) return 0;\n"
            "    /* TODO: count primes in [L, R] */\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n\n"
            "int is_prime(int x) {\n"
            "    if (x < 2) return 0;\n"
            "    for (int d = 2; d * d <= x; ++d) {\n"
            "        if (x % d == 0) return 0;\n"
            "    }\n"
            "    return 1;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int L = 0, R = 0;\n"
            "    if (scanf(\"%d %d\", &L, &R) != 2) return 0;\n"
            "    int cnt = 0;\n"
            "    for (int x = L; x <= R; ++x) {\n"
            "        if (is_prime(x)) ++cnt;\n"
            "    }\n"
            "    printf(\"%d\\n\", cnt);\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "1 10\n", "expected_output": "4\n", "is_hidden": False},
            {"input": "10 20\n", "expected_output": "4\n", "is_hidden": False},
            {"input": "-5 2\n", "expected_output": "1\n", "is_hidden": False},
            {"input": "14 16\n", "expected_output": "0\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-04-T3-01",
        "module_id": "CS-04",
        "atomic_unit_id": "CS-04-U3",
        "tier": 3,
        "exercise_type": "c_code",
        "title": "קוד C (רמת מבחן): העלאה מהירה בחזקה מודולרית $a^b \\bmod m$ בפונקציה",
        "prompt_md": (
            "ממש פונקציה `long long mod_pow(long long a, long long b, long long m)` המחשבת $a^b \\bmod m$ "
            "בזמן $O(\\log b)$ (Binary Exponentiation) עבור $a \\ge 0,\\; b \\ge 0,\\; m \\ge 1$."
        ),
        "hints_json": [
            "אתחל `res = 1 % m` ו-`base = a % m`.",
            "כל עוד `b > 0`: אם `b % 2 == 1` עדכן `res = (res * base) % m`, ואז `base = (base * base) % m` ו-`b /= 2`.",
        ],
        "official_solution_md": "העלאה בחזקה בינארית פותרת מקרים עם $b \\approx 10^9$ במילישנייה אחת (שים לב למקרה קצה `m == 1` שבו התשובה היא `0`).",
        "grading_rubric": "מימוש $O(\\log b)$, טיפול ב-$b=0$ וב-$m=1$ ללא overflow (100%).",
        "starter_code": (
            "#include <stdio.h>\n\n"
            "long long mod_pow(long long a, long long b, long long m) {\n"
            "    /* TODO */\n"
            "    (void)a; (void)b; (void)m;\n"
            "    return 0;\n"
            "}\n\n"
            "int main(void) {\n"
            "    long long a = 0, b = 0, m = 1;\n"
            "    if (scanf(\"%lld %lld %lld\", &a, &b, &m) != 3) return 0;\n"
            "    printf(\"%lld\\n\", mod_pow(a, b, m));\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n\n"
            "long long mod_pow(long long a, long long b, long long m) {\n"
            "    long long res = 1 % m;\n"
            "    long long base = a % m;\n"
            "    while (b > 0) {\n"
            "        if (b & 1LL) res = (res * base) % m;\n"
            "        base = (base * base) % m;\n"
            "        b >>= 1;\n"
            "    }\n"
            "    return res;\n"
            "}\n\n"
            "int main(void) {\n"
            "    long long a = 0, b = 0, m = 1;\n"
            "    if (scanf(\"%lld %lld %lld\", &a, &b, &m) != 3) return 0;\n"
            "    printf(\"%lld\\n\", mod_pow(a, b, m));\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "2 10 1000\n", "expected_output": "24\n", "is_hidden": False},
            {"input": "3 1000000000 1000000007\n", "expected_output": "235939645\n", "is_hidden": False},
            {"input": "7 0 5\n", "expected_output": "1\n", "is_hidden": False},
            {"input": "5 3 1\n", "expected_output": "0\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    # =========================================================================
    # CS-05 (existing: T2-01 c_code) -> add T1-01 (MCQ), T3-01 (c_code)
    # =========================================================================
    {
        "id": "EX-CS-05-T1-01",
        "module_id": "CS-05",
        "atomic_unit_id": "CS-05-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: אריתמטיקת מצביעים וגישה למערך",
        "prompt_md": (
            "נתון `int a[] = {10, 20, 30, 40};` ו-`int *p = a + 1;`. מהו ערך הביטוי `*(p + 2) - p[-1]`?"
        ),
        "options_json": [
            {"id": "A", "label": "`30`, כי `*(p + 2)` הוא `a[3] = 40` ו-`p[-1]` הוא `a[0] = 10`.", "is_correct": True},
            {"id": "B", "label": "`20`, כי `*(p + 2)` הוא `a[2] = 30`.", "is_correct": False},
            {"id": "C", "label": "שגיאת קומפילציה כי אינדקס שלילי אסור במצביעים.", "is_correct": False},
            {"id": "D", "label": "`10`, כי `p` מצביע לאיבר הראשון.", "is_correct": False},
        ],
        "hints_json": ["ב-C, `p[k]` מוגדר בדיוק כ-`*(p + k)` — מותר `k < 0` כל עוד נשארים בתוך גבולות המערך!"],
        "official_solution_md": "התשובה הנכונה היא **A**. `p` מצביע אל `a[1]`, לכן `p + 2` מצביע אל `a[3] = 40` ו-`p[-1] = *(p - 1)` הוא `a[0] = 10`. ההפרש הוא `30`.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-05-T3-01",
        "module_id": "CS-05",
        "atomic_unit_id": "CS-05-U3",
        "tier": 3,
        "exercise_type": "c_code",
        "title": "קוד C (רמת מבחן): חלוקת מערך (Partition) סביב Pivot עם שני מצביעים",
        "prompt_md": (
            "כתוב פונקציה המשתמשת במצביעים להזזת כל האיברים השליליים/זוגיים — ספציפית: קלוט $n$ ומערך שלמים, "
            "והעבר **במקום** את כל המספרים הזוגיים לתחילת המערך תוך שמירה על סדרם היחסי, ואת כל האי-זוגיים להמשך "
            "(או מימוש Stable Partition / Two-Pointer). ספציפית, שמור על סדרם היחסי של הזוגיים ושל האי-זוגיים והדפס את המערך."
        ),
        "hints_json": [
            "כתוב פונקציה `void stable_even_odd(int *arr, int n)` שמשתמשת ב-`int *read` ו-`int *write` או הזזה מבוקרת.",
            "זכור שמספר שלילי זוגי מקיים `(*p % 2 == 0)`!",
        ],
        "official_solution_md": "הזזה מבוקרת בסגנון Insertion-shift עבור כל איבר זוגי שומרת על יציבות מלאה במקום ב-$O(1)$ זיכרון עזר.",
        "grading_rubric": "שמירה על סדר יחסי של זוגיים ואי-זוגיים (כולל שליליים ואפס) באמצעות מצביעים (100%).",
        "starter_code": (
            "#include <stdio.h>\n\n"
            "void partition_even_odd(int *arr, int n) {\n"
            "    /* TODO: stable in-place move all even numbers before odd numbers */\n"
            "    (void)arr; (void)n;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 0;\n"
            "    int a[1000];\n"
            "    for (int i = 0; i < n; ++i) {\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 0;\n"
            "    }\n"
            "    partition_even_odd(a, n);\n"
            "    for (int i = 0; i < n; ++i) {\n"
            "        printf(\"%d%s\", a[i], (i + 1 == n) ? \"\\n\" : \" \");\n"
            "    }\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n\n"
            "void partition_even_odd(int *arr, int n) {\n"
            "    int *write = arr;\n"
            "    for (int *p = arr; p < arr + n; ++p) {\n"
            "        if (*p % 2 == 0) {\n"
            "            int val = *p;\n"
            "            for (int *q = p; q > write; --q) {\n"
            "                *q = *(q - 1);\n"
            "            }\n"
            "            *write = val;\n"
            "            ++write;\n"
            "        }\n"
            "    }\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 0;\n"
            "    int a[1000];\n"
            "    for (int i = 0; i < n; ++i) {\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 0;\n"
            "    }\n"
            "    partition_even_odd(a, n);\n"
            "    for (int i = 0; i < n; ++i) {\n"
            "        printf(\"%d%s\", a[i], (i + 1 == n) ? \"\\n\" : \" \");\n"
            "    }\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "6\n3 2 5 4 7 8\n", "expected_output": "2 4 8 3 5 7\n", "is_hidden": False},
            {"input": "4\n1 3 5 7\n", "expected_output": "1 3 5 7\n", "is_hidden": False},
            {"input": "5\n-3 -4 0 5 -2\n", "expected_output": "-4 0 -2 -3 5\n", "is_hidden": False},
            {"input": "1\n2\n", "expected_output": "2\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    # =========================================================================
    # CS-06 -> T1 (MCQ), T2 (c_code), T3 (c_code)
    # =========================================================================
    {
        "id": "EX-CS-06-T1-01",
        "module_id": "CS-06",
        "atomic_unit_id": "CS-06-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: מחרוזות ב-C ותו ה-Null Terminator (`'\\0'`)",
        "prompt_md": "כמה בתים (מינימום) יש להקצות ב-`malloc` כדי להעתיק את המחרוזת `\"Technion\"` באמצעות `strcpy`?",
        "options_json": [
            {"id": "A", "label": "9 בתים — 8 תווים + בית אחד עבור תו הסיום `'\\0'` (`strlen(s) + 1`).", "is_correct": True},
            {"id": "B", "label": "8 בתים — בדיוק ערך `strlen(\"Technion\")`.", "is_correct": False},
            {"id": "C", "label": "16 בתים — כי כל `char` הוא 2 בתים ב-C.", "is_correct": False},
            {"id": "D", "label": "4 בתים — גודל מצביע.", "is_correct": False},
        ],
        "hints_json": ["`strlen` אינה כוללת את `'\\0'`, בעוד `strcpy` כן מעתיקה אותו!"],
        "official_solution_md": "התשובה הנכונה היא **A**. תמיד מקצים `strlen(s) + 1` בתים; הקצאה של 8 בתים בלבד גורמת ל-Heap Buffer Overflow.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-06-T2-01",
        "module_id": "CS-06",
        "atomic_unit_id": "CS-06-U2",
        "tier": 2,
        "exercise_type": "c_code",
        "title": "קוד C: בדיקת אנגרמה (Anagram) לשתי מחרוזות אותיות קטנות ב-$O(n)$",
        "prompt_md": (
            "כתוב תוכנית C99 הקולטת שתי מילים (אותיות אנגליות קטנות `a-z`, עד 1000 תווים כל אחת) "
            "ומדפיסה `YES` אם הן אנגרמות זו של זו ו-`NO` אחרת."
        ),
        "hints_json": [
            "השתמש במערך מונים `int freq[26] = {0};` — הגדל עבור המחרוזת הראשונה והקטן עבור השנייה.",
            "אם כל 26 התאים שווים ל-`0` בסיום — המילים אנגרמות!",
        ],
        "official_solution_md": "מערך שכיחויות באורך 26 פותר את הבעיה בזמן $O(|s_1|+|s_2|)$ ובמקום $O(1)$.",
        "grading_rubric": "מערך שכיחויות 26, בדיקת איפוס מלא וטיפול באורכים שונים (100%).",
        "starter_code": (
            "#include <stdio.h>\n#include <string.h>\n\n"
            "int main(void) {\n"
            "    char s1[1005], s2[1005];\n"
            "    if (scanf(\"%1000s %1000s\", s1, s2) != 2) return 0;\n"
            "    /* TODO: print YES if anagrams, else NO */\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n#include <string.h>\n\n"
            "int main(void) {\n"
            "    char s1[1005], s2[1005];\n"
            "    if (scanf(\"%1000s %1000s\", s1, s2) != 2) return 0;\n"
            "    int freq[26] = {0};\n"
            "    for (size_t i = 0; s1[i] != '\\0'; ++i) freq[s1[i] - 'a']++;\n"
            "    for (size_t i = 0; s2[i] != '\\0'; ++i) freq[s2[i] - 'a']--;\n"
            "    for (int i = 0; i < 26; ++i) {\n"
            "        if (freq[i] != 0) {\n"
            "            printf(\"NO\\n\");\n"
            "            return 0;\n"
            "        }\n"
            "    }\n"
            "    printf(\"YES\\n\");\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "listen silent\n", "expected_output": "YES\n", "is_hidden": False},
            {"input": "hello world\n", "expected_output": "NO\n", "is_hidden": False},
            {"input": "aabb bbaa\n", "expected_output": "YES\n", "is_hidden": False},
            {"input": "ab aba\n", "expected_output": "NO\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-06-T3-01",
        "module_id": "CS-06",
        "atomic_unit_id": "CS-06-U3",
        "tier": 3,
        "exercise_type": "c_code",
        "title": "קוד C (רמת מבחן): הקצאה דינמית ב-Heap — שרשור $k$ מחרוזות עם מפריד ושחרור מלא",
        "prompt_md": (
            "כתוב תוכנית C99 הקולטת שלם $k$ ($1 \\le k \\le 100$) ולאחריו $k$ מילים (ללא רווחים). "
            "הקצה דינמית ב-`malloc` מערך מצביעים `char **words` וכן מחרוזת תוצאה יחידה המאחדת את כל המילים עם המפריד `\"-\"`, "
            "הדפס אותה, ושחרר את **כל** הזיכרון הדינמי."
        ),
        "hints_json": [
            "חשב את האורך הכולל: סכום `strlen(words[i])` + `(k - 1)` מפרידים + `1` עבור `'\\0'`.",
            "הקפד לבדוק ש-`malloc` אינו מחזיר `NULL` ולשחרר כל `words[i]` לפני `free(words)`.",
        ],
        "official_solution_md": "חישוב מראש של הגודל המדויק מונע הקצאות מיותרות ומאפשר שחרור נקי ללא דליפות.",
        "grading_rubric": "הקצאה דינמית מדויקת כולל `'\\0'`, שרשור עם `-` ללא תו עודף, ושחרור כל הבלוקים (100%).",
        "starter_code": (
            "#include <stdio.h>\n#include <stdlib.h>\n#include <string.h>\n\n"
            "int main(void) {\n"
            "    int k = 0;\n"
            "    if (scanf(\"%d\", &k) != 1 || k <= 0) return 0;\n"
            "    /* TODO: dynamically read k words, join with '-', print, and free all */\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n#include <stdlib.h>\n#include <string.h>\n\n"
            "int main(void) {\n"
            "    int k = 0;\n"
            "    if (scanf(\"%d\", &k) != 1 || k <= 0) return 0;\n"
            "    char **words = (char **)malloc((size_t)k * sizeof(char *));\n"
            "    if (!words) return 1;\n"
            "    char buf[256];\n"
            "    size_t total_len = 0;\n"
            "    for (int i = 0; i < k; ++i) {\n"
            "        if (scanf(\"%255s\", buf) != 1) return 1;\n"
            "        size_t len = strlen(buf);\n"
            "        words[i] = (char *)malloc(len + 1);\n"
            "        if (!words[i]) return 1;\n"
            "        memcpy(words[i], buf, len + 1);\n"
            "        total_len += len;\n"
            "    }\n"
            "    size_t out_size = total_len + (size_t)(k - 1) + 1;\n"
            "    char *joined = (char *)malloc(out_size);\n"
            "    if (!joined) return 1;\n"
            "    char *dst = joined;\n"
            "    for (int i = 0; i < k; ++i) {\n"
            "        size_t len = strlen(words[i]);\n"
            "        memcpy(dst, words[i], len);\n"
            "        dst += len;\n"
            "        if (i + 1 < k) *dst++ = '-';\n"
            "        free(words[i]);\n"
            "    }\n"
            "    *dst = '\\0';\n"
            "    printf(\"%s\\n\", joined);\n"
            "    free(joined);\n"
            "    free(words);\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "3\ntechnion ee viterbi\n", "expected_output": "technion-ee-viterbi\n", "is_hidden": False},
            {"input": "1\nsolo\n", "expected_output": "solo\n", "is_hidden": False},
            {"input": "4\na bb ccc d\n", "expected_output": "a-bb-ccc-d\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    # =========================================================================
    # CS-07 (existing: T2-01 c_code) -> add T1-01 (MCQ), T3-01 (c_code)
    # =========================================================================
    {
        "id": "EX-CS-07-T1-01",
        "module_id": "CS-07",
        "atomic_unit_id": "CS-07-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: ניתוח סיבוכיות זמן של לולאה כפולה עם הכפלה",
        "prompt_md": (
            "מהי סיבוכיות הזמן של הלולאה הבאה כפונקציה של $n$?\n"
            "```c\nfor (int i = 1; i < n; i *= 2)\n    for (int j = 0; j < n; ++j)\n        sum += 1;\n```"
        ),
        "options_json": [
            {"id": "A", "label": "$O(n \\log n)$ — הלולאה החיצונית רצה $\\lceil \\log_2 n \\rceil$ פעמים והפנימית $n$ פעמים.", "is_correct": True},
            {"id": "B", "label": "$O(n^2)$ — כי יש שתי לולאות מקוננות.", "is_correct": False},
            {"id": "C", "label": "$O(n)$ — כי `i` מוכפל בכל איטרציה.", "is_correct": False},
            {"id": "D", "label": "$O(\\log n)$ — כי הלולאה החיצונית לוגריתמית.", "is_correct": False},
        ],
        "hints_json": ["ספור כמה פעמים אפשר להכפיל 1 ב-2 לפני שמגיעים ל-$n$."],
        "official_solution_md": "התשובה הנכונה היא **A**. `i` מקבל ערכים $1, 2, 4, \\dots, 2^k < n$ (כ-$\\log_2 n$ איטרציות) וכל אחת מבצעת $n$ צעדים, סה\"כ $\\Theta(n \\log n)$.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-07-T3-01",
        "module_id": "CS-07",
        "atomic_unit_id": "CS-07-U3",
        "tier": 3,
        "exercise_type": "c_code",
        "title": "קוד C (רמת מבחן): חיפוש בינארי במערך ממוין מסובב (Rotated Sorted Array)",
        "prompt_md": (
            "מערך ממוין בסדר עולה חד (ללא כפילויות) סובב מעגלית במספר לא ידוע של צעדים (למשל `4 5 6 7 0 1 2`).\n"
            "כתוב תוכנית C99 הקולטת `n target` ולאחר מכן `n` שלמים, ומוצאת את האינדקס של `target` בזמן $O(\\log n)$ "
            "(או מדפיסה `-1` אם אינו קיים)."
        ),
        "hints_json": [
            "בכל חצייה ל-`mid`, לפחות אחד משני החצאים `[lo..mid]` או `[mid..hi]` הוא ממוין רגיל!",
            "בדוק אם `a[lo] <= a[mid]` (חצי שמאל ממוין); אם כן, בדוק אם `target` נמצא בין `a[lo]` ל-`a[mid]`.",
        ],
        "official_solution_md": "זיהוי החצי הממוין בכל איטרציה מאפשר להשליך חצי מהמערך בכל צעד ולקבל סיבוכיות $O(\\log n)$ מובטחת.",
        "grading_rubric": "חיפוש בינארי $O(\\log n)$ תקין במערך מסובב כולל מקרי קצה (לא נמצא, מערך לא מסובב, איבר 1) (100%).",
        "starter_code": (
            "#include <stdio.h>\n\n"
            "int search_rotated(const int *a, int n, int target) {\n"
            "    /* TODO: O(log n) binary search in rotated sorted array */\n"
            "    (void)a; (void)n; (void)target;\n"
            "    return -1;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0, target = 0;\n"
            "    if (scanf(\"%d %d\", &n, &target) != 2) return 0;\n"
            "    int a[1000];\n"
            "    for (int i = 0; i < n; ++i)\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 0;\n"
            "    printf(\"%d\\n\", search_rotated(a, n, target));\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n\n"
            "int search_rotated(const int *a, int n, int target) {\n"
            "    int lo = 0, hi = n - 1;\n"
            "    while (lo <= hi) {\n"
            "        int mid = lo + (hi - lo) / 2;\n"
            "        if (a[mid] == target) return mid;\n"
            "        if (a[lo] <= a[mid]) {\n"
            "            if (a[lo] <= target && target < a[mid]) hi = mid - 1;\n"
            "            else lo = mid + 1;\n"
            "        } else {\n"
            "            if (a[mid] < target && target <= a[hi]) lo = mid + 1;\n"
            "            else hi = mid - 1;\n"
            "        }\n"
            "    }\n"
            "    return -1;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0, target = 0;\n"
            "    if (scanf(\"%d %d\", &n, &target) != 2) return 0;\n"
            "    int a[1000];\n"
            "    for (int i = 0; i < n; ++i)\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 0;\n"
            "    printf(\"%d\\n\", search_rotated(a, n, target));\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "7 0\n4 5 6 7 0 1 2\n", "expected_output": "4\n", "is_hidden": False},
            {"input": "7 3\n4 5 6 7 0 1 2\n", "expected_output": "-1\n", "is_hidden": False},
            {"input": "5 5\n1 2 3 4 5\n", "expected_output": "4\n", "is_hidden": False},
            {"input": "1 7\n7\n", "expected_output": "0\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    # =========================================================================
    # CS-08 -> T1 (MCQ), T2 (c_code), T3 (c_code)
    # =========================================================================
    {
        "id": "EX-CS-08-T1-01",
        "module_id": "CS-08",
        "atomic_unit_id": "CS-08-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: תנאי עצירה ועומק מחסנית ברקורסיה",
        "prompt_md": "מהו מספר הקריאות הרקורסיביות ועומק המחסנית המרבי של פיבונאצ'י נאיבי `fib(n) = fib(n-1) + fib(n-2)`?",
        "options_json": [
            {"id": "A", "label": "זמן מעריכי $O(2^n)$ (ליתר דיוק $\\Theta(\\varphi^n)$), אך עומק מחסנית ליניארי $O(n)$.", "is_correct": True},
            {"id": "B", "label": "זמן $O(n)$ ועומק מחסנית $O(n)$.", "is_correct": False},
            {"id": "C", "label": "זמן מעריכי $O(2^n)$ וגם עומק מחסנית מעריכי $O(2^n)$.", "is_correct": False},
            {"id": "D", "label": "זמן $O(n^2)$ ועומק מחסנית $O(\\log n)$.", "is_correct": False},
        ],
        "hints_json": ["זכור: מחסנית הקריאות מחזיקה בכל רגע רק **מסלול אחד** מהשורש לעלה בעץ הרקורסיה!"],
        "official_solution_md": "התשובה הנכונה היא **A**. עץ הקריאות מכיל $\\Theta(\\varphi^n)$ צמתים (חישובים כפולים), אך גובה העץ הוא $n$ ולכן סיבוכיות המקום במחסנית היא $O(n)$.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-08-T2-01",
        "module_id": "CS-08",
        "atomic_unit_id": "CS-08-U2",
        "tier": 2,
        "exercise_type": "c_code",
        "title": "קוד C: ספירת דרכים לטפס $n$ מדרגות (1 או 2 צעדים) עם Memoization רקורסיבי",
        "prompt_md": (
            "כתוב פונקציה רקורסיבית עם מערך זיכרון (Memoization) המחשבת בכמה דרכים ניתן לעלות $n$ מדרגות "
            "($0 \\le n \\le 50$) כאשר בכל צעד ניתן לעלות מדרגה 1 או 2 מדרגות."
        ),
        "hints_json": [
            "תנאי בסיס: `ways(0) = 1`, `ways(1) = 1`; אחרת `ways(n) = ways(n-1) + ways(n-2)`.",
            "שמור תוצאות ב-`long long memo[55]` (מאותחל ל-`-1`) כדי להימנע מזמן מעריכי!",
        ],
        "official_solution_md": "Memoization מוריד את הסיבוכיות מ-$O(2^n)$ ל-$O(n)$ ומאפשר חישוב מידי גם עבור $n=50$.",
        "grading_rubric": "רקורסיה + Memoization ב-long long, טיפול ב-n=0,1,50 ללא timeout (100%).",
        "starter_code": (
            "#include <stdio.h>\n\n"
            "long long climb(int n, long long *memo) {\n"
            "    /* TODO: recursive solution with memoization */\n"
            "    (void)n; (void)memo;\n"
            "    return 0;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 0;\n"
            "    long long memo[55];\n"
            "    for (int i = 0; i < 55; ++i) memo[i] = -1;\n"
            "    printf(\"%lld\\n\", climb(n, memo));\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n\n"
            "long long climb(int n, long long *memo) {\n"
            "    if (n <= 1) return 1;\n"
            "    if (memo[n] != -1) return memo[n];\n"
            "    memo[n] = climb(n - 1, memo) + climb(n - 2, memo);\n"
            "    return memo[n];\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 0;\n"
            "    long long memo[55];\n"
            "    for (int i = 0; i < 55; ++i) memo[i] = -1;\n"
            "    printf(\"%lld\\n\", climb(n, memo));\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "5\n", "expected_output": "8\n", "is_hidden": False},
            {"input": "0\n", "expected_output": "1\n", "is_hidden": False},
            {"input": "45\n", "expected_output": "1836311903\n", "is_hidden": False},
            {"input": "50\n", "expected_output": "20365011074\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-08-T3-01",
        "module_id": "CS-08",
        "atomic_unit_id": "CS-08-U3",
        "tier": 3,
        "exercise_type": "c_code",
        "title": "קוד C (רמת מבחן): בדיקת פלינדרום רקורסיבית על מחרוזת (התעלמות מרווחים ורישיות)",
        "prompt_md": (
            "כתוב פונקציה רקורסיבית `int is_pal_rec(const char *s, int l, int r)` הבודקת האם מחרוזת נתונה "
            "(שורה שלמה עד 500 תווים) היא פלינדרום תוך התעלמות מתווים שאינם אלפאנומריים ומהבדלי אות גדולה/קטנה. "
            "הדפס `YES` או `NO`."
        ),
        "hints_json": [
            "השתמש ב-`<ctype.h>`: `isalnum((unsigned char)s[l])` ו-`tolower((unsigned char)s[l])`.",
            "אם `l >= r` החזר `1`; אם `s[l]` לא אלפאנומרי החזר `is_pal_rec(s, l+1, r)` ובדומה ל-`r`.",
        ],
        "official_solution_md": "דילוג רקורסיבי משני הקצוות עם `isalnum` ו-`tolower` מטפל בכל סימני הפיסוק וההבדלים בין אותיות גדולות וקטנות.",
        "grading_rubric": "רקורסיה תקינה על שני מצביעי קצה, טיפול בפיסוק/רישיות ומקרה קצה ריק (100%).",
        "starter_code": (
            "#include <stdio.h>\n#include <string.h>\n#include <ctype.h>\n\n"
            "int is_pal_rec(const char *s, int l, int r) {\n"
            "    /* TODO */\n"
            "    (void)s; (void)l; (void)r;\n"
            "    return 0;\n"
            "}\n\n"
            "int main(void) {\n"
            "    char line[512];\n"
            "    if (!fgets(line, sizeof(line), stdin)) return 0;\n"
            "    int len = (int)strlen(line);\n"
            "    printf(\"%s\\n\", is_pal_rec(line, 0, len - 1) ? \"YES\" : \"NO\");\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n#include <string.h>\n#include <ctype.h>\n\n"
            "int is_pal_rec(const char *s, int l, int r) {\n"
            "    if (l >= r) return 1;\n"
            "    if (!isalnum((unsigned char)s[l])) return is_pal_rec(s, l + 1, r);\n"
            "    if (!isalnum((unsigned char)s[r])) return is_pal_rec(s, l, r - 1);\n"
            "    if (tolower((unsigned char)s[l]) != tolower((unsigned char)s[r])) return 0;\n"
            "    return is_pal_rec(s, l + 1, r - 1);\n"
            "}\n\n"
            "int main(void) {\n"
            "    char line[512];\n"
            "    if (!fgets(line, sizeof(line), stdin)) return 0;\n"
            "    int len = (int)strlen(line);\n"
            "    printf(\"%s\\n\", is_pal_rec(line, 0, len - 1) ? \"YES\" : \"NO\");\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "A man, a plan, a canal: Panama!\n", "expected_output": "YES\n", "is_hidden": False},
            {"input": "Technion EE\n", "expected_output": "NO\n", "is_hidden": False},
            {"input": "RaceCar\n", "expected_output": "YES\n", "is_hidden": False},
            {"input": "   !!!\n", "expected_output": "YES\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    # =========================================================================
    # CS-09 -> T1 (MCQ), T2 (c_code), T3 (c_code)
    # =========================================================================
    {
        "id": "EX-CS-09-T1-01",
        "module_id": "CS-09",
        "atomic_unit_id": "CS-09-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: השוואת Merge Sort מול Quick Sort במקרה הגרוע ובמקום",
        "prompt_md": "איזו מהטענות הבאות **נכונה** לגבי Merge Sort ו-Quick Sort (עם בחירת pivot קבועה של האיבר האחרון)?",
        "options_json": [
            {"id": "A", "label": "Merge Sort מבטיח $O(n\\log n)$ גם במקרה הגרוע (ודורש $O(n)$ מקום עזר), בעוד Quick Sort עלול להידרדר ל-$O(n^2)$ על מערך ממוין.", "is_correct": True},
            {"id": "B", "label": "Merge Sort פועל במקום ב-$O(1)$ מקום עזר ו-Quick Sort יציב תמיד.", "is_correct": False},
            {"id": "C", "label": "שניהם פועלים ב-$O(n\\log n)$ מובטח במקרה הגרוע.", "is_correct": False},
            {"id": "D", "label": "Quick Sort איטי יותר מ-Insertion Sort בממוצע.", "is_correct": False},
        ],
        "hints_json": ["בדוק מה קורה בעץ החלוקה של Quick Sort כאשר ה-pivot הוא תמיד המקסימום או המינימום."],
        "official_solution_md": "התשובה הנכונה היא **A**. Merge Sort יציב ומובטח $O(n\\log n)$ במקרה הגרוע עם $O(n)$ מקום עזר, ואילו Quick Sort מהיר מאוד בממוצע ובמקום ($O(\\log n)$ מחסנית) אך מגיע ל-$O(n^2)$ במערך ממוין עם pivot קבוע.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-09-T2-01",
        "module_id": "CS-09",
        "atomic_unit_id": "CS-09-U2",
        "tier": 2,
        "exercise_type": "c_code",
        "title": "קוד C: מימוש Merge Sort מלא על מערך שלמים",
        "prompt_md": (
            "ממש את אלגוריתם **Merge Sort** בשפת C99 (עם הקצאה דינמית של מערך העזר `tmp` ושחרורו). "
            "קלוט $n$ ($1 \\le n \\le 10000$) ולאחריו $n$ שלמים, מיין בסדר עולה והדפס."
        ),
        "hints_json": [
            "הקצה `int *tmp = malloc(n * sizeof(int))` פעם אחת ב-`main` והעבר אותו ל-`merge_sort`.",
            "מזג את `[l..mid]` ואת `[mid+1..r]` לתוך `tmp` והעתק חזרה.",
        ],
        "official_solution_md": "הקצאת מערך עזר יחיד לכל אורך הריצה מונעת קריאות `malloc`/`free` חוזרות בעומק הרקורסיה ומבטיחה $O(n\\log n)$ נקי.",
        "grading_rubric": "מימוש מיון מיזוג תקין, טיפול בכפילויות ובמספרים שליליים, שחרור זיכרון (100%).",
        "starter_code": (
            "#include <stdio.h>\n#include <stdlib.h>\n\n"
            "void merge_sort(int *a, int *tmp, int l, int r) {\n"
            "    /* TODO */\n"
            "    (void)a; (void)tmp; (void)l; (void)r;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1 || n <= 0) return 0;\n"
            "    int *a = (int *)malloc((size_t)n * sizeof(int));\n"
            "    int *tmp = (int *)malloc((size_t)n * sizeof(int));\n"
            "    if (!a || !tmp) return 1;\n"
            "    for (int i = 0; i < n; ++i)\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 1;\n"
            "    merge_sort(a, tmp, 0, n - 1);\n"
            "    for (int i = 0; i < n; ++i)\n"
            "        printf(\"%d%s\", a[i], (i + 1 == n) ? \"\\n\" : \" \");\n"
            "    free(tmp);\n"
            "    free(a);\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n#include <stdlib.h>\n\n"
            "void merge_sort(int *a, int *tmp, int l, int r) {\n"
            "    if (l >= r) return;\n"
            "    int mid = l + (r - l) / 2;\n"
            "    merge_sort(a, tmp, l, mid);\n"
            "    merge_sort(a, tmp, mid + 1, r);\n"
            "    int i = l, j = mid + 1, k = l;\n"
            "    while (i <= mid && j <= r) {\n"
            "        if (a[i] <= a[j]) tmp[k++] = a[i++];\n"
            "        else tmp[k++] = a[j++];\n"
            "    }\n"
            "    while (i <= mid) tmp[k++] = a[i++];\n"
            "    while (j <= r) tmp[k++] = a[j++];\n"
            "    for (int idx = l; idx <= r; ++idx) a[idx] = tmp[idx];\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1 || n <= 0) return 0;\n"
            "    int *a = (int *)malloc((size_t)n * sizeof(int));\n"
            "    int *tmp = (int *)malloc((size_t)n * sizeof(int));\n"
            "    if (!a || !tmp) return 1;\n"
            "    for (int i = 0; i < n; ++i)\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 1;\n"
            "    merge_sort(a, tmp, 0, n - 1);\n"
            "    for (int i = 0; i < n; ++i)\n"
            "        printf(\"%d%s\", a[i], (i + 1 == n) ? \"\\n\" : \" \");\n"
            "    free(tmp);\n"
            "    free(a);\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "6\n5 -1 3 3 0 -4\n", "expected_output": "-4 -1 0 3 3 5\n", "is_hidden": False},
            {"input": "1\n7\n", "expected_output": "7\n", "is_hidden": False},
            {"input": "5\n5 4 3 2 1\n", "expected_output": "1 2 3 4 5\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-09-T3-01",
        "module_id": "CS-09",
        "atomic_unit_id": "CS-09-U3",
        "tier": 3,
        "exercise_type": "c_code",
        "title": "קוד C (רמת מבחן): ספירת היפוכים (Inversions) במערך ב-$O(n \\log n)$",
        "prompt_md": (
            "זוג אינדקסים $(i, j)$ נקרא **היפוך** אם $i < j$ וגם $a[i] > a[j]$.\n"
            "כתוב תוכנית C99 המרחיבה את Merge Sort לספירת מספר ההיפוכים הכולל במערך בזמן $O(n \\log n)$."
        ),
        "hints_json": [
            "בעת המיזוג, בכל פעם ש-`a[j] < a[i]` (לוקחים איבר מהחצי הימני), הוא קטן מכל האיברים שנותרו בחצי השמאלי (`mid - i + 1` היפוכים!).",
            "השתמש ב-`long long` עבור מונה ההיפוכים (עד $n(n-1)/2$).",
        ],
        "official_solution_md": "הרחבת שלב המיזוג של Merge Sort מוסיפה `mid - i + 1` לכל שליפה מהחצי הימני וסופרת את כל ההיפוכים ב-$O(n\\log n)$.",
        "grading_rubric": "ספירה נכונה של `mid - i + 1` במיזוג, שימוש ב-`long long` וטיפול במערך ממוין והפוך (100%).",
        "starter_code": (
            "#include <stdio.h>\n#include <stdlib.h>\n\n"
            "long long count_inversions(int *a, int *tmp, int l, int r) {\n"
            "    /* TODO */\n"
            "    (void)a; (void)tmp; (void)l; (void)r;\n"
            "    return 0;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1 || n <= 0) return 0;\n"
            "    int *a = (int *)malloc((size_t)n * sizeof(int));\n"
            "    int *tmp = (int *)malloc((size_t)n * sizeof(int));\n"
            "    if (!a || !tmp) return 1;\n"
            "    for (int i = 0; i < n; ++i)\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 1;\n"
            "    printf(\"%lld\\n\", count_inversions(a, tmp, 0, n - 1));\n"
            "    free(tmp);\n"
            "    free(a);\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n#include <stdlib.h>\n\n"
            "long long count_inversions(int *a, int *tmp, int l, int r) {\n"
            "    if (l >= r) return 0;\n"
            "    int mid = l + (r - l) / 2;\n"
            "    long long inv = count_inversions(a, tmp, l, mid) + count_inversions(a, tmp, mid + 1, r);\n"
            "    int i = l, j = mid + 1, k = l;\n"
            "    while (i <= mid && j <= r) {\n"
            "        if (a[i] <= a[j]) {\n"
            "            tmp[k++] = a[i++];\n"
            "        } else {\n"
            "            tmp[k++] = a[j++];\n"
            "            inv += (long long)(mid - i + 1);\n"
            "        }\n"
            "    }\n"
            "    while (i <= mid) tmp[k++] = a[i++];\n"
            "    while (j <= r) tmp[k++] = a[j++];\n"
            "    for (int idx = l; idx <= r; ++idx) a[idx] = tmp[idx];\n"
            "    return inv;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1 || n <= 0) return 0;\n"
            "    int *a = (int *)malloc((size_t)n * sizeof(int));\n"
            "    int *tmp = (int *)malloc((size_t)n * sizeof(int));\n"
            "    if (!a || !tmp) return 1;\n"
            "    for (int i = 0; i < n; ++i)\n"
            "        if (scanf(\"%d\", &a[i]) != 1) return 1;\n"
            "    printf(\"%lld\\n\", count_inversions(a, tmp, 0, n - 1));\n"
            "    free(tmp);\n"
            "    free(a);\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "4\n2 4 1 3\n", "expected_output": "3\n", "is_hidden": False},
            {"input": "5\n5 4 3 2 1\n", "expected_output": "10\n", "is_hidden": False},
            {"input": "4\n1 2 3 4\n", "expected_output": "0\n", "is_hidden": False},
            {"input": "4\n2 2 1 1\n", "expected_output": "4\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    # =========================================================================
    # CS-10 (existing: T3-01 c_code) -> add T1-01 (MCQ), T2-01 (c_code)
    # =========================================================================
    {
        "id": "EX-CS-10-T1-01",
        "module_id": "CS-10",
        "atomic_unit_id": "CS-10-U1",
        "tier": 1,
        "exercise_type": "multiple_choice",
        "title": "חימום: עקרון Choose → Explore → Unchoose ב-Backtracking",
        "prompt_md": "מדוע בבעיות Backtracking (כגון מבוך או N-Queens) חובה לבצע **Unchoose** (שחזור מצב) מיד לאחר חזרת הקריאה הרקורסיבית?",
        "options_json": [
            {"id": "A", "label": "כדי שבחירות של ענף אחד בעץ החיפוש לא יזהמו את המצב המשותף עבור הענפים האחים.", "is_correct": True},
            {"id": "B", "label": "כדי לשחרר זיכרון מה-Heap.", "is_correct": False},
            {"id": "C", "label": "כי ב-C אי אפשר להעביר מערכים לפונקציה רקורסיבית.", "is_correct": False},
            {"id": "D", "label": "כדי להפוך את הסיבוכיות לפולינומית $O(n^2)$.", "is_correct": False},
        ],
        "hints_json": ["חשוב על מערך `visited[][]` משותף במעבר על שני מסלולים שונים במבוך."],
        "official_solution_md": "התשובה הנכונה היא **A**. מאחר שמשתנה המצב (לוח / מערך `used`) מועבר כמצביע משותף, יש לבטל את הסימון בחזרה מהרקורסיה כדי לבחון חלופות נקיות.",
        "grading_rubric": "בחירה מדויקת של A (100 נק').",
        "is_gap_filler": False,
    },
    {
        "id": "EX-CS-10-T2-01",
        "module_id": "CS-10",
        "atomic_unit_id": "CS-10-U2",
        "tier": 2,
        "exercise_type": "c_code",
        "title": "קוד C: בעיית N-Queens — ספירת כל הפתרונות החוקיים ב-Backtracking",
        "prompt_md": (
            "כתוב תוכנית C99 הקולטת שלם $N$ ($1 \\le N \\le 12$) ומדפיסה את מספר הדרכים להציב $N$ מלכות "
            "על לוח שחמט $N \\times N$ כך שאף שתי מלכות אינן מאיימות זו על זו (שורה, עמודה ואלכסונים)."
        ),
        "hints_json": [
            "הצב מלכה אחת בכל שורה `row = 0..N-1` והחזק 3 מערכים בוליאניים: `col[c]`, `diag1[row + c]`, `diag2[row - c + N]`.",
            "הקפד על Choose → Recurse → Unchoose!",
        ],
        "official_solution_md": "מעקב $O(1)$ אחר עמודות ושני האלכסונים הופך את ה-Backtracking למהיר ביותר (גם עבור $N=12$).",
        "grading_rubric": "בדיקת עמודות ואלכסונים ב-$O(1)$, שחזור מצב (Unchoose) וספירה מדויקת (100%).",
        "starter_code": (
            "#include <stdio.h>\n\n"
            "int solve_queens(int row, int n, int *col, int *d1, int *d2) {\n"
            "    /* TODO */\n"
            "    (void)row; (void)n; (void)col; (void)d1; (void)d2;\n"
            "    return 0;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 0;\n"
            "    int col[15] = {0}, d1[30] = {0}, d2[30] = {0};\n"
            "    printf(\"%d\\n\", solve_queens(0, n, col, d1, d2));\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n\n"
            "int solve_queens(int row, int n, int *col, int *d1, int *d2) {\n"
            "    if (row == n) return 1;\n"
            "    int ways = 0;\n"
            "    for (int c = 0; c < n; ++c) {\n"
            "        if (!col[c] && !d1[row + c] && !d2[row - c + n]) {\n"
            "            col[c] = d1[row + c] = d2[row - c + n] = 1;\n"
            "            ways += solve_queens(row + 1, n, col, d1, d2);\n"
            "            col[c] = d1[row + c] = d2[row - c + n] = 0;\n"
            "        }\n"
            "    }\n"
            "    return ways;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 0;\n"
            "    int col[15] = {0}, d1[30] = {0}, d2[30] = {0};\n"
            "    printf(\"%d\\n\", solve_queens(0, n, col, d1, d2));\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "4\n", "expected_output": "2\n", "is_hidden": False},
            {"input": "8\n", "expected_output": "92\n", "is_hidden": False},
            {"input": "3\n", "expected_output": "0\n", "is_hidden": False},
            {"input": "1\n", "expected_output": "1\n", "is_hidden": True},
        ],
        "is_gap_filler": False,
    },
    # =========================================================================
    # CS-11 [GAP FILLER] (existing: T2-01 c_code) -> add T1-01 (c_code), T3-01 (c_code)
    # =========================================================================
    {
        "id": "EX-CS-11-T1-01",
        "module_id": "CS-11",
        "atomic_unit_id": "CS-11-U1",
        "tier": 1,
        "exercise_type": "c_code",
        "title": "[השלמת פער] קוד C: מבנים (`struct`), `typedef` ומצביע למבנה (`->`) לחישוב מרחק אוקלידי",
        "prompt_md": (
            "הגדר `typedef struct { double x; double y; } Point;` וממש פונקציה "
            "`double dist(const Point *a, const Point *b)` המחשבת מרחק אוקלידי בין שתי נקודות תוך שימוש באופרטור `->` וב-`sqrt` מ-`<math.h>`. "
            "קלוט `x1 y1 x2 y2` והדפס את המרחק בדיוק של 2 ספרות אחרי הנקודה."
        ),
        "hints_json": [
            "חשב `double dx = a->x - b->x; double dy = a->y - b->y;` והחזר `sqrt(dx*dx + dy*dy)`.",
            "הדפס עם `printf(\"%.2f\\n\", dist(&p1, &p2));`.",
        ],
        "official_solution_md": "העברת `const Point *` מונעת העתקה מיותרת של המבנה ושומרת על תאימות ל-C99 ו-`-lm`.",
        "grading_rubric": "הגדרת typedef struct, גישה באמצעות `->` ושימוש ב-`sqrt` (100%).",
        "starter_code": (
            "#include <stdio.h>\n#include <math.h>\n\n"
            "typedef struct {\n"
            "    double x;\n"
            "    double y;\n"
            "} Point;\n\n"
            "double dist(const Point *a, const Point *b) {\n"
            "    /* TODO: use -> and sqrt */\n"
            "    (void)a; (void)b;\n"
            "    return 0.0;\n"
            "}\n\n"
            "int main(void) {\n"
            "    Point p1, p2;\n"
            "    if (scanf(\"%lf %lf %lf %lf\", &p1.x, &p1.y, &p2.x, &p2.y) != 4) return 0;\n"
            "    printf(\"%.2f\\n\", dist(&p1, &p2));\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n#include <math.h>\n\n"
            "typedef struct {\n"
            "    double x;\n"
            "    double y;\n"
            "} Point;\n\n"
            "double dist(const Point *a, const Point *b) {\n"
            "    double dx = a->x - b->x;\n"
            "    double dy = a->y - b->y;\n"
            "    return sqrt(dx * dx + dy * dy);\n"
            "}\n\n"
            "int main(void) {\n"
            "    Point p1, p2;\n"
            "    if (scanf(\"%lf %lf %lf %lf\", &p1.x, &p1.y, &p2.x, &p2.y) != 4) return 0;\n"
            "    printf(\"%.2f\\n\", dist(&p1, &p2));\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "0 0 3 4\n", "expected_output": "5.00\n", "is_hidden": False},
            {"input": "1.5 2.5 1.5 2.5\n", "expected_output": "0.00\n", "is_hidden": False},
            {"input": "-1 -1 2 3\n", "expected_output": "5.00\n", "is_hidden": True},
        ],
        "is_gap_filler": True,
    },
    {
        "id": "EX-CS-11-T3-01",
        "module_id": "CS-11",
        "atomic_unit_id": "CS-11-U3",
        "tier": 3,
        "exercise_type": "c_code",
        "title": "[השלמת פער] קוד C (רמת מבחן): היפוך רשימה מקושרת במקום + הסרת איברים שליליים ללא דליפות",
        "prompt_md": (
            "קלוט שלם $n$ ולאחריו $n$ שלמים, בנה מהם רשימה מקושרת חד-כיוונית בסדר הקלט.\n"
            "1. הסר מהרשימה את כל הצמתים שערכם **שלילי** תוך שחרור הזיכרון שלהם ב-`free`.\n"
            "2. הפוך את סדר הרשימה הנותרת **במקום** (שינוי מצביעי `next` בלבד).\n"
            "3. הדפס את ערכי הרשימה מופרדים ברווח (או `EMPTY` אם הרשימה ריקה) ושחרר את כל הצמתים."
        ),
        "hints_json": [
            "להסרה נקייה (גם מהראש!) השתמש ב-`Node **curr = &head;` או ב-Dummy Head.",
            "להיפוך במקום החזק 3 מצביעים: `prev = NULL`, `cur = head`, `next = cur->next`.",
        ],
        "official_solution_md": "שילוב הסרה מותנית עם `free` מיידי והיפוך איטרטיבי ב-3 מצביעים הוא שאלת קלאסיקה בטכניון ב-CS ובהכנה למבני נתונים.",
        "grading_rubric": "בניית רשימה בסדר קלט, מחיקת שליליים כולל ראש הרשימה ללא דליפות, היפוך במקום וטיפול ב-EMPTY (100%).",
        "starter_code": (
            "#include <stdio.h>\n#include <stdlib.h>\n\n"
            "typedef struct Node {\n"
            "    int val;\n"
            "    struct Node *next;\n"
            "} Node;\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 0;\n"
            "    /* TODO: build list, remove negatives (free them), reverse in-place, print or EMPTY, free all */\n"
            "    return 0;\n"
            "}\n"
        ),
        "reference_solution": (
            "#include <stdio.h>\n#include <stdlib.h>\n\n"
            "typedef struct Node {\n"
            "    int val;\n"
            "    struct Node *next;\n"
            "} Node;\n\n"
            "static Node *remove_negatives(Node *head) {\n"
            "    Node **pp = &head;\n"
            "    while (*pp) {\n"
            "        if ((*pp)->val < 0) {\n"
            "            Node *dead = *pp;\n"
            "            *pp = dead->next;\n"
            "            free(dead);\n"
            "        } else {\n"
            "            pp = &((*pp)->next);\n"
            "        }\n"
            "    }\n"
            "    return head;\n"
            "}\n\n"
            "static Node *reverse_list(Node *head) {\n"
            "    Node *prev = NULL;\n"
            "    while (head) {\n"
            "        Node *nxt = head->next;\n"
            "        head->next = prev;\n"
            "        prev = head;\n"
            "        head = nxt;\n"
            "    }\n"
            "    return prev;\n"
            "}\n\n"
            "int main(void) {\n"
            "    int n = 0;\n"
            "    if (scanf(\"%d\", &n) != 1) return 0;\n"
            "    Node *head = NULL, *tail = NULL;\n"
            "    for (int i = 0; i < n; ++i) {\n"
            "        int v = 0;\n"
            "        if (scanf(\"%d\", &v) != 1) break;\n"
            "        Node *node = (Node *)malloc(sizeof(Node));\n"
            "        if (!node) return 1;\n"
            "        node->val = v;\n"
            "        node->next = NULL;\n"
            "        if (!head) head = tail = node;\n"
            "        else { tail->next = node; tail = node; }\n"
            "    }\n"
            "    head = remove_negatives(head);\n"
            "    head = reverse_list(head);\n"
            "    if (!head) {\n"
            "        printf(\"EMPTY\\n\");\n"
            "    } else {\n"
            "        for (Node *p = head; p != NULL; p = p->next) {\n"
            "            printf(\"%d%s\", p->val, p->next ? \" \" : \"\\n\");\n"
            "        }\n"
            "    }\n"
            "    while (head) {\n"
            "        Node *nxt = head->next;\n"
            "        free(head);\n"
            "        head = nxt;\n"
            "    }\n"
            "    return 0;\n"
            "}\n"
        ),
        "test_cases_json": [
            {"input": "5\n-2 4 -1 0 7\n", "expected_output": "7 0 4\n", "is_hidden": False},
            {"input": "3\n-5 -1 -9\n", "expected_output": "EMPTY\n", "is_hidden": False},
            {"input": "4\n1 2 3 4\n", "expected_output": "4 3 2 1\n", "is_hidden": False},
            {"input": "0\n", "expected_output": "EMPTY\n", "is_hidden": True},
        ],
        "is_gap_filler": True,
    },
]
