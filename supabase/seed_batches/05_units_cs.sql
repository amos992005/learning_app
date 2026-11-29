-- ============================================================================
-- Technion EE Prep OS — Idempotent Curriculum Seed (ee_* tables ONLY)
-- Strictly UPSERT (ON CONFLICT DO UPDATE / DO NOTHING). Zero destructive SQL.
-- ============================================================================

-- Seed: ee_atomic_units (CS-01..11)
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-01-U1', 'CS-01', 1, 'ארכיטקטורת מחשב, ייצוג בינארי, קומפילציה ותוכנית C ראשונה', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
גם אם מעולם לא תכנתת בשפת C (או שלא תכנתת בכלל), השיעור הזה מניח לך את הקרקע מאפס. שפת C היא "שפת האם" של מהנדסי חשמל — היא יושבת קרוב מאוד לחומרה ולזיכרון המחשב, ומלמדת בדיוק איך קוד שכתבת באנגלית הופך לאפסים ואחדים שהמעבד מריץ.

---

### 🔤 מילון מושגים וסימנים חדשים בשפת C (מאפס)

| הסימן / מילה | איך קוראים | מה זה עושה במילים פשוטות | דוגמה |
| :---: | :--- | :--- | :--- |
| `#include <stdio.h>` | ספריית קלט/פלט | מביאה לתוכנית את פקודות ההדפסה (`printf`) והקריאה מהמקלדת (`scanf`) | שורה ראשונה כמעט בכל תוכנית |
| `int main(void)` | הפונקציה הראשית | נקודת ההתחלה שבה המחשב מתחיל להריץ את הקוד שלך | `return 0;` בסוף אומר "הסתיים בהצלחה" |
| `;` (נקודה-פסיק) | סוף פקודה | כמו נקודה בסוף משפט בעברית — שוכחים אותה והקומפיילר מתלונן! | `int a = 5;` |
| `scanf("%d", &a)` | קריאת מספר שלם | קוראת מספר שלם מהקלט ושומרת אותו בכתובת (`&`) של המשתנה `a` | `&a` = "הכתובת של `a` בזיכרון" |
| `bit` ו-`byte` | ביט ובית | ביט הוא `0` או `1`; `1 byte = 8 bits` (יכול לייצג $2^8 = 256$ ערכים) | `int` תופס לרוב 4 בתים (32 ביט) |

---

### 📖 הסבר מלא שלב-אחר-שלב

1. **מה קורה כשלוחצים "הרץ" (תהליך הקומפילציה)?**
   המעבד לא מבין אנגלית — רק בינארי. תוכנה בשם **קומפיילר (`gcc`)** מתרגמת את קובץ הקוד שלך ב-4 תחנות: `Preprocessor` (מטפל ב-`#include`) ← `Compiler` (מתרגם לשפת סף) ← `Assembler` (לשפת מכונה) ← `Linker` (מחבר ספריות לקובץ הרצה).
2. **הסטנדרט הטכניוני (`-Wall -Wextra -pedantic-errors`):**
   אנחנו מפעילים את הקומפיילר עם כל האזהרות דלוקות כדי שיתפוס טעויות קטנות (כמו משתנה שלא אותחל) עוד לפני שהתוכנית רצה.', '**שאלה:** כתוב תוכנית C שלמה שקולטת שני מספרים שלמים מהמשתמש ומדפיסה את סכומם, כולל בדיקה שהקלט תקין.

**פירוק הקוד שורה-אחר-שורה לפני שכותבים:**
- נכלול `<stdio.h>` כדי שיהיו לנו `scanf` ו-`printf`.
- נגדיר שני משתנים שלמים `int a, b;`.
- הפקודה `scanf("%d %d", &a, &b)` מחזירה את **כמות המספרים שהצליחה לקרוא**. אם המשתמש הזין טקסט במקום מספרים, היא תחזיר פחות מ-2 — ואז נצא בצורה מסודרת (`return 1;`).

```c
#include <stdio.h>

int main(void) {
    int a, b;
    if (scanf("%d %d", &a, &b) != 2) {
        return 1;
    }
    printf("%d\n", a + b);
    return 0;
}
```
שימו לב ל-`\n` בתוך `printf`: הוא מוריד שורה בפלט — כלל חובה בטסטים אוטומטיים!', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["1.1-1.8"],"note":"מבוא למדמ\"ח, מחשב וקומפילציה"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":["Intro",1],"note":"מנהלה ותוכנית ראשונה"},{"source":"campus_il","instructor":"הטכניון — קמפוס IL","url":"https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/","weeks":[1],"note":"שבוע 1 — מבוא"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-01-U2', 'CS-01', 2, 'טיפוסי נתונים (int, double, char), טבלת ASCII וגלישה (Overflow)', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
למחשב אין באמת "אותיות" — הכול בזיכרון הוא מספרים! אפילו האות `''A''` נשמרת כמספר `65` לפי טבלה בינלאומית בשם **ASCII**. בשיעור הזה נכיר את שלושת טיפוסי הנתונים הבסיסיים (`int`, `double`, `char`) ונבין את המלכודת המפורסמת של השוואת מספרים עשרוניים.

---

### 🔤 מילון טיפוסים וסימנים חדשים

| טיפוס / קוד | מה הוא שומר | פורמט ב-`printf`/`scanf` | הערה חשובה |
| :---: | :--- | :---: | :--- |
| `int` | מספר שלם (חיובי, שלילי או אפס) | `%d` | טווח של כ-$\pm 2.1\times 10^9$; מעבר לזה יש **גלישה (Overflow)** |
| `double` | מספר ממשי (עם נקודה עשרונית) | `%lf` (בקלט), `%f` (בפלט) | דיוק של כ-15 ספרות; לעולם לא משווים עם `==`! |
| `char` | תו אחד בודד בגרש יחיד (`''a''`) | `%c` | בפועל מספר שלם בגודל בית אחד (קוד ASCII) |

