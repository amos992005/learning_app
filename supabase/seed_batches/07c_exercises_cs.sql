-- ============================================================================
-- Technion EE Prep OS — Idempotent Curriculum Seed (ee_* tables ONLY)
-- Strictly UPSERT (ON CONFLICT DO UPDATE / DO NOTHING). Zero destructive SQL.
-- ============================================================================

-- Seed: ee_exercises (33 CS-01..11)
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-01-T1-01', 'CS-01', 'CS-01-U1', 1, 'multiple_choice', 'חימום: חילוק שלמים והמרת טיפוסים (Casting) בשפת C99', 'מה יודפס בקטע הקוד הבא בשפת C99?
```c
int a = 7, b = 2;
double r1 = a / b;
double r2 = (double)a / b;
printf("%.1f %.1f\n", r1, r2);
```', '[{"id":"A","label":"`3.0 3.5` — כי `a / b` הוא חילוק שלמים (`3`) המומר ל-`double` רק לאחר החישוב.","is_correct":true},{"id":"B","label":"`3.5 3.5` — כי המשתנה `r1` הוא מטיפוס `double`.","is_correct":false},{"id":"C","label":"`3.0 3.0` — כי `b` הוא `int`.","is_correct":false},{"id":"D","label":"שגיאת קומפילציה בגלל חוסר התאמת טיפוסים.","is_correct":false}]'::jsonb, '["בשפת C סוג הפעולה נקבע לפי טיפוסי האופרנדים משמאל ומימין ל-`/`, ולא לפי טיפוס משתנה היעד."]'::jsonb, 'התשובה הנכונה היא **A**. ב-`a / b` שני האופרנדים `int` ולכן מתבצע חילוק שלמים (`3`), ורק בהשמה הוא הופך ל-`3.0`. ב-`(double)a / b` מתבצע קידום אוטומטי של `b` ל-`double` ומתקבל `3.5`.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-01-T2-01', 'CS-01', 'CS-01-U2', 2, 'c_code', 'קוד C: המרת שניות לפורמט HH:MM:SS באמצעות חילוק ושארית', 'כתוב תוכנית C99 הקולטת מספר שלם לא-שלילי `total` (מספר שניות) ומדפיסה אותו בפורמט `HH:MM:SS` עם ריפוד אפסים (למשל `01:01:05`).', NULL, '["חשב `hours = total / 3600`, `mins = (total % 3600) / 60`, `secs = total % 60`.","השתמש ב-`printf(\"%02d:%02d:%02d\\n\", hours, mins, secs);`."]'::jsonb, 'שימוש ב-`/` ו-`%` ב-`3600` ו-`60`, והדפסה עם פורמט `%02d`.', 'קליטה תקינה, חישוב מדויק של שעות/דקות/שניות ופורמט ריפוד אפסים (100%).', '#include <stdio.h>

