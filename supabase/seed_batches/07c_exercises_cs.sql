-- ============================================================================
-- Technion EE Prep OS — Idempotent Curriculum Seed (ee_* tables ONLY)
-- Strictly UPSERT (ON CONFLICT DO UPDATE / DO NOTHING). Zero destructive SQL.
-- ============================================================================

-- Seed: ee_exercises (99 CS-01..11)
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-01-U1-T1', 'CS-01', 'CS-01-U1', 1, 'multiple_choice', 'חימום: שלבי הקומפילציה ב-C וייצוג בינארי', 'מהו סדר השלבים הנכון מרגע כתיבת קובץ מקור `main.c` ועד ליצירת קובץ הרצה (Executable), ומהו המספר העשרוני $13$ בבסיס בינארי?', '[{"id":"A","label":"Preprocessing → Compilation → Linking; ו-$13_{10} = 1101_2$","is_correct":true},{"id":"B","label":"Linking → Compilation → Preprocessing; ו-$13_{10} = 1101_2$","is_correct":false},{"id":"C","label":"Preprocessing → Compilation → Linking; ו-$13_{10} = 1011_2$","is_correct":false},{"id":"D","label":"Compilation → Preprocessing → Linking; ו-$13_{10} = 1110_2$","is_correct":false}]'::jsonb, '["קדם-מעבד (`#include`) ← קומפילציה (לאסמבלי/אובייקט) ← קישור (`Linker` לספריות).","$13 = 8 + 4 + 1 = 2^3 + 2^2 + 2^0$."]'::jsonb, '**תשובה נכונה: A.** Preprocessing → Compilation → Linking, והמספר $13_{10} = 1101_2$.', 'בחירה נכונה באפשרות A — שלבי קומפילציה וייצוג 1101 (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-01-U1-T2', 'CS-01', 'CS-01-U1', 2, 'math_calc', 'ייצוג משלים ל-2 (Two''s Complement) ב-8 ביטים', 'עבור ייצוג **משלים ל-2** (Two''s Complement) בגודל $8$ ביטים (טווח $[-128, 127]$):
1. מצא את הייצוג הבינארי של $-25$.
2. מהו הערך העשרוני של הרצף הבינארי המסומן `11110110`?', NULL, '["כדי לייצג $-25$: כתוב $+25$ ב-8 ביטים (`00011001`), הפוך את כל הביטים והוסף $1$.","הביט העליון של `11110110` הוא $1$ (שלילי!) — הפוך ביטים והוסף $1$ כדי למצוא את הערך המוחלט."]'::jsonb, '1. $+25 = \texttt{00011001}$. היפוך ביטים: $\texttt{11100110}$. הוספת $1$: **$\texttt{11100111}$**.
2. `11110110` מתחיל ב-`1` (שלילי). היפוך: `00001001`, ועוד $1$: `00001010` $= 10$, לכן הערך הוא **$-10$**. $\blacksquare$', 'המרת -25 ל-11100111 (50%), המרת 11110110 ל--10 (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-01-U1-T3', 'CS-01', 'CS-01-U1', 3, 'c_code', 'קוד C (רמת מבחן): המרת מספר עשרוני לייצוג בינארי (8 ביטים משלים ל-2)', 'כתוב תוכנית C99 הקולטת שלם `x` בתחום $[-128, 127]$ ומדפיסה את הייצוג הבינארי המדויק שלו ב-8 סיביות (שיטת המשלים ל-2 — Two''s Complement), מהסיבית המשמעותית (MSB) לפחות משמעותית (LSB).', NULL, '["המר את `x` ל-`unsigned char u = (unsigned char)x;` כדי להימנע מהזזת סיביות על מספר שלילי (UB).","בלולאה מ-`i = 7` עד `0`, הדפס `(u >> i) & 1U`."]'::jsonb, 'המרה ל-`unsigned char` משמרת את דפוס 8 הביטים בשיטת משלים ל-2 באופן מוגדר היטב בתקן C99.', 'המרה בטוחה ל-unsigned, לולאת 8 ביטים מ-MSB ל-LSB וטיפול במספרים שליליים (-1, -128) (100%).', '#include <stdio.h>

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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-01-U2-T1', 'CS-01', 'CS-01-U2', 1, 'multiple_choice', 'חימום: טבלת ASCII ואריתמטיקה על תווים (`char`)', 'ב-C99, האותיות `''a''..''z''` והאותיות `''A''..''Z''` מסודרות ברצף בטבלת ASCII (`''A''=65`, `''a''=97`). מה מדפיס הקוד:
```c
char c = ''d'';
printf("%c", c - ''a'' + ''A'');
```', '[{"id":"A","label":"`d`","is_correct":false},{"id":"B","label":"`D`","is_correct":true},{"id":"C","label":"`3`","is_correct":false},{"id":"D","label":"שגיאת קומפילציה כי אסור לחסר `char`","is_correct":false}]'::jsonb, '["`c - ''a''` מחזיר את מיקום האות `''d''` באלפבית ($3$).","הוספת `''A''` ממירה לאות הגדולה המקבילה!"]'::jsonb, '**תשובה נכונה: B.** `''d'' - ''a'' = 3`, ו-`3 + ''A'' = ''D''`.', 'בחירה נכונה באפשרות B — המרת אות קטנה לגדולה דרך ASCII (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-01-U2-T2', 'CS-01', 'CS-01-U2', 2, 'math_calc', 'גלישת שלמים (Integer Overflow) וייצוג `double` מול `int`', '1. נתון משתנה `unsigned char x = 250;`. מה יהיה ערכו של `x` לאחר `x = x + 10;`? הסבר מדוע.
2. מדוע ב-C אסור להשוות שני משתני `double` בעזרת `if (0.1 + 0.2 == 0.3)` ואיך משווים נכון?', NULL, '["`unsigned char` הוא 8 ביטים, ולכן אריתמטיקה עליו היא מודולו $2^8 = 256$.","בייצוג בינארי צף (IEEE-754) למספרים כמו $0.1$ יש שגיאת עיגול זעירה; משווים עם `fabs(a - b) < 1e-9`."]'::jsonb, '1. `unsigned char` עובד מודולו $256$: $(250 + 10) \bmod 256 = 260 \bmod 256 = \mathbf{4}$.
2. $0.1$ ו-$0.2$ הם שברים מחזוריים אינסופיים בבסיס $2$, ולכן `0.1 + 0.2` ב-`double` יוצא כ-`0.30000000000000004 != 0.3`. משווים באמצעות טולרנס `fabs(a - b) < EPS` (למשל `1e-9`). $\blacksquare$', 'חישוב גלישה unsigned char=4 (50%), הסבר שגיאת ייצוג IEEE-754 והשוואה עם fabs<EPS (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-01-U2-T3', 'CS-01', 'CS-01-U2', 3, 'c_code', 'קוד C (רמת מבחן): הזזה מעגלית של תו (צופן קיסר) עם אריתמטיקת ASCII', 'כתוב תוכנית C99 הקולטת תו אחד `c` ומספר שלם `k` (שיכול להיות שלילי או גדול מ-26!), ומדפיסה את התו המוזז:
- אם `c` אות אנגלית קטנה (`''a''..''z''`), הזז מעגלית ב-`k` מקומות.
- אם `c` אות אנגלית גדולה (`''A''..''Z''`), הזז מעגלית ב-`k` מקומות.
- לכל תו אחר (ספרה וכו''), הדפס `c` ללא שינוי.', NULL, '["זהירות ממודולו שלילי ב-C! נרמל את ההזזה: `int s = ((k % 26) + 26) % 26;`.","עבור אות קטנה: `(char)(''a'' + (c - ''a'' + s) % 26)`."]'::jsonb, 'נרמול הזזה מעגלית לטווח `[0,25]` והזזה לפי טווח ה-ASCII המתאים.', 'טיפול באותיות קטנות וגדולות (40%), נרמול מודולו לשליליים (40%), שמירה על תווים אחרים (20%).', '#include <stdio.h>

int main(void) {
    char c = 0;
    int k = 0;
    if (scanf(" %c %d", &c, &k) != 2) return 1;
    /* TODO: compute circular ASCII shift */
    printf("%c\n", c);
    return 0;
}
', '#include <stdio.h>

int main(void) {
    char c = 0;
    int k = 0;
    if (scanf(" %c %d", &c, &k) != 2) return 1;
    int s = ((k % 26) + 26) % 26;
    if (c >= ''a'' && c <= ''z'') {
        c = (char)(''a'' + (c - ''a'' + s) % 26);
    } else if (c >= ''A'' && c <= ''Z'') {
        c = (char)(''A'' + (c - ''A'' + s) % 26);
    }
    printf("%c\n", c);
    return 0;
}
', '[{"input":"x 5\n","expected_output":"c\n","description":"גלישה מעגלית מעבר ל-''z''"},{"input":"B -3\n","expected_output":"Y\n","description":"הזזה שלילית על אות גדולה"},{"input":"7 10\n","expected_output":"7\n","description":"ספרה נשארת ללא שינוי"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-01-U3-T1', 'CS-01', 'CS-01-U3', 1, 'multiple_choice', 'חימום: חילוק שלמים והמרת טיפוסים (Casting) בשפת C99', 'מה יודפס בקטע הקוד הבא בשפת C99?
```c
int a = 7, b = 2;
double r1 = a / b;
double r2 = (double)a / b;
printf("%.1f %.1f\n", r1, r2);
```', '[{"id":"A","label":"`3.0 3.5` — כי `a / b` הוא חילוק שלמים (`3`) המומר ל-`double` רק לאחר החישוב.","is_correct":true},{"id":"B","label":"`3.5 3.5` — כי המשתנה `r1` הוא מטיפוס `double`.","is_correct":false},{"id":"C","label":"`3.0 3.0` — כי `b` הוא `int`.","is_correct":false},{"id":"D","label":"שגיאת קומפילציה בגלל חוסר התאמת טיפוסים.","is_correct":false}]'::jsonb, '["בשפת C סוג הפעולה נקבע לפי טיפוסי האופרנדים משמאל ומימין ל-`/`, ולא לפי טיפוס משתנה היעד."]'::jsonb, 'התשובה הנכונה היא **A**. ב-`a / b` שני האופרנדים `int` ולכן מתבצע חילוק שלמים (`3`), ורק בהשמה הוא הופך ל-`3.0`. ב-`(double)a / b` מתבצע קידום אוטומטי של `b` ל-`double` ומתקבל `3.5`.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-01-U3-T2', 'CS-01', 'CS-01-U3', 2, 'c_code', 'קוד C: המרת שניות לפורמט HH:MM:SS באמצעות חילוק ושארית', 'כתוב תוכנית C99 הקולטת מספר שלם לא-שלילי `total` (מספר שניות) ומדפיסה אותו בפורמט `HH:MM:SS` עם ריפוד אפסים (למשל `01:01:05`).', NULL, '["חשב `hours = total / 3600`, `mins = (total % 3600) / 60`, `secs = total % 60`.","השתמש ב-`printf(\"%02d:%02d:%02d\\n\", hours, mins, secs);`."]'::jsonb, 'שימוש ב-`/` ו-`%` ב-`3600` ו-`60`, והדפסה עם פורמט `%02d`.', 'קליטה תקינה, חישוב מדויק של שעות/דקות/שניות ופורמט ריפוד אפסים (100%).', '#include <stdio.h>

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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-01-U3-T3', 'CS-01', 'CS-01-U3', 3, 'math_calc', 'רמת מבחן: קדימות אופרטורים, `++i` מול `i++` וחלוקת שלמים ב-C99', 'עקוב בקפידה אחר קטע הקוד הבא ב-C99 וכתוב את הפלט המדויק של `printf`:
```c
int a = 7, b = 2;
double r1 = a / b;
double r2 = (double)a / b;
int c = ++b * 4 + a % 3;
printf("%.1f %.1f %d %d\n", r1, r2, b, c);
```', NULL, '["`a / b` מחשב קודם חלוקת שלמים (`7 / 2 == 3`) ורק אחר כך ממיר ל-`double` (`3.0`)!","`++b` מגדיל את `b` ל-`3` **לפני** הכפל ב-`4`, ו-`7 % 3 == 1`."]'::jsonb, '- `r1 = 3.0`, `r2 = 3.5`, `++b` מעדכן `b = 3`, `c = 3 * 4 + 1 = 13`.
**פלט מדויק:** `3.0 3.5 3 13`. $\blacksquare$', 'זיהוי r1=3.0 (30%), r2=3.5 (25%), מעקב b=3 ו-c=13 (45%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-02-U1-T1', 'CS-02', 'CS-02-U1', 1, 'multiple_choice', 'חימום: הערכה קצרה (Short-Circuit Evaluation) ב-`&&` וב-`||`', 'נתון `int x = 0, y = 5;` והתנאי `if (x != 0 && (y / x > 2))`. מה קורה בזמן ריצה?', '[{"id":"A","label":"התנאי נכשל בבטחה ללא חלוקה באפס (Short-Circuit)","is_correct":true},{"id":"B","label":"התוכנית קורסת בחלוקה באפס (`SIGFPE`)","is_correct":false},{"id":"C","label":"התנאי מתקיים כי `y > 2`","is_correct":false},{"id":"D","label":"שגיאת קומפילציה","is_correct":false}]'::jsonb, '["באופרטור `&&`, אם צד שמאל הוא `false` (0), צד ימין **לא מחושב כלל**!"]'::jsonb, '**תשובה נכונה: A.** בזכות Short-Circuit Evaluation של `&&`, צד ימין לא מוערך ואין חלוקה באפס.', 'בחירה נכונה באפשרות A — הבנת Short-Circuit Evaluation (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-02-U1-T2', 'CS-02', 'CS-02-U1', 2, 'math_calc', 'מלכודת `fall-through` במשפט `switch` ותפקיד `break`', 'עקוב אחר קטע הקוד הבא ורשום מה הוא מדפיס ומדוע:
```c
int x = 2, sum = 0;
switch (x) {
    case 1: sum += 10;
    case 2: sum += 20;
    case 3: sum += 30; break;
    default: sum += 100;
}
printf("%d\n", sum);
```', NULL, '["ב-`switch` ב-C, מרגע שנכנסים ל-`case 2` הריצה ממשיכה (fall-through) גם ל-`case 3` עד `break;`!"]'::jsonb, 'הביצוע נכנס ב-`case 2` (`sum = 20`), ממשיך ללא `break` אל `case 3` (`sum = 50`), ועוצר ב-`break;`. **פלט:** `50`. $\blacksquare$', 'מעקב fall-through לתוצאה 50 (65%), הסבר תפקיד break (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-02-U1-T3', 'CS-02', 'CS-02-U1', 3, 'c_code', 'קוד C (רמת מבחן): מספר ימים בחודש ושנה מעוברת (`switch` + לוגיקה בוליאנית)', 'כתוב תוכנית C99 הקולטת `year` ו-`month` ומדפיסה את מספר הימים בחודש (או `-1` אם `month` אינו ב-`1..12`).
שנה מעוברת: מתחלקת ב-400, **או** מתחלקת ב-4 ואינה מתחלקת ב-100.', NULL, '["`int leap = (year % 400 == 0) || (year % 4 == 0 && year % 100 != 0);`","השתמש ב-`switch (month)` עם קיבוץ חודשי 31 ו-30 וטיפול בפברואר."]'::jsonb, 'בדיקת תנאי שנה מעוברת ובחירה ב-`switch`.', 'נוסחת שנה מעוברת (40%), סיווג 12 חודשים (40%), קלט לא חוקי -1 (20%).', '#include <stdio.h>

int main(void) {
    int year = 0, month = 0;
    if (scanf("%d %d", &year, &month) != 2) return 1;
    /* TODO: print number of days in month, or -1 if invalid */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    int year = 0, month = 0;
    if (scanf("%d %d", &year, &month) != 2) return 1;
    int leap = (year % 400 == 0) || (year % 4 == 0 && year % 100 != 0);
    int days = -1;
    switch (month) {
        case 1: case 3: case 5: case 7: case 8: case 10: case 12:
            days = 31; break;
        case 4: case 6: case 9: case 11:
            days = 30; break;
        case 2:
            days = leap ? 29 : 28; break;
        default:
            days = -1; break;
    }
    printf("%d\n", days);
    return 0;
}
', '[{"input":"2000 2\n","expected_output":"29\n","description":"מאה מתחלקת ב-400 (מעוברת)"},{"input":"1900 2\n","expected_output":"28\n","description":"מאה לא מתחלקת ב-400 (לא מעוברת)"},{"input":"2025 13\n","expected_output":"-1\n","description":"חודש לא חוקי"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-02-U2-T1', 'CS-02', 'CS-02-U2', 1, 'multiple_choice', 'חימום: ההבדל בין `while` ל-`do-while`', 'כמה פעמים מתבצע גוף הלולאה ב-`int i = 10; do { i++; } while (i < 5);` לעומת `int j = 10; while (j < 5) { j++; }`?', '[{"id":"A","label":"שתיהן 0 פעמים","is_correct":false},{"id":"B","label":"`do-while` פעם אחת, `while` אפס פעמים","is_correct":true},{"id":"C","label":"שתיהן פעם אחת","is_correct":false},{"id":"D","label":"`do-while` בלולאה אינסופית","is_correct":false}]'::jsonb, '["`do-while` בודקת את התנאי בסוף ולכן רצה לפחות פעם אחת."]'::jsonb, '**תשובה נכונה: B.** `do-while` מתבצעת פעם אחת (`i=11`), `while` מתבצעת 0 פעמים (`j=10`).', 'בחירה נכונה באפשרות B — while מול do-while (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-02-U2-T2', 'CS-02', 'CS-02-U2', 2, 'c_code', 'קוד C: בדיקת מספר פלינדרום ללא מערכים (לולאה + היפוך ספרות)', 'כתוב תוכנית C99 הקולטת שלם `n` ומדפיסה `YES` אם הוא פלינדרום (נקרא זהה משמאל לימין ומימין לשמאל) ו-`NO` אחרת. מספרים שליליים אינם פלינדרומים. אין להשתמש במחרוזות או במערכים.', NULL, '["שמור עותק `orig = n` ובנה `rev = rev * 10 + (n % 10)` (השתמש ב-`long long` למניעת גלישה).","החזר `NO` מידית אם `n < 0`."]'::jsonb, 'היפוך ספרות אריתמטי בלולאת `while (tmp > 0)` תוך שימוש ב-`long long` למניעת overflow.', 'טיפול בשליליים, 0, והיפוך ספרות תקין ללא מערכים (100%).', '#include <stdio.h>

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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-02-U2-T3', 'CS-02', 'CS-02-U2', 3, 'math_proof', 'רמת מבחן: הוכחת נכונות אלגוריתם חזקה בלולאה בעזרת שמורת לולאה (Loop Invariant)', 'נתונה הלולאה לחישוב $a^b$ ($a, b \ge 0$):
```c
int res = 1, base = a, exp = b;
while (exp > 0) {
    if (exp % 2 == 1) res *= base;
    base *= base;
    exp /= 2;
}
```
נסח והוכח את **שמורת הלולאה** המוכיחה שבתום הלולאה `res == a^b`, והוכח עצירה.', NULL, '["השמורה: `res * (base ^ exp) == a ^ b` בתחילת כל איטרציה!","בדוק אתחול, שימור (זוגי ואי-זוגי), ועצירה (`exp` קטן ממש עד `0`)."]'::jsonb, '**שמורה:** $I:\ \text{res} \cdot \text{base}^{\text{exp}} = a^b$.
1. **אתחול:** $1 \cdot a^b = a^b$ ✓.
2. **שימור:** ל-$\text{exp}=2k$: $\text{res}\cdot(\text{base}^2)^k = a^b$. ל-$\text{exp}=2k+1$: $(\text{res}\cdot\text{base})(\text{base}^2)^k = \text{res}\cdot\text{base}^{2k+1} = a^b$ ✓.
3. **עצירה וסיום:** `exp` שלם אי-שלילי הקטן ממש בכל איטרציה עד `0`, ואז $\text{res}\cdot\text{base}^0 = \text{res} = a^b$. $\blacksquare$', 'ניסוח השמורה (35%), אתחול ושימור (45%), עצירה וסיום (20%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-02-U3-T1', 'CS-02', 'CS-02-U3', 1, 'multiple_choice', 'חימום: מעקב ידני אחר אלגוריתם אוקלידס לחישוב $\gcd(48, 18)$', 'מהי סדרת השאריות באלגוריתם אוקלידס למציאת $\gcd(48, 18)$, ומה התוצאה?', '[{"id":"A","label":"$(48,18) \\to (18,6) \\to (6,0)$, תוצאה $6$","is_correct":false},{"id":"B","label":"$(48,18) \\to (30,18) \\to (12,6)$, תוצאה $12$","is_correct":false},{"id":"C","label":"$(48,18) \\to (18,12) \\to (12,6) \\to (6,0)$, תוצאה $6$","is_correct":true},{"id":"D","label":"$(48,18) \\to (18,12) \\to (12,0)$, תוצאה $12$","is_correct":false}]'::jsonb, '["בכל צעד `(a, b) -> (b, a % b)` עד `b == 0`."]'::jsonb, '**תשובה נכונה: C.** $(48, 18) \to (18, 12) \to (12, 6) \to (6, 0)$, ולכן $\gcd(48, 18) = 6$.', 'בחירה נכונה באפשרות C — מעקב אוקלידס (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-02-U3-T2', 'CS-02', 'CS-02-U3', 2, 'c_code', 'קוד C: אלגוריתם אוקלידס לחישוב GCD', 'ממש תוכנית ב-C הקולטת שני מספרים שלמים חיוביים `a` ו-`b` ומדפיסה את המחלק המשותף הגדול ביותר `gcd(a, b)` באמצעות **אלגוריתם אוקלידס** (בזמן $O(\log(\min(a,b)))$).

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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-02-U3-T3', 'CS-02', 'CS-02-U3', 3, 'c_code', 'קוד C (רמת מבחן): פירוק מספר לגורמים ראשוניים ב-$O(\sqrt{n})$', 'כתוב תוכנית C99 הקולטת שלם $n \ge 2$ ומדפיסה את כל גורמיו הראשוניים בסדר עולה (כולל ריבויים), מופרדים ברווח יחיד.', NULL, '["רוץ עם `d` מ-2 כל עוד `d * d <= n`, וכל עוד `n % d == 0` הדפס `d` וחלק את `n` ב-`d`.","אם בסיום הלולאה נותר `n > 1`, אז `n` עצמו הוא גורם ראשוני!"]'::jsonb, 'חלוקה חוזרת עד $\sqrt{n}$ מבטיחה שכל גורם שנמצא הוא ראשוני ושהשארית בסוף (אם גדולה מ-1) ראשונית אף היא.', 'סיבוכיות $O(\sqrt{n})$, טיפול בראשוני ובחזקות של 2, פורמט רווחים תקין (100%).', '#include <stdio.h>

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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-03-U1-T1', 'CS-03', 'CS-03-U1', 1, 'multiple_choice', 'חימום: אתחול חלקי של מערך ב-C ומניעת Out-of-Bounds', 'נתונה ההגדרה `int a[5] = {2, 7};` ב-C99. מהם ערכי `a[2]`, `a[4]`, ומה קורה אם ניגשים ל-`a[5]`?', '[{"id":"A","label":"`a[2]=0, a[4]=0`, וגישה ל-`a[5]` היא Undefined Behavior","is_correct":true},{"id":"B","label":"`a[2]` ו-`a[4]` מכילים ערכי זבל, ו-`a[5]` מחזיר `0`","is_correct":false},{"id":"C","label":"`a[2]=7, a[4]=7`, ו-`a[5]` זורק Exception אוטומטי","is_correct":false},{"id":"D","label":"שגיאת קומפילציה כי סיפקנו רק 2 ערכים","is_correct":false}]'::jsonb, '["באתחול חלקי שאר האיברים מאותחלים ל-`0`; `a[5]` חורג מגבולות המערך (`0..4`)."]'::jsonb, '**תשובה נכונה: A.** `a[2] = 0`, `a[4] = 0`, וגישה ל-`a[5]` היא Undefined Behavior.', 'בחירה נכונה באפשרות A — אתחול חלקי ו-Out-of-Bounds (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-03-U1-T2', 'CS-03', 'CS-03-U1', 2, 'c_code', 'קוד C: סיבוב מעגלי (Rotate Right) של מערך חד-ממדי במקום ב-$O(n)$', 'כתוב תוכנית C99 הקולטת `n` ($1 \le n \le 100$) ו-`k`, ואז `n` שלמים למערך `a`, מסובבת את המערך ימינה ב-`k` מקומות **במקום** ($O(1)$ מקום עזר), ומדפיסה את המערך המוזז.', NULL, '["נרמל `k = ((k % n) + n) % n;`.","טריק 3 ההיפוכים: הפוך `[0..n-1]`, הפוך `[0..k-1]`, והפוך `[k..n-1]`!"]'::jsonb, 'שלושה היפוכים במקום מסובבים מערך ימינה ב-`k` מקומות בזמן $O(n)$ ובמקום $O(1)$.', 'נרמול k (25%), היפוך משולש במקום ללא מערך עזר (50%), הדפסה ללא חריגות (25%).', '#include <stdio.h>

int main(void) {
    int n = 0, k = 0, a[100];
    if (scanf("%d %d", &n, &k) != 2) return 1;
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    /* TODO: rotate a[0..n-1] right by k in-place */
    for (int i = 0; i < n; i++) printf("%d%c", a[i], i + 1 == n ? ''\n'' : '' '');
    return 0;
}
', '#include <stdio.h>

static void rev(int a[], int l, int r) {
    while (l < r) {
        int t = a[l];
        a[l] = a[r];
        a[r] = t;
        l++;
        r--;
    }
}

int main(void) {
    int n = 0, k = 0, a[100];
    if (scanf("%d %d", &n, &k) != 2) return 1;
    for (int i = 0; i < n; i++) {
        if (scanf("%d", &a[i]) != 1) return 1;
    }
    if (n > 1) {
        k = ((k % n) + n) % n;
        if (k > 0) {
            rev(a, 0, n - 1);
            rev(a, 0, k - 1);
            rev(a, k, n - 1);
        }
    }
    for (int i = 0; i < n; i++) {
        printf("%d%c", a[i], i + 1 == n ? ''\n'' : '' '');
    }
    return 0;
}
', '[{"input":"5 2\n1 2 3 4 5\n","expected_output":"4 5 1 2 3\n","description":"סיבוב ימינה ב-2"},{"input":"5 7\n1 2 3 4 5\n","expected_output":"4 5 1 2 3\n","description":"k > n (נרמול מודולו)"},{"input":"4 0\n9 8 7 6\n","expected_output":"9 8 7 6\n","description":"סיבוב ב-0 ללא שינוי"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-03-U1-T3', 'CS-03', 'CS-03-U1', 3, 'c_code', 'קוד C: סכום תת-מערך רציף מקסימלי (אלגוריתם קדאנה $O(n)$)', 'כתוב תוכנית C99 הקולטת $n$ ($1 \le n \le 1000$) ולאחריו $n$ שלמים (ייתכנו גם שליליים), ומדפיסה את הסכום המקסימלי של תת-מערך רציף לא-ריק.', NULL, '["אתחל `cur = a[0]` ו-`best = a[0]` (לא 0! מה אם כל האיברים שליליים?).","בכל צעד `i >= 1`: `cur = (cur + a[i] > a[i]) ? cur + a[i] : a[i]`, ועדכן `best`."]'::jsonb, 'אלגוריתם קדאנה פועל בזמן $O(n)$ ובמקום $O(1)$ ומטפל נכונה גם במערך שכולו שלילי.', 'טיפול במערך שלילי לחלוטין, איבר יחיד וסיבוכיות ליניארית (100%).', '#include <stdio.h>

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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-03-U2-T1', 'CS-03', 'CS-03-U2', 1, 'multiple_choice', 'חימום: למה בנפת ארתוסתנס מתחילים לסמן כפולות של $p$ מ-$p^2$?', 'בנפת ארתוסתנס למציאת ראשוניים עד $N$, מדוע כשמגיעים לראשוני $p$ מספיק להתחיל למחוק כפולות מ-$p^2$?', '[{"id":"A","label":"כי $2p, \\dots, (p-1)p$ הם כולם ראשוניים","is_correct":false},{"id":"B","label":"כי כל כפולה $k \\cdot p$ עם $k < p$ כבר סומנה קודם על ידי גורם ראשוני קטן מ-$p$","is_correct":true},{"id":"C","label":"כדי לחסוך בזיכרון המערך","is_correct":false},{"id":"D","label":"כי אין מספרים פריקים מתחת ל-$p^2$","is_correct":false}]'::jsonb, '["כל כפולה $k \\cdot p$ עם $2 \\le k < p$ כבר נמחקה בשלב של גורם ראשוני קטן מ-$p$!"]'::jsonb, '**תשובה נכונה: B.** כל כפולה $k \cdot p$ עם $k < p$ כבר סומנה קודם על ידי גורם ראשוני קטן מ-$p$.', 'בחירה נכונה באפשרות B — אופטימיזציית p² בנפה (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-03-U2-T2', 'CS-03', 'CS-03-U2', 2, 'c_code', 'קוד C: מערך מונים — הספרה הנפוצה ביותר במערך מספרים אי-שליליים', 'כתוב תוכנית C99 הקולטת `n` ($1 \le n \le 100$) ו-`n` שלמים אי-שליליים, ומדפיסה את הספרה (`0..9`) המופיעה הכי הרבה פעמים בסך הכל (בשוויון — את הספרה הקטנה יותר; המספר `0` תורם הופעה אחת של הספרה `0`).', NULL, '["הגדר `int cnt[10] = {0};` והשתמש ב-`do { cnt[x % 10]++; x /= 10; } while (x > 0);` כדי שגם `0` ייספר!"]'::jsonb, 'מערך מונים בגודל 10 סופר כל ספרה בזמן $O(\text{digits})$ ומכריע שוויון לטובת הספרה הקטנה.', 'מערך מונים cnt[10] (40%), טיפול ב-0 עם do-while (35%), שבירת שוויון לספרה הקטנה (25%).', '#include <stdio.h>

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 1;
    /* TODO: count digits 0..9 across n integers and print most frequent */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 1;
    int cnt[10] = {0};
    for (int i = 0; i < n; i++) {
        int x = 0;
        if (scanf("%d", &x) != 1) return 1;
        do {
            cnt[x % 10]++;
            x /= 10;
        } while (x > 0);
    }
    int best = 0;
    for (int d = 1; d < 10; d++) {
        if (cnt[d] > cnt[best]) best = d;
    }
    printf("%d\n", best);
    return 0;
}
', '[{"input":"4\n120 305 0 42\n","expected_output":"0\n","description":"הספרה 0 מופיעה 3 פעמים"},{"input":"3\n77 33 55\n","expected_output":"3\n","description":"שבירת שוויון לספרה הקטנה (3)"},{"input":"2\n999 12\n","expected_output":"9\n","description":"ספרה מובהקת 9"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-03-U2-T3', 'CS-03', 'CS-03-U2', 3, 'c_code', 'קוד C (רמת מבחן): נפת ארתוסתנס לספירת ראשוניים בטווח $[2, n]$', 'כתוב תוכנית C99 הקולטת שלם `n` ($0 \le n \le 10000$) ומדפיסה את מספר המספרים הראשוניים בטווח $[2, n]$ באמצעות **נפת ארתוסתנס**.', NULL, '["אתחל `unsigned char is_comp[10001] = {0};` וסמן `is_comp[m] = 1` מ-`m = p * p` בקפיצות של `p`."]'::jsonb, 'נפת ארתוסתנס בסיבוכיות $O(n \log \log n)$ עם מערך ביטים/בתים.', 'נפה מ-p*p (55%), מקרה קצה n<2 (20%), ספירה מדויקת (25%).', '#include <stdio.h>

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 1;
    /* TODO: Sieve of Eratosthenes up to n <= 10000 */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 1;
    if (n < 2) {
        printf("0\n");
        return 0;
    }
    unsigned char is_comp[10001] = {0};
    for (int p = 2; p * p <= n; p++) {
        if (!is_comp[p]) {
            for (int m = p * p; m <= n; m += p) {
                is_comp[m] = 1;
            }
        }
    }
    int cnt = 0;
    for (int i = 2; i <= n; i++) {
        if (!is_comp[i]) cnt++;
    }
    printf("%d\n", cnt);
    return 0;
}
', '[{"input":"1\n","expected_output":"0\n","description":"אין ראשוניים עד 1"},{"input":"10\n","expected_output":"4\n","description":"ראשוניים עד 10: 2,3,5,7"},{"input":"1000\n","expected_output":"168\n","description":"168 ראשוניים עד 1000"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-03-U3-T1', 'CS-03', 'CS-03-U3', 1, 'multiple_choice', 'חימום: סידור מערך דו-ממדי בזיכרון (Row-Major) וגבולות מערך', 'נתונה מטריצה `int M[3][4]` בשפת C99. איזה ביטוי מתאר נכונה את סדר האיברים הרציף בזיכרון?', '[{"id":"A","label":"סדר שורות (Row-Major): `M[0][0], M[0][1], M[0][2], M[0][3], M[1][0], ...`","is_correct":true},{"id":"B","label":"סדר עמודות (Column-Major): `M[0][0], M[1][0], M[2][0], M[0][1], ...`","is_correct":false},{"id":"C","label":"גישה ל-`M[3][0]` מוגדרת ומחזירה `0`.","is_correct":false},{"id":"D","label":"כל שורה מוקצית בכתובת אקראית ב-Heap.","is_correct":false}]'::jsonb, '["בשפת C האינדקס הימני ביותר משתנה הכי מהר בזיכרון."]'::jsonb, 'התשובה הנכונה היא **A**. מערכים דו-ממדיים סטטיים ב-C מאוחסנים בבלוק רציף יחיד לפי Row-Major, ואינדקסים תקינים הם `0..2` ו-`0..3`.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-03-U3-T2', 'CS-03', 'CS-03-U3', 2, 'math_calc', 'חישוב כתובת בזיכרון ב-Row-Major Order וחתימת פונקציה למטריצה', 'נתונה מטריצה `int M[4][6];` שכתובת ההתחלה שלה היא `1000`, וגודל `int` הוא $4$ בתים.
1. מהי כתובת התא `M[2][5]` בזיכרון (Row-Major Order)?
2. מדוע בחתימת פונקציה ב-C חובה לציין את מספר העמודות `void f(int M[][6], int rows)`?', NULL, '["`offset = (i * COLS + j) * sizeof(int)`.","כדי לחשב `i * COLS + j` הקומפיילר חייב לדעת את `COLS`!"]'::jsonb, '1. היסט: $(2 \cdot 6 + 5) \cdot 4 = 17 \cdot 4 = 68$ ← כתובת **$1068$**.
2. הקומפיילר זקוק ל-`COLS` כדי לחשב את ההיסט `(i * COLS + j)` בזמן קומפילציה. $\blacksquare$', 'חישוב כתובת 1068 (50%), הסבר הנחיצות של COLS (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-03-U3-T3', 'CS-03', 'CS-03-U3', 3, 'c_code', 'קוד C (רמת מבחן): סיבוב מטריצה ריבועית $n\times n$ ב-$90^\circ$ עם כיוון השעון במקום', 'כתוב תוכנית C99 הקולטת $n$ ($1 \le n \le 50$) ומטריצה $n \times n$ של שלמים, מסובבת אותה ב-$90^\circ$ עם כיוון השעון **במקום** (In-Place, ללא מטריצת עזר) ומדפיסה אותה.', NULL, '["סיבוב ב-$90^\\circ$ עם כיוון השעון שקול לשחלוף (Transpose: החלפת `m[i][j]` עם `m[j][i]` ל-`j > i`) ולאחריו היפוך כל שורה!"]'::jsonb, 'שחלוף במקום ואז היפוך שורות מעביר `(i, j) -> (j, i) -> (j, n-1-i)` שהוא בדיוק סיבוב $90^\circ$ עם כיוון השעון.', 'אלגוריתם In-Place תקין (שחלוף + היפוך שורות) ופורמט הדפסה נקי (100%).', '#include <stdio.h>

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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-04-U1-T1', 'CS-04', 'CS-04-U1', 1, 'multiple_choice', 'חימום: העברה לפי ערך (Pass by Value) ומחסנית הקריאות', 'מה יודפס בקוד הבא?
```c
void inc(int x) { x += 10; }
int main(void) {
    int a = 5;
    inc(a);
    printf("%d\n", a);
    return 0;
}
```', '[{"id":"A","label":"`5` — כי ב-C פרמטרים מועברים לפי ערך (עותק מקומי במחסנית הקריאה של `inc`).","is_correct":true},{"id":"B","label":"`15` — כי `inc` משנה ישירות את המשתנה `a`.","is_correct":false},{"id":"C","label":"ערך זבל (Undefined Behavior).","is_correct":false},{"id":"D","label":"`10` — כי `a` מתאפס לפני הקריאה.","is_correct":false}]'::jsonb, '["כדי לשנות משתנה של הפונקציה הקוראת יש להעביר מצביע (`int *p`)."]'::jsonb, 'התשובה הנכונה היא **A**. ל-`inc` מוקצה Stack Frame משלו עם עותק `x=5`, ולכן `a` ב-`main` נותר `5`.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-04-U1-T2', 'CS-04', 'CS-04-U1', 2, 'c_code', 'קוד C: פירוק מודולרי לפונקציות — ספירת ראשוניים בטווח $[L, R]$', 'ממש פונקציית עזר `int is_prime(int x)` וכתוב תוכנית C99 הקולטת שני שלמים `L R` ומדפיסה כמה מספרים ראשוניים קיימים בטווח הסגור $[L, R]$.', NULL, '["טפל נכונה ב-`x < 2` (אינו ראשוני) וב-`x == 2` (ראשוני).","בדוק מחלקים מ-`2` עד `d * d <= x`."]'::jsonb, 'הפרדת לוגיקת הבדיקה לפונקציה טהורה `is_prime(int x)` מאפשרת קוד קריא, נקי ובדיק.', 'פונקציית is_prime תקינה (כולל x<2), מעבר על [L,R] וספירה מדויקת (100%).', '#include <stdio.h>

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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-04-U1-T3', 'CS-04', 'CS-04-U1', 3, 'c_code', 'קוד C (רמת מבחן): העלאה מהירה בחזקה מודולרית $a^b \bmod m$ בפונקציה', 'ממש פונקציה `long long mod_pow(long long a, long long b, long long m)` המחשבת $a^b \bmod m$ בזמן $O(\log b)$ (Binary Exponentiation) עבור $a \ge 0,\; b \ge 0,\; m \ge 1$.', NULL, '["אתחל `res = 1 % m` ו-`base = a % m`.","כל עוד `b > 0`: אם `b % 2 == 1` עדכן `res = (res * base) % m`, ואז `base = (base * base) % m` ו-`b /= 2`."]'::jsonb, 'העלאה בחזקה בינארית פותרת מקרים עם $b \approx 10^9$ במילישנייה אחת (שים לב למקרה קצה `m == 1` שבו התשובה היא `0`).', 'מימוש $O(\log b)$, טיפול ב-$b=0$ וב-$m=1$ ללא overflow (100%).', '#include <stdio.h>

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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-04-U2-T1', 'CS-04', 'CS-04-U2', 1, 'multiple_choice', 'חימום: אורך חיים של משתנה מקומי במסגרת המחסנית (Stack Frame)', 'מדוע אסור להחזיר מפונקציה כתובת של משתנה מקומי שהוגדר בתוכה (`int x = 5; return &x;`)?', '[{"id":"A","label":"כי אסור להשתמש ב-`&` בתוך פונקציה","is_correct":false},{"id":"B","label":"כי ערך `x` נשמר ב-Heap ודולף זיכרון","is_correct":false},{"id":"C","label":"כי מסגרת המחסנית משוחררת בחזרה והכתובת אינה תקפה יותר","is_correct":true},{"id":"D","label":"כי ניתן להחזיר רק `int` מפונקציה","is_correct":false}]'::jsonb, '["בסיום הפונקציה מסגרת המחסנית שלה משתחררת!"]'::jsonb, '**תשובה נכונה: C.** מסגרת המחסנית של הפונקציה משוחררת בחזרה והכתובת הופכת ל-Dangling Pointer.', 'בחירה נכונה באפשרות C — אורך חיים של Stack Frame (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-04-U2-T2', 'CS-04', 'CS-04-U2', 2, 'math_calc', 'מעקב מסגרות מחסנית (Call Stack Trace) על שרשרת קריאות', 'עקוב אחר מחסנית הקריאות וכתוב את הפלט המדויק:
```c
int f(int x) { x += 2; printf("f:%d ", x); return x * 3; }
int g(int x) { int y = f(x + 1); printf("g:%d ", x); return y - x; }
int main(void) {
    int x = 4; int z = g(x);
    printf("m:%d,%d\n", x, z);
    return 0;
}
```', NULL, '["בכל פונקציה יש עותק נפרד משלה של `x` (Pass-by-Value)!","סדר החזרה הוא LIFO: `f` ואז `g` ואז `main`."]'::jsonb, '`f(5)` משנה את ה-`x` שלו ל-`7`, מדפיס `f:7 ` ומחזיר `21`. `g` מדפיס `g:4 ` ומחזיר `17`. `main` מדפיס `m:4,17`.
**פלט מדויק:** `f:7 g:4 m:4,17`. $\blacksquare$', 'מעקב הפרדת מסגרות המחסנית (50%), פלט מדויק f:7 g:4 m:4,17 (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-04-U2-T3', 'CS-04', 'CS-04-U2', 3, 'math_proof', 'רמת מבחן: חישוב צריכת מחסנית (Stack Overflow) והעברת מערך לפונקציה', 'פונקציה מגדירה מערך מקומי `double buf[10000];` ($8$ בתים ל-`double`) וקוראת לעצמה בעומק $120$ קריאות.
1. מהו נפח המחסנית הנדרש ומדוע תתרחש קריסת Stack Overflow במחסנית של $8\text{ MB}$?
2. מה קורה לצריכת המחסנית אם במקום להגדיר את המערך בפנים, מעבירים אותו כפרמטר `double buf[]`?', NULL, '["כל מסגרת צורכת לפחות `80,000` בתים; הכפל ב-120!","מערך שמועבר כפרמטר דועך למצביע (8 בתים בלבד, לא מועתק!)."]'::jsonb, '1. $120 \times 80{,}000 = 9.6\times 10^6\text{ B} \approx 9.16\text{ MB} > 8\text{ MB}$ ← **Stack Overflow**.
2. בהעברת `double buf[]` מועברת רק כתובת ההתחלה (8 בתים ב-64-bit) ללא שכפול המערך על המחסנית. $\blacksquare$', 'חישוב נפח 9.6MB > 8MB (55%), הסבר דעיכת מערך לכתובת (45%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-04-U3-T1', 'CS-04', 'CS-04-U3', 1, 'multiple_choice', 'חימום: משתנה מקומי `static` בתוך פונקציה', 'נתונה הפונקציה `int counter(void) { static int c = 0; c += 2; return c; }`. אילו ערכים היא מחזירה בשלוש קריאות עוקבות?', '[{"id":"A","label":"`2`, `2`, `2`","is_correct":false},{"id":"B","label":"`0`, `0`, `0`","is_correct":false},{"id":"C","label":"`2`, `4`, `6` (נשמר בין קריאות, אך נגיש רק בתוך הפונקציה)","is_correct":true},{"id":"D","label":"שגיאת קומפילציה","is_correct":false}]'::jsonb, '["משתנה מקומי `static` מאותחל פעם אחת ושומר על ערכו בין קריאות."]'::jsonb, '**תשובה נכונה: C.** הקריאות מחזירות `2`, `4`, `6` (ערכו של `c` נשמר בזיכרון הסטטי אך תחום ההכרה שלו נשאר פנימי לפונקציה).', 'בחירה נכונה באפשרות C — התמדת ערך במשתנה static (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-04-U3-T2', 'CS-04', 'CS-04-U3', 2, 'math_calc', 'מעקב Shadowing ותחומי הכרה (Block Scope vs File Scope)', 'עקוב וכתוב את הפלט המדויק:
```c
int x = 10;
int main(void) {
    int x = 20;
    { int x = 30; printf("%d ", x); }
    printf("%d\n", x);
    return 0;
}
```', NULL, '["המשתנה בבלוק הפנימי מסתיר את החיצוניים ומושמד עם סגירת `{ ... }`."]'::jsonb, 'בבלוק הפנימי מודפס `30`, לאחר היציאה ממנו חוזר `x = 20` של `main`. **פלט:** `30 20`. $\blacksquare$', 'מעקב Shadowing (60%), פלט 30 20 (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-04-U3-T3', 'CS-04', 'CS-04-U3', 3, 'c_code', 'קוד C (רמת מבחן): מעקב מקסימום מצטבר עם `static` מקומי (ללא גלובליים!)', 'כתוב תוכנית C99 המגדירה פונקציה `int running_max(int x, int reset)` בעזרת משתנים מקומיים `static` בלבד (ללא משתנים גלובליים): אם `reset != 0` מאתחלת את המקסימום ל-`x`, אחרת מעדכנת אם `x` גדול מהמקסימום ומחזירה את המקסימום המצטבר. התוכנית קולטת `n` זוגות `(x, reset)` ומדפיסה את הערך המוחזר מכל קריאה.', NULL, '["הגדר `static int cur_max = 0;` ו-`static int init = 0;` בתוך `running_max`."]'::jsonb, 'שמירת מצב פנימי בעזרת `static` מקומי כולל תמיכה בערכים שליליים.', 'שימוש ב-static ללא גלובליים (45%), טיפול בשליליים וב-reset (35%), עדכון מקסימום תקין (20%).', '#include <stdio.h>

int running_max(int x, int reset) {
    /* TODO: maintain running max using static local variables only */
    return x;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 1;
    for (int i = 0; i < n; i++) {
        int x = 0, r = 0;
        if (scanf("%d %d", &x, &r) != 2) return 1;
        printf("%d%c", running_max(x, r), i + 1 == n ? ''\n'' : '' '');
    }
    return 0;
}
', '#include <stdio.h>

int running_max(int x, int reset) {
    static int cur_max = 0;
    static int initialized = 0;
    if (reset || !initialized) {
        cur_max = x;
        initialized = 1;
    } else if (x > cur_max) {
        cur_max = x;
    }
    return cur_max;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 1;
    for (int i = 0; i < n; i++) {
        int x = 0, r = 0;
        if (scanf("%d %d", &x, &r) != 2) return 1;
        printf("%d%c", running_max(x, r), i + 1 == n ? ''\n'' : '' '');
    }
    return 0;
}
', '[{"input":"5\n-10 1\n-3 0\n-7 0\n5 1\n2 0\n","expected_output":"-10 -3 -3 5 5\n","description":"ערכים שליליים + איפוס reset"},{"input":"3\n4 0\n9 0\n1 0\n","expected_output":"4 9 9\n","description":"אתחול אוטומטי בקריאה ראשונה"},{"input":"3\n8 1\n-2 1\n-5 0\n","expected_output":"8 -2 -2\n","description":"איפוס לערך שלילי"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-05-U1-T1', 'CS-05', 'CS-05-U1', 1, 'multiple_choice', 'חימום: אופרטור הכתובת (`&`) ואופרטור הגישה לערך (`*`)', 'נתון:
```c
int a = 10, b = 20;
int *p = &a; *p = 35;
p = &b; *p += a;
```
מהם הערכים הסופיים של `a` ו-`b`?', '[{"id":"A","label":"`a = 10, b = 30`","is_correct":false},{"id":"B","label":"`a = 35, b = 55`","is_correct":true},{"id":"C","label":"`a = 55, b = 20`","is_correct":false},{"id":"D","label":"`a = 35, b = 30`","is_correct":false}]'::jsonb, '["`*p = 35` משנה את `a` ל-`35`; אחר כך `p` מצביע ל-`b` ו-`*p += a` מוסיף `35` ל-`b`."]'::jsonb, '**תשובה נכונה: B.** `a = 35`, ו-`b = 20 + 35 = 55`.', 'בחירה נכונה באפשרות B — מעקב מצביעים a=35, b=55 (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-05-U1-T2', 'CS-05', 'CS-05-U1', 2, 'c_code', 'קוד C: החלפת משתנים (`swap`) ומיון שלושה מספרים לפי כתובת (`sort3`)', 'כתוב תוכנית C99 המגדירה `void sort3(int *a, int *b, int *c)` (באמצעות פונקציית עזר `swap` והעברה לפי כתובת) שממיינת שלושה שלמים מהקלט כך ש-`a <= b <= c` ומדפיסה אותם.', NULL, '["שלוש השוואות עם `swap`: `(a, b)`, `(b, c)`, ושוב `(a, b)`!"]'::jsonb, 'מיון 3 משתנים לפי כתובת באמצעות 3 השוואות ו-`swap`.', 'מימוש swap לפי כתובת (40%), מיון מדויק לכל 6 הפרמוטציות (60%).', '#include <stdio.h>

void sort3(int *a, int *b, int *c) {
    /* TODO: sort *a <= *b <= *c using pointer swap */
}

int main(void) {
    int x = 0, y = 0, z = 0;
    if (scanf("%d %d %d", &x, &y, &z) != 3) return 1;
    sort3(&x, &y, &z);
    printf("%d %d %d\n", x, y, z);
    return 0;
}
', '#include <stdio.h>

static void swap(int *x, int *y) {
    int t = *x;
    *x = *y;
    *y = t;
}

void sort3(int *a, int *b, int *c) {
    if (*a > *b) swap(a, b);
    if (*b > *c) swap(b, c);
    if (*a > *b) swap(a, b);
}

int main(void) {
    int x = 0, y = 0, z = 0;
    if (scanf("%d %d %d", &x, &y, &z) != 3) return 1;
    sort3(&x, &y, &z);
    printf("%d %d %d\n", x, y, z);
    return 0;
}
', '[{"input":"9 2 5\n","expected_output":"2 5 9\n","description":"סדר אקראי"},{"input":"4 1 4\n","expected_output":"1 4 4\n","description":"ערכים כפולים"},{"input":"-1 -5 -3\n","expected_output":"-5 -3 -1\n","description":"מספרים שליליים"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-05-U1-T3', 'CS-05', 'CS-05-U1', 3, 'c_code', 'קוד C: מציאת מינימום ומקסימום ומחיקה במקום עם מצביעים', 'כתוב פונקציה `void reverse_range(int *arr, int l, int r)` שהופכת במקום (In-Place) את תת-המערך באינדקסים `[l..r]` באמצעות **אריתמטיקת מצביעים בלבד** (בלי סוגריים מרובעים `[]` בתוך הפונקציה!).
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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-05-U2-T1', 'CS-05', 'CS-05-U2', 1, 'multiple_choice', 'חימום: אריתמטיקת מצביעים וגישה למערך', 'נתון `int a[] = {10, 20, 30, 40};` ו-`int *p = a + 1;`. מהו ערך הביטוי `*(p + 2) - p[-1]`?', '[{"id":"A","label":"`30`, כי `*(p + 2)` הוא `a[3] = 40` ו-`p[-1]` הוא `a[0] = 10`.","is_correct":true},{"id":"B","label":"`20`, כי `*(p + 2)` הוא `a[2] = 30`.","is_correct":false},{"id":"C","label":"שגיאת קומפילציה כי אינדקס שלילי אסור במצביעים.","is_correct":false},{"id":"D","label":"`10`, כי `p` מצביע לאיבר הראשון.","is_correct":false}]'::jsonb, '["ב-C, `p[k]` מוגדר בדיוק כ-`*(p + k)` — מותר `k < 0` כל עוד נשארים בתוך גבולות המערך!"]'::jsonb, 'התשובה הנכונה היא **A**. `p` מצביע אל `a[1]`, לכן `p + 2` מצביע אל `a[3] = 40` ו-`p[-1] = *(p - 1)` הוא `a[0] = 10`. ההפרש הוא `30`.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-05-U2-T2', 'CS-05', 'CS-05-U2', 2, 'math_calc', 'אריתמטיקת מצביעים וחיסור מצביעים (`q - p`)', 'נתון `int arr[6] = {10, 20, 30, 40, 50, 60};`, `int *p = arr + 1;`, `int *q = &arr[5];`.
חשב: (1) `*(p + 2)`, (2) `q - p`, (3) `p[-1]` (האם תקין ב-C ומדוע?).', NULL, '["חיסור מצביעים מחזיר הפרש ב**איברים** (לא בבתים!). `p[-1]` שקול ל-`*(p - 1)`."]'::jsonb, '1. `*(p + 2) = arr[3] = 40`.
2. `q - p = 4` (באיברים).
3. `p[-1] = *(p - 1) = arr[0] = 10` — תקין לחלוטין כי הוא בתוך גבולות `arr`. $\blacksquare$', 'חישוב 40 (30%), q-p=4 (35%), p[-1]=10 ונימוק (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-05-U2-T3', 'CS-05', 'CS-05-U2', 3, 'c_code', 'קוד C (רמת מבחן): חלוקת מערך (Partition) סביב Pivot עם שני מצביעים', 'כתוב פונקציה המשתמשת במצביעים להזזת כל האיברים השליליים/זוגיים — ספציפית: קלוט $n$ ומערך שלמים, והעבר **במקום** את כל המספרים הזוגיים לתחילת המערך תוך שמירה על סדרם היחסי, ואת כל האי-זוגיים להמשך (או מימוש Stable Partition / Two-Pointer). ספציפית, שמור על סדרם היחסי של הזוגיים ושל האי-זוגיים והדפס את המערך.', NULL, '["כתוב פונקציה `void stable_even_odd(int *arr, int n)` שמשתמשת ב-`int *read` ו-`int *write` או הזזה מבוקרת.","זכור שמספר שלילי זוגי מקיים `(*p % 2 == 0)`!"]'::jsonb, 'הזזה מבוקרת בסגנון Insertion-shift עבור כל איבר זוגי שומרת על יציבות מלאה במקום ב-$O(1)$ זיכרון עזר.', 'שמירה על סדר יחסי של זוגיים ואי-זוגיים (כולל שליליים ואפס) באמצעות מצביעים (100%).', '#include <stdio.h>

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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-05-U3-T1', 'CS-05', 'CS-05-U3', 1, 'multiple_choice', 'חימום: ההבדל בין `const int *p` לבין `int * const q`', 'מה מותר ומה אסור עבור `const int *p` לעומת `int * const q`?', '[{"id":"A","label":"שניהם זהים — אסור לשנות גם את המצביע וגם את הערך","is_correct":false},{"id":"B","label":"ב-`const int *p` הערך קבוע והכתובת משתנה; ב-`int * const q` הכתובת קבועה והערך משתנה","is_correct":true},{"id":"C","label":"ב-`const int *p` הכתובת קבועה והערך משתנה","is_correct":false},{"id":"D","label":"ב-`int * const q` אסור לשנות את `*q`","is_correct":false}]'::jsonb, '["קרא מימין לשמאל: ב-`const int *p` הערך קבוע; ב-`int * const q` הכתובת קבועה."]'::jsonb, '**תשובה נכונה: B.** ב-`const int *p` הערך המוצבע קבוע והכתובת משתנה; ב-`int * const q` הכתובת קבועה והערך משתנה.', 'בחירה נכונה באפשרות B — const pointer vs pointer to const (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-05-U3-T2', 'CS-05', 'CS-05-U3', 2, 'c_code', 'קוד C: עדכון מצביע דרך מצביע למצביע (`const int **out_max`)', 'כתוב תוכנית C99 המגדירה `void point_to_max(const int *arr, int n, const int **out_max)` שמעדכנת את `*out_max` שיצביע למופע הראשון של האיבר המקסימלי במערך, וקולטת `n` ($1 \le n \le 100$) שלמים ומדפיסה את הערך המקסימלי ואת האינדקס שלו (`p - arr`).', NULL, '["שמור `const int *best = arr;`, השווה `arr[i] > *best` (גדול ממש כדי לשמור על המופע הראשון!), ועדכן `*out_max = best;`."]'::jsonb, 'העברת כתובת מצביע (`&p`) לפרמטר `const int **` מאפשרת לפונקציה לשנות לאן `p` מצביע.', 'שימוש ב-const int** ועדכון *out_max (55%), מציאת מופע ראשון של מקסימום (45%).', '#include <stdio.h>

void point_to_max(const int *arr, int n, const int **out_max) {
    /* TODO: point *out_max to first maximum element in arr */
    *out_max = arr;
}

int main(void) {
    int n = 0, a[100];
    if (scanf("%d", &n) != 1) return 1;
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    const int *p = NULL;
    point_to_max(a, n, &p);
    printf("%d %ld\n", *p, (long)(p - a));
    return 0;
}
', '#include <stdio.h>

void point_to_max(const int *arr, int n, const int **out_max) {
    const int *best = arr;
    for (int i = 1; i < n; i++) {
        if (arr[i] > *best) best = &arr[i];
    }
    *out_max = best;
}

int main(void) {
    int n = 0, a[100];
    if (scanf("%d", &n) != 1) return 1;
    for (int i = 0; i < n; i++) {
        if (scanf("%d", &a[i]) != 1) return 1;
    }
    const int *p = NULL;
    point_to_max(a, n, &p);
    printf("%d %ld\n", *p, (long)(p - a));
    return 0;
}
', '[{"input":"5\n3 9 4 9 1\n","expected_output":"9 1\n","description":"מופע ראשון של מקסימום כפול"},{"input":"3\n-5 -2 -8\n","expected_output":"-2 1\n","description":"מערך שלילי"},{"input":"1\n42\n","expected_output":"42 0\n","description":"איבר יחיד"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-05-U3-T3', 'CS-05', 'CS-05-U3', 3, 'math_calc', 'רמת מבחן: מעקב מצביע למצביע (`int **`) והחלפת מצביעים', 'עקוב אחר הקוד הבא והסבר מדוע `swap_bad` נכשלת בעוד `swap_ptrs` מצליחה; מה הפלט המדויק?
```c
void swap_bad(int *p, int *q) { int *t = p; p = q; q = t; }
void swap_ptrs(int **pp, int **qq) { int *t = *pp; *pp = *qq; *qq = t; }
int main(void) {
    int a = 1, b = 2; int *pa = &a, *pb = &b;
    swap_bad(pa, pb); printf("%d %d | ", *pa, *pb);
    swap_ptrs(&pa, &pb); printf("%d %d\n", *pa, *pb);
}
```', NULL, '["`swap_bad` מחליפה רק עותקים מקומיים של המצביעים; `swap_ptrs` מקבלת `&pa, &pb` (`int **`) ומחליפה את המשתנים `pa, pb` עצמם!"]'::jsonb, '`swap_bad` לא משנה את `pa, pb` (`1 2`); `swap_ptrs` מחליפה אותם (`2 1`). **פלט:** `1 2 | 2 1`. $\blacksquare$', 'הסבר כישלון swap_bad (45%), הסבר הצלחת int** (35%), פלט 1 2 | 2 1 (20%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-06-U1-T1', 'CS-06', 'CS-06-U1', 1, 'multiple_choice', 'חימום: ההבדל בין `malloc` ל-`calloc` ובדיקת `NULL`', 'מהו ההבדל העיקרי בין `malloc(n * sizeof(int))` לבין `calloc(n, sizeof(int))`?', '[{"id":"A","label":"`calloc` מקצה על ה-Stack ו-`malloc` על ה-Heap","is_correct":false},{"id":"B","label":"זיכרון מ-`calloc` לא דורש `free`","is_correct":false},{"id":"C","label":"`calloc` מאפס את הזיכרון המוקצה ל-0, בעוד `malloc` משאיר ערכי זבל","is_correct":true},{"id":"D","label":"`calloc` לעולם לא מחזיר `NULL`","is_correct":false}]'::jsonb, '["`calloc` גם מקצה וגם מאפס את כל הבתים ל-`0`!"]'::jsonb, '**תשובה נכונה: C.** `calloc` מאפס את הזיכרון המוקצה ל-0, בעוד `malloc` משאיר ערכי זבל; בשניהם חובה לבדוק `!= NULL` ולשחרר עם `free`.', 'בחירה נכונה באפשרות C — calloc מאפס זיכרון (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-06-U1-T2', 'CS-06', 'CS-06-U1', 2, 'math_proof', 'זיהוי ותיקון באג קלאסי ב-`realloc` ודליפת זיכרון (Memory Leak)', 'מדוע השורה `p = realloc(p, new_size * sizeof(int));` היא באג חמור ב-C, ואיך כותבים אותה נכון?', NULL, '["אם `realloc` נכשל הוא מחזיר `NULL` אך הבלוק הישן נשאר מוקצה — ודרסנו את המצביע היחיד אליו!"]'::jsonb, 'דריסה ישירה של `p` גורמת ל-Memory Leak בכישלון `realloc`. תיקון: שמירה במצביע זמני `int *tmp = realloc(p, ...); if (!tmp) { free(p); return NULL; } p = tmp;`. $\blacksquare$', 'זיהוי דליפת זיכרון (50%), תיקון דרך tmp ו-free(p) (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-06-U1-T3', 'CS-06', 'CS-06-U1', 3, 'c_code', 'קוד C (רמת מבחן): סינון מספרים זוגיים למערך דינמי ב-Heap (`malloc` + `free`)', 'כתוב תוכנית C99 הקולטת `n` ($0 \le n \le 100$) ו-`n` שלמים, מסננת את הזוגיים למערך דינמי חדש ב-Heap דרך הפונקציה `int *filter_even(const int *a, int n, int *out_len)`, מדפיסה את הכמות ואת הזוגיים, ומשחררת את כל הזיכרון עם `free`.', NULL, '["ספור תחילה את כמות הזוגיים `cnt`, הקצה `malloc((size_t)cnt * sizeof(int))`, מלא, והחזר `NULL` אם `cnt == 0`."]'::jsonb, 'הקצאה דינמית בגודל מדויק ב-Heap ושחרור מלא ללא דליפות.', 'הקצאה מדויקת ב-Heap (45%), טיפול ב-cnt==0 ו-NULL (25%), מילוי ושחרור free (30%).', '#include <stdio.h>
#include <stdlib.h>

int *filter_even(const int *a, int n, int *out_len) {
    /* TODO: allocate and return array of even elements */
    *out_len = 0;
    return NULL;
}

int main(void) {
    int n = 0, a[100];
    if (scanf("%d", &n) != 1) return 1;
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    int len = 0;
    int *ev = filter_even(a, n, &len);
    printf("%d", len);
    for (int i = 0; i < len; i++) printf(" %d", ev[i]);
    printf("\n");
    free(ev);
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>

int *filter_even(const int *a, int n, int *out_len) {
    int cnt = 0;
    for (int i = 0; i < n; i++) {
        if (a[i] % 2 == 0) cnt++;
    }
    *out_len = cnt;
    if (cnt == 0) return NULL;
    int *res = malloc((size_t)cnt * sizeof(int));
    if (!res) {
        *out_len = 0;
        return NULL;
    }
    int j = 0;
    for (int i = 0; i < n; i++) {
        if (a[i] % 2 == 0) res[j++] = a[i];
    }
    return res;
}

int main(void) {
    int n = 0, a[100];
    if (scanf("%d", &n) != 1) return 1;
    for (int i = 0; i < n; i++) {
        if (scanf("%d", &a[i]) != 1) return 1;
    }
    int len = 0;
    int *ev = filter_even(a, n, &len);
    printf("%d", len);
    for (int i = 0; i < len; i++) printf(" %d", ev[i]);
    printf("\n");
    free(ev);
    return 0;
}
', '[{"input":"6\n3 8 5 0 -4 7\n","expected_output":"3 8 0 -4\n","description":"כולל אפס וזוגי שלילי"},{"input":"3\n1 3 5\n","expected_output":"0\n","description":"אין איברים זוגיים (NULL)"},{"input":"2\n2 4\n","expected_output":"2 2 4\n","description":"כולם זוגיים"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-06-U2-T1', 'CS-06', 'CS-06-U2', 1, 'multiple_choice', 'חימום: מחרוזות ב-C ותו ה-Null Terminator (`''\0''`)', 'כמה בתים (מינימום) יש להקצות ב-`malloc` כדי להעתיק את המחרוזת `"Technion"` באמצעות `strcpy`?', '[{"id":"A","label":"9 בתים — 8 תווים + בית אחד עבור תו הסיום `''\\0''` (`strlen(s) + 1`).","is_correct":true},{"id":"B","label":"8 בתים — בדיוק ערך `strlen(\"Technion\")`.","is_correct":false},{"id":"C","label":"16 בתים — כי כל `char` הוא 2 בתים ב-C.","is_correct":false},{"id":"D","label":"4 בתים — גודל מצביע.","is_correct":false}]'::jsonb, '["`strlen` אינה כוללת את `''\\0''`, בעוד `strcpy` כן מעתיקה אותו!"]'::jsonb, 'התשובה הנכונה היא **A**. תמיד מקצים `strlen(s) + 1` בתים; הקצאה של 8 בתים בלבד גורמת ל-Heap Buffer Overflow.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-06-U2-T2', 'CS-06', 'CS-06-U2', 2, 'c_code', 'קוד C: בדיקת אנגרמה (Anagram) לשתי מחרוזות אותיות קטנות ב-$O(n)$', 'כתוב תוכנית C99 הקולטת שתי מילים (אותיות אנגליות קטנות `a-z`, עד 1000 תווים כל אחת) ומדפיסה `YES` אם הן אנגרמות זו של זו ו-`NO` אחרת.', NULL, '["השתמש במערך מונים `int freq[26] = {0};` — הגדל עבור המחרוזת הראשונה והקטן עבור השנייה.","אם כל 26 התאים שווים ל-`0` בסיום — המילים אנגרמות!"]'::jsonb, 'מערך שכיחויות באורך 26 פותר את הבעיה בזמן $O(|s_1|+|s_2|)$ ובמקום $O(1)$.', 'מערך שכיחויות 26, בדיקת איפוס מלא וטיפול באורכים שונים (100%).', '#include <stdio.h>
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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-06-U2-T3', 'CS-06', 'CS-06-U2', 3, 'c_code', 'קוד C (רמת מבחן): היפוך סדר המילים במחרוזת במקום ($O(n)$ זמן, $O(1)$ זיכרון)', 'כתוב תוכנית C99 הקולטת שורת טקסט (`fgets`, מילים מופרדות ברווח יחיד ללא רווחי קצה), הופכת את סדר המילים **במקום** ומדפיסה את המחרוזת ההפוכה.
למשל `technion ee rules` → `rules ee technion`.', NULL, '["הסר `''\\n''` בסוף הקלט.","הפוך את כל המחרוזת, ואז הפוך כל מילה בנפרד!"]'::jsonb, 'היפוך כולל + היפוך כל מילה נותן היפוך סדר מילים במקום ב-$O(n)$.', 'הסרת \n והיפוך כולל (40%), היפוך כל מילה ושמירת ''\0'' (60%).', '#include <stdio.h>
#include <string.h>

void reverse_words(char *s) {
    /* TODO: reverse order of words in-place */
}

int main(void) {
    char buf[256];
    if (!fgets(buf, sizeof(buf), stdin)) return 1;
    size_t len = strlen(buf);
    if (len > 0 && buf[len - 1] == ''\n'') buf[len - 1] = ''\0'';
    reverse_words(buf);
    printf("%s\n", buf);
    return 0;
}
', '#include <stdio.h>
#include <string.h>

static void rev_span(char *l, char *r) {
    while (l < r) {
        char t = *l;
        *l++ = *r;
        *r-- = t;
    }
}

void reverse_words(char *s) {
    size_t n = strlen(s);
    if (n == 0) return;
    rev_span(s, s + n - 1);
    char *p = s;
    while (*p) {
        char *start = p;
        while (*p && *p != '' '') p++;
        rev_span(start, p - 1);
        if (*p == '' '') p++;
    }
}

int main(void) {
    char buf[256];
    if (!fgets(buf, sizeof(buf), stdin)) return 1;
    size_t len = strlen(buf);
    if (len > 0 && buf[len - 1] == ''\n'') buf[len - 1] = ''\0'';
    reverse_words(buf);
    printf("%s\n", buf);
    return 0;
}
', '[{"input":"technion ee rules\n","expected_output":"rules ee technion\n","description":"שלוש מילים"},{"input":"hello\n","expected_output":"hello\n","description":"מילה יחידה"},{"input":"a b c d\n","expected_output":"d c b a\n","description":"ארבע אותיות"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-06-U3-T1', 'CS-06', 'CS-06-U3', 1, 'multiple_choice', 'חימום: שחרור נכון של מטריצה דינמית `int **mat` ללא דליפות זיכרון', 'הקצית מטריצה דינמית `int **mat` של `R` שורות (`mat` ומערך לכל `mat[i]`). מהו סדר השחרור הנכון?', '[{"id":"A","label":"`free(mat);` בלבד — C משחררת את השורות אוטומטית","is_correct":false},{"id":"B","label":"קודם `free(mat[i])` לכל `0 <= i < R`, ורק בסוף `free(mat)`","is_correct":true},{"id":"C","label":"קודם `free(mat)`, ואז `free(mat[i])`","is_correct":false},{"id":"D","label":"`free(*mat)` בלבד","is_correct":false}]'::jsonb, '["אם תשחרר את `mat` לפני השורות `mat[i]`, תאבד את הכתובות לשורות!"]'::jsonb, '**תשובה נכונה: B.** קודם `free(mat[i])` לכל `0 <= i < R`, ורק בסוף `free(mat)`.', 'בחירה נכונה באפשרות B — שחרור שורות לפני מערך המצביעים (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-06-U3-T2', 'CS-06', 'CS-06-U3', 2, 'math_proof', 'עקרונות Debugging: ניקוי Rollback בכישלון חלקי של הקצאת מטריצה דינמית', 'כתוב פונקציה `int **alloc_matrix(int r, int c)` שמשחררת בצורה נקייה את כל השורות `0..i-1` ואת `mat` אם `malloc` נכשל בשורה `i`.', NULL, '["אם `!mat[i]`: רוץ `for (int j = 0; j < i; j++) free(mat[j]); free(mat); return NULL;`."]'::jsonb, '```c
int **alloc_matrix(int r, int c) {
    int **mat = malloc((size_t)r * sizeof(int *));
    if (!mat) return NULL;
    for (int i = 0; i < r; i++) {
        mat[i] = calloc((size_t)c, sizeof(int));
        if (!mat[i]) {
            for (int j = 0; j < i; j++) free(mat[j]);
            free(mat);
            return NULL;
        }
    }
    return mat;
}
```', 'בדיקת mat==NULL (25%), הקצאת שורות ובדיקת כישלון (30%), Rollback לכל 0..i-1 ו-free(mat) (45%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-06-U3-T3', 'CS-06', 'CS-06-U3', 3, 'c_code', 'קוד C (רמת מבחן): הקצאה דינמית ב-Heap — שרשור $k$ מחרוזות עם מפריד ושחרור מלא', 'כתוב תוכנית C99 הקולטת שלם $k$ ($1 \le k \le 100$) ולאחריו $k$ מילים (ללא רווחים). הקצה דינמית ב-`malloc` מערך מצביעים `char **words` וכן מחרוזת תוצאה יחידה המאחדת את כל המילים עם המפריד `"-"`, הדפס אותה, ושחרר את **כל** הזיכרון הדינמי.', NULL, '["חשב את האורך הכולל: סכום `strlen(words[i])` + `(k - 1)` מפרידים + `1` עבור `''\\0''`.","הקפד לבדוק ש-`malloc` אינו מחזיר `NULL` ולשחרר כל `words[i]` לפני `free(words)`."]'::jsonb, 'חישוב מראש של הגודל המדויק מונע הקצאות מיותרות ומאפשר שחרור נקי ללא דליפות.', 'הקצאה דינמית מדויקת כולל `''\0''`, שרשור עם `-` ללא תו עודף, ושחרור כל הבלוקים (100%).', '#include <stdio.h>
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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-07-U1-T1', 'CS-07', 'CS-07-U1', 1, 'multiple_choice', 'חימום: ניתוח סיבוכיות זמן של לולאה כפולה עם הכפלה', 'מהי סיבוכיות הזמן של הלולאה הבאה כפונקציה של $n$?
```c
for (int i = 1; i < n; i *= 2)
    for (int j = 0; j < n; ++j)
        sum += 1;
```', '[{"id":"A","label":"$O(n \\log n)$ — הלולאה החיצונית רצה $\\lceil \\log_2 n \\rceil$ פעמים והפנימית $n$ פעמים.","is_correct":true},{"id":"B","label":"$O(n^2)$ — כי יש שתי לולאות מקוננות.","is_correct":false},{"id":"C","label":"$O(n)$ — כי `i` מוכפל בכל איטרציה.","is_correct":false},{"id":"D","label":"$O(\\log n)$ — כי הלולאה החיצונית לוגריתמית.","is_correct":false}]'::jsonb, '["ספור כמה פעמים אפשר להכפיל 1 ב-2 לפני שמגיעים ל-$n$."]'::jsonb, 'התשובה הנכונה היא **A**. `i` מקבל ערכים $1, 2, 4, \dots, 2^k < n$ (כ-$\log_2 n$ איטרציות) וכל אחת מבצעת $n$ צעדים, סה"כ $\Theta(n \log n)$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-07-U1-T2', 'CS-07', 'CS-07-U1', 2, 'math_calc', 'ניתוח סיבוכיות זמן מדויק $\Theta(\cdot)$ של 3 תבניות לולאות קלאסיות', 'קבע את סיבוכיות הזמן ההדוקה $\Theta(\cdot)$ של כל קטע ונמק:
1. `for (int i = 0; i < n; i++) for (int j = i; j < n; j++) sum++;`
2. `for (int i = 1; i <= n; i *= 2) for (int j = 0; j < i; j++) sum++;`
3. `for (int i = 1; i <= n; i++) for (int j = i; j <= n; j += i) sum++;`', NULL, '["ב-1: סכום חשבוני; ב-2: טור הנדסי $1+2+\\dots+n < 2n$; ב-3: טור הרמוני $n H_n$."]'::jsonb, '1. **$\Theta(n^2)$**. 2. **$\Theta(n)$** (טור הנדסי!). 3. **$\Theta(n \log n)$** (טור הרמוני). $\blacksquare$', 'סעיף 1 Θ(n²) (30%), סעיף 2 Θ(n) (35%), סעיף 3 Θ(n log n) (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-07-U1-T3', 'CS-07', 'CS-07-U1', 3, 'math_proof', 'רמת מבחן: הוכחת $3n^2 + 5n + 7 = O(n^2)$ לפי הגדרה ושלילת $2^{2n} = O(2^n)$', '1. הוכח ישירות לפי ההגדרה הפורמלית כי $3n^2 + 5n + 7 = O(n^2)$.
2. הוכח בשלילה כי $2^{2n} \ne O(2^n)$.', NULL, '["ב-1: בחר $c=15, n_0=1$. ב-2: חלק ב-$2^n$ וקבל $2^n \\le c$ — סתירה!"]'::jsonb, '1. ל-$c=15, n_0=1$: לכל $n \ge 1$, $3n^2+5n+7 \le 15n^2$.
2. נניח $2^{2n} \le c\cdot 2^n$ לכל $n \ge n_0 \implies 2^n \le c$ לכל $n \ge n_0$ — סתירה כי $2^n \to \infty$. $\blacksquare$', 'הוכחת O(n²) עם c,n0 (45%), הפרכת 2^(2n)=O(2^n) בשלילה (55%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-07-U2-T1', 'CS-07', 'CS-07-U2', 1, 'multiple_choice', 'חימום: מניעת גלישת `int` בחישוב `mid` בחיפוש בינארי', 'מדוע ב-C נהוג לכתוב `int mid = low + (high - low) / 2;` במקום `(low + high) / 2`?', '[{"id":"A","label":"כדי למנוע Integer Overflow כאשר `low + high > INT_MAX`","is_correct":true},{"id":"B","label":"כדי לשפר את הסיבוכיות ל-$O(1)$","is_correct":false},{"id":"C","label":"כי `(low + high) / 2` מחזיר `double`","is_correct":false},{"id":"D","label":"כדי לעבוד גם על מערך לא ממוין","is_correct":false}]'::jsonb, '["מה קורה אם `low + high > INT_MAX`?!"]'::jsonb, '**תשובה נכונה: A.** כדי למנוע Signed Integer Overflow כאשר `low + high > INT_MAX`.', 'בחירה נכונה באפשרות A — מניעת Overflow ב-mid (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-07-U2-T2', 'CS-07', 'CS-07-U2', 2, 'c_code', 'קוד C: חיפוש בינארי — מופע ראשון במערך ממוין עם כפילויות', 'נתון מערך ממוין בסדר לא-יורד (ייתכנו כפילויות!) וערך `target`.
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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-07-U2-T3', 'CS-07', 'CS-07-U2', 3, 'c_code', 'קוד C (רמת מבחן): חיפוש בינארי במערך ממוין מסובב (Rotated Sorted Array)', 'מערך ממוין בסדר עולה חד (ללא כפילויות) סובב מעגלית במספר לא ידוע של צעדים (למשל `4 5 6 7 0 1 2`).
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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-07-U3-T1', 'CS-07', 'CS-07-U3', 1, 'multiple_choice', 'חימום: מיון הכנסה (Insertion Sort) מול Selection Sort', 'איזה מבין המיונים האיטרטיביים רץ ב-$O(n)$ על מערך ממוין והוא יציב, והאם Selection Sort יציב?', '[{"id":"A","label":"Selection Sort רץ ב-$O(n)$ והוא יציב","is_correct":false},{"id":"B","label":"Insertion Sort רץ ב-$O(n)$ והוא יציב; Selection Sort תמיד $\\Theta(n^2)$ ואינו יציב","is_correct":true},{"id":"C","label":"שניהם רצים ב-$O(n \\log n)$","is_correct":false},{"id":"D","label":"Bubble Sort (ללא דגל) רץ ב-$O(n)$","is_correct":false}]'::jsonb, '["ב-Insertion Sort הלולאה הפנימית עוצרת מיד על מערך ממוין ($O(n)$) והוא יציב; Selection Sort אינו יציב!"]'::jsonb, '**תשובה נכונה: B.** Insertion Sort הוא $O(n)$ על מערך ממוין ויציב; Selection Sort תמיד $\Theta(n^2)$ ולא יציב.', 'בחירה נכונה באפשרות B — Insertion vs Selection Sort (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-07-U3-T2', 'CS-07', 'CS-07-U3', 2, 'c_code', 'קוד C: מימוש Insertion Sort ומניית מספר ההזזות (Shifts)', 'כתוב תוכנית C99 הקולטת `n` ($1 \le n \le 100$) ו-`n` שלמים, ממיינת בעזרת **Insertion Sort**, ומדפיסה את מספר ההזזות (`a[j+1] = a[j]`) בשורה ראשונה ואת המערך הממוין בשורה שנייה.', NULL, '["שמור `key = a[i]`, וכל עוד `j >= 0 && a[j] > key`, בצע `a[j+1] = a[j]; j--; shifts++;`."]'::jsonb, 'Insertion Sort יציב שסופר את מספר ההזזות (השווה למספר ההיפוכים במערך!).', 'מימוש Insertion Sort תקין (60%), ספירה מדויקת של ההזזות (40%).', '#include <stdio.h>

int main(void) {
    int n = 0, a[100];
    if (scanf("%d", &n) != 1) return 1;
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    /* TODO: Insertion Sort + print shift count on line 1 and sorted array on line 2 */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    int n = 0, a[100];
    if (scanf("%d", &n) != 1) return 1;
    for (int i = 0; i < n; i++) {
        if (scanf("%d", &a[i]) != 1) return 1;
    }
    int shifts = 0;
    for (int i = 1; i < n; i++) {
        int key = a[i];
        int j = i - 1;
        while (j >= 0 && a[j] > key) {
            a[j + 1] = a[j];
            j--;
            shifts++;
        }
        a[j + 1] = key;
    }
    printf("%d\n", shifts);
    for (int i = 0; i < n; i++) printf("%d%c", a[i], i + 1 == n ? ''\n'' : '' '');
    return 0;
}
', '[{"input":"4\n4 1 3 2\n","expected_output":"4\n1 2 3 4\n","description":"4 הזזות"},{"input":"4\n1 2 3 4\n","expected_output":"0\n1 2 3 4\n","description":"כבר ממוין — 0 הזזות"},{"input":"4\n4 3 2 1\n","expected_output":"6\n1 2 3 4\n","description":"ממוין הפוך — n(n-1)/2=6 הזזות"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-07-U3-T3', 'CS-07', 'CS-07-U3', 3, 'math_proof', 'רמת מבחן: דוגמה נגדית לאי-יציבות Selection Sort ושמורת Insertion Sort', '1. תן מערך בן 3 איברים המוכיח ש-Selection Sort **אינו יציב**.
2. נסח את שמורת הלולאה של Insertion Sort והוכח שבמערך יורד ממש יש $\frac{n(n-1)}{2}$ הזזות.', NULL, '["ב-`[2a, 2b, 1]`, ההחלפה הראשונה שמה את `2a` אחרי `2b`!"]'::jsonb, '1. על `[2a, 2b, 1]`: Selection Sort מחליף `a[0]=2a` עם המינימום `1` ← `[1, 2b, 2a]`, סדר `2a, 2b` התהפך ← **לא יציב**.
2. שמורת Insertion Sort: `a[0..i-1]` ממוין. במערך יורד ממש `a[i]` מוזז `i` פעמים ← $\sum_{i=1}^{n-1} i = \frac{n(n-1)}{2}$. $\blacksquare$', 'דוגמה נגדית לאי-יציבות Selection Sort (50%), שמורה וסכום n(n-1)/2 (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-08-U1-T1', 'CS-08', 'CS-08-U1', 1, 'multiple_choice', 'חימום: תנאי עצירה ועומק מחסנית ברקורסיה', 'מהו מספר הקריאות הרקורסיביות ועומק המחסנית המרבי של פיבונאצ''י נאיבי `fib(n) = fib(n-1) + fib(n-2)`?', '[{"id":"A","label":"זמן מעריכי $O(2^n)$ (ליתר דיוק $\\Theta(\\varphi^n)$), אך עומק מחסנית ליניארי $O(n)$.","is_correct":true},{"id":"B","label":"זמן $O(n)$ ועומק מחסנית $O(n)$.","is_correct":false},{"id":"C","label":"זמן מעריכי $O(2^n)$ וגם עומק מחסנית מעריכי $O(2^n)$.","is_correct":false},{"id":"D","label":"זמן $O(n^2)$ ועומק מחסנית $O(\\log n)$.","is_correct":false}]'::jsonb, '["זכור: מחסנית הקריאות מחזיקה בכל רגע רק **מסלול אחד** מהשורש לעלה בעץ הרקורסיה!"]'::jsonb, 'התשובה הנכונה היא **A**. עץ הקריאות מכיל $\Theta(\varphi^n)$ צמתים (חישובים כפולים), אך גובה העץ הוא $n$ ולכן סיבוכיות המקום במחסנית היא $O(n)$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-08-U1-T2', 'CS-08', 'CS-08-U1', 2, 'c_code', 'קוד C: סכום ספרות רקורסיבי (ללא לולאות!)', 'כתוב תוכנית C99 הקולטת שלם אי-שלילי `n` ומדפיסה את סכום ספרותיו באמצעות פונקציה **רקורסיבית** `int sum_digits(int n)` (ללא לולאות!).', NULL, '["תנאי עצירה: `if (n < 10) return n;`.","צעד רקורסיבי: `(n % 10) + sum_digits(n / 10)`."]'::jsonb, 'רקורסיה ישירה על חלוקה ב-10 עם תנאי עצירה `n < 10`.', 'תנאי עצירה n<10 (35%), צעד רקורסיבי ללא לולאות (65%).', '#include <stdio.h>

int sum_digits(int n) {
    /* TODO: recursively return sum of digits of n >= 0 */
    return 0;
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 1;
    printf("%d\n", sum_digits(n));
    return 0;
}
', '#include <stdio.h>

int sum_digits(int n) {
    if (n < 10) return n;
    return (n % 10) + sum_digits(n / 10);
}

int main(void) {
    int n = 0;
    if (scanf("%d", &n) != 1) return 1;
    printf("%d\n", sum_digits(n));
    return 0;
}
', '[{"input":"0\n","expected_output":"0\n","description":"מקרה בסיס 0"},{"input":"9\n","expected_output":"9\n","description":"ספרה אחת"},{"input":"20495\n","expected_output":"20\n","description":"מספר מרובה ספרות"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-08-U1-T3', 'CS-08', 'CS-08-U1', 3, 'c_code', 'קוד C: ספירת דרכים לטפס $n$ מדרגות (1 או 2 צעדים) עם Memoization רקורסיבי', 'כתוב פונקציה רקורסיבית עם מערך זיכרון (Memoization) המחשבת בכמה דרכים ניתן לעלות $n$ מדרגות ($0 \le n \le 50$) כאשר בכל צעד ניתן לעלות מדרגה 1 או 2 מדרגות.', NULL, '["תנאי בסיס: `ways(0) = 1`, `ways(1) = 1`; אחרת `ways(n) = ways(n-1) + ways(n-2)`.","שמור תוצאות ב-`long long memo[55]` (מאותחל ל-`-1`) כדי להימנע מזמן מעריכי!"]'::jsonb, 'Memoization מוריד את הסיבוכיות מ-$O(2^n)$ ל-$O(n)$ ומאפשר חישוב מידי גם עבור $n=50$.', 'רקורסיה + Memoization ב-long long, טיפול ב-n=0,1,50 ללא timeout (100%).', '#include <stdio.h>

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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-08-U2-T1', 'CS-08', 'CS-08-U2', 1, 'multiple_choice', 'חימום: למה משתמשים בפונקציית מעטפת (Wrapper) ברקורסיה על מערכים?', 'מדוע ב-C נהוג לממש רקורסיה על מערך או מחרוזת עם פונקציית Wrapper ו-Helper פנימית?', '[{"id":"A","label":"כדי לשמור על חתימה נקייה ולהעביר ל-Helper אינדקסים/מצביעים בלי לשכפל את המערך","is_correct":true},{"id":"B","label":"כי ב-C אסור לפונקציה לקרוא לעצמה ישירות","is_correct":false},{"id":"C","label":"כי Wrapper מבטל את ה-Call Stack","is_correct":false},{"id":"D","label":"רק עבור מערכים דו-ממדיים","is_correct":false}]'::jsonb, '["ה-Wrapper שומרת על ממשק נקי ומעבירה ל-Helper אינדקסים `lo, hi` ב-$O(1)$ בלי לשכפל את המערך!"]'::jsonb, '**תשובה נכונה: A.** לשמירה על חתימה נקייה ולהעברת אינדקסים/מצביעים ל-Helper בלי להעתיק מערכים.', 'בחירה נכונה באפשרות A — תפקיד Wrapper ו-Helper (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-08-U2-T2', 'CS-08', 'CS-08-U2', 2, 'c_code', 'קוד C: חיפוש בינארי רקורסיבי עם Wrapper על מערך ממוין', 'כתוב תוכנית C99 הקולטת `n` ($0 \le n \le 100$), `target`, ו-`n` שלמים ממוינים עולה, ומדפיסה את האינדקס של `target` (או `-1`) בעזרת פונקציית מעטפת `bsearch_rec` ופונקציית עזר רקורסיבית `bs_help(a, lo, hi, target)`.', NULL, '["תנאי עצירה: `if (lo > hi) return -1;`.","`mid = lo + (hi - lo) / 2` ופנייה רקורסיבית לחצי המתאים."]'::jsonb, 'חיפוש בינארי רקורסיבי עם Wrapper בעומק מחסנית $O(\log n)$.', 'Wrapper + Helper רקורסיבי (45%), תנאי עצירה ו-mid (35%), טיפול באי-מציאה ומערך ריק (20%).', '#include <stdio.h>

int bsearch_rec(const int a[], int n, int target) {
    /* TODO: call recursive helper(a, 0, n - 1, target) */
    return -1;
}

int main(void) {
    int n = 0, t = 0, a[100];
    if (scanf("%d %d", &n, &t) != 2) return 1;
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    printf("%d\n", bsearch_rec(a, n, t));
    return 0;
}
', '#include <stdio.h>

static int bs_help(const int a[], int lo, int hi, int t) {
    if (lo > hi) return -1;
    int mid = lo + (hi - lo) / 2;
    if (a[mid] == t) return mid;
    if (a[mid] < t) return bs_help(a, mid + 1, hi, t);
    return bs_help(a, lo, mid - 1, t);
}

int bsearch_rec(const int a[], int n, int target) {
    return bs_help(a, 0, n - 1, target);
}

int main(void) {
    int n = 0, t = 0, a[100];
    if (scanf("%d %d", &n, &t) != 2) return 1;
    for (int i = 0; i < n; i++) {
        if (scanf("%d", &a[i]) != 1) return 1;
    }
    printf("%d\n", bsearch_rec(a, n, t));
    return 0;
}
', '[{"input":"5 14\n2 5 9 14 21\n","expected_output":"3\n","description":"מציאה בחצי ימני"},{"input":"5 2\n2 5 9 14 21\n","expected_output":"0\n","description":"קצה שמאלי"},{"input":"5 10\n2 5 9 14 21\n","expected_output":"-1\n","description":"איבר לא קיים"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-08-U2-T3', 'CS-08', 'CS-08-U2', 3, 'c_code', 'קוד C (רמת מבחן): בדיקת פלינדרום רקורסיבית על מחרוזת (התעלמות מרווחים ורישיות)', 'כתוב פונקציה רקורסיבית `int is_pal_rec(const char *s, int l, int r)` הבודקת האם מחרוזת נתונה (שורה שלמה עד 500 תווים) היא פלינדרום תוך התעלמות מתווים שאינם אלפאנומריים ומהבדלי אות גדולה/קטנה. הדפס `YES` או `NO`.', NULL, '["השתמש ב-`<ctype.h>`: `isalnum((unsigned char)s[l])` ו-`tolower((unsigned char)s[l])`.","אם `l >= r` החזר `1`; אם `s[l]` לא אלפאנומרי החזר `is_pal_rec(s, l+1, r)` ובדומה ל-`r`."]'::jsonb, 'דילוג רקורסיבי משני הקצוות עם `isalnum` ו-`tolower` מטפל בכל סימני הפיסוק וההבדלים בין אותיות גדולות וקטנות.', 'רקורסיה תקינה על שני מצביעי קצה, טיפול בפיסוק/רישיות ומקרה קצה ריק (100%).', '#include <stdio.h>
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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-08-U3-T1', 'CS-08', 'CS-08-U3', 1, 'multiple_choice', 'חימום: נוסחת הנסיגה והפתרון של מגדלי האנוי (Towers of Hanoi)', 'עבור מגדלי האנוי עם $n$ דיסקיות, מהי נוסחת הנסיגה למספר הצעדים המינימלי $T(n)$ ומה הפתרון הסגור?', '[{"id":"A","label":"$T(n) = T(n-1) + n$, פתרון $\\Theta(n^2)$","is_correct":false},{"id":"B","label":"$T(n) = 2T(n-1) + 1$, פתרון $2^n - 1 = \\Theta(2^n)$","is_correct":true},{"id":"C","label":"$T(n) = 2T(n/2) + 1$, פתרון $\\Theta(n)$","is_correct":false},{"id":"D","label":"$T(n) = 2T(n-1) + n$, פתרון $n^2$","is_correct":false}]'::jsonb, '["מעבירים $n-1$ דיסקיות לעזר, אחת ליעד, ועוד $n-1$ ליעד."]'::jsonb, '**תשובה נכונה: B.** $T(n) = 2T(n-1) + 1$, פתרון סגור $2^n - 1 = \Theta(2^n)$.', 'בחירה נכונה באפשרות B — מגדלי האנוי 2^n-1 (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-08-U3-T2', 'CS-08', 'CS-08-U3', 2, 'math_calc', 'פתרון 3 נוסחאות נסיגה קלאסיות בפרישה ($n = 2^k, T(1) = 1$)', 'מצא $\Theta(\cdot)$ עבור: (1) $T(n) = T(n/2) + 1$; (2) $T(n) = 2T(n/2) + 1$; (3) $T(n) = 2T(n/2) + n$.', NULL, '["פרוש $k = \\log_2 n$ רמות; שים לב שב-(2) העלים שולטים ($2n - 1 = \\Theta(n)$) וב-(3) כל רמה תורמת $n$!"]'::jsonb, '1. $\Theta(\log n)$. 2. $2n - 1 = \Theta(n)$. 3. $n + n\log_2 n = \Theta(n \log n)$. $\blacksquare$', 'נסיגה 1 Θ(log n) (30%), נסיגה 2 Θ(n) (35%), נסיגה 3 Θ(n log n) (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-08-U3-T3', 'CS-08', 'CS-08-U3', 3, 'math_proof', 'רמת מבחן: זמן אקספוננציאלי מול מקום ליניארי ($\Theta(n)$) במגדלי האנוי ובפיבונאצ''י', '1. הסבר מדוע מגדלי האנוי רצים בזמן $\Theta(2^n)$ אך צורכים **זיכרון מחסנית $\Theta(n)$ בלבד**.
2. הוכח כי פיבונאצ''י נאיבי $T(n) = T(n-1) + T(n-2) + 1$ מקיים $T(n) \ge 2^{\lfloor n/2 \rfloor}$.', NULL, '["זיכרון המחסנית שווה לגובה מסלול אחד פעיל בעץ הקריאות!","$T(n) > 2T(n-2)$."]'::jsonb, '1. בכל רגע קיים על ה-Call Stack רק מסלול אחד מהשורש לעלה בעומק $\le n$, כי מסגרת הקריאה השמאלית משוחררת לפני הקריאה הימנית ← מקום $\Theta(n)$.
2. $T(n) > 2T(n-2) > 4T(n-4) > \dots \ge 2^{\lfloor n/2 \rfloor}$. $\blacksquare$', 'הבחנת זמן מול עומק מחסנית Θ(n) (55%), חסם אקספוננציאלי לפיבונאצ''י (45%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-09-U1-T1', 'CS-09', 'CS-09-U1', 1, 'multiple_choice', 'חימום: יציבות, זמן ומקום עזר של Merge Sort', 'מהן התכונות המדויקות של **Merge Sort** (על מערך בגודל $n$) במקרה הגרוע?', '[{"id":"A","label":"זמן $\\Theta(n \\log n)$ תמיד, מקום עזר $\\Theta(n)$, יציב","is_correct":true},{"id":"B","label":"זמן $\\Theta(n^2)$ במקרה הגרוע, מקום עזר $O(1)$","is_correct":false},{"id":"C","label":"זמן $\\Theta(n \\log n)$, מקום עזר $O(1)$, לא יציב","is_correct":false},{"id":"D","label":"זמן $\\Theta(n)$ על מערך ממוין","is_correct":false}]'::jsonb, '["חלוקה תמיד לחצי ← $\\Theta(n\\log n)$ תמיד; מיזוג דורש $\\Theta(n)$ זיכרון עזר והשוואת `<=` שומרת על יציבות."]'::jsonb, '**תשובה נכונה: A.** זמן $\Theta(n \log n)$ תמיד, מקום עזר $\Theta(n)$, ומיון יציב.', 'בחירה נכונה באפשרות A — תכונות Merge Sort (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-09-U1-T2', 'CS-09', 'CS-09-U1', 2, 'c_code', 'קוד C: מימוש Merge Sort מלא על מערך שלמים', 'ממש את אלגוריתם **Merge Sort** בשפת C99 (עם הקצאה דינמית של מערך העזר `tmp` ושחרורו). קלוט $n$ ($1 \le n \le 10000$) ולאחריו $n$ שלמים, מיין בסדר עולה והדפס.', NULL, '["הקצה `int *tmp = malloc(n * sizeof(int))` פעם אחת ב-`main` והעבר אותו ל-`merge_sort`.","מזג את `[l..mid]` ואת `[mid+1..r]` לתוך `tmp` והעתק חזרה."]'::jsonb, 'הקצאת מערך עזר יחיד לכל אורך הריצה מונעת קריאות `malloc`/`free` חוזרות בעומק הרקורסיה ומבטיחה $O(n\log n)$ נקי.', 'מימוש מיון מיזוג תקין, טיפול בכפילויות ובמספרים שליליים, שחרור זיכרון (100%).', '#include <stdio.h>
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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-09-U1-T3', 'CS-09', 'CS-09-U1', 3, 'c_code', 'קוד C (רמת מבחן): ספירת היפוכים (Inversions) במערך ב-$O(n \log n)$', 'זוג אינדקסים $(i, j)$ נקרא **היפוך** אם $i < j$ וגם $a[i] > a[j]$.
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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-09-U2-T1', 'CS-09', 'CS-09-U2', 1, 'multiple_choice', 'חימום: השוואת Merge Sort מול Quick Sort במקרה הגרוע ובמקום', 'איזו מהטענות הבאות **נכונה** לגבי Merge Sort ו-Quick Sort (עם בחירת pivot קבועה של האיבר האחרון)?', '[{"id":"A","label":"Merge Sort מבטיח $O(n\\log n)$ גם במקרה הגרוע (ודורש $O(n)$ מקום עזר), בעוד Quick Sort עלול להידרדר ל-$O(n^2)$ על מערך ממוין.","is_correct":true},{"id":"B","label":"Merge Sort פועל במקום ב-$O(1)$ מקום עזר ו-Quick Sort יציב תמיד.","is_correct":false},{"id":"C","label":"שניהם פועלים ב-$O(n\\log n)$ מובטח במקרה הגרוע.","is_correct":false},{"id":"D","label":"Quick Sort איטי יותר מ-Insertion Sort בממוצע.","is_correct":false}]'::jsonb, '["בדוק מה קורה בעץ החלוקה של Quick Sort כאשר ה-pivot הוא תמיד המקסימום או המינימום."]'::jsonb, 'התשובה הנכונה היא **A**. Merge Sort יציב ומובטח $O(n\log n)$ במקרה הגרוע עם $O(n)$ מקום עזר, ואילו Quick Sort מהיר מאוד בממוצע ובמקום ($O(\log n)$ מחסנית) אך מגיע ל-$O(n^2)$ במערך ממוין עם pivot קבוע.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-09-U2-T2', 'CS-09', 'CS-09-U2', 2, 'c_code', 'קוד C: מימוש Lomuto Partition ו-Quick Sort מלא במקום', 'כתוב תוכנית C99 הקולטת `n` ($1 \le n \le 100$) ו-`n` שלמים, ממיינת אותם במקום באמצעות **Quick Sort** (עם `partition`), ומדפיסה את המערך הממוין.', NULL, '["ב-Lomuto Partition: `pivot = a[hi]`, סרוק `j = lo..hi-1`, אם `a[j] <= pivot` החלף `a[i++]` ו-`a[j]`; בסוף החלף `a[i]` עם `a[hi]` והחזר `i`."]'::jsonb, 'Quick Sort במקום עם Lomuto Partition ורקורסיה על שני החצאים.', 'מימוש Partition במקום (55%), רקורסיה עם lo>=hi (45%).', '#include <stdio.h>

void quick_sort(int a[], int n) {
    /* TODO: implement in-place Quick Sort with Partition */
}

int main(void) {
    int n = 0, a[100];
    if (scanf("%d", &n) != 1) return 1;
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    quick_sort(a, n);
    for (int i = 0; i < n; i++) printf("%d%c", a[i], i + 1 == n ? ''\n'' : '' '');
    return 0;
}
', '#include <stdio.h>

static void sw(int *x, int *y) {
    int t = *x;
    *x = *y;
    *y = t;
}

static int partition(int a[], int lo, int hi) {
    int pivot = a[hi];
    int i = lo;
    for (int j = lo; j < hi; j++) {
        if (a[j] <= pivot) {
            sw(&a[i], &a[j]);
            i++;
        }
    }
    sw(&a[i], &a[hi]);
    return i;
}

static void qs(int a[], int lo, int hi) {
    if (lo >= hi) return;
    int p = partition(a, lo, hi);
    qs(a, lo, p - 1);
    qs(a, p + 1, hi);
}

void quick_sort(int a[], int n) {
    if (n > 1) qs(a, 0, n - 1);
}

int main(void) {
    int n = 0, a[100];
    if (scanf("%d", &n) != 1) return 1;
    for (int i = 0; i < n; i++) {
        if (scanf("%d", &a[i]) != 1) return 1;
    }
    quick_sort(a, n);
    for (int i = 0; i < n; i++) printf("%d%c", a[i], i + 1 == n ? ''\n'' : '' '');
    return 0;
}
', '[{"input":"7\n9 -2 5 5 0 12 1\n","expected_output":"-2 0 1 5 5 9 12\n","description":"מערך עם שליליים וכפילויות"},{"input":"4\n4 3 2 1\n","expected_output":"1 2 3 4\n","description":"ממוין הפוך"},{"input":"1\n7\n","expected_output":"7\n","description":"איבר יחיד"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-09-U2-T3', 'CS-09', 'CS-09-U2', 3, 'math_proof', 'רמת מבחן: מקרה גרוע של Quick Sort ($\Theta(n^2)$) וניתוח חלוקת 90/10', '1. תאר קלט שגורם ל-Quick Sort (עם `pivot = a[hi]`) לרוץ ב-$\Theta(n^2)$ ובעומק מחסנית $\Theta(n)$.
2. מהי סיבוכיות $T(n) = T(n/10) + T(9n/10) + n$ (חלוקה ביחס קבוע $1:9$)? נמק באמצעות עץ הרקורסיה!', NULL, '["ב-1: מערך ממוין עולה/יורד נותן $T(n) = T(n-1) + n$.","ב-2: גובה המסלול הארוך הוא $\\log_{10/9} n = \\Theta(\\log n)$, ובכל רמה העבודה $\\le n$!"]'::jsonb, '1. מערך ממוין (עולה או יורד) נותן חלוקה $0$ ו-$n-1$: $T(n) = T(n-1) + \Theta(n) = \Theta(n^2)$, עומק מחסנית $\Theta(n)$.
2. בעץ הרקורסיה עבודה בכל רמה $\le n$, וגובה העץ $\log_{10/9} n = \Theta(\log n)$ ← ולכן עדיין **$\Theta(n \log n)$**! $\blacksquare$', 'מקרה גרוע ממוין Θ(n²) (45%), ניתוח עץ 90/10 והסקת Θ(n log n) (55%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-09-U3-T1', 'CS-09', 'CS-09-U3', 1, 'multiple_choice', 'חימום: איך Counting Sort "עוקף" את החסם התחתון $\Omega(n \log n)$?', 'מדוע אין סתירה בין החסם התחתון $\Omega(n \log n)$ לבין זמן הריצה $O(n + k)$ של Counting Sort?', '[{"id":"A","label":"יש סתירה מתמטית","is_correct":false},{"id":"B","label":"Counting Sort בעצם רץ ב-$O(n \\log n)$","is_correct":false},{"id":"C","label":"אין סתירה: $\\Omega(n \\log n)$ חל רק על מיון השוואות, ו-Counting Sort מנצל טווח שלמים $[0, k]$ ללא השוואות","is_correct":true},{"id":"D","label":"Counting Sort עובד רק על מערכים ממוינים","is_correct":false}]'::jsonb, '["החסם $\\Omega(n \\log n)$ חל על מיון מבוסס **השוואות** בלבד!"]'::jsonb, '**תשובה נכונה: C.** $\Omega(n \log n)$ תקף רק למיון מבוסס השוואות; Counting Sort מנצל טווח ערכים שלמים $[0, k]$ כאינדקסים ללא השוואות.', 'בחירה נכונה באפשרות C — מיון השוואות מול מיון ליניארי (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-09-U3-T2', 'CS-09', 'CS-09-U3', 2, 'c_code', 'קוד C: מימוש Counting Sort ב-$O(n + k)$ לטווח ציונים $[0, 100]$', 'כתוב תוכנית C99 הקולטת `n` ($1 \le n \le 100$) ו-`n` ציונים בטווח `[0, 100]`, ממיינת אותם ב-$O(n + 101)$ באמצעות **Counting Sort** ומדפיסה אותם.', NULL, '["הגדר `int cnt[101] = {0};`, ספור כל ציון, ומלא חזרה מ-0 עד 100."]'::jsonb, 'Counting Sort ליניארי ללא השוואות בין איברים.', 'מערך מונים cnt[101] (40%), מילוי והדפסה ב-O(n+k) (60%).', '#include <stdio.h>

int main(void) {
    int n = 0, a[100];
    if (scanf("%d", &n) != 1) return 1;
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    /* TODO: Counting Sort for values in [0, 100] */
    return 0;
}
', '#include <stdio.h>

int main(void) {
    int n = 0, a[100];
    if (scanf("%d", &n) != 1) return 1;
    int cnt[101] = {0};
    for (int i = 0; i < n; i++) {
        if (scanf("%d", &a[i]) != 1) return 1;
        cnt[a[i]]++;
    }
    int idx = 0;
    for (int v = 0; v <= 100; v++) {
        while (cnt[v] > 0) {
            a[idx++] = v;
            cnt[v]--;
        }
    }
    for (int i = 0; i < n; i++) printf("%d%c", a[i], i + 1 == n ? ''\n'' : '' '');
    return 0;
}
', '[{"input":"7\n100 75 0 88 75 92 0\n","expected_output":"0 0 75 75 88 92 100\n","description":"ציונים כולל 0 ו-100 וכפילויות"},{"input":"3\n50 50 50\n","expected_output":"50 50 50\n","description":"כל הציונים שווים"},{"input":"2\n99 1\n","expected_output":"1 99\n","description":"שני ציונים הפוכים"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-09-U3-T3', 'CS-09', 'CS-09-U3', 3, 'math_proof', 'רמת מבחן: הוכחת החסם התחתון $\Omega(n \log n)$ למיון השוואות בעץ החלטות', 'הוכח כי כל מיון מבוסס השוואות על $n$ איברים שונים דורש לפחות $\Omega(n \log n)$ השוואות במקרה הגרוע (עץ החלטות בינארי + $n! \ge (n/2)^{n/2}$).', NULL, '["לעץ החלטות בינארי בגובה $h$ יש $\\le 2^h$ עלים, וחייבים להיות לפחות $n!$ עלים."]'::jsonb, 'למיון $n$ איברים שונים יש $n!$ תוצאות אפשריות, ולכן לפחות $n!$ עלים בעץ ההחלטות הבינארי: $2^h \ge n! \implies h \ge \log_2(n!) \ge \frac{n}{2}\log_2(n/2) = \Omega(n \log n)$. $\blacksquare$', 'מודל עץ החלטות ו-n! עלים (40%), קשר 2^h≥n! (25%), חסם Ω(n log n) (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-10-U1-T1', 'CS-10', 'CS-10-U1', 1, 'multiple_choice', 'חימום: עקרון Choose → Explore → Unchoose ב-Backtracking', 'מדוע בבעיות Backtracking (כגון מבוך או N-Queens) חובה לבצע **Unchoose** (שחזור מצב) מיד לאחר חזרת הקריאה הרקורסיבית?', '[{"id":"A","label":"כדי שבחירות של ענף אחד בעץ החיפוש לא יזהמו את המצב המשותף עבור הענפים האחים.","is_correct":true},{"id":"B","label":"כדי לשחרר זיכרון מה-Heap.","is_correct":false},{"id":"C","label":"כי ב-C אי אפשר להעביר מערכים לפונקציה רקורסיבית.","is_correct":false},{"id":"D","label":"כדי להפוך את הסיבוכיות לפולינומית $O(n^2)$.","is_correct":false}]'::jsonb, '["חשוב על מערך `visited[][]` משותף במעבר על שני מסלולים שונים במבוך."]'::jsonb, 'התשובה הנכונה היא **A**. מאחר שמשתנה המצב (לוח / מערך `used`) מועבר כמצביע משותף, יש לבטל את הסימון בחזרה מהרקורסיה כדי לבחון חלופות נקיות.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-10-U1-T2', 'CS-10', 'CS-10-U1', 2, 'c_code', 'קוד C: ספירת תת-קבוצות בגודל מדויק $k$ עם סכום `target` ב-Backtracking', 'כתוב תוכנית C99 הקולטת `n` ($1 \le n \le 20$), `k`, `target` ו-`n` שלמים, ומדפיסה כמה תת-קבוצות בגודל **בדיוק `k`** סכומן שווה ל-`target`.', NULL, '["רקורסיה על `(i, k, rem)`: אם `k == 0` החזר `rem == 0`; אם `i == n || n - i < k` החזר `0`; אחרת קח `a[i]` + דלג על `a[i]`."]'::jsonb, 'Backtracking עם גיזום לפי מספר האיברים שנותרו (`n - i < k`).', 'תנאי עצירה וגיזום n-i<k (45%), פיצול Choose/Skip (55%).', '#include <stdio.h>

int main(void) {
    int n = 0, k = 0, target = 0, a[25];
    if (scanf("%d %d %d", &n, &k, &target) != 3) return 1;
    for (int i = 0; i < n; i++) scanf("%d", &a[i]);
    /* TODO: count subsets of exact size k summing to target */
    return 0;
}
', '#include <stdio.h>

static int bt(const int a[], int n, int i, int k, int rem) {
    if (k == 0) return rem == 0 ? 1 : 0;
    if (i == n || n - i < k) return 0;
    return bt(a, n, i + 1, k - 1, rem - a[i]) + bt(a, n, i + 1, k, rem);
}

int main(void) {
    int n = 0, k = 0, target = 0, a[25];
    if (scanf("%d %d %d", &n, &k, &target) != 3) return 1;
    for (int i = 0; i < n; i++) {
        if (scanf("%d", &a[i]) != 1) return 1;
    }
    printf("%d\n", bt(a, n, 0, k, target));
    return 0;
}
', '[{"input":"5 2 6\n1 2 3 4 5\n","expected_output":"2\n","description":"{1,5} ו-{2,4}"},{"input":"5 3 9\n1 2 3 4 5\n","expected_output":"2\n","description":"{1,3,5} ו-{2,3,4}"},{"input":"4 3 100\n1 2 3 4\n","expected_output":"0\n","description":"אין פתרון"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-10-U1-T3', 'CS-10', 'CS-10-U1', 3, 'c_code', 'קוד C (רמת מבחן): Subset Sum רקורסיבי עם Backtracking', 'נתון מערך של `n` מספרים חיוביים ומספר מטרה `target`.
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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-10-U2-T1', 'CS-10', 'CS-10-U2', 1, 'multiple_choice', 'חימום: למה חייבים לסמן `visited` ולנקות אותו (Unchoose) במבוך 2D?', 'בחיפוש מסלולים פשוטים במבוך 2D ב-Backtracking, מה יקרה אם (א) לא נסמן `visited = 1` בכניסה, או (ב) לא ננקה `visited = 0` ביציאה?', '[{"id":"A","label":"בלי סימון ← רקורסיה אינסופית (מעגלים); בלי איפוס ביציאה ← מפספסים מסלולים חוקיים אחרים","is_correct":true},{"id":"B","label":"אין צורך ב-`visited` כי מבוך הוא עץ","is_correct":false},{"id":"C","label":"אסור לאפס `visited` ביציאה","is_correct":false},{"id":"D","label":"רק ב-N-Queens נדרש Unchoose","is_correct":false}]'::jsonb, '["בלי סימון ← מעגל אינסופי; בלי ניקוי ביציאה ← מפספסים מסלולים חלופיים!"]'::jsonb, '**תשובה נכונה: A.** בלי סימון ← רקורסיה אינסופית (מעגלים); בלי איפוס ביציאה ← מפספסים מסלולים חוקיים אחרים.', 'בחירה נכונה באפשרות A — תפקיד visited ו-Unchoose (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-10-U2-T2', 'CS-10', 'CS-10-U2', 2, 'c_code', 'קוד C: בדיקת קיום מסלול במבוך $4 \times 4$ (`0` פתוח, `1` קיר) עם Backtracking', 'כתוב תוכנית C99 הקולטת מטריצת מבוך $4 \times 4$ של `0` (פתוח) ו-`1` (קיר) ומדפיסה `1` אם קיים מסלול ב-4 כיוונים מ-`(0,0)` ל-`(3,3)`, או `0` אחרת (תוך שחזור המטריצה ב-Unchoose!).', NULL, '["אם `r,c` מחוץ לגבולות או `grid[r][c] != 0` החזר `0`; אם `r==3 && c==3` החזר `1`; סמן `2`, חפש ב-4 כיוונים, והחזר `0`!"]'::jsonb, 'Backtracking על גריד 2D עם סימון זמני ו-Unchoose.', 'בדיקת גבולות וקירות (30%), סימון ו-Unchoose (40%), רקורסיה ל-4 כיוונים (30%).', '#include <stdio.h>

int has_path(int g[4][4], int r, int c) {
    /* TODO: 4-direction maze backtracking with unchoose */
    return 0;
}

int main(void) {
    int g[4][4];
    for (int r = 0; r < 4; r++)
        for (int c = 0; c < 4; c++)
            if (scanf("%d", &g[r][c]) != 1) return 1;
    printf("%d\n", has_path(g, 0, 0));
    return 0;
}
', '#include <stdio.h>

int has_path(int g[4][4], int r, int c) {
    if (r < 0 || r >= 4 || c < 0 || c >= 4 || g[r][c] != 0) return 0;
    if (r == 3 && c == 3) return 1;
    g[r][c] = 2;
    int ok = has_path(g, r + 1, c) || has_path(g, r - 1, c) ||
             has_path(g, r, c + 1) || has_path(g, r, c - 1);
    g[r][c] = 0;
    return ok;
}

int main(void) {
    int g[4][4];
    for (int r = 0; r < 4; r++) {
        for (int c = 0; c < 4; c++) {
            if (scanf("%d", &g[r][c]) != 1) return 1;
        }
    }
    printf("%d\n", has_path(g, 0, 0));
    return 0;
}
', '[{"input":"0 1 0 0\n0 0 0 1\n1 1 0 1\n0 0 0 0\n","expected_output":"1\n","description":"קיים מסלול מפותל"},{"input":"0 1 0 0\n0 1 0 0\n0 1 0 0\n0 1 0 0\n","expected_output":"0\n","description":"קיר חוסם מלא"},{"input":"0 0 1 0\n1 0 1 0\n0 0 0 0\n0 1 1 0\n","expected_output":"1\n","description":"מסלול עם צעד שמאלה"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-10-U2-T3', 'CS-10', 'CS-10-U2', 3, 'c_code', 'קוד C: בעיית N-Queens — ספירת כל הפתרונות החוקיים ב-Backtracking', 'כתוב תוכנית C99 הקולטת שלם $N$ ($1 \le N \le 12$) ומדפיסה את מספר הדרכים להציב $N$ מלכות על לוח שחמט $N \times N$ כך שאף שתי מלכות אינן מאיימות זו על זו (שורה, עמודה ואלכסונים).', NULL, '["הצב מלכה אחת בכל שורה `row = 0..N-1` והחזק 3 מערכים בוליאניים: `col[c]`, `diag1[row + c]`, `diag2[row - c + N]`.","הקפד על Choose → Recurse → Unchoose!"]'::jsonb, 'מעקב $O(1)$ אחר עמודות ושני האלכסונים הופך את ה-Backtracking למהיר ביותר (גם עבור $N=12$).', 'בדיקת עמודות ואלכסונים ב-$O(1)$, שחזור מצב (Unchoose) וספירה מדויקת (100%).', '#include <stdio.h>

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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-10-U3-T1', 'CS-10', 'CS-10-U3', 1, 'multiple_choice', 'חימום חזרה למבחן: מציאת זוג בסכום נתון במערך ממוין ב-$O(n)$ ו-$O(1)$ מקום', 'נתון מערך ממוין של $n$ שלמים, ורוצים לבדוק האם קיים זוג שסכומו $S$ ב-$O(n)$ זמן ו-$O(1)$ מקום. מהי השיטה?', '[{"id":"A","label":"שתי לולאות מקוננות — $O(n)$ זמן","is_correct":false},{"id":"B","label":"חיפוש בינארי לכל איבר — $O(n)$ זמן","is_correct":false},{"id":"C","label":"שני מצביעים מהקצוות (`left=0, right=n-1`) — $O(n)$ זמן ו-$O(1)$ מקום","is_correct":true},{"id":"D","label":"Backtracking — $O(n)$ זמן","is_correct":false}]'::jsonb, '["שני מצביעים מהקצוות (`left = 0, right = n - 1`)."]'::jsonb, '**תשובה נכונה: C.** שיטת שני המצביעים מתכנסת ב-$O(n)$ זמן ו-$O(1)$ מקום.', 'בחירה נכונה באפשרות C — Two Pointers ב-O(n) ו-O(1) (100%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-10-U3-T2', 'CS-10', 'CS-10-U3', 2, 'c_code', 'קוד C (אינטגרציית מבחן): איחוד שני מערכים ממוינים ללא כפילויות ב-$O(n_a + n_b)$ לתוך Heap', 'כתוב תוכנית C99 הקולטת `na`, `na` שלמים ממוינים, `nb`, ו-`nb` שלמים ממוינים, מאחדת אותם למערך ממוין **ללא כפילויות** ב-Heap בזמן $O(n_a + n_b)$, מדפיסה את התוצאה ומשחררת זיכרון.', NULL, '["השתמש במיזוג שני מצביעים `i, j` והוסף ערך `v` רק אם `k == 0 || res[k - 1] != v`!"]'::jsonb, 'שילוב מצביעים, הקצאה ב-Heap ומיזוג ליניארי ללא כפילויות.', 'מיזוג שני מצביעים ב-O(na+nb) (45%), סינון כפילויות (30%), הקצאה ושחרור Heap (25%).', '#include <stdio.h>
#include <stdlib.h>

int main(void) {
    int na = 0, nb = 0, a[100], b[100];
    if (scanf("%d", &na) != 1) return 1;
    for (int i = 0; i < na; i++) scanf("%d", &a[i]);
    if (scanf("%d", &nb) != 1) return 1;
    for (int i = 0; i < nb; i++) scanf("%d", &b[i]);
    /* TODO: merge unique into heap array, print count and elements, free */
    return 0;
}
', '#include <stdio.h>
#include <stdlib.h>

int main(void) {
    int na = 0, nb = 0, a[100], b[100];
    if (scanf("%d", &na) != 1) return 1;
    for (int i = 0; i < na; i++) if (scanf("%d", &a[i]) != 1) return 1;
    if (scanf("%d", &nb) != 1) return 1;
    for (int i = 0; i < nb; i++) if (scanf("%d", &b[i]) != 1) return 1;
    if (na + nb == 0) {
        printf("0\n");
        return 0;
    }
    int *res = malloc((size_t)(na + nb) * sizeof(int));
    if (!res) return 1;
    int i = 0, j = 0, k = 0;
    while (i < na || j < nb) {
        int v = (j >= nb || (i < na && a[i] <= b[j])) ? a[i++] : b[j++];
        if (k == 0 || res[k - 1] != v) res[k++] = v;
    }
    printf("%d", k);
    for (int m = 0; m < k; m++) printf(" %d", res[m]);
    printf("\n");
    free(res);
    return 0;
}
', '[{"input":"5\n1 2 2 5 8\n4\n2 3 5 9\n","expected_output":"6 1 2 3 5 8 9\n","description":"כפילויות פנימיות ומשותפות"},{"input":"3\n4 4 4\n2\n4 4\n","expected_output":"1 4\n","description":"כולם שווים"},{"input":"0\n3\n-2 0 7\n","expected_output":"3 -2 0 7\n","description":"מערך אחד ריק"}]'::jsonb, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-10-U3-T3', 'CS-10', 'CS-10-U3', 3, 'math_proof', 'רמת מבחן 02340117: איבר רוב (Majority Element) ב-$O(n)$ ו-$O(1)$ מקום (Boyer-Moore)', 'נתון מערך `a` באורך $n$. תאר אלגוריתם ב-$O(n)$ זמן ו-$O(1)$ מקום למציאת איבר רוב (מופיע $> n/2$ פעמים) אם קיים, והוכח את נכונותו!', NULL, '["ביטול זוגות שונים (`cand, cnt`) במעבר 1 + מעבר 2 לאימות ספירה $> n/2$!"]'::jsonb, '1. **מעבר 1:** `cnt=0`; לכל `x`, אם `cnt==0` אז `cand=x, cnt=1`; אחרת אם `x==cand` אז `cnt++`, אחרת `cnt--`.
2. **מעבר 2:** ספור הופעות `cand`; אם $> n/2$ החזר `cand`, אחרת לא קיים.
**נכונות:** כל הורדה של `cnt` מבטלת זוג ערכים שונים; איבר המופיע $> n/2$ פעמים אינו יכול להתבטל במלואו ויישאר `cand`. זמן $O(n)$, מקום $O(1)$. $\blacksquare$', 'תיאור Boyer-Moore (40%), חובת מעבר אימות (25%), הוכחת ביטול זוגות וסיבוכיות (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-11-U1-T1', 'CS-11', 'CS-11-U1', 1, 'multiple_choice', '[השלמת פער] חימום: אופרטור הנקודה (`.`) מול אופרטור החץ (`->`)', 'נתונה `typedef struct { double x, y; } Point;` והמצביע `Point *ptr = &p;`. איזה ביטוי שקול ל-`ptr->x`?', '[{"id":"A","label":"`*ptr.x`","is_correct":false},{"id":"B","label":"`&ptr.x`","is_correct":false},{"id":"C","label":"`(*ptr).x`","is_correct":true},{"id":"D","label":"`p->x`","is_correct":false}]'::jsonb, '["`ptr->field` הוא קיצור תחבירי ל-`(*ptr).field` (עם סוגריים בגלל קדימות אופרטורים!)."]'::jsonb, '**תשובה נכונה: C.** `ptr->x` שקול במדויק ל-`(*ptr).x`.', 'בחירה נכונה באפשרות C — שקילות ptr->x ו-(*ptr).x (100%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-11-U1-T2', 'CS-11', 'CS-11-U1', 2, 'c_code', '[השלמת פער] קוד C: מבנים (`struct`), `typedef` ומצביע למבנה (`->`) לחישוב מרחק אוקלידי', 'הגדר `typedef struct { double x; double y; } Point;` וממש פונקציה `double dist(const Point *a, const Point *b)` המחשבת מרחק אוקלידי בין שתי נקודות תוך שימוש באופרטור `->` וב-`sqrt` מ-`<math.h>`. קלוט `x1 y1 x2 y2` והדפס את המרחק בדיוק של 2 ספרות אחרי הנקודה.', NULL, '["חשב `double dx = a->x - b->x; double dy = a->y - b->y;` והחזר `sqrt(dx*dx + dy*dy)`.","הדפס עם `printf(\"%.2f\\n\", dist(&p1, &p2));`."]'::jsonb, 'העברת `const Point *` מונעת העתקה מיותרת של המבנה ושומרת על תאימות ל-C99 ו-`-lm`.', 'הגדרת typedef struct, גישה באמצעות `->` ושימוש ב-`sqrt` (100%).', '#include <stdio.h>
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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-11-U1-T3', 'CS-11', 'CS-11-U1', 3, 'c_code', '[השלמת פער] קוד C (רמת מבחן): מערך מבנים `Student` ומציאת מצטיין דרך מצביע (`->`)', 'כתוב תוכנית C99 עם `typedef struct { int id; double avg; } Student;` והפונקציה `const Student *best_student(const Student *arr, int n)` המחזירה מצביע למצטיין (ממוצע הגבוה ביותר; בשוויון — `id` הקטן יותר). קלוט `n` סטודנטים והדפס `id` ו-`avg` (ספרה אחת אחרי הנקודה) בעזרת `->`.', NULL, '["השווה `arr[i].avg > best->avg || (arr[i].avg == best->avg && arr[i].id < best->id)`."]'::jsonb, 'עבודה עם מערך מבנים, `typedef`, וגישה דרך מצביע `best->id`, `best->avg`.', 'הגדרת typedef struct ו-const Student* (45%), שבירת שוויון לפי id (35%), הדפסה דרך `->` (20%).', '#include <stdio.h>

typedef struct { int id; double avg; } Student;

const Student *best_student(const Student *arr, int n) {
    /* TODO: return pointer to highest avg (smallest id on tie) */
    return arr;
}

int main(void) {
    int n = 0;
    Student s[100];
    if (scanf("%d", &n) != 1 || n <= 0) return 1;
    for (int i = 0; i < n; i++) scanf("%d %lf", &s[i].id, &s[i].avg);
    const Student *b = best_student(s, n);
    printf("%d %.1f\n", b->id, b->avg);
    return 0;
}
', '#include <stdio.h>

typedef struct { int id; double avg; } Student;

const Student *best_student(const Student *arr, int n) {
    if (n <= 0) return NULL;
    const Student *best = &arr[0];
    for (int i = 1; i < n; i++) {
        if (arr[i].avg > best->avg ||
            (arr[i].avg == best->avg && arr[i].id < best->id)) {
            best = &arr[i];
        }
    }
    return best;
}

int main(void) {
    int n = 0;
    Student s[100];
    if (scanf("%d", &n) != 1 || n <= 0) return 1;
    for (int i = 0; i < n; i++) {
        if (scanf("%d %lf", &s[i].id, &s[i].avg) != 2) return 1;
    }
    const Student *b = best_student(s, n);
    printf("%d %.1f\n", b->id, b->avg);
    return 0;
}
', '[{"input":"4\n105 92.5\n102 95.0\n101 95.0\n109 88.0\n","expected_output":"101 95.0\n","description":"שבירת שוויון לפי id קטן"},{"input":"2\n200 70.0\n150 85.5\n","expected_output":"150 85.5\n","description":"מצטיין מובהק"},{"input":"1\n7 100.0\n","expected_output":"7 100.0\n","description":"סטודנט יחיד"}]'::jsonb, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-11-U2-T1', 'CS-11', 'CS-11-U2', 1, 'multiple_choice', '[השלמת פער] חימום: השוואת מערך מול רשימה מקושרת (Linked List)', 'ברשימה מקושרת חד-כיוונית (עם `head` בלבד), מהן הסיבוכויות של הוספה בראש הרשימה ושל גישה לאיבר ה-$i$?', '[{"id":"A","label":"הוספה בראש $O(n)$, גישה לאיבר ה-$i$ היא $O(1)$","is_correct":false},{"id":"B","label":"הוספה בראש $O(1)$, גישה לאיבר ה-$i$ היא $O(n)$","is_correct":true},{"id":"C","label":"שתיהן $O(1)$","is_correct":false},{"id":"D","label":"שתיהן $O(\\log n)$","is_correct":false}]'::jsonb, '["הוספה בראש היא שינוי שני מצביעים ($O(1)$); גישה לאיבר ה-$i$ מחייבת מעבר על צמתים ($O(n)$)."]'::jsonb, '**תשובה נכונה: B.** הוספה בראש $O(1)$, גישה לאיבר ה-$i$ היא $O(n)$.', 'בחירה נכונה באפשרות B — סיבוכיות רשימה מקושרת (100%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-11-U2-T2', 'CS-11', 'CS-11-U2', 2, 'c_code', '[השלמת פער] רשימה מקושרת: בנייה, סכימה ושחרור ללא דליפות', 'הגדר `typedef struct Node { int val; struct Node *next; } Node;`.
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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-11-U2-T3', 'CS-11', 'CS-11-U2', 3, 'c_code', '[השלמת פער] קוד C (רמת מבחן): היפוך רשימה מקושרת במקום + הסרת איברים שליליים ללא דליפות', 'קלוט שלם $n$ ולאחריו $n$ שלמים, בנה מהם רשימה מקושרת חד-כיוונית בסדר הקלט.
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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-11-U3-T1', 'CS-11', 'CS-11-U3', 1, 'multiple_choice', '[השלמת פער] חימום: פתיחה, בדיקת `NULL` וקריאה בטוחה מ-`FILE*`', 'מהו הדפוס הנכון והבטוח ביותר לקריאת שלמים מקובץ טקסט עד סופו באמצעות `fscanf`?', '[{"id":"A","label":"`while (!feof(fp)) { fscanf(fp, \\\"%d\\\", &x); ... }`","is_correct":false},{"id":"B","label":"בדיקת `fp != NULL`, לולאת `while (fscanf(fp, \\\"%d\\\", &x) == 1)` ובסוף `fclose(fp)`","is_correct":true},{"id":"C","label":"אין צורך ב-`fclose(fp)` בפתיחה לקריאה (`\\\"r\\\"`)","is_correct":false},{"id":"D","label":"פתיחה ב-`\\\"w\\\"` שומרת על התוכן הקודם של הקובץ","is_correct":false}]'::jsonb, '["אסור להשתמש ב-`while (!feof(fp))` (קורא את המספר האחרון פעמיים!). בודקים את הערך המוחזר של `fscanf == 1`!"]'::jsonb, '**תשובה נכונה: B.** בודקים `fp != NULL`, קוראים עם `while (fscanf(fp, "%d", &x) == 1)`, ובסוף סוגרים `fclose(fp)`.', 'בחירה נכונה באפשרות B — דפוס fscanf==1 ו-fclose (100%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-11-U3-T2', 'CS-11', 'CS-11-U3', 2, 'math_proof', '[השלמת פער] מצבי `fopen` (`"r"`, `"w"`, `"a"`) ומדוע `while (!feof(fp))` הוא באג', '1. הסבר את ההבדל בין מצבי הפתיחה `"r"`, `"w"` ו-`"a"`.
2. הדגם מדוע קובץ המכיל `10 20` יגרום ללולאה `while (!feof(fp)) { fscanf(fp, "%d", &x); sum += x; }` להחזיר `50` במקום `30`.', NULL, '["דגל `EOF` נדלק רק **אחרי** שניסיון קריאה נכשל בפועל!"]'::jsonb, '1. `"r"` קריאה (`NULL` אם לא קיים), `"w"` כתיבה (מוחק תוכן קיים!), `"a"` הוספה לסוף.
2. אחרי קריאת `20` דגל EOF עדיין כבוי → נכנסים שוב → `fscanf` נכשל ומשאיר `x == 20` → מוסיפים `20` שוב (`10+20+20=50`). תיקון: `while (fscanf(fp, "%d", &x) == 1)`. $\blacksquare$', 'הבחנת r/w/a (45%), הסבר מדויק של באג feof והסכום 50 (55%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CS-11-U3-T3', 'CS-11', 'CS-11-U3', 3, 'c_code', '[השלמת פער] קוד C (רמת מבחן): כתיבה לקובץ זמני (`tmpfile`, `fprintf`), `rewind` וקריאה עם `fscanf`', 'כתוב תוכנית C99 הקולטת רצף שלמים מ-`stdin` (עד `EOF`), כותבת אותם לקובץ זמני `FILE *fp = tmpfile();` באמצעות `fprintf`, מחזירה את סמן הקובץ להתחלה (`rewind(fp)`), קוראת אותם חזרה דרך `sum_positive_from_stream(fp)` באמצעות `while (fscanf(fp, "%d", &x) == 1)` ומדפיסה את סכום המספרים החיוביים בלבד, ולבסוף סוגרת `fclose(fp)`.', NULL, '["בדוק `if (!fp) return 1;`, כתוב עם `fprintf(fp, \"%d \", x)`, קרא `rewind(fp)`, ובפונקציה בדוק `while (fscanf(fp, \"%d\", &x) == 1)`."]'::jsonb, 'תרגול מלא של `FILE*`, `tmpfile`, `fprintf`, `rewind`, `fscanf == 1` ו-`fclose`.', 'בדיקת fp==NULL ושימוש ב-fprintf/rewind/fclose (50%), לולאת fscanf==1 בטוחה וסכימת חיוביים (50%).', '#include <stdio.h>

int sum_positive_from_stream(FILE *fp) {
    /* TODO: read ints via fscanf and sum positive values */
    return 0;
}

int main(void) {
    FILE *fp = tmpfile();
    if (!fp) return 1;
    int x = 0;
    while (scanf("%d", &x) == 1) fprintf(fp, "%d ", x);
    rewind(fp);
    printf("%d\n", sum_positive_from_stream(fp));
    fclose(fp);
    return 0;
}
', '#include <stdio.h>

int sum_positive_from_stream(FILE *fp) {
    if (!fp) return 0;
    int x = 0, sum = 0;
    while (fscanf(fp, "%d", &x) == 1) {
        if (x > 0) sum += x;
    }
    return sum;
}

int main(void) {
    FILE *fp = tmpfile();
    if (!fp) return 1;
    int x = 0;
    while (scanf("%d", &x) == 1) {
        fprintf(fp, "%d ", x);
    }
    rewind(fp);
    printf("%d\n", sum_positive_from_stream(fp));
    fclose(fp);
    return 0;
}
', '[{"input":"12 -5 0 8 -100 3\n","expected_output":"23\n","description":"שילוב חיוביים, אפס ושליליים"},{"input":"-1 -2 -3\n","expected_output":"0\n","description":"רק שליליים"},{"input":"\n","expected_output":"0\n","description":"קובץ ריק"}]'::jsonb, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