---

### 📖 הסבר מלא שלב-אחר-שלב

1. **אריתמטיקה של תווים (ASCII) — סופר שימושי!**
   הספרות `''0''..''9''` (48–57), האותיות הגדולות `''A''..''Z''` (65–90) והקטנות `''a''..''z''` (97–122) מסודרות **ברצף עוקב**!
   - כדי להפוך תו של ספרה (למשל `''7''`) למספר `7`: מחסרים `''0''` ← `int d = ch - ''0'';`.
   - כדי להפוך אות קטנה לגדולה: `char upper = (char)(ch - ''a'' + ''A'');` (בלי לשנן אף מספר ASCII בעל-פה!).
2. **למה אסור לכתוב `if (x == 0.3)` על `double`?**
   בבינארי, כמו ש-$\frac{1}{3} = 0.3333\dots$ בעשרוני, המספר `0.1 + 0.2` יוצא `0.30000000000000004`! לכן תמיד בודקים שהמרחק קטן מאפסילון: `fabs(a - b) < 1e-9`.', '**שאלה:** קלוט אות אנגלית קטנה (`''a''` עד `''z''`) והדפס את מיקומה באלפבית (`1` עד `26`) ואת האות הגדולה המקבילה.

**הסבר צעד-אחר-שורה:**
- שמים **רווח לפני `%c`** (`" %c"`) כדי ש-`scanf` ידלג על רווחים או Enter שנשארו בקלט.
- ההפרש `c - ''a''` נותן `0` עבור `''a''`, `1` עבור `''b''` וכו'' — לכן מוסיפים `+ 1` כדי לקבל מספור מ-1 עד 26.

```c
#include <stdio.h>

int main(void) {
    char c;
    if (scanf(" %c", &c) != 1) return 1;
    int pos = (c - ''a'') + 1;
    char upper = (char)(c - ''a'' + ''A'');
    printf("%d %c\n", pos, upper);
    return 0;
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["2.1-2.2"],"note":"משתנים, טיפוסים ו-ASCII"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[2,4],"note":"משתנים וטיפוסים"},{"source":"campus_il","instructor":"הטכניון — קמפוס IL","url":"https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/","weeks":[2],"note":"שבוע 2 — יסודות ו-ASCII"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-01-U3', 'CS-01', 3, 'אופרטורים, חלוקת שלמים, מודולו (%) והמרות טיפוסים (Casting)', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
הבאג מספר 1 של מתחילים בשפת C הוא לכתוב `double x = 5 / 2;` ולהיות מופתעים שיצא `2.0` במקום `2.5`! השיעור הזה מסביר בדיוק למה זה קורה ואיך שולטים בחלוקת שלמים, בשארית (`%`) ובהמרות טיפוסים (`Casting`).

---

### 🔤 מילון אופרטורים חדשים

| האופרטור | מה הוא עושה | דוגמה | מלכודת שכדאי להכיר |
| :---: | :--- | :--- | :--- |
| `/` על שני `int` | **חלוקת שלמים** (זורק את השארית!) | `7 / 2` שווה `3` | לא מעגל — פשוט חותך לכיוון אפס! |
| `%` (מודולו) | **שארית החלוקה** (רק לשלמים!) | `7 % 2` שווה `1`, `12 % 5` שווה `2` | שימושי לבדיקת זוגיות: `n % 2 == 0` |
| `(double)a` | **המרת טיפוס מפורשת (Casting)** | `(double)5 / 2` שווה `2.5` | מספיק להמיר אחד מהמספרים ל-`double` |
| `++i` מול `i++` | מקדם את `i` ב-1 | `++i` מקדם ואז מחזיר; `i++` מחזיר ישן ואז מקדם | כשזה לבד בשורה (`i++;`) שניהם זהים |

---

### 📖 הסבר מלא שלב-אחר-שלב

- ב-C, המחשב מסתכל על כל פעולה **בנפרד**: בביטוי `double avg = (a + b + c) / 3;` — אם `a, b, c` הם `int` וגם `3` הוא `int`, החלוקה מתבצעת כחלוקת שלמים ו**רק אחר כך** התוצאה השלמה מוכנסת ל-`double`!
- **הפתרון הפשוט:** כותבים `3.0` (או `(double)(a + b + c) / 3`) — ברגע שצד אחד הוא `double`, החלוקה כולה הופכת לעשרונית מדויקת.', '**שאלה:** נתונים שלושה ציונים שלמים `a = 3, b = 4, c = 3`. חשב והדפס את הממוצע שלהם בדיוק של 2 ספרות אחרי הנקודה.

```c
#include <stdio.h>

int main(void) {
    int a = 3, b = 4, c = 3;
    /* חלוקה ב-3.0 (ולא ב-3!) מונעת חלוקת שלמים שהייתה נותנת 3.00 */
    double avg = (a + b + c) / 3.0;
    printf("%.2f\n", avg); /* מדפיס 3.33 */
    return 0;
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["2.3-2.4"],"note":"ביטויים, חלוקה והמרות"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[3,4],"note":"קלט/פלט, תנאים וטיפוסי ביטויים"}]'::jsonb, 40, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-02-U1', 'CS-02', 1, 'לוגיקה בוליאנית, Short-Circuit ומשפטי תנאי (if/else/switch)', '### לוגיקה בוליאנית והערכה מקוצרת
ב-C, הערך `0` הוא שקר (`false`) וכל ערך שונה מ-0 הוא אמת (`true`).
- **Short-Circuit Evaluation:** ב-`A && B`, אם `A` שקר — `B` **אינו מחושב כלל** (מונע חלוקה באפס: `b != 0 && a / b > 2`). ב-`A || B`, אם `A` אמת — `B` לא מחושב.
- ב-`switch`, שכחת `break;` גורמת ל-**fall-through** למקרה הבא!', '**דוגמה פתורה:** בדוק בבטחה אם `d` מחלק את `n` מבלי לקרוס כאשר `d == 0`.