int main(void) {
    int total = 0;
    if (scanf("%d", &total) != 1) return 0;
    /* TODO: compute hours, mins, secs and print HH:MM:SS */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    int total = 0;
    if (scanf("%d", &total) != 1) return 0;
    int hours = total / 3600;
    int mins = (total % 3600) / 60;
    int secs = total % 60;
    printf("%02d:%02d:%02d\n", hours, mins, secs);
    return 0;
}
', '[{"input":"3665\n","expected_output":"01:01:05\n","is_hidden":false},{"input":"0\n","expected_output":"00:00:00\n","is_hidden":false},{"input":"59\n","expected_output":"00:00:59\n","is_hidden":false},{"input":"86399\n","expected_output":"23:59:59\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-01-T3-01', 'CS-01', 'CS-01-U3', 3, 'c_code', 'קוד C (רמת מבחן): המרת מספר עשרוני לייצוג בינארי (8 ביטים משלים ל-2)', 'כתוב תוכנית C99 הקולטת שלם `x` בתחום $[-128, 127]$ ומדפיסה את הייצוג הבינארי המדויק שלו ב-8 סיביות (שיטת המשלים ל-2 — Two''s Complement), מהסיבית המשמעותית (MSB) לפחות משמעותית (LSB).', NULL, '["המר את `x` ל-`unsigned char u = (unsigned char)x;` כדי להימנע מהזזת סיביות על מספר שלילי (UB).","בלולאה מ-`i = 7` עד `0`, הדפס `(u >> i) & 1U`."]'::jsonb, 'המרה ל-`unsigned char` משמרת את דפוס 8 הביטים בשיטת משלים ל-2 באופן מוגדר היטב בתקן C99.', 'המרה בטוחה ל-unsigned, לולאת 8 ביטים מ-MSB ל-LSB וטיפול במספרים שליליים (-1, -128) (100%).', '#include <stdio.h>

int main(void) {
    int x = 0;
    if (scanf("%d", &x) != 1) return 0;
    /* TODO: print 8-bit two''s complement representation */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    int x = 0;
    if (scanf("%d", &x) != 1) return 0;
    unsigned char u = (unsigned char)x;
    for (int i = 7; i >= 0; --i) {
        putchar(((u >> i) & 1U) ? ''1'' : ''0'');
    }
    putchar(''\n'');
    return 0;
}
', '[{"input":"5\n","expected_output":"00000101\n","is_hidden":false},{"input":"-1\n","expected_output":"11111111\n","is_hidden":false},{"input":"-128\n","expected_output":"10000000\n","is_hidden":false},{"input":"0\n","expected_output":"00000000\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-02-T1-01', 'CS-02', 'CS-02-U3', 1, 'c_code', 'קוד C: אלגוריתם אוקלידס לחישוב GCD', 'ממש תוכנית ב-C הקולטת שני מספרים שלמים חיוביים `a` ו-`b` ומדפיסה את המחלק המשותף הגדול ביותר `gcd(a, b)` באמצעות **אלגוריתם אוקלידס** (בזמן $O(\log(\min(a,b)))$).

**קלט:** שני שלמים חיוביים מופרדים ברווח.
**פלט:** מספר שלם יחיד וירידת שורה.', NULL, '["כל עוד `b != 0`, בצע `int r = a % b; a = b; b = r;`.","כאשר `b == 0`, התשובה נמצאת במשתנה `a`."]'::jsonb, 'האלגוריתם מחליף בכל צעד `(a, b)` ב-`(b, a % b)` עד ש-`b == 0`, ומחזיר `a` בסיבוכיות $O(\log(\min(a,b)))$.', 'קומפילציה נקייה תחת `-Wall -Werror`, מעבר כל מקרי הבדיקה כולל קלטים גדולים ($10^9$).', '#include <stdio.h>

int gcd(int a, int b) {
    // TODO: implement Euclid''s algorithm
    return 0;
}

int main(void) {
    int a, b;
    if (scanf("%d %d", &a, &b) != 2) return 1;
    printf("%d\n", gcd(a, b));
    return 0;
}
', '#include <stdio.h>

int gcd(int a, int b) {
    while (b != 0) {
        int r = a % b;
        a = b;
        b = r;
    }
    return a;
}

int main(void) {
    int a, b;
    if (scanf("%d %d", &a, &b) != 2) return 1;
    printf("%d\n", gcd(a, b));
    return 0;
}
', '[{"input":"48 18\n","expected_output":"6\n","is_hidden":false},{"input":"17 13\n","expected_output":"1\n","is_hidden":false},{"input":"100 100\n","expected_output":"100\n","is_hidden":false},{"input":"1071 462\n","expected_output":"21\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-02-T2-01', 'CS-02', 'CS-02-U2', 2, 'c_code', 'קוד C: בדיקת מספר פלינדרום ללא מערכים (לולאה + היפוך ספרות)', 'כתוב תוכנית C99 הקולטת שלם `n` ומדפיסה `YES` אם הוא פלינדרום (נקרא זהה משמאל לימין ומימין לשמאל) ו-`NO` אחרת. מספרים שליליים אינם פלינדרומים. אין להשתמש במחרוזות או במערכים.', NULL, '["שמור עותק `orig = n` ובנה `rev = rev * 10 + (n % 10)` (השתמש ב-`long long` למניעת גלישה).","החזר `NO` מידית אם `n < 0`."]'::jsonb, 'היפוך ספרות אריתמטי בלולאת `while (tmp > 0)` תוך שימוש ב-`long long` למניעת overflow.', 'טיפול בשליליים, 0, והיפוך ספרות תקין ללא מערכים (100%).', '#include <stdio.h>

int main(void) {
    long long n = 0;
    if (scanf("%lld", &n) != 1) return 0;
    /* TODO: print YES if palindrome, else NO */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    long long n = 0;
    if (scanf("%lld", &n) != 1) return 0;
    if (n < 0) {
        printf("NO\n");
        return 0;
    }
    long long orig = n, rev = 0;
    while (n > 0) {
        rev = rev * 10 + (n % 10);
        n /= 10;
    }
    printf("%s\n", (rev == orig) ? "YES" : "NO");
    return 0;
}
', '[{"input":"12321\n","expected_output":"YES\n","is_hidden":false},{"input":"1234\n","expected_output":"NO\n","is_hidden":false},{"input":"-121\n","expected_output":"NO\n","is_hidden":false},{"input":"0\n","expected_output":"YES\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-02-T3-01', 'CS-02', 'CS-02-U3', 3, 'c_code', 'קוד C (רמת מבחן): פירוק מספר לגורמים ראשוניים ב-$O(\sqrt{n})$', 'כתוב תוכנית C99 הקולטת שלם $n \ge 2$ ומדפיסה את כל גורמיו הראשוניים בסדר עולה (כולל ריבויים), מופרדים ברווח יחיד.', NULL, '["רוץ עם `d` מ-2 כל עוד `d * d <= n`, וכל עוד `n % d == 0` הדפס `d` וחלק את `n` ב-`d`.","אם בסיום הלולאה נותר `n > 1`, אז `n` עצמו הוא גורם ראשוני!"]'::jsonb, 'חלוקה חוזרת עד $\sqrt{n}$ מבטיחה שכל גורם שנמצא הוא ראשוני ושהשארית בסוף (אם גדולה מ-1) ראשונית אף היא.', 'סיבוכיות $O(\sqrt{n})$, טיפול בראשוני ובחזקות של 2, פורמט רווחים תקין (100%).', '#include <stdio.h>

int main(void) {
    long long n = 0;
    if (scanf("%lld", &n) != 1) return 0;
    /* TODO: print prime factors in non-decreasing order separated by single spaces */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    long long n = 0;
    if (scanf("%lld", &n) != 1) return 0;
    int first = 1;
    for (long long d = 2; d * d <= n; ++d) {
        while (n % d == 0) {
            if (!first) putchar('' '');
            printf("%lld", d);
            first = 0;
            n /= d;
        }
    }
    if (n > 1) {
        if (!first) putchar('' '');
        printf("%lld", n);
    }
    putchar(''\n'');
    return 0;
}
', '[{"input":"360\n","expected_output":"2 2 2 3 3 5\n","is_hidden":false},{"input":"97\n","expected_output":"97\n","is_hidden":false},{"input":"16\n","expected_output":"2 2 2 2\n","is_hidden":false},{"input":"1001\n","expected_output":"7 11 13\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-03-T1-01', 'CS-03', 'CS-03-U1', 1, 'multiple_choice', 'חימום: סידור מערך דו-ממדי בזיכרון (Row-Major) וגבולות מערך', 'נתונה מטריצה `int M[3][4]` בשפת C99. איזה ביטוי מתאר נכונה את סדר האיברים הרציף בזיכרון?', '[{"id":"A","label":"סדר שורות (Row-Major): `M[0][0], M[0][1], M[0][2], M[0][3], M[1][0], ...`","is_correct":true},{"id":"B","label":"סדר עמודות (Column-Major): `M[0][0], M[1][0], M[2][0], M[0][1], ...`","is_correct":false},{"id":"C","label":"גישה ל-`M[3][0]` מוגדרת ומחזירה `0`.","is_correct":false},{"id":"D","label":"כל שורה מוקצית בכתובת אקראית ב-Heap.","is_correct":false}]'::jsonb, '["בשפת C האינדקס הימני ביותר משתנה הכי מהר בזיכרון."]'::jsonb, 'התשובה הנכונה היא **A**. מערכים דו-ממדיים סטטיים ב-C מאוחסנים בבלוק רציף יחיד לפי Row-Major, ואינדקסים תקינים הם `0..2` ו-`0..3`.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-03-T2-01', 'CS-03', 'CS-03-U2', 2, 'c_code', 'קוד C: סכום תת-מערך רציף מקסימלי (אלגוריתם קדאנה $O(n)$)', 'כתוב תוכנית C99 הקולטת $n$ ($1 \le n \le 1000$) ולאחריו $n$ שלמים (ייתכנו גם שליליים), ומדפיסה את הסכום המקסימלי של תת-מערך רציף לא-ריק.', NULL, '["אתחל `cur = a[0]` ו-`best = a[0]` (לא 0! מה אם כל האיברים שליליים?).","בכל צעד `i >= 1`: `cur = (cur + a[i] > a[i]) ? cur + a[i] : a[i]`, ועדכן `best`."]'::jsonb, 'אלגוריתם קדאנה פועל בזמן $O(n)$ ובמקום $O(1)$ ומטפל נכונה גם במערך שכולו שלילי.', 'טיפול במערך שלילי לחלוטין, איבר יחיד וסיבוכיות ליניארית (100%).', '#include <stdio.h>

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int a[1000];
    for (int i = 0; i < n; ++i) {
        if (scanf("%d", &a[i]) != 1) return 0;
    }
    /* TODO: Kadane''s algorithm */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int a[1000];
    for (int i = 0; i < n; ++i) {
        if (scanf("%d", &a[i]) != 1) return 0;
    }
    int cur = a[0], best = a[0];
    for (int i = 1; i < n; ++i) {
        cur = (cur + a[i] > a[i]) ? (cur + a[i]) : a[i];
        if (cur > best) best = cur;
    }
    printf("%d\n", best);
    return 0;
}
', '[{"input":"9\n-2 1 -3 4 -1 2 1 -5 4\n","expected_output":"6\n","is_hidden":false},{"input":"4\n-5 -2 -9 -3\n","expected_output":"-2\n","is_hidden":false},{"input":"1\n42\n","expected_output":"42\n","is_hidden":false},{"input":"5\n5 -1 5 -1 5\n","expected_output":"13\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-03-T3-01', 'CS-03', 'CS-03-U3', 3, 'c_code', 'קוד C (רמת מבחן): סיבוב מטריצה ריבועית $n\times n$ ב-$90^\circ$ עם כיוון השעון במקום', 'כתוב תוכנית C99 הקולטת $n$ ($1 \le n \le 50$) ומטריצה $n \times n$ של שלמים, מסובבת אותה ב-$90^\circ$ עם כיוון השעון **במקום** (In-Place, ללא מטריצת עזר) ומדפיסה אותה.', NULL, '["סיבוב ב-$90^\\circ$ עם כיוון השעון שקול לשחלוף (Transpose: החלפת `m[i][j]` עם `m[j][i]` ל-`j > i`) ולאחריו היפוך כל שורה!"]'::jsonb, 'שחלוף במקום ואז היפוך שורות מעביר `(i, j) -> (j, i) -> (j, n-1-i)` שהוא בדיוק סיבוב $90^\circ$ עם כיוון השעון.', 'אלגוריתם In-Place תקין (שחלוף + היפוך שורות) ופורמט הדפסה נקי (100%).', '#include <stdio.h>

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    int m[50][50];
    for (int i = 0; i < n; ++i)
        for (int j = 0; j < n; ++j)
            if (scanf("%d", &m[i][j]) != 1) return 0;
    /* TODO: rotate 90 deg clockwise in-place and print */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    int m[50][50];
    for (int i = 0; i < n; ++i)
        for (int j = 0; j < n; ++j)
            if (scanf("%d", &m[i][j]) != 1) return 0;
    for (int i = 0; i < n; ++i) {
        for (int j = i + 1; j < n; ++j) {
            int tmp = m[i][j];
            m[i][j] = m[j][i];
            m[j][i] = tmp;
        }
    }
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < n / 2; ++j) {
            int tmp = m[i][j];
            m[i][j] = m[i][n - 1 - j];
            m[i][n - 1 - j] = tmp;
        }
    }
    for (int i = 0; i < n; ++i) {
        for (int j = 0; j < n; ++j) {
            printf("%d%s", m[i][j], (j + 1 == n) ? "" : " ");
        }
        putchar(''\n'');
    }
    return 0;
}
', '[{"input":"3\n1 2 3\n4 5 6\n7 8 9\n","expected_output":"7 4 1\n8 5 2\n9 6 3\n","is_hidden":false},{"input":"2\n1 2\n3 4\n","expected_output":"3 1\n4 2\n","is_hidden":false},{"input":"1\n9\n","expected_output":"9\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-04-T1-01', 'CS-04', 'CS-04-U1', 1, 'multiple_choice', 'חימום: העברה לפי ערך (Pass by Value) ומחסנית הקריאות', 'מה יודפס בקוד הבא?
```c
void inc(int x) { x += 10; }
int main(void) {
    int a = 5;
    inc(a);
    printf("%d\n", a);
    return 0;
}
```', '[{"id":"A","label":"`5` — כי ב-C פרמטרים מועברים לפי ערך (עותק מקומי במחסנית הקריאה של `inc`).","is_correct":true},{"id":"B","label":"`15` — כי `inc` משנה ישירות את המשתנה `a`.","is_correct":false},{"id":"C","label":"ערך זבל (Undefined Behavior).","is_correct":false},{"id":"D","label":"`10` — כי `a` מתאפס לפני הקריאה.","is_correct":false}]'::jsonb, '["כדי לשנות משתנה של הפונקציה הקוראת יש להעביר מצביע (`int *p`)."]'::jsonb, 'התשובה הנכונה היא **A**. ל-`inc` מוקצה Stack Frame משלו עם עותק `x=5`, ולכן `a` ב-`main` נותר `5`.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-04-T2-01', 'CS-04', 'CS-04-U2', 2, 'c_code', 'קוד C: פירוק מודולרי לפונקציות — ספירת ראשוניים בטווח $[L, R]$', 'ממש פונקציית עזר `int is_prime(int x)` וכתוב תוכנית C99 הקולטת שני שלמים `L R` ומדפיסה כמה מספרים ראשוניים קיימים בטווח הסגור $[L, R]$.', NULL, '["טפל נכונה ב-`x < 2` (אינו ראשוני) וב-`x == 2` (ראשוני).","בדוק מחלקים מ-`2` עד `d * d <= x`."]'::jsonb, 'הפרדת לוגיקת הבדיקה לפונקציה טהורה `is_prime(int x)` מאפשרת קוד קריא, נקי ובדיק.', 'פונקציית is_prime תקינה (כולל x<2), מעבר על [L,R] וספירה מדויקת (100%).', '#include <stdio.h>

int is_prime(int x) {
    /* TODO */
    (void)x;
    return 0;
}

int main(void) {
    int L = 0, R = 0;
    if (scanf("%d %d", &L, &R) != 2) return 0;
    /* TODO: count primes in [L, R] */
    return 0;
}
', '#include <stdio.h>

int is_prime(int x) {
    if (x < 2) return 0;
    for (int d = 2; d * d <= x; ++d) {
        if (x % d == 0) return 0;
    }
    return 1;
}

int main(void) {
    int L = 0, R = 0;
    if (scanf("%d %d", &L, &R) != 2) return 0;
    int cnt = 0;
    for (int x = L; x <= R; ++x) {
        if (is_prime(x)) ++cnt;
    }
    printf("%d\n", cnt);
    return 0;
}
', '[{"input":"1 10\n","expected_output":"4\n","is_hidden":false},{"input":"10 20\n","expected_output":"4\n","is_hidden":false},{"input":"-5 2\n","expected_output":"1\n","is_hidden":false},{"input":"14 16\n","expected_output":"0\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-04-T3-01', 'CS-04', 'CS-04-U3', 3, 'c_code', 'קוד C (רמת מבחן): העלאה מהירה בחזקה מודולרית $a^b \bmod m$ בפונקציה', 'ממש פונקציה `long long mod_pow(long long a, long long b, long long m)` המחשבת $a^b \bmod m$ בזמן $O(\log b)$ (Binary Exponentiation) עבור $a \ge 0,\; b \ge 0,\; m \ge 1$.', NULL, '["אתחל `res = 1 % m` ו-`base = a % m`.","כל עוד `b > 0`: אם `b % 2 == 1` עדכן `res = (res * base) % m`, ואז `base = (base * base) % m` ו-`b /= 2`."]'::jsonb, 'העלאה בחזקה בינארית פותרת מקרים עם $b \approx 10^9$ במילישנייה אחת (שים לב למקרה קצה `m == 1` שבו התשובה היא `0`).', 'מימוש $O(\log b)$, טיפול ב-$b=0$ וב-$m=1$ ללא overflow (100%).', '#include <stdio.h>

long long mod_pow(long long a, long long b, long long m) {
    /* TODO */
    (void)a; (void)b; (void)m;
    return 0;
}

int main(void) {
    long long a = 0, b = 0, m = 1;
    if (scanf("%lld %lld %lld", &a, &b, &m) != 3) return 0;
    printf("%lld\n", mod_pow(a, b, m));
    return 0;
}
', '#include <stdio.h>

long long mod_pow(long long a, long long b, long long m) {
    long long res = 1 % m;
    long long base = a % m;
    while (b > 0) {
        if (b & 1LL) res = (res * base) % m;
        base = (base * base) % m;
        b >>= 1;
    }
    return res;
}

int main(void) {
    long long a = 0, b = 0, m = 1;
    if (scanf("%lld %lld %lld", &a, &b, &m) != 3) return 0;
    printf("%lld\n", mod_pow(a, b, m));
    return 0;
}
', '[{"input":"2 10 1000\n","expected_output":"24\n","is_hidden":false},{"input":"3 1000000000 1000000007\n","expected_output":"235939645\n","is_hidden":false},{"input":"7 0 5\n","expected_output":"1\n","is_hidden":false},{"input":"5 3 1\n","expected_output":"0\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-05-T1-01', 'CS-05', 'CS-05-U1', 1, 'multiple_choice', 'חימום: אריתמטיקת מצביעים וגישה למערך', 'נתון `int a[] = {10, 20, 30, 40};` ו-`int *p = a + 1;`. מהו ערך הביטוי `*(p + 2) - p[-1]`?', '[{"id":"A","label":"`30`, כי `*(p + 2)` הוא `a[3] = 40` ו-`p[-1]` הוא `a[0] = 10`.","is_correct":true},{"id":"B","label":"`20`, כי `*(p + 2)` הוא `a[2] = 30`.","is_correct":false},{"id":"C","label":"שגיאת קומפילציה כי אינדקס שלילי אסור במצביעים.","is_correct":false},{"id":"D","label":"`10`, כי `p` מצביע לאיבר הראשון.","is_correct":false}]'::jsonb, '["ב-C, `p[k]` מוגדר בדיוק כ-`*(p + k)` — מותר `k < 0` כל עוד נשארים בתוך גבולות המערך!"]'::jsonb, 'התשובה הנכונה היא **A**. `p` מצביע אל `a[1]`, לכן `p + 2` מצביע אל `a[3] = 40` ו-`p[-1] = *(p - 1)` הוא `a[0] = 10`. ההפרש הוא `30`.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-05-T2-01', 'CS-05', 'CS-05-U2', 2, 'c_code', 'קוד C: מציאת מינימום ומקסימום ומחיקה במקום עם מצביעים', 'כתוב פונקציה `void reverse_range(int *arr, int l, int r)` שהופכת במקום (In-Place) את תת-המערך באינדקסים `[l..r]` באמצעות **אריתמטיקת מצביעים בלבד** (בלי סוגריים מרובעים `[]` בתוך הפונקציה!).
התוכנית תקלוט `n`, אחר כך `n` שלמים, ותדפיס את המערך הפוך כולו.', NULL, '["אתחל `int *p = arr + l;` ו-`int *q = arr + r;`.","כל עוד `p < q`, החלף `*p` ו-`*q` וקדם `p++`, `q--`."]'::jsonb, 'שני מצביעים נעים משני הקצוות למרכז בזמן $O(n)$ ובמקום עזר $O(1)$.', 'שימוש נקי במצביעים, עמידה ב-`n=1` ובמערכים זוגיים ואי-זוגיים.', '#include <stdio.h>
#include <stdlib.h>

void reverse_range(int *arr, int l, int r) {
    // TODO: reverse arr[l..r] using pointer arithmetic
}

int main(void) {
    int n;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int *a = malloc((size_t)n * sizeof(int));
    if (!a) return 1;
    for (int i = 0; i < n; i++) scanf("%d", a + i);
    reverse_range(a, 0, n - 1);
    for (int i = 0; i < n; i++) printf("%d%c", a[i], i + 1 == n ? ''\n'' : '' '');
    free(a);
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>

void reverse_range(int *arr, int l, int r) {
    int *p = arr + l;
    int *q = arr + r;
    while (p < q) {
        int tmp = *p;
        *p++ = *q;
        *q-- = tmp;
    }
}

int main(void) {
    int n;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int *a = malloc((size_t)n * sizeof(int));
    if (!a) return 1;
    for (int i = 0; i < n; i++) scanf("%d", a + i);
    reverse_range(a, 0, n - 1);
    for (int i = 0; i < n; i++) printf("%d%c", a[i], i + 1 == n ? ''\n'' : '' '');
    free(a);
    return 0;
}
', '[{"input":"5\n1 2 3 4 5\n","expected_output":"5 4 3 2 1\n","is_hidden":false},{"input":"4\n10 20 30 40\n","expected_output":"40 30 20 10\n","is_hidden":false},{"input":"1\n99\n","expected_output":"99\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-05-T3-01', 'CS-05', 'CS-05-U3', 3, 'c_code', 'קוד C (רמת מבחן): חלוקת מערך (Partition) סביב Pivot עם שני מצביעים', 'כתוב פונקציה המשתמשת במצביעים להזזת כל האיברים השליליים/זוגיים — ספציפית: קלוט $n$ ומערך שלמים, והעבר **במקום** את כל המספרים הזוגיים לתחילת המערך תוך שמירה על סדרם היחסי, ואת כל האי-זוגיים להמשך (או מימוש Stable Partition / Two-Pointer). ספציפית, שמור על סדרם היחסי של הזוגיים ושל האי-זוגיים והדפס את המערך.', NULL, '["כתוב פונקציה `void stable_even_odd(int *arr, int n)` שמשתמשת ב-`int *read` ו-`int *write` או הזזה מבוקרת.","זכור שמספר שלילי זוגי מקיים `(*p % 2 == 0)`!"]'::jsonb, 'הזזה מבוקרת בסגנון Insertion-shift עבור כל איבר זוגי שומרת על יציבות מלאה במקום ב-$O(1)$ זיכרון עזר.', 'שמירה על סדר יחסי של זוגיים ואי-זוגיים (כולל שליליים ואפס) באמצעות מצביעים (100%).', '#include <stdio.h>

void partition_even_odd(int *arr, int n) {
    /* TODO: stable in-place move all even numbers before odd numbers */
    (void)arr; (void)n;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    int a[1000];
    for (int i = 0; i < n; ++i) {
        if (scanf("%d", &a[i]) != 1) return 0;
    }
    partition_even_odd(a, n);
    for (int i = 0; i < n; ++i) {
        printf("%d%s", a[i], (i + 1 == n) ? "\n" : " ");
    }
    return 0;
}
', '#include <stdio.h>

void partition_even_odd(int *arr, int n) {
    int *write = arr;
    for (int *p = arr; p < arr + n; ++p) {
        if (*p % 2 == 0) {
            int val = *p;
            for (int *q = p; q > write; --q) {
                *q = *(q - 1);
            }
            *write = val;
            ++write;
        }
    }
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    int a[1000];
    for (int i = 0; i < n; ++i) {
        if (scanf("%d", &a[i]) != 1) return 0;
    }
    partition_even_odd(a, n);
    for (int i = 0; i < n; ++i) {
        printf("%d%s", a[i], (i + 1 == n) ? "\n" : " ");
    }
    return 0;
}
', '[{"input":"6\n3 2 5 4 7 8\n","expected_output":"2 4 8 3 5 7\n","is_hidden":false},{"input":"4\n1 3 5 7\n","expected_output":"1 3 5 7\n","is_hidden":false},{"input":"5\n-3 -4 0 5 -2\n","expected_output":"-4 0 -2 -3 5\n","is_hidden":false},{"input":"1\n2\n","expected_output":"2\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-06-T1-01', 'CS-06', 'CS-06-U1', 1, 'multiple_choice', 'חימום: מחרוזות ב-C ותו ה-Null Terminator (`''\0''`)', 'כמה בתים (מינימום) יש להקצות ב-`malloc` כדי להעתיק את המחרוזת `"Technion"` באמצעות `strcpy`?', '[{"id":"A","label":"9 בתים — 8 תווים + בית אחד עבור תו הסיום `''\\0''` (`strlen(s) + 1`).","is_correct":true},{"id":"B","label":"8 בתים — בדיוק ערך `strlen(\"Technion\")`.","is_correct":false},{"id":"C","label":"16 בתים — כי כל `char` הוא 2 בתים ב-C.","is_correct":false},{"id":"D","label":"4 בתים — גודל מצביע.","is_correct":false}]'::jsonb, '["`strlen` אינה כוללת את `''\\0''`, בעוד `strcpy` כן מעתיקה אותו!"]'::jsonb, 'התשובה הנכונה היא **A**. תמיד מקצים `strlen(s) + 1` בתים; הקצאה של 8 בתים בלבד גורמת ל-Heap Buffer Overflow.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-06-T2-01', 'CS-06', 'CS-06-U2', 2, 'c_code', 'קוד C: בדיקת אנגרמה (Anagram) לשתי מחרוזות אותיות קטנות ב-$O(n)$', 'כתוב תוכנית C99 הקולטת שתי מילים (אותיות אנגליות קטנות `a-z`, עד 1000 תווים כל אחת) ומדפיסה `YES` אם הן אנגרמות זו של זו ו-`NO` אחרת.', NULL, '["השתמש במערך מונים `int freq[26] = {0};` — הגדל עבור המחרוזת הראשונה והקטן עבור השנייה.","אם כל 26 התאים שווים ל-`0` בסיום — המילים אנגרמות!"]'::jsonb, 'מערך שכיחויות באורך 26 פותר את הבעיה בזמן $O(|s_1|+|s_2|)$ ובמקום $O(1)$.', 'מערך שכיחויות 26, בדיקת איפוס מלא וטיפול באורכים שונים (100%).', '#include <stdio.h>
#include <string.h>

int main(void) {
    char s1[1005], s2[1005];
    if (scanf("%1000s %1000s", s1, s2) != 2) return 0;
    /* TODO: print YES if anagrams, else NO */
    return 0;
}
', '#include <stdio.h>
#include <string.h>

int main(void) {
    char s1[1005], s2[1005];
    if (scanf("%1000s %1000s", s1, s2) != 2) return 0;
    int freq[26] = {0};
    for (size_t i = 0; s1[i] != ''\0''; ++i) freq[s1[i] - ''a'']++;
    for (size_t i = 0; s2[i] != ''\0''; ++i) freq[s2[i] - ''a'']--;
    for (int i = 0; i < 26; ++i) {
        if (freq[i] != 0) {
            printf("NO\n");
            return 0;
        }
    }
    printf("YES\n");
    return 0;
}
', '[{"input":"listen silent\n","expected_output":"YES\n","is_hidden":false},{"input":"hello world\n","expected_output":"NO\n","is_hidden":false},{"input":"aabb bbaa\n","expected_output":"YES\n","is_hidden":false},{"input":"ab aba\n","expected_output":"NO\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-06-T3-01', 'CS-06', 'CS-06-U3', 3, 'c_code', 'קוד C (רמת מבחן): הקצאה דינמית ב-Heap — שרשור $k$ מחרוזות עם מפריד ושחרור מלא', 'כתוב תוכנית C99 הקולטת שלם $k$ ($1 \le k \le 100$) ולאחריו $k$ מילים (ללא רווחים). הקצה דינמית ב-`malloc` מערך מצביעים `char **words` וכן מחרוזת תוצאה יחידה המאחדת את כל המילים עם המפריד `"-"`, הדפס אותה, ושחרר את **כל** הזיכרון הדינמי.', NULL, '["חשב את האורך הכולל: סכום `strlen(words[i])` + `(k - 1)` מפרידים + `1` עבור `''\\0''`.","הקפד לבדוק ש-`malloc` אינו מחזיר `NULL` ולשחרר כל `words[i]` לפני `free(words)`."]'::jsonb, 'חישוב מראש של הגודל המדויק מונע הקצאות מיותרות ומאפשר שחרור נקי ללא דליפות.', 'הקצאה דינמית מדויקת כולל `''\0''`, שרשור עם `-` ללא תו עודף, ושחרור כל הבלוקים (100%).', '#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(void) {
    int k = 0;
    if (scanf("%d", &k) != 1 || k <= 0) return 0;
    /* TODO: dynamically read k words, join with ''-'', print, and free all */
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(void) {
    int k = 0;
    if (scanf("%d", &k) != 1 || k <= 0) return 0;
    char **words = (char **)malloc((size_t)k * sizeof(char *));
    if (!words) return 1;
    char buf[256];
    size_t total_len = 0;
    for (int i = 0; i < k; ++i) {
        if (scanf("%255s", buf) != 1) return 1;
        size_t len = strlen(buf);
        words[i] = (char *)malloc(len + 1);
        if (!words[i]) return 1;
        memcpy(words[i], buf, len + 1);
        total_len += len;
    }
    size_t out_size = total_len + (size_t)(k - 1) + 1;
    char *joined = (char *)malloc(out_size);
    if (!joined) return 1;
    char *dst = joined;
    for (int i = 0; i < k; ++i) {
        size_t len = strlen(words[i]);
        memcpy(dst, words[i], len);
        dst += len;
        if (i + 1 < k) *dst++ = ''-'';
        free(words[i]);
    }
    *dst = ''\0'';
    printf("%s\n", joined);
    free(joined);
    free(words);
    return 0;
}
', '[{"input":"3\ntechnion ee viterbi\n","expected_output":"technion-ee-viterbi\n","is_hidden":false},{"input":"1\nsolo\n","expected_output":"solo\n","is_hidden":false},{"input":"4\na bb ccc d\n","expected_output":"a-bb-ccc-d\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-07-T1-01', 'CS-07', 'CS-07-U1', 1, 'multiple_choice', 'חימום: ניתוח סיבוכיות זמן של לולאה כפולה עם הכפלה', 'מהי סיבוכיות הזמן של הלולאה הבאה כפונקציה של $n$?
```c
for (int i = 1; i < n; i *= 2)
    for (int j = 0; j < n; ++j)
        sum += 1;
```', '[{"id":"A","label":"$O(n \\log n)$ — הלולאה החיצונית רצה $\\lceil \\log_2 n \\rceil$ פעמים והפנימית $n$ פעמים.","is_correct":true},{"id":"B","label":"$O(n^2)$ — כי יש שתי לולאות מקוננות.","is_correct":false},{"id":"C","label":"$O(n)$ — כי `i` מוכפל בכל איטרציה.","is_correct":false},{"id":"D","label":"$O(\\log n)$ — כי הלולאה החיצונית לוגריתמית.","is_correct":false}]'::jsonb, '["ספור כמה פעמים אפשר להכפיל 1 ב-2 לפני שמגיעים ל-$n$."]'::jsonb, 'התשובה הנכונה היא **A**. `i` מקבל ערכים $1, 2, 4, \dots, 2^k < n$ (כ-$\log_2 n$ איטרציות) וכל אחת מבצעת $n$ צעדים, סה"כ $\Theta(n \log n)$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-07-T2-01', 'CS-07', 'CS-07-U2', 2, 'c_code', 'קוד C: חיפוש בינארי — מופע ראשון במערך ממוין עם כפילויות', 'נתון מערך ממוין בסדר לא-יורד (ייתכנו כפילויות!) וערך `target`.
ממש `int first_occurrence(const int *a, int n, int target)` המחזירה את האינדקס **הראשון** שבו מופיע `target` (או `-1` אם אינו קיים) בזמן **$O(\log n)$**.', NULL, '["כשמוצאים `a[mid] == target`, לא עוצרים מיד! שומרים `ans = mid;` וממשיכים לחפש משמאל (`hi = mid - 1`)."]'::jsonb, 'שומרים את המופע השמאלי ביותר שנמצא וממשיכים לכווץ את הגבול העליון עד ש-`lo > hi`, בזמן $O(\log n)$ ובמקום $O(1)$.', 'זמן $O(\log n)$, טיפול נכון בכפילויות, ערך שלא קיים ומקרה קצה `n=1`.', '#include <stdio.h>
#include <stdlib.h>

int first_occurrence(const int *a, int n, int target) {
    // TODO: O(log n) binary search for first occurrence
    return -1;
}

int main(void) {
    int n, target;
    if (scanf("%d %d", &n, &target) != 2) return 1;
    int *a = malloc((size_t)(n > 0 ? n : 1) * sizeof(int));
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    printf("%d\n", first_occurrence(a, n, target));
    free(a);
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>

int first_occurrence(const int *a, int n, int target) {
    int lo = 0, hi = n - 1, ans = -1;
    while (lo <= hi) {
        int mid = lo + (hi - lo) / 2;
        if (a[mid] == target) {
            ans = mid;
            hi = mid - 1;
        } else if (a[mid] < target) {
            lo = mid + 1;
        } else {
            hi = mid - 1;
        }
    }
    return ans;
}

int main(void) {
    int n, target;
    if (scanf("%d %d", &n, &target) != 2) return 1;
    int *a = malloc((size_t)(n > 0 ? n : 1) * sizeof(int));
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    printf("%d\n", first_occurrence(a, n, target));
    free(a);
    return 0;
}
', '[{"input":"7 5\n1 2 5 5 5 8 9\n","expected_output":"2\n","is_hidden":false},{"input":"5 4\n1 2 3 5 6\n","expected_output":"-1\n","is_hidden":false},{"input":"4 7\n7 7 7 7\n","expected_output":"0\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-07-T3-01', 'CS-07', 'CS-07-U3', 3, 'c_code', 'קוד C (רמת מבחן): חיפוש בינארי במערך ממוין מסובב (Rotated Sorted Array)', 'מערך ממוין בסדר עולה חד (ללא כפילויות) סובב מעגלית במספר לא ידוע של צעדים (למשל `4 5 6 7 0 1 2`).
כתוב תוכנית C99 הקולטת `n target` ולאחר מכן `n` שלמים, ומוצאת את האינדקס של `target` בזמן $O(\log n)$ (או מדפיסה `-1` אם אינו קיים).', NULL, '["בכל חצייה ל-`mid`, לפחות אחד משני החצאים `[lo..mid]` או `[mid..hi]` הוא ממוין רגיל!","בדוק אם `a[lo] <= a[mid]` (חצי שמאל ממוין); אם כן, בדוק אם `target` נמצא בין `a[lo]` ל-`a[mid]`."]'::jsonb, 'זיהוי החצי הממוין בכל איטרציה מאפשר להשליך חצי מהמערך בכל צעד ולקבל סיבוכיות $O(\log n)$ מובטחת.', 'חיפוש בינארי $O(\log n)$ תקין במערך מסובב כולל מקרי קצה (לא נמצא, מערך לא מסובב, איבר 1) (100%).', '#include <stdio.h>

int search_rotated(const int *a, int n, int target) {
    /* TODO: O(log n) binary search in rotated sorted array */
    (void)a; (void)n; (void)target;
    return -1;
}

int main(void) {
    int n = 0, target = 0;
    if (scanf("%d %d", &n, &target) != 2) return 0;
    int a[1000];
    for (int i = 0; i < n; ++i)
        if (scanf("%d", &a[i]) != 1) return 0;
    printf("%d\n", search_rotated(a, n, target));
    return 0;
}
', '#include <stdio.h>

int search_rotated(const int *a, int n, int target) {
    int lo = 0, hi = n - 1;
    while (lo <= hi) {
        int mid = lo + (hi - lo) / 2;
        if (a[mid] == target) return mid;
        if (a[lo] <= a[mid]) {
            if (a[lo] <= target && target < a[mid]) hi = mid - 1;
            else lo = mid + 1;
        } else {
            if (a[mid] < target && target <= a[hi]) lo = mid + 1;
            else hi = mid - 1;
        }
    }
    return -1;
}

int main(void) {
    int n = 0, target = 0;
    if (scanf("%d %d", &n, &target) != 2) return 0;
    int a[1000];
    for (int i = 0; i < n; ++i)
        if (scanf("%d", &a[i]) != 1) return 0;
    printf("%d\n", search_rotated(a, n, target));
    return 0;
}
', '[{"input":"7 0\n4 5 6 7 0 1 2\n","expected_output":"4\n","is_hidden":false},{"input":"7 3\n4 5 6 7 0 1 2\n","expected_output":"-1\n","is_hidden":false},{"input":"5 5\n1 2 3 4 5\n","expected_output":"4\n","is_hidden":false},{"input":"1 7\n7\n","expected_output":"0\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-08-T1-01', 'CS-08', 'CS-08-U1', 1, 'multiple_choice', 'חימום: תנאי עצירה ועומק מחסנית ברקורסיה', 'מהו מספר הקריאות הרקורסיביות ועומק המחסנית המרבי של פיבונאצ''י נאיבי `fib(n) = fib(n-1) + fib(n-2)`?', '[{"id":"A","label":"זמן מעריכי $O(2^n)$ (ליתר דיוק $\\Theta(\\varphi^n)$), אך עומק מחסנית ליניארי $O(n)$.","is_correct":true},{"id":"B","label":"זמן $O(n)$ ועומק מחסנית $O(n)$.","is_correct":false},{"id":"C","label":"זמן מעריכי $O(2^n)$ וגם עומק מחסנית מעריכי $O(2^n)$.","is_correct":false},{"id":"D","label":"זמן $O(n^2)$ ועומק מחסנית $O(\\log n)$.","is_correct":false}]'::jsonb, '["זכור: מחסנית הקריאות מחזיקה בכל רגע רק **מסלול אחד** מהשורש לעלה בעץ הרקורסיה!"]'::jsonb, 'התשובה הנכונה היא **A**. עץ הקריאות מכיל $\Theta(\varphi^n)$ צמתים (חישובים כפולים), אך גובה העץ הוא $n$ ולכן סיבוכיות המקום במחסנית היא $O(n)$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-08-T2-01', 'CS-08', 'CS-08-U2', 2, 'c_code', 'קוד C: ספירת דרכים לטפס $n$ מדרגות (1 או 2 צעדים) עם Memoization רקורסיבי', 'כתוב פונקציה רקורסיבית עם מערך זיכרון (Memoization) המחשבת בכמה דרכים ניתן לעלות $n$ מדרגות ($0 \le n \le 50$) כאשר בכל צעד ניתן לעלות מדרגה 1 או 2 מדרגות.', NULL, '["תנאי בסיס: `ways(0) = 1`, `ways(1) = 1`; אחרת `ways(n) = ways(n-1) + ways(n-2)`.","שמור תוצאות ב-`long long memo[55]` (מאותחל ל-`-1`) כדי להימנע מזמן מעריכי!"]'::jsonb, 'Memoization מוריד את הסיבוכיות מ-$O(2^n)$ ל-$O(n)$ ומאפשר חישוב מידי גם עבור $n=50$.', 'רקורסיה + Memoization ב-long long, טיפול ב-n=0,1,50 ללא timeout (100%).', '#include <stdio.h>

long long climb(int n, long long *memo) {
    /* TODO: recursive solution with memoization */
    (void)n; (void)memo;
    return 0;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    long long memo[55];
    for (int i = 0; i < 55; ++i) memo[i] = -1;
    printf("%lld\n", climb(n, memo));
    return 0;
}
', '#include <stdio.h>

long long climb(int n, long long *memo) {
    if (n <= 1) return 1;
    if (memo[n] != -1) return memo[n];
    memo[n] = climb(n - 1, memo) + climb(n - 2, memo);
    return memo[n];
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    long long memo[55];
    for (int i = 0; i < 55; ++i) memo[i] = -1;
    printf("%lld\n", climb(n, memo));
    return 0;
}
', '[{"input":"5\n","expected_output":"8\n","is_hidden":false},{"input":"0\n","expected_output":"1\n","is_hidden":false},{"input":"45\n","expected_output":"1836311903\n","is_hidden":false},{"input":"50\n","expected_output":"20365011074\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-08-T3-01', 'CS-08', 'CS-08-U3', 3, 'c_code', 'קוד C (רמת מבחן): בדיקת פלינדרום רקורסיבית על מחרוזת (התעלמות מרווחים ורישיות)', 'כתוב פונקציה רקורסיבית `int is_pal_rec(const char *s, int l, int r)` הבודקת האם מחרוזת נתונה (שורה שלמה עד 500 תווים) היא פלינדרום תוך התעלמות מתווים שאינם אלפאנומריים ומהבדלי אות גדולה/קטנה. הדפס `YES` או `NO`.', NULL, '["השתמש ב-`<ctype.h>`: `isalnum((unsigned char)s[l])` ו-`tolower((unsigned char)s[l])`.","אם `l >= r` החזר `1`; אם `s[l]` לא אלפאנומרי החזר `is_pal_rec(s, l+1, r)` ובדומה ל-`r`."]'::jsonb, 'דילוג רקורסיבי משני הקצוות עם `isalnum` ו-`tolower` מטפל בכל סימני הפיסוק וההבדלים בין אותיות גדולות וקטנות.', 'רקורסיה תקינה על שני מצביעי קצה, טיפול בפיסוק/רישיות ומקרה קצה ריק (100%).', '#include <stdio.h>
#include <string.h>
#include <ctype.h>

int is_pal_rec(const char *s, int l, int r) {
    /* TODO */
    (void)s; (void)l; (void)r;
    return 0;
}

int main(void) {
    char line[512];
    if (!fgets(line, sizeof(line), stdin)) return 0;
    int len = (int)strlen(line);
    printf("%s\n", is_pal_rec(line, 0, len - 1) ? "YES" : "NO");
    return 0;
}
', '#include <stdio.h>
#include <string.h>
#include <ctype.h>

int is_pal_rec(const char *s, int l, int r) {
    if (l >= r) return 1;
    if (!isalnum((unsigned char)s[l])) return is_pal_rec(s, l + 1, r);
    if (!isalnum((unsigned char)s[r])) return is_pal_rec(s, l, r - 1);
    if (tolower((unsigned char)s[l]) != tolower((unsigned char)s[r])) return 0;
    return is_pal_rec(s, l + 1, r - 1);
}

int main(void) {
    char line[512];
    if (!fgets(line, sizeof(line), stdin)) return 0;
    int len = (int)strlen(line);
    printf("%s\n", is_pal_rec(line, 0, len - 1) ? "YES" : "NO");
    return 0;
}
', '[{"input":"A man, a plan, a canal: Panama!\n","expected_output":"YES\n","is_hidden":false},{"input":"Technion EE\n","expected_output":"NO\n","is_hidden":false},{"input":"RaceCar\n","expected_output":"YES\n","is_hidden":false},{"input":"   !!!\n","expected_output":"YES\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-09-T1-01', 'CS-09', 'CS-09-U1', 1, 'multiple_choice', 'חימום: השוואת Merge Sort מול Quick Sort במקרה הגרוע ובמקום', 'איזו מהטענות הבאות **נכונה** לגבי Merge Sort ו-Quick Sort (עם בחירת pivot קבועה של האיבר האחרון)?', '[{"id":"A","label":"Merge Sort מבטיח $O(n\\log n)$ גם במקרה הגרוע (ודורש $O(n)$ מקום עזר), בעוד Quick Sort עלול להידרדר ל-$O(n^2)$ על מערך ממוין.","is_correct":true},{"id":"B","label":"Merge Sort פועל במקום ב-$O(1)$ מקום עזר ו-Quick Sort יציב תמיד.","is_correct":false},{"id":"C","label":"שניהם פועלים ב-$O(n\\log n)$ מובטח במקרה הגרוע.","is_correct":false},{"id":"D","label":"Quick Sort איטי יותר מ-Insertion Sort בממוצע.","is_correct":false}]'::jsonb, '["בדוק מה קורה בעץ החלוקה של Quick Sort כאשר ה-pivot הוא תמיד המקסימום או המינימום."]'::jsonb, 'התשובה הנכונה היא **A**. Merge Sort יציב ומובטח $O(n\log n)$ במקרה הגרוע עם $O(n)$ מקום עזר, ואילו Quick Sort מהיר מאוד בממוצע ובמקום ($O(\log n)$ מחסנית) אך מגיע ל-$O(n^2)$ במערך ממוין עם pivot קבוע.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-09-T2-01', 'CS-09', 'CS-09-U2', 2, 'c_code', 'קוד C: מימוש Merge Sort מלא על מערך שלמים', 'ממש את אלגוריתם **Merge Sort** בשפת C99 (עם הקצאה דינמית של מערך העזר `tmp` ושחרורו). קלוט $n$ ($1 \le n \le 10000$) ולאחריו $n$ שלמים, מיין בסדר עולה והדפס.', NULL, '["הקצה `int *tmp = malloc(n * sizeof(int))` פעם אחת ב-`main` והעבר אותו ל-`merge_sort`.","מזג את `[l..mid]` ואת `[mid+1..r]` לתוך `tmp` והעתק חזרה."]'::jsonb, 'הקצאת מערך עזר יחיד לכל אורך הריצה מונעת קריאות `malloc`/`free` חוזרות בעומק הרקורסיה ומבטיחה $O(n\log n)$ נקי.', 'מימוש מיון מיזוג תקין, טיפול בכפילויות ובמספרים שליליים, שחרור זיכרון (100%).', '#include <stdio.h>
#include <stdlib.h>

void merge_sort(int *a, int *tmp, int l, int r) {
    /* TODO */
    (void)a; (void)tmp; (void)l; (void)r;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int *a = (int *)malloc((size_t)n * sizeof(int));
    int *tmp = (int *)malloc((size_t)n * sizeof(int));
    if (!a || !tmp) return 1;
    for (int i = 0; i < n; ++i)
        if (scanf("%d", &a[i]) != 1) return 1;
    merge_sort(a, tmp, 0, n - 1);
    for (int i = 0; i < n; ++i)
        printf("%d%s", a[i], (i + 1 == n) ? "\n" : " ");
    free(tmp);
    free(a);
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>

void merge_sort(int *a, int *tmp, int l, int r) {
    if (l >= r) return;
    int mid = l + (r - l) / 2;
    merge_sort(a, tmp, l, mid);
    merge_sort(a, tmp, mid + 1, r);
    int i = l, j = mid + 1, k = l;
    while (i <= mid && j <= r) {
        if (a[i] <= a[j]) tmp[k++] = a[i++];
        else tmp[k++] = a[j++];
    }
    while (i <= mid) tmp[k++] = a[i++];
    while (j <= r) tmp[k++] = a[j++];
    for (int idx = l; idx <= r; ++idx) a[idx] = tmp[idx];
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int *a = (int *)malloc((size_t)n * sizeof(int));
    int *tmp = (int *)malloc((size_t)n * sizeof(int));
    if (!a || !tmp) return 1;
    for (int i = 0; i < n; ++i)
        if (scanf("%d", &a[i]) != 1) return 1;
    merge_sort(a, tmp, 0, n - 1);
    for (int i = 0; i < n; ++i)
        printf("%d%s", a[i], (i + 1 == n) ? "\n" : " ");
    free(tmp);
    free(a);
    return 0;
}
', '[{"input":"6\n5 -1 3 3 0 -4\n","expected_output":"-4 -1 0 3 3 5\n","is_hidden":false},{"input":"1\n7\n","expected_output":"7\n","is_hidden":false},{"input":"5\n5 4 3 2 1\n","expected_output":"1 2 3 4 5\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-09-T3-01', 'CS-09', 'CS-09-U3', 3, 'c_code', 'קוד C (רמת מבחן): ספירת היפוכים (Inversions) במערך ב-$O(n \log n)$', 'זוג אינדקסים $(i, j)$ נקרא **היפוך** אם $i < j$ וגם $a[i] > a[j]$.
כתוב תוכנית C99 המרחיבה את Merge Sort לספירת מספר ההיפוכים הכולל במערך בזמן $O(n \log n)$.', NULL, '["בעת המיזוג, בכל פעם ש-`a[j] < a[i]` (לוקחים איבר מהחצי הימני), הוא קטן מכל האיברים שנותרו בחצי השמאלי (`mid - i + 1` היפוכים!).","השתמש ב-`long long` עבור מונה ההיפוכים (עד $n(n-1)/2$)."]'::jsonb, 'הרחבת שלב המיזוג של Merge Sort מוסיפה `mid - i + 1` לכל שליפה מהחצי הימני וסופרת את כל ההיפוכים ב-$O(n\log n)$.', 'ספירה נכונה של `mid - i + 1` במיזוג, שימוש ב-`long long` וטיפול במערך ממוין והפוך (100%).', '#include <stdio.h>
#include <stdlib.h>

long long count_inversions(int *a, int *tmp, int l, int r) {
    /* TODO */
    (void)a; (void)tmp; (void)l; (void)r;
    return 0;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int *a = (int *)malloc((size_t)n * sizeof(int));
    int *tmp = (int *)malloc((size_t)n * sizeof(int));
    if (!a || !tmp) return 1;
    for (int i = 0; i < n; ++i)
        if (scanf("%d", &a[i]) != 1) return 1;
    printf("%lld\n", count_inversions(a, tmp, 0, n - 1));
    free(tmp);
    free(a);
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>

long long count_inversions(int *a, int *tmp, int l, int r) {
    if (l >= r) return 0;
    int mid = l + (r - l) / 2;
    long long inv = count_inversions(a, tmp, l, mid) + count_inversions(a, tmp, mid + 1, r);
    int i = l, j = mid + 1, k = l;
    while (i <= mid && j <= r) {
        if (a[i] <= a[j]) {
            tmp[k++] = a[i++];
        } else {
            tmp[k++] = a[j++];
            inv += (long long)(mid - i + 1);
        }
    }
    while (i <= mid) tmp[k++] = a[i++];
    while (j <= r) tmp[k++] = a[j++];
    for (int idx = l; idx <= r; ++idx) a[idx] = tmp[idx];
    return inv;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1 || n <= 0) return 0;
    int *a = (int *)malloc((size_t)n * sizeof(int));
    int *tmp = (int *)malloc((size_t)n * sizeof(int));
    if (!a || !tmp) return 1;
    for (int i = 0; i < n; ++i)
        if (scanf("%d", &a[i]) != 1) return 1;
    printf("%lld\n", count_inversions(a, tmp, 0, n - 1));
    free(tmp);
    free(a);
    return 0;
}
', '[{"input":"4\n2 4 1 3\n","expected_output":"3\n","is_hidden":false},{"input":"5\n5 4 3 2 1\n","expected_output":"10\n","is_hidden":false},{"input":"4\n1 2 3 4\n","expected_output":"0\n","is_hidden":false},{"input":"4\n2 2 1 1\n","expected_output":"4\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-10-T1-01', 'CS-10', 'CS-10-U1', 1, 'multiple_choice', 'חימום: עקרון Choose → Explore → Unchoose ב-Backtracking', 'מדוע בבעיות Backtracking (כגון מבוך או N-Queens) חובה לבצע **Unchoose** (שחזור מצב) מיד לאחר חזרת הקריאה הרקורסיבית?', '[{"id":"A","label":"כדי שבחירות של ענף אחד בעץ החיפוש לא יזהמו את המצב המשותף עבור הענפים האחים.","is_correct":true},{"id":"B","label":"כדי לשחרר זיכרון מה-Heap.","is_correct":false},{"id":"C","label":"כי ב-C אי אפשר להעביר מערכים לפונקציה רקורסיבית.","is_correct":false},{"id":"D","label":"כדי להפוך את הסיבוכיות לפולינומית $O(n^2)$.","is_correct":false}]'::jsonb, '["חשוב על מערך `visited[][]` משותף במעבר על שני מסלולים שונים במבוך."]'::jsonb, 'התשובה הנכונה היא **A**. מאחר שמשתנה המצב (לוח / מערך `used`) מועבר כמצביע משותף, יש לבטל את הסימון בחזרה מהרקורסיה כדי לבחון חלופות נקיות.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-10-T2-01', 'CS-10', 'CS-10-U2', 2, 'c_code', 'קוד C: בעיית N-Queens — ספירת כל הפתרונות החוקיים ב-Backtracking', 'כתוב תוכנית C99 הקולטת שלם $N$ ($1 \le N \le 12$) ומדפיסה את מספר הדרכים להציב $N$ מלכות על לוח שחמט $N \times N$ כך שאף שתי מלכות אינן מאיימות זו על זו (שורה, עמודה ואלכסונים).', NULL, '["הצב מלכה אחת בכל שורה `row = 0..N-1` והחזק 3 מערכים בוליאניים: `col[c]`, `diag1[row + c]`, `diag2[row - c + N]`.","הקפד על Choose → Recurse → Unchoose!"]'::jsonb, 'מעקב $O(1)$ אחר עמודות ושני האלכסונים הופך את ה-Backtracking למהיר ביותר (גם עבור $N=12$).', 'בדיקת עמודות ואלכסונים ב-$O(1)$, שחזור מצב (Unchoose) וספירה מדויקת (100%).', '#include <stdio.h>

int solve_queens(int row, int n, int *col, int *d1, int *d2) {
    /* TODO */
    (void)row; (void)n; (void)col; (void)d1; (void)d2;
    return 0;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    int col[15] = {0}, d1[30] = {0}, d2[30] = {0};
    printf("%d\n", solve_queens(0, n, col, d1, d2));
    return 0;
}
', '#include <stdio.h>

int solve_queens(int row, int n, int *col, int *d1, int *d2) {
    if (row == n) return 1;
    int ways = 0;
    for (int c = 0; c < n; ++c) {
        if (!col[c] && !d1[row + c] && !d2[row - c + n]) {
            col[c] = d1[row + c] = d2[row - c + n] = 1;
            ways += solve_queens(row + 1, n, col, d1, d2);
            col[c] = d1[row + c] = d2[row - c + n] = 0;
        }
    }
    return ways;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    int col[15] = {0}, d1[30] = {0}, d2[30] = {0};
    printf("%d\n", solve_queens(0, n, col, d1, d2));
    return 0;
}
', '[{"input":"4\n","expected_output":"2\n","is_hidden":false},{"input":"8\n","expected_output":"92\n","is_hidden":false},{"input":"3\n","expected_output":"0\n","is_hidden":false},{"input":"1\n","expected_output":"1\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-10-T3-01', 'CS-10', 'CS-10-U1', 3, 'c_code', 'קוד C (רמת מבחן): Subset Sum רקורסיבי עם Backtracking', 'נתון מערך של `n` מספרים חיוביים ומספר מטרה `target`.
ממש פונקציה רקורסיבית `int count_subsets(const int *a, int n, int target)` המחזירה את **מספר תתי-הקבוצות** שסכום איבריהן שווה בדיוק ל-`target`.', NULL, '["בסיס 1: אם `target == 0` מצאנו תת-קבוצה חוקית אחת → החזר `1`.","בסיס 2 (כולל גיזום): אם `n == 0 || target < 0` → החזר `0`.","בצעד הרקורסיבי: סכום האפשרויות לקחת את `a[0]` + האפשרויות לדלג עליו."]'::jsonb, 'עץ החלטות בינארי עם גיזום כשהסכום הנותר שלילי.', 'רקורסיה נקייה ללא משתנים גלובליים, תנאי עצירה תקינים ומעבר כל מקרי הבדיקה.', '#include <stdio.h>

int count_subsets(const int *a, int n, int target) {
    // TODO: recursive backtracking
    return 0;
}

int main(void) {
    int n, target, a[32];
    if (scanf("%d %d", &n, &target) != 2) return 1;
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    printf("%d\n", count_subsets(a, n, target));
    return 0;
}
', '#include <stdio.h>

int count_subsets(const int *a, int n, int target) {
    if (target == 0) return 1;
    if (n == 0 || target < 0) return 0;
    return count_subsets(a + 1, n - 1, target - a[0])
         + count_subsets(a + 1, n - 1, target);
}

int main(void) {
    int n, target, a[32];
    if (scanf("%d %d", &n, &target) != 2) return 1;
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    printf("%d\n", count_subsets(a, n, target));
    return 0;
}
', '[{"input":"4 5\n1 2 3 4\n","expected_output":"2\n","is_hidden":false},{"input":"5 10\n2 3 5 6 8\n","expected_output":"2\n","is_hidden":false},{"input":"6 10\n2 3 4 5 6 8\n","expected_output":"3\n","is_hidden":true},{"input":"3 0\n1 2 3\n","expected_output":"1\n","is_hidden":true}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-11-T1-01', 'CS-11', 'CS-11-U1', 1, 'c_code', '[השלמת פער] קוד C: מבנים (`struct`), `typedef` ומצביע למבנה (`->`) לחישוב מרחק אוקלידי', 'הגדר `typedef struct { double x; double y; } Point;` וממש פונקציה `double dist(const Point *a, const Point *b)` המחשבת מרחק אוקלידי בין שתי נקודות תוך שימוש באופרטור `->` וב-`sqrt` מ-`<math.h>`. קלוט `x1 y1 x2 y2` והדפס את המרחק בדיוק של 2 ספרות אחרי הנקודה.', NULL, '["חשב `double dx = a->x - b->x; double dy = a->y - b->y;` והחזר `sqrt(dx*dx + dy*dy)`.","הדפס עם `printf(\"%.2f\\n\", dist(&p1, &p2));`."]'::jsonb, 'העברת `const Point *` מונעת העתקה מיותרת של המבנה ושומרת על תאימות ל-C99 ו-`-lm`.', 'הגדרת typedef struct, גישה באמצעות `->` ושימוש ב-`sqrt` (100%).', '#include <stdio.h>
#include <math.h>

typedef struct {
    double x;
    double y;
} Point;

double dist(const Point *a, const Point *b) {
    /* TODO: use -> and sqrt */
    (void)a; (void)b;
    return 0.0;
}

int main(void) {
    Point p1, p2;
    if (scanf("%lf %lf %lf %lf", &p1.x, &p1.y, &p2.x, &p2.y) != 4) return 0;
    printf("%.2f\n", dist(&p1, &p2));
    return 0;
}
', '#include <stdio.h>
#include <math.h>

typedef struct {
    double x;
    double y;
} Point;

double dist(const Point *a, const Point *b) {
    double dx = a->x - b->x;
    double dy = a->y - b->y;
    return sqrt(dx * dx + dy * dy);
}

int main(void) {
    Point p1, p2;
    if (scanf("%lf %lf %lf %lf", &p1.x, &p1.y, &p2.x, &p2.y) != 4) return 0;
    printf("%.2f\n", dist(&p1, &p2));
    return 0;
}
', '[{"input":"0 0 3 4\n","expected_output":"5.00\n","is_hidden":false},{"input":"1.5 2.5 1.5 2.5\n","expected_output":"0.00\n","is_hidden":false},{"input":"-1 -1 2 3\n","expected_output":"5.00\n","is_hidden":true}]'::jsonb, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-11-T2-01', 'CS-11', 'CS-11-U2', 2, 'c_code', '[השלמת פער] רשימה מקושרת: בנייה, סכימה ושחרור ללא דליפות', 'הגדר `typedef struct Node { int val; struct Node *next; } Node;`.
ממש `push_front`, `sum_list` ו-`free_list`, קלוט `n` שלמים לתוך הרשימה, הדפס את סכומם ושחרר את כל הצמתים ללא דליפת זיכרון.', NULL, '["ב-`free_list`: שמור `Node *next = head->next;` לפני `free(head);`."]'::jsonb, 'מימוש סטנדרטי של צומת רשימה מקושרת עם הקצאה דינמית ושחרור סדרתי בטוח.', 'אין דליפות זיכרון, טיפול תקין ב-`n=0` ובערכים שליליים.', '#include <stdio.h>
#include <stdlib.h>

typedef struct Node {
    int val;
    struct Node *next;
} Node;

Node *push_front(Node *head, int val) {
    // TODO
    return head;
}

int sum_list(const Node *head) {
    // TODO
    return 0;
}

void free_list(Node *head) {
    // TODO
}

int main(void) {
    int n, x;
    if (scanf("%d", &n) != 1) return 1;
    Node *head = NULL;
    for (int i = 0; i < n; i++) {
        scanf("%d", &x);
        head = push_front(head, x);
    }
    printf("%d\n", sum_list(head));
    free_list(head);
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>

typedef struct Node {
    int val;
    struct Node *next;
} Node;

Node *push_front(Node *head, int val) {
    Node *node = malloc(sizeof(Node));
    if (!node) return head;
    node->val = val;
    node->next = head;
    return node;
}

int sum_list(const Node *head) {
    int sum = 0;
    for (const Node *p = head; p != NULL; p = p->next) sum += p->val;
    return sum;
}

void free_list(Node *head) {
    while (head) {
        Node *next = head->next;
        free(head);
        head = next;
    }
}

int main(void) {
    int n, x;
    if (scanf("%d", &n) != 1) return 1;
    Node *head = NULL;
    for (int i = 0; i < n; i++) {
        scanf("%d", &x);
        head = push_front(head, x);
    }
    printf("%d\n", sum_list(head));
    free_list(head);
    return 0;
}
', '[{"input":"4\n10 -3 5 8\n","expected_output":"20\n","is_hidden":false},{"input":"0\n","expected_output":"0\n","is_hidden":false},{"input":"1\n-42\n","expected_output":"-42\n","is_hidden":false},{"input":"5\n100 200 -50 -25 75\n","expected_output":"300\n","is_hidden":true}]'::jsonb, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-11-T3-01', 'CS-11', 'CS-11-U3', 3, 'c_code', '[השלמת פער] קוד C (רמת מבחן): היפוך רשימה מקושרת במקום + הסרת איברים שליליים ללא דליפות', 'קלוט שלם $n$ ולאחריו $n$ שלמים, בנה מהם רשימה מקושרת חד-כיוונית בסדר הקלט.
1. הסר מהרשימה את כל הצמתים שערכם **שלילי** תוך שחרור הזיכרון שלהם ב-`free`.
2. הפוך את סדר הרשימה הנותרת **במקום** (שינוי מצביעי `next` בלבד).
3. הדפס את ערכי הרשימה מופרדים ברווח (או `EMPTY` אם הרשימה ריקה) ושחרר את כל הצמתים.', NULL, '["להסרה נקייה (גם מהראש!) השתמש ב-`Node **curr = &head;` או ב-Dummy Head.","להיפוך במקום החזק 3 מצביעים: `prev = NULL`, `cur = head`, `next = cur->next`."]'::jsonb, 'שילוב הסרה מותנית עם `free` מיידי והיפוך איטרטיבי ב-3 מצביעים הוא שאלת קלאסיקה בטכניון ב-CS ובהכנה למבני נתונים.', 'בניית רשימה בסדר קלט, מחיקת שליליים כולל ראש הרשימה ללא דליפות, היפוך במקום וטיפול ב-EMPTY (100%).', '#include <stdio.h>
#include <stdlib.h>

typedef struct Node {
    int val;
    struct Node *next;
} Node;

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    /* TODO: build list, remove negatives (free them), reverse in-place, print or EMPTY, free all */
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>

typedef struct Node {
    int val;
    struct Node *next;
} Node;

static Node *remove_negatives(Node *head) {
    Node **pp = &head;
    while (*pp) {
        if ((*pp)->val < 0) {
            Node *dead = *pp;
            *pp = dead->next;
            free(dead);
        } else {
            pp = &((*pp)->next);
        }
    }
    return head;
}

static Node *reverse_list(Node *head) {
    Node *prev = NULL;
    while (head) {
        Node *nxt = head->next;
        head->next = prev;
        prev = head;
        head = nxt;
    }
    return prev;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 0;
    Node *head = NULL, *tail = NULL;
    for (int i = 0; i < n; ++i) {
        int v = 0;
        if (scanf("%d", &v) != 1) break;
        Node *node = (Node *)malloc(sizeof(Node));
        if (!node) return 1;
        node->val = v;
        node->next = NULL;
        if (!head) head = tail = node;
        else { tail->next = node; tail = node; }
    }
    head = remove_negatives(head);
    head = reverse_list(head);
    if (!head) {
        printf("EMPTY\n");
    } else {
        for (Node *p = head; p != NULL; p = p->next) {
            printf("%d%s", p->val, p->next ? " " : "\n");
        }
    }
    while (head) {
        Node *nxt = head->next;
        free(head);
        head = nxt;
    }
    return 0;
}
', '[{"input":"5\n-2 4 -1 0 7\n","expected_output":"7 0 4\n","is_hidden":false},{"input":"3\n-5 -1 -9\n","expected_output":"EMPTY\n","is_hidden":false},{"input":"4\n1 2 3 4\n","expected_output":"4 3 2 1\n","is_hidden":false},{"input":"0\n","expected_output":"EMPTY\n","is_hidden":true}]'::jsonb, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