```c
if (d != 0 && n % d == 0) {
    printf("Divides\n");
} else {
    printf("Does not divide\n");
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["3.1-3.4"],"note":"ביטויים לוגיים ותנאים"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[5],"note":"תרגול #05 — בוליאנים ו-short-circuit"},{"source":"campus_il","instructor":"הטכניון — קמפוס IL","url":"https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/","weeks":[3],"note":"שבוע 3 חלק א''"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-02-U2', 'CS-02', 2, 'לולאות while, for, do-while ושמורת לולאה (Loop Invariant)', '### תכנון לולאות נכונות
- `for (init; cond; step)` אידיאלית כשמספר האיטרציות ידוע; `while` כשעצירה תלויה בתנאי דינמי (למשל קליטה עד `EOF`).
- **שמורת לולאה (Loop Invariant):** טענה שמתקיימת לפני הלולאה ונשמרת אחרי כל איטרציה — הדרך האקדמית להוכיח נכונות קוד.', '**דוגמה פתורה:** קלוט סדרת מספרים חיוביים עד `0` והדפס את המקסימום.

```c
int x, max_val = -1;
while (scanf("%d", &x) == 1 && x != 0) {
    if (x > max_val) max_val = x;
}
printf("%d\n", max_val);
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["3.5-3.8"],"note":"לולאות while/for ומבנה חזרתי"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[7],"note":"תרגול #07 — לולאות"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-02-U3', 'CS-02', 3, 'לולאות מקוננות ואלגוריתם אוקלידס לחישוב GCD', '### אלגוריתם אוקלידס ל-$\gcd(a,b)$
נשען על הזהות $\gcd(a, b) = \gcd(b, a \bmod b)$ ו-$\gcd(a, 0) = a$.
בכל 2 איטרציות לפחות, הערכים קטנים בלפחות חצי ← זמן ריצה $O(\log(\min(a,b)))$ (מהיר אקספוננציאלית ממעבר ליניארי!).', '**דוגמה פתורה:** מימוש איטרטיבי נקי של GCD:

```c
int gcd(int a, int b) {
    while (b != 0) {
        int r = a % b;
        a = b;
        b = r;
    }
    return a;
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["3.9-3.12"],"note":"לולאות מקוננות ואלגוריתם אוקלידס"},{"source":"campus_il","instructor":"הטכניון — קמפוס IL","url":"https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/","weeks":[3],"note":"שבוע 3 חלק ב''"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-03-U1', 'CS-03', 1, 'מערכים חד-ממדיים בזיכרון, אתחול ומניעת Out-of-Bounds', '### מערכים בזיכרון רציף
`int a[N];` מקצה $N$ תאים רציפים באינדקסים `0 .. N-1`. ב-C **אין בדיקת גבולות** בזמן ריצה — גישה ל-`a[N]` היא **Undefined Behavior**.
- אתחול לאפס: `int hist[26] = {0};` מאפס את כל האיברים.', '**דוגמה פתורה:** בניית היסטוגרמת תדירויות לאותיות קטנות:

```c
int hist[26] = {0};
char ch;
while (scanf("%c", &ch) == 1 && ch != ''\n'') {
    if (ch >= ''a'' && ch <= ''z'') hist[ch - ''a'']++;
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["4.1-4.2"],"note":"מערכים חד-ממדיים"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[8],"note":"תרגול #08 — מערכים"},{"source":"campus_il","instructor":"הטכניון — קמפוס IL","url":"https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/","weeks":[4],"note":"שבוע 4"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-03-U2', 'CS-03', 2, 'אלגוריתם נפת ארתוסתנס ומערכי מונים', '### נפת ארתוסתנס (Sieve of Eratosthenes)
מציאת כל הראשוניים עד $N$ בזמן $O(N \log\log N)$: מסמנים מערך בוליאני `is_prime[0..N]`, ועבור כל $p \le \sqrt{N}$ ראשוני פוסלים את כל כפולותיו החל מ-$p^2$.', '**דוגמה פתורה:** ליבת נפת ארתוסתנס:

```c
for (int p = 2; p * p <= N; p++) {
    if (is_prime[p]) {
        for (int m = p * p; m <= N; m += p) {
            is_prime[m] = 0;
        }
    }
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["4.3"],"note":"נפת ארתוסתנס"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-03-U3', 'CS-03', 3, 'מערכים רב-ממדיים (מטריצות), Row-Major Order והעברה לפונקציות', '### מטריצות ב-C (Row-Major Order)
המערך `int mat[R][C]` נשמר בזיכרון שורה-אחר-שורה: הכתובת של `mat[i][j]` היא `base + (i * C + j) * sizeof(int)`.
- לכן בהעברת מערך דו-ממדי לפונקציה, **חובה לציין את מספר העמודות `C`**: `void f(int mat[][COLS], int rows)`.', '**דוגמה פתורה:** חישוב עקבת (Trace) מטריצה ריבועית:

```c
#define N 4
int trace(const int mat[][N]) {
    int sum = 0;
    for (int i = 0; i < N; i++) sum += mat[i][i];
    return sum;
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["5.2-5.3"],"note":"מערכים רב-ממדיים ומטריצות"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-04-U1', 'CS-04', 1, 'חתימות פונקציות, Pass-by-Value והעברת מערכים', '### Pass-by-Value ב-C
ב-C **כל** הפרמטרים מועברים לפי ערך (עותק). שינוי פרמטר רגיל בתוך הפונקציה אינו משפיע על המשתנה בקורא.
- **חריג למראית עין:** כשמעבירים מערך `int a[]`, מועברת בעצם **כתובת התא הראשון** (לפי ערך), ולכן שינוי `a[i]` משנה את המערך המקורי!', '**דוגמה פתורה:** למה `swap(int x, int y)` לא עובדת (ומה הפתרון ב-`CS-05`)?

```c
void bad_swap(int x, int y) { int t = x; x = y; y = t; } // משנה רק עותקים על המחסנית!
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["4.4-4.8"],"note":"פונקציות ו-Pass by Value"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[6,9],"note":"מבוא לפונקציות ופונקציות עם מערכים"},{"source":"campus_il","instructor":"הטכניון — קמפוס IL","url":"https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/","weeks":[5],"note":"שבוע 5"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-04-U2', 'CS-04', 2, 'מחסנית הקריאות (Call Stack) ומסגרות זיכרון (Stack Frames)', '### מבנה ה-Call Stack (LIFO)
כל קריאה לפונקציה דוחפת **Stack Frame** המכיל: פרמטרים, משתנים לוקליים וכתובת חזרה. בחזרה (`return`) המסגרת משוחררת.
- לכן **אסור להחזיר מצביע למשתנה לוקלי** — הוא נהרס ברגע שהפונקציה חוזרת!', '**דוגמה פתורה:** מעקב מחסנית עבור `main -> f(3) -> g(6)`:
1. `main` פעילה (בתחתית המחסנית).
2. `f(3)` נדחפת מעליה (`x=3`).
3. `g(6)` נדחפת מעל `f`, מחזירה `12` ומשתחררת, ואז `f` משלימה ומחזירה ל-`main`.', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["4.9-4.12"],"note":"מחסנית הקריאות וניהול זיכרון לוקלי"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-04-U3', 'CS-04', 3, 'תחומי הכרה (Scope), Shadowing ומשתנים סטטיים', '### Scope ו-Lifetime
- **Scope (תחום הכרה):** היכן בקוד השם נראה (בלוק `{...}`, פונקציה, קובץ).
- **Lifetime (זמן חיים):** מתי המשתנה קיים בזיכרון. למשתנה `static` בתוך פונקציה יש Scope לוקלי אך Lifetime לכל אורך הריצה (מאותחל פעם אחת בלבד).', '**דוגמה פתורה:** מונה קריאות באמצעות `static`:

```c
int next_id(void) {
    static int counter = 0;
    return ++counter;
} // קריאות עוקבות מחזירות: 1, 2, 3...
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["5.1"],"note":"הרצאה 5.1 — Scope"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[10],"note":"תרגול #10 — Scope ומשתנים"}]'::jsonb, 40, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-05-U1', 'CS-05', 1, 'כתובות זיכרון, אופרטורים & ו-*, והעברה לפי כתובת', '### ליבת המצביעים ב-C
- `int *p = &x;` שומר ב-`p` את כתובת `x`. `*p` (dereference) ניגש לערך בכתובת זו.
- תמיד אתחלו מצביע שאינו מצביע לאובייקט תקין ל-`NULL`, ובדקו `p != NULL` לפני dereference.
- **העברה לפי כתובת** מאפשרת לפונקציה "להחזיר" מספר ערכים (למשל `min` ו-`max` יחד).', '**דוגמה פתורה:** `swap` תקין באמצעות מצביעים:

```c
void swap(int *pa, int *pb) {
    int tmp = *pa;
    *pa = *pb;
    *pb = tmp;
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["6.1-6.3"],"note":"מצביעים, כתובות והחלפת משתנים"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[13],"note":"תרגול #13 — מצביעים"},{"source":"campus_il","instructor":"הטכניון — קמפוס IL","url":"https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/","weeks":[6],"note":"שבוע 6"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-05-U2', 'CS-05', 2, 'אריתמטיקת מצביעים, דעיכת מערך ושיטת שני המצביעים', '### אריתמטיקת מצביעים
אם `p` הוא `T *`, אז `p + k` מוסיף `k * sizeof(T)` בתים לכתובת! ב-C מתקיים תמיד `a[i] == *(a + i)`.
- חיסור שני מצביעים לאותו מערך `q - p` מחזיר את מספר **האיברים** ביניהם (`ptrdiff_t`).', '**דוגמה פתורה:** היפוך מערך במקום (In-Place) בשיטת שני המצביעים:

```c
void reverse(int *arr, int n) {
    int *left = arr, *right = arr + n - 1;
    while (left < right) {
        int t = *left; *left++ = *right; *right-- = t;
    }
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["6.4-6.5"],"note":"אריתמטיקת מצביעים וקשר למערכים"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[14],"note":"תרגול #14 — מצביעים ומערכים"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-05-U3', 'CS-05', 3, 'const עם מצביעים ומצביעים למצביעים (T**)', '### קריאת הצהרות מימין לשמאל
- `const int *p` — מצביע ל-`int` קבוע (אסור לשנות `*p`, מותר לשנות `p`).
- `int * const p` — מצביע קבוע ל-`int` (מותר לשנות `*p`, אסור לשנות `p`).
- `int **pp` — נדרש כשפונקציה צריכה לשנות *לאן* מצביע חיצוני מצביע (או למערך מחרוזות `char **`).', '**דוגמה פתורה:** פונקציה שמעדכנת מצביע חיצוני שיצביע לאיבר המקסימלי במערך:

```c
void set_max_ptr(int *arr, int n, int **out_max) {
    *out_max = arr;
    for (int i = 1; i < n; i++)
        if (arr[i] > **out_max) *out_max = arr + i;
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["6.6"],"note":"מצביעים למצביעים ו-const"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-06-U1', 'CS-06', 1, 'זיכרון הערימה (Heap): malloc, calloc, realloc ו-free', '### ניהול זיכרון דינמי ללא דליפות
- `int *a = malloc(n * sizeof(*a));` — תמיד בדקו `if (!a)` (הקצאה עלולה להיכשל ולהחזיר `NULL`).
- `calloc(n, sizeof(*a))` גם מאפסת את הבתים; `realloc(ptr, new_size)` משנה גודל (שמרו קודם במצביע זמני `tmp`!).
- כל `malloc` חייב `free` אחד בדיוק — אחרת: **Memory Leak** (לא שוחרר) או **Double Free / Use-After-Free**.', '**דוגמה פתורה:** יצירת עותק דינמי של מערך ושחרור בטוח:

```c
int *clone_array(const int *src, int n) {
    int *dst = malloc((size_t)n * sizeof(int));
    if (!dst) return NULL;
    for (int i = 0; i < n; i++) dst[i] = src[i];
    return dst; // הקורא אחראי לקרוא free(dst)
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["6.7"],"note":"הקצאה דינמית"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[15],"note":"תרגול #15 — הקצאה דינמית"},{"source":"campus_il","instructor":"הטכניון — קמפוס IL","url":"https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/","weeks":[7],"note":"שבוע 7 חלק א''"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-06-U2', 'CS-06', 2, 'מחרוזות ב-C (Null-Terminated ''\0'') וספריית <string.h>', '### מחרוזות הן מערכי `char` המסתיימים ב-`''\0''`
- מחרוזת באורך $L$ דורשת **$L + 1$ בתים** בזיכרון (המקום האחרון ל-`''\0''`).
- **מלכודות נפוצות:** `s1 == s2` משווה *כתובות* ולא תוכן — יש להשתמש ב-`strcmp(s1, s2) == 0`! כמו כן `strlen(s)` עולה $O(|s|)$, לכן אסור לקרוא לה בתנאי לולאה בכל איטרציה.', '**דוגמה פתורה:** מימוש עצמי של `my_strlen` ו-`my_strcmp`:

```c
int my_strcmp(const char *a, const char *b) {
    while (*a && *a == *b) { a++; b++; }
    return (unsigned char)*a - (unsigned char)*b;
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["6.8"],"note":"מחרוזות ב-C"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[16],"note":"תרגול #16 — מחרוזות"},{"source":"campus_il","instructor":"הטכניון — קמפוס IL","url":"https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/","weeks":[7],"note":"שבוע 7 חלק ב''"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-06-U3', 'CS-06', 3, 'מערכי מחרוזות (char**), מטריצות דינמיות ועקרונות Debugging', '### שחרור דו-שכבתי ודיבוג זיכרון
במערך דינמי של $m$ מחרוזות (`char **words`): מקצים תחילה מערך של $m$ מצביעים ואז כל מחרוזת; בשחרור עובדים **בסדר הפוך**: קודם `free(words[i])` לכל `i`, ורק בסוף `free(words)`.
- שימוש ב-AddressSanitizer (`-fsanitize=address`) מאתר מיד גלישות מערך ודליפות.', '**דוגמה פתורה:** פונקציית שחרור בטוחה למערך מחרוזות:

```c
void free_words(char **words, int count) {
    for (int i = 0; i < count; i++) free(words[i]);
    free(words);
}
```', '[{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[17],"note":"תרגול #17 — הקצאות דו-ממדיות ו-Debugging"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-07-U1', 'CS-07', 1, 'סימון אסימפטוטי O(·), סכומי לולאות וסיבוכיות זמן ומקום', '### היררכיית קצבי גדילה וניתוח לולאות
$f(n) = O(g(n))$ אם קיימים $c>0, n_0$ כך ש-$f(n) \le c\cdot g(n)$ לכל $n \ge n_0$.
- סדר גדילה: $O(1) \prec O(\log n) \prec O(\sqrt{n}) \prec O(n) \prec O(n\log n) \prec O(n^2) \prec O(2^n)$.
- לולאה שמכפילה/מחלקת אינדקס ב-2 בכל צעד רצה $O(\log n)$ פעמים; לולאה פנימית מ-`0` עד `i` סוכמת $\sum_{i=0}^{n-1} i = \frac{n(n-1)}{2} = O(n^2)$.', '**דוגמה פתורה:** מה סיבוכיות הזמן של הלולאה הבאה?
```c
for (int i = 1; i <= n; i *= 2)
    for (int j = 0; j < i; j++) sum++;
```
**פתרון:** סך האיטרציות הפנימיות הוא $1 + 2 + 4 + \dots + 2^{\lfloor\log_2 n\rfloor} < 2n$, ולכן הסיבוכיות היא **$O(n)$** (טור הנדסי — לא $O(n\log n)$!).', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["7.1-7.10"],"note":"ניתוח סיבוכיות וסימון O"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[18,19,28],"note":"תרגולי סיבוכיות זמן ומקום"},{"source":"campus_il","instructor":"הטכניון — קמפוס IL","url":"https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/","weeks":[8],"note":"שבוע 8"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-07-U2', 'CS-07', 2, 'חיפוש בינארי O(log n) והתאמותיו (מופע ראשון, מערך מסובב)', '### חיפוש בינארי ללא באגים
במערך ממוין (או תנאי מונוטוני `FFF...TTT`), בכל צעד חותכים את מרחב החיפוש בחצי ← $O(\log n)$.
- **מניעת גלישה בחישוב אמצע:** `int mid = low + (high - low) / 2;`.
- חיפוש בינארי אינו מוגבל למציאת מספר — הוא עובד על **כל פונקציה מונוטונית** (למשל מציאת שורש שלם או מינימום במערך מסובב).', '**דוגמה פתורה:** מציאת האינדקס הראשון במערך ממוין שבו `a[i] >= target` (Lower Bound):

```c
int lower_bound(const int *a, int n, int target) {
    int lo = 0, hi = n;
    while (lo < hi) {
        int mid = lo + (hi - lo) / 2;
        if (a[mid] < target) lo = mid + 1;
        else hi = mid;
    }
    return lo;
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["5.4"],"note":"חיפוש בינארי"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[11,12],"note":"תרגולים #11-12 — חיפוש בינארי ווריאציות"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-07-U3', 'CS-07', 3, 'מיונים איטרטיביים O(n²): Bubble, Selection ו-Insertion Sort', '### השוואת מיונים בסיסיים
- **Selection / Max-Sort:** תמיד $O(n^2)$ השוואות, $O(n)$ החלפות.
- **Insertion Sort:** במקרה גרוע $O(n^2)$, **אך במערך כמעט-ממוין $O(n)$** וכן יציב (Stable) ו-In-Place.
- **Bubble Sort:** עם דגל `swapped`, מסיים ב-$O(n)$ אם המערך כבר ממוין.', '**דוגמה פתורה:** מימוש נקי של Insertion Sort:

```c
void insertion_sort(int *a, int n) {
    for (int i = 1; i < n; i++) {
        int key = a[i], j = i - 1;
        while (j >= 0 && a[j] > key) { a[j + 1] = a[j]; j--; }
        a[j + 1] = key;
    }
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["8.1-8.7"],"note":"מיונים איטרטיביים וניתוח סיבוכיות"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-08-U1', 'CS-08', 1, 'חשיבה אינדוקטיבית ברקורסיה, תנאי עצירה ועומק מחסנית', '### אנטומיה של פונקציה רקורסיבית תקינה
1. **תנאי עצירה (Base Case):** מקרה קטן הנפתר ישירות ללא קריאה רקורסיבית.
2. **התקדמות מובטחת:** כל קריאה מקטינה גודל קלט לעבר תנאי העצירה.
3. **סיבוכיות מקום:** עומק המחסנית המרבי (ולא סך הקריאות!). לדוגמה, `fib(n)` הנאיבי עולה $O(2^n)$ זמן אך $O(n)$ מקום.', '**דוגמה פתורה:** העלאה בחזקה מהירה (Exponentiation by Squaring) בזמן $O(\log n)$:

```c
double fast_pow(double x, int n) {
    if (n == 0) return 1.0;
    double half = fast_pow(x, n / 2);
    return (n % 2 == 0) ? half * half : half * half * x;
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["9.1-9.3"],"note":"מבוא לרקורסיה, עצרת ומעקב"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[20],"note":"תרגול #20 — רקורסיה בסיסית"},{"source":"campus_il","instructor":"הטכניון — קמפוס IL","url":"https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/","weeks":[9],"note":"שבוע 9"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-08-U2', 'CS-08', 2, 'רקורסיה על מערכים, מחרוזות ופונקציות עזר (Wrappers)', '### דפוס Wrapper Function
כאשר החתימה הנדרשת במבחן אינה כוללת אינדקסים (למשל `int is_palindrome(const char *s)`), כותבים פונקציית עזר רקורסיבית עם `left, right` (או מצמצמים מצביע `s + 1` ואורך `n - 2`).', '**דוגמה פתורה:** בדיקת פלינדרום רקורסיבית בזמן $O(n)$:

```c
int is_pal_rec(const char *s, int len) {
    if (len <= 1) return 1;
    if (s[0] != s[len - 1]) return 0;
    return is_pal_rec(s + 1, len - 2);
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["9.4-9.5"],"note":"רקורסיה על מערכים ומחרוזות"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[21],"note":"תרגול #21 — רקורסיה מתקדמת"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-08-U3', 'CS-08', 3, 'מגדלי האנוי וניתוח נוסחאות נסיגה (Recurrence Relations)', '### מגדלי האנוי ונוסחאות נסיגה נפוצות
- מגדלי האנוי: $T(n) = 2T(n-1) + 1 \implies T(n) = 2^n - 1 = O(2^n)$.
- חיפוש בינארי: $T(n) = T(n/2) + O(1) \implies O(\log n)$.
- הפרד ומשול מלא (Merge Sort): $T(n) = 2T(n/2) + O(n) \implies O(n\log n)$.', '**דוגמה פתורה:** פתרון מגדלי האנוי:

```c
void hanoi(int n, char from, char to, char aux) {
    if (n == 0) return;
    hanoi(n - 1, from, aux, to);
    printf("%c -> %c\n", from, to);
    hanoi(n - 1, aux, to, from);
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["9.6-9.7"],"note":"מגדלי האנוי וסיבוכיות רקורסיה"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-09-U1', 'CS-09', 1, 'Merge Sort (מיון מיזוג): הפרד ומשול, יציבות וסיבוכיות O(n log n)', '### Merge Sort
מחלקים לשני חצאים, ממיינים רקורסיבית וממזגים בזמן $O(n)$.
- **זמן:** $O(n\log n)$ בכל מקרה (גם במקרה הגרוע!).
- **מקום:** $O(n)$ מערך עזר (הקצו פעם אחת לפני הרקורסיה כדי למנוע הקצאות חוזרות!). יציב (Stable).', '**דוגמה פתורה:** מיזוג שני תתי-מערכים ממוינים `[l..m]` ו-`[m+1..r]`:

```c
void merge(int *a, int *tmp, int l, int m, int r) {
    int i = l, j = m + 1, k = l;
    while (i <= m && j <= r) tmp[k++] = (a[i] <= a[j]) ? a[i++] : a[j++];
    while (i <= m) tmp[k++] = a[i++];
    while (j <= r) tmp[k++] = a[j++];
    for (i = l; i <= r; i++) a[i] = tmp[i];
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["10.1-10.4"],"note":"Merge Sort ומיזוג מערכים"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[24],"note":"תרגול #24 — Merge Sort"},{"source":"campus_il","instructor":"הטכניון — קמפוס IL","url":"https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/","weeks":[10],"note":"שבוע 10"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-09-U2', 'CS-09', 2, 'Quick Sort (מיון מהיר): Partition, בחירת Pivot ומקרה גרוע', '### Quick Sort ו-Partition
בוחרים **Pivot**, מסדרים את כל הקטנים משמאלו והגדולים מימינו ב-$O(n)$ (In-Place!), וממיינים רקורסיבית את שני הצדדים.
- **ממוצע:** $O(n\log n)$ זמן, $O(\log n)$ מחסנית.
- **מקרה גרוע:** $O(n^2)$ (למשל מערך ממוין כשבוחרים Pivot קיצוני).', '**דוגמה פתורה:** Partition בשיטת Lomuto:

```c
int partition(int *a, int lo, int hi) {
    int pivot = a[hi], i = lo;
    for (int j = lo; j < hi; j++) {
        if (a[j] <= pivot) { int t = a[i]; a[i] = a[j]; a[j] = t; i++; }
    }
    int t = a[i]; a[i] = a[hi]; a[hi] = t;
    return i;
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["10.5-10.7"],"note":"Quick Sort ו-Partition"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[25],"note":"תרגול #25 — Quick Sort ומיונים ליניאריים"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-09-U3', 'CS-09', 3, 'חסם תחתון Ω(n log n) ומיון ליניארי (Bucket / Counting Sort)', '### שבירת חסם $O(n\log n)$ בעזרת הנחות על תחום הערכים
כל מיון מבוסס-השוואות דורש לפחות $\Omega(n\log n)$ השוואות. אך אם הערכים הם שלמים בטווח ידוע $[0..k-1]$:
- **Counting / Bucket Sort** סופר מופעים במערך היסטוגרמה בגודל $k$ ומשחזר את המערך בזמן **$O(n + k)$** ובמקום $O(k)$!', '**דוגמה פתורה:** מיון מערך ציונים (`0..100`) ב-$O(n)$:

```c
void sort_grades(int *a, int n) {
    int cnt[101] = {0};
    for (int i = 0; i < n; i++) cnt[a[i]]++;
    for (int v = 0, idx = 0; v <= 100; v++)
        while (cnt[v]-- > 0) a[idx++] = v;
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["10.8-10.9"],"note":"Bucket/Counting Sort"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[25],"note":"תרגול מיון ליניארי"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-10-U1', 'CS-10', 1, 'תבנית Choose-Explore-Unchoose, תת-קבוצות ופרמוטציות', '### תבנית העל של Backtracking
בכל צומת בעץ החיפוש:
1. אם הגענו לפתרון מלא — מטפלים/סופרים ומחזירים.
2. לכל אפשרות חוקית בצעד הנוכחי: **בחר** (סמן/עדכן מצב) ← **חקור רקורסיבית** ← **בטל בחירה** (שחזר מצב בדיוק לקדמותו!).', '**דוגמה פתורה:** ספירת תתי-קבוצות שסכומן בדיוק `target` (Subset Sum):

```c
int count_subsets(const int *a, int n, int target) {
    if (target == 0) return 1;
    if (n == 0 || target < 0) return 0; // גיזום למספרים חיוביים
    return count_subsets(a + 1, n - 1, target - a[0])
         + count_subsets(a + 1, n - 1, target);
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["11.1-11.3"],"note":"מבוא ל-Backtracking ותתי-קבוצות"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[22],"note":"תרגול #22 — Backtracking"},{"source":"campus_il","instructor":"הטכניון — קמפוס IL","url":"https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/","weeks":[11],"note":"שבוע 11"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-10-U2', 'CS-10', 2, 'בעיות קלאסיות: מבוכים (2D Grid), N המלכות וגיזום (Pruning)', '### מבוכים ו-N המלכות
- במבוך דו-ממדי: מסמנים תא כמבוקר (`visited[r][c] = 1`) לפני הקריאה ל-4 השכנים, ומנקים (`0`) בחזרה אם מחפשים מסלול קצר/כל המסלולים.
- **גיזום (Pruning):** בדיקת חוקיות *לפני* הכניסה לקריאה הרקורסיבית חוסכת ענפים אקספוננציאליים שלמים.', '**דוגמה פתורה:** בדיקת תקינות להנחת מלכה בשורה `row`, עמודה `col` (כש-`queens[i]` היא עמודת המלכה בשורה `i`):

```c
int is_safe(const int *queens, int row, int col) {
    for (int r = 0; r < row; r++) {
        int c = queens[r];
        if (c == col || (row - r) == (col > c ? col - c : c - col)) return 0;
    }
    return 1;
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["11.4-11.6"],"note":"מבוכים, N המלכות וגיזום"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[23,29],"note":"תרגולים #23 ו-#29 — מבוכים ו-Backtracking מתקדם"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-10-U3', 'CS-10', 3, 'אינטגרציה וחזרה למבחן 02340117 (שילוב מצביעים, סיבוכיות ורקורסיה)', '### אסטרטגיית פתרון מבחן `02340117`
מבחני הטכניון משלבים לרוב 3 שאלות קבועות: (1) מעקב זיכרון ומצביעים / ניתוח סיבוכיות, (2) שאלת מערכים/מחרוזות בדרישת זמן $O(n)$ או $O(n\log n)$ ומקום $O(1)$, (3) שאלת רקורסיה/Backtracking עם חתימה קשיחה.
- תמיד בדקו מקרי קצה: `n == 0`, `n == 1`, מחרוזת ריקה `""`, ומספרים שליליים.', '**דוגמה פתורה (דפוס מבחן):** מצא אם קיימים שני איברים במערך ממוין שסכומם `S` בזמן $O(n)$ ומקום $O(1)$:

```c
int two_sum_sorted(const int *a, int n, int S) {
    int l = 0, r = n - 1;
    while (l < r) {
        int sum = a[l] + a[r];
        if (sum == S) return 1;
        if (sum < S) l++; else r--;
    }
    return 0;
}
```', '[{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[26,27],"note":"תרגולים #26-27 — חזרה כוללת למבחן הטכניון"}]'::jsonb, 50, 'review') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-11-U1', 'CS-11', 1, '[השלמת פער] הגדרת struct, typedef ואופרטור החץ (->)', '### מבנים (Structures) ב-C
`struct` מאגד שדות מטיפוסים שונים לאובייקט לוגי אחד. עם `typedef` נותנים לו שם נקי:
```c
typedef struct { double re; double im; } Complex;
```
- גישה דרך ערך: `z.re`; גישה דרך מצביע `Complex *p`: `p->re` (שקול ל-`(*p).re`).
- העברת `const Complex *p` חוסכת העתקה מיותרת של מבנים גדולים על המחסנית.', '**דוגמה פתורה:** כפל שני מספרים מרוכבים באמצעות `struct`:

```c
typedef struct { double re; double im; } Complex;

Complex mul(const Complex *a, const Complex *b) {
    Complex res = { a->re * b->re - a->im * b->im,
                    a->re * b->im + a->im * b->re };
    return res;
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["6.6-6.8"],"note":"הרצאות בסיס של פרופ'' ראובן בר-יהודה בזיכרון דינמי ומצביעים — הכנה ישירה למבני struct ומצביע חץ (->)"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[18],"note":"תרגול #18 של נימר נבואני — עבודה מעשית עם מצביעים וזיכרון דינמי"}]'::jsonb, 45, 'gap_filler') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-11-U2', 'CS-11', 2, '[השלמת פער] מבוא לרשימה מקושרת (Linked List Node)', '### רשימה מקושרת חד-כיוונית
מבנה עצמי-התייחסותי (`struct Node { int val; struct Node *next; };`) מאפשר הוספה בראש הרשימה בזמן $O(1)$ ללא צורך בזיכרון רציף.
- בשחרור רשימה, **חובה לשמור את `curr->next` במשתנה זמני** לפני `free(curr)`!', '**דוגמה פתורה:** הוספה לראש רשימה ושחרור מלא ללא דליפות:

```c
typedef struct Node { int val; struct Node *next; } Node;

Node *push_front(Node *head, int val) {
    Node *node = malloc(sizeof(Node));
    if (!node) return head;
    node->val = val; node->next = head;
    return node;
}

void free_list(Node *head) {
    while (head) { Node *next = head->next; free(head); head = next; }
}
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["6.7-6.8"],"note":"הרצאות פרופ'' ראובן בר-יהודה — הקצאה דינמית (malloc/free) ומבנה הזיכרון שעליהם נבנית רשימה מקושרת"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[20],"note":"תרגול #20 של נימר נבואני — הקצאה דינמית וניהול מצביעים ללא דליפות זיכרון"}]'::jsonb, 50, 'gap_filler') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CS-11-U3', 'CS-11', 3, '[השלמת פער] עבודה בסיסית עם קבצי טקסט (FILE*, fopen, fscanf, fclose)', '### קלט/פלט מקבצים ב-`<stdio.h>`
- `FILE *fp = fopen("data.txt", "r");` — תמיד בודקים `if (!fp)`.
- `fscanf(fp, ...)`, `fprintf(fp, ...)`, `fgets(buf, sizeof(buf), fp)` עובדות בדיוק כמו `scanf`/`printf`.
- בסיום חובה לסגור עם `fclose(fp);`.', '**דוגמה פתורה:** סכימת שלמים מקובץ טקסט:

```c
FILE *fp = fopen("nums.txt", "r");
if (!fp) return 1;
int x, sum = 0;
while (fscanf(fp, "%d", &x) == 1) sum += x;
fclose(fp);
printf("%d\n", sum);
```', '[{"source":"bar_yehuda","instructor":"פרופ'' ראובן בר-יהודה","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","items":["7.1-7.3"],"note":"הרצאות פרופ'' ראובן בר-יהודה — מחרוזות וקלט/פלט מובנה ב-C (הבסיס הישיר ל-FILE* ו-fscanf)"},{"source":"nabwani","instructor":"נימר נבואני","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","items":[19],"note":"תרגול #19 של נימר נבואני — עיבוד מחרוזות וקלט טקסטואלי"}]'::jsonb, 40, 'gap_filler') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
