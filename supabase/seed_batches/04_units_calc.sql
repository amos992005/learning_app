-- ============================================================================
-- Technion EE Prep OS — Idempotent Curriculum Seed (ee_* tables ONLY)
-- Strictly UPSERT (ON CONFLICT DO UPDATE / DO NOTHING). Zero destructive SQL.
-- ============================================================================

-- Seed: ee_atomic_units (CALC-01..10)
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-01-U1', 'CALC-01', 1, 'אקסיומות R, ערך מוחלט ואי-שוויונים', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
חדו"א 1ת'' בונה מחדש ובצורה מדויקת את כל מה שהשתמשת בו בתיכון (גבולות, נגזרות ואינטגרלים). בשיעור הראשון מוודאים שאנחנו מבינים היטב את **ציר המספרים הממשיים $\mathbb{R}$**: מהי "סביבה" של נקודה, למה אין מספר טבעי הכי גדול (תכונת ארכימדס), ולמה בין כל שני מספרים קרובים ככל שנרצה מסתתרים אינסוף מספרים רציונליים ואי-רציונליים.

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| $(a - \delta, a + \delta)$ | "סביבת דלתא של $a$" | כל המספרים במרחק קטן מ-$\delta$ מהנקודה $a$, כלומר $|x - a| < \delta$ | סביבת $0.1$ של $3$ היא $(2.9, 3.1)$ |
| תכונת ארכימדס | — | לכל מספר ממשי $x$ (גדול ככל שיהיה), יש מספר טבעי $n$ שגדול ממנו | ל-$x = 1000.7$, קח $n = 1001$ |
| צפיפות $\mathbb{Q}$ ב-$\mathbb{R}$ | — | בין כל שני מספרים ממשיים $a < b$ קיים לפחות שבר אחד $q \in \mathbb{Q}$ | בין $1.41$ ל-$1.42$ יש את $1.415 = \frac{283}{200}$ |

---

### 📖 הסבר מלא שלב-אחר-שלב

1. **איך תכונת ארכימדס משמשת אותנו בכל הוכחות הגבול?**
   הגרסה הכי שימושית שלה היא הפוכה: לכל מספר חיובי קטן $\varepsilon > 0$ (כמו $0.00001$), קיים מספר טבעי $n \in \mathbb{N}$ גדול מספיק כך ש:
   $$\frac{1}{n} < \varepsilon$$
   (פשוט בוחרים $n > \frac{1}{\varepsilon}$!).
2. **שיטת העלאה בריבוע באי-שוויונות עם ערך מוחלט:**
   מכיוון ש-$|u| \ge 0$ ו-$|v| \ge 0$ תמיד אי-שליליים, מתקיים $|u| < |v| \iff u^2 < v^2$. זה חוסך פיצול ל-4 מקרים של פלוס ומינוס!', '**שאלה:** מצא את כל המספרים הממשיים $x \in \mathbb{R}$ המקיימים $|2x - 3| < |x + 1|$.

**שלב 1 — למה מותר להעלות בריבוע בלי חשש?**
שני אגפי האי-שוויון הם ערכים מוחלטים, ולכן שניהם $\ge 0$. עבור מספרים אי-שליליים, העלאה בריבוע שומרת על כיוון האי-שוויון (ו-$|u|^2 = u^2$).

**שלב 2 — פתיחת סוגריים ואיסוף לצד אחד:**
$$(2x - 3)^2 < (x + 1)^2$$
$$4x^2 - 12x + 9 < x^2 + 2x + 1$$
$$3x^2 - 14x + 8 < 0$$

**שלב 3 — מציאת שורשי הפרבולה וסימן:**
לפי נוסחת השורשים (או טרינום): $3x^2 - 14x + 8 = (3x - 2)(x - 4)$.
הפרבולה "מחייכת" (מקדם $x^2$ חיובי) ולכן היא שלילית **בין** שני השורשים $x_1 = \frac{2}{3}$ ו-$x_2 = 4$.

**תשובה סופית:** $x \in \left(\frac{2}{3}, 4\right)$. *בדיקה מהירה:* נציב $x = 1$: $|2 - 3| = 1 < |1 + 1| = 2$ ✓! $\blacksquare$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[1,2],"note":"ממשיים וערך מוחלט"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[1,2],"note":"תרגול אי-שוויונים וערך מוחלט"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-01-U2', 'CALC-01', 2, 'חסמים, סופרימום (sup), אינפימום (inf) ואקסיומת השלמות', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
אם נסתכל על הקטע הפתוח $(0, 1)$, מהו המספר **הכי גדול** שנמצא בתוכו? אין כזה! כי על כל $0.999$ שתגיד, תמיד יש $0.9999$ שגדול ממנו ועדיין קטן מ-$1$. אבל ברור לכולנו שהמספר $1$ הוא "התקרה הצמודה ביותר" של הקבוצה הזו! לתקרה הצמודה ביותר הזו קוראים **סופרימום ($\sup$)**, ולרצפה הצמודה ביותר קוראים **אינפימום ($\inf$)**.

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| חסם מלעיל | "תקרה" של קבוצה $A$ | כל מספר $U$ שגדול או שווה לכל האיברים ב-$A$ | ל-$(0,1)$, גם $1$, גם $5$ וגם $100$ הם חסמים מלעיל |
| $\sup A$ | "סופרימום של $A$" | חסם מלעיל **הכי קטן** (התקרה הכי צמודה שאפשר) | $\sup(0, 1) = 1$ (למרות ש-$1 \notin (0,1)$!) |
| $\inf A$ | "אינפימום של $A$" | חסם מלרע **הכי גדול** (הרצפה הכי צמודה שאפשר) | $\inf(0, 1) = 0$ |
| $\max A$ | "מקסימום של $A$" | האיבר הכי גדול **שבאמת שייך לקבוצה** $A$ | ל-$[0, 1]$ יש $\max = 1$; ל-$(0, 1)$ **אין** מקסימום |

---

### 📖 הסבר מלא שלב-אחר-שלב

#### 1. איך מוכיחים ש-$M = \sup A$? (המבחן הדו-שלבי!)
כדי להוכיח שמספר $M$ הוא אכן הסופרימום של קבוצה $A$, תמיד בודקים **בדיוק שני תנאים**:
1. **$M$ הוא באמת תקרה (חסם מלעיל):** לכל $a \in A$, מתקיים $a \le M$.
2. **אי אפשר להוריד את התקרה אפילו בטיפ-טיפה ($\varepsilon$):** לכל $\varepsilon > 0$ שתנסה להוריד מ-$M$ (כלומר $M - \varepsilon$), תמיד נצליח למצוא איבר $a \in A$ שכבר גבוה ממנה: $M - \varepsilon < a$.

#### 2. אקסיומת השלמות של $\mathbb{R}$
כל קבוצה לא ריקה של מספרים ממשיים שיש לה איזושהי תקרה — יש לה **תמיד** סופרימום ב-$\mathbb{R}$. (ב-$\mathbb{Q}$ זה לא עובד: לקבוצה $\{q \in \mathbb{Q} : q^2 < 2\}$ התקרה הצמודה היא $\sqrt{2}$ שאינו רציונלי!)', '**שאלה:** נתונה הקבוצה $A = \left\{1 - \frac{1}{n} : n \in \mathbb{N}\right\} = \left\{0, \frac{1}{2}, \frac{2}{3}, \frac{3}{4}, \dots\right\}$.
הוכח ש-$\sup A = 1$, והסבר מדוע אין לקבוצה מקסימום.

**שלב 1 — הוכחה ש-$1$ הוא חסם מלעיל (תנאי 1):**
לכל מספר טבעי $n \ge 1$, השבר $\frac{1}{n}$ הוא חיובי ממש ($\frac{1}{n} > 0$). לכן:
$$1 - \frac{1}{n} < 1$$
כלומר כל איברי $A$ קטנים ממש מ-$1$, ולכן $1$ הוא חסם מלעיל (ובנוסף, $1 \notin A$, כי אם $1 - \frac{1}{n} = 1$ אז $\frac{1}{n} = 0$, בלתי אפשרי — לכן אין מקסימום!).

**שלב 2 — הוכחה שאי אפשר להוריד את התקרה אפילו ב-$\varepsilon$ (תנאי 2):**
יהי $\varepsilon > 0$ כלשהו. המטרה שלנו היא למצוא $n \in \mathbb{N}$ כך שהאיבר $1 - \frac{1}{n}$ גדול מ-$1 - \varepsilon$.
- נפתח על דף טיוטה מה אנחנו צריכים: $1 - \frac{1}{n} > 1 - \varepsilon \iff \frac{1}{n} < \varepsilon \iff n > \frac{1}{\varepsilon}$.
- כעת נכתוב את ההוכחה הנקייה: לפי **תכונת ארכימדס**, עבור המספר הממשי $\frac{1}{\varepsilon}$ קיים מספר טבעי $n \in \mathbb{N}$ כך ש-$n > \frac{1}{\varepsilon}$.
- מכאן $\frac{1}{n} < \varepsilon$, ולכן האיבר $a = 1 - \frac{1}{n} \in A$ מקיים $1 - \varepsilon < 1 - \frac{1}{n}$.

**מסקנה:** שני התנאים התקיימו, ולכן $\sup A = 1$. $\blacksquare$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[3,4],"note":"חסמים, סופרימום, אינפימום ופונקציה חסומה"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[3,4],"note":"תרגול הוכחות sup/inf"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-01-U3', 'CALC-01', 3, 'פונקציות: מונוטוניות, חסימות, חח"ע, על והפיכות', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
השיעור הזה מחבר ישירות את מה שלמדנו ב-`BRG-01-U3` (פונקציות חח"ע, על והפיכות) אל עולם הפונקציות הממשיות של חדו"א 1ת'': פונקציות חסומות, פונקציות מונוטוניות (עולות/יורדות) והדרך האלגברית למצוא פונקציה הפוכה.

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| המושג | איך קוראים/כותבים | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| פונקציה חסומה | $\exists M > 0\; \forall x,\; |f(x)| \le M$ | הגרף של הפונקציה כולו "כלוא" בין שני קווים אופקיים $-M$ ו-$+M$ | $\sin x$ חסומה ($M=1$); $x^2$ אינה חסומה |
| עולה ממש | $x_1 < x_2 \implies f(x_1) < f(x_2)$ | כשזזים ימינה על ציר $x$, הגרף **תמיד** עולה למעלה | $e^x$, $\ln x$, $x^3$ |
| פונקציה זוגית / אי-זוגית | $f(-x) = f(x)$ / $f(-x) = -f(x)$ | זוגית: סימטרית סביב ציר $y$; אי-זוגית: סימטרית סביב הראשית | $\cos x, x^2$ זוגיות; $\sin x, x^3$ אי-זוגיות |

---

### 📖 הסבר מלא שלב-אחר-שלב

- **טריק מהיר להוכחת חח"ע:** אם פונקציה היא **עולה ממש** (או יורדת ממש), היא **אוטומטית חח"ע**! למה? כי אם $x_1 \neq x_2$, אז אחד מהם קטן מהשני (נגיד $x_1 < x_2$), ולכן $f(x_1) < f(x_2)$, אז בוודאות $f(x_1) \neq f(x_2)$!
- **כלל חשוב על פונקציות מונוטוניות:** סכום של שתי פונקציות עולות ממש הוא תמיד עולה ממש.', '**שאלה:** הוכח שהפונקציה $f: \mathbb{R} \to \mathbb{R}$ המוגדרת ע"י $f(x) = e^x - e^{-x}$ היא הפיכה, ומצא נוסחה ל-$f^{-1}(y)$.

**שלב 1 — הוכחה שהיא חח"ע בשורה אחת (בעזרת מונוטוניות):**
- $e^x$ עולה ממש לכל $x$.
- $e^{-x}$ יורדת ממש, ולכן עם מינוס לפניה, $-e^{-x}$ **עולה ממש**!
- סכום שתי פונקציות עולות ממש ($e^x + (-e^{-x})$) הוא עולה ממש ← לכן $f$ **חח"ע** ✓.

**שלב 2 — בידוד $x$ עבור כל $y \in \mathbb{R}$ (מוכיח גם שהיא "על" וגם מוצא את $f^{-1}$):**
נתחיל מ-$y = e^x - e^{-x}$. נציב משתנה עזר $t = e^x$ (ונזכור שתמיד $t > 0$ ו-$e^{-x} = \frac{1}{t}$):
$$y = t - \frac{1}{t}$$
נכפול ב-$t$ (חיובי!) ונסדר למשוואה ריבועית ב-$t$:
$$t^2 - y t - 1 = 0$$
נפעיל נוסחת שורשים עבור הנעלם $t$ (כאשר $y$ מתפקד כפרמטר):
$$t = \frac{y \pm \sqrt{y^2 + 4}}{2}$$
שימו לב ש-$\sqrt{y^2 + 4} > \sqrt{y^2} = |y|$, ולכן השורש עם המינוס שלילי (פסול כי $t = e^x > 0$!), ואילו השורש עם הפלוס תמיד **חיובי ממש** לכל $y \in \mathbb{R}$!

**שלב 3 — חזרה ל-$x$ ע"י $\ln$:**
$$e^x = \frac{y + \sqrt{y^2 + 4}}{2} \implies x = f^{-1}(y) = \ln\left(\frac{y + \sqrt{y^2 + 4}}{2}\right)$$
כיוון שלכל $y \in \mathbb{R}$ נמצא $x$ חוקי, $f$ היא גם **על** ולכן הפיכה. $\blacksquare$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[4,5],"note":"פונקציות, חח\"ע, על והפיכות"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[5],"note":"תרגול פונקציות הפוכות ומונוטוניות"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-02-U1', 'CALC-02', 1, 'הגדרת הגבול לפי קושי (ε-δ), יחידות וחסומות מקומית', '### הגדרת קושי לגבול פונקציה
$\lim_{x\to x_0} f(x) = L$ אם ורק אם:
$$\forall \varepsilon > 0\; \exists \delta > 0\; \forall x \in D,\; \big(0 < |x - x_0| < \delta \implies |f(x) - L| < \varepsilon\big)$$
- ערך הפונקציה ב-$x_0$ עצמה אינו משפיע כלל על הגבול ($0 < |x-x_0|$).
- **חסימות מקומית:** אם קיים גבול סופי ב-$x_0$, הפונקציה חסומה בסביבה מנוקבת של $x_0$.', '**דוגמה פתורה:** הוכח לפי הגדרה כי $\lim_{x\to 3} x^2 = 9$.

יהי $\varepsilon > 0$. נדרוש תחילה $\delta \le 1$, ואז $|x-3| < 1 \implies 2 < x < 4 \implies |x+3| < 7$.
לכן $|x^2 - 9| = |x-3||x+3| < 7|x-3|$. נבחר $\delta = \min\left(1, \frac{\varepsilon}{7}\right)$.
אז לכל $0 < |x-3| < \delta$: $|x^2 - 9| < 7 \cdot \frac{\varepsilon}{7} = \varepsilon$. $\blacksquare$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[6,7],"note":"הגדרת ε-δ, דוגמאות ויחידות הגבול"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[6,7],"note":"תרגול הוכחות גבול לפי ε-δ"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-02-U2', 'CALC-02', 2, 'אריתמטיקה של גבולות, כלל הסנדוויץ'' וגבול sin(x)/x', '### כללי חישוב וכלל הסנדוויץ''
- **אריתמטיקה:** אם הגבולות הסופיים של $f, g$ קיימים, אז גבול הסכום/מכפלה/מנה (כשהמכנה $\neq 0$) שווה לסכום/מכפלה/מנת הגבולות.
- **אפסה כפול חסומה:** אם $\lim f(x) = 0$ ו-$g$ חסומה בסביבת $x_0$, אז $\lim f(x)g(x) = 0$.
- **הגבול הטריגונומטרי היסודי:** $\lim_{x\to 0} \frac{\sin x}{x} = 1$, וממנו $\lim_{x\to 0} \frac{1 - \cos x}{x^2} = \frac{1}{2}$.', '**דוגמה פתורה:** חשב את $\lim_{x\to 0} \frac{1 - \cos(3x)}{x\sin(2x)}$.

נכפול ונחלק בצמוד/בגורמים מתאימים:
$$\frac{1 - \cos(3x)}{x\sin(2x)} = \frac{1 - \cos(3x)}{(3x)^2} \cdot \frac{2x}{\sin(2x)} \cdot \frac{9x^2}{2x^2} \xrightarrow{x\to 0} \frac{1}{2} \cdot 1 \cdot \frac{9}{2} = \frac{9}{4}$$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[8,9,10],"note":"אריתמטיקה, סנדוויץ'' וגבולות טריגונומטריים"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[8,9],"note":"תרגול חישובי גבולות וסנדוויץ''"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-02-U3', 'CALC-02', 3, 'גבולות חד-צדדיים, גבולות באינסוף ואינסופיים', '### הרחבות מושג הגבול
- גבול דו-צדדי קיים ושווה ל-$L$ $\iff$ הגבול הימני ($x\to x_0^+$) והשמאלי ($x\to x_0^-$) קיימים ושווים ל-$L$.
- **גבול באינסוף:** $\lim_{x\to\infty} f(x) = L \iff \forall\varepsilon>0\;\exists M\;\forall x>M,\; |f(x)-L|<\varepsilon$.
- מצבים בלתי מוגדרים ($\frac{0}{0}, \frac{\infty}{\infty}, \infty-\infty, 0\cdot\infty, 1^\infty$) דורשים מניפולציה אלגברית (כפל בצמוד, חלוקה בחזקה הגבוהה).', '**דוגמה פתורה:** חשב $\lim_{x\to\infty} (\sqrt{x^2 + 4x} - x)$.

נכפול ונחלק בצמוד:
$$\sqrt{x^2+4x} - x = \frac{(x^2+4x)-x^2}{\sqrt{x^2+4x}+x} = \frac{4x}{x\left(\sqrt{1+\frac{4}{x}}+1\right)} = \frac{4}{\sqrt{1+\frac{4}{x}}+1} \xrightarrow{x\to\infty} \frac{4}{2} = 2$$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[11,12],"note":"גבולות חד-צדדיים, באינסוף וגבולות אינסופיים"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[10],"note":"תרגול גבולות באינסוף ואי-קיום גבול"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-02-U4', 'CALC-02', 4, 'גבולות של פונקציות מונוטוניות וחסומות (+ sup/inf)', '### משפט ההתכנסות המונוטונית לפונקציות
תהי $f$ עולה על $(a, b)$ וחסומה מלעיל. אז הגבול השמאלי ב-$b$ קיים וסופי, ושווה ל:
$$\lim_{x\to b^-} f(x) = \sup_{x \in (a,b)} f(x)$$
באופן דומה לפונקציה יורדת וחסומה מלרע (עם $\inf$), וכן בגבול $x \to \infty$.', '**דוגמה פתורה:** תהי $f: [0,\infty) \to \mathbb{R}$ מונוטונית עולה כך ש-$\forall x \ge 0,\; f(x) \le 5$. הוכח כי $\lim_{x\to\infty} f(x)$ קיים וסופי.

הקבוצה $S = \{f(x) : x \ge 0\}$ לא ריקה וחסומה מלעיל ע"י $5$, לכן קיים $L = \sup S \le 5$.
לכל $\varepsilon > 0$ קיים $x_0 \ge 0$ כך ש-$L - \varepsilon < f(x_0) \le L$. ממונוטוניות, לכל $x > x_0$: $L - \varepsilon < f(x_0) \le f(x) \le L < L+\varepsilon$, ולכן $\lim_{x\to\infty} f(x) = L$. $\blacksquare$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[13],"note":"הרצאה #13 — מונוטונית וחסומה, קשר ל-sup/inf"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[11,12],"note":"תרגולים #11-12 — חסמים וסופרימום בגבולות"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-03-U1', 'CALC-03', 1, 'גבול סדרה, אריתמטיקה, סנדוויץ'' והגדרת המספר e', '### סדרות מתכנסות והמספר $e$
$\lim_{n\to\infty} a_n = L \iff \forall\varepsilon>0\;\exists N\;\forall n>N,\; |a_n - L| < \varepsilon$.
- כל סדרה מתכנסת היא חסומה.
- **המספר $e$:** הסדרה $a_n = \left(1 + \frac{1}{n}\right)^n$ עולה ממש וחסומה מלעיל (ע"י 3), וגבולה הוא $e \approx 2.71828$.
- **כלל חשוב:** אם $b_n \to \pm\infty$, אז $\left(1 + \frac{1}{b_n}\right)^{b_n} \to e$.', '**דוגמה פתורה:** חשב $\lim_{n\to\infty} \left(\frac{n+3}{n-1}\right)^{2n+5}$.

$$\left(1 + \frac{4}{n-1}\right)^{2n+5} = \left[\left(1 + \frac{1}{(n-1)/4}\right)^{\frac{n-1}{4}}\right]^{\frac{4(2n+5)}{n-1}} \xrightarrow{n\to\infty} e^8$$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[14,15,16,17],"note":"גבול סדרה, אריתמטיקה והמספר e"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[13,14,15],"note":"תרגול גבולות סדרות ו-e"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-03-U2', 'CALC-03', 2, 'סדרות מונוטוניות, רקורסיביות ומבחן המנה לסדרות', '### אסטרטגיית 3 השלבים לסדרות רקורסיביות
עבור $a_{n+1} = f(a_n)$:
1. **ניחוש הגבול:** פותרים $L = f(L)$ (רק כטיוטה — אסור להניח שהגבול קיים!).
2. **הוכחת חסימות ומונוטוניות באינדוקציה:** מסיקים ש-$\lim a_n = L$ קיים וסופי.
3. **מעבר לגבול:** כעת מותר להשאיף $n\to\infty$ ב-$a_{n+1} = f(a_n)$ ולבחור את הפתרון העקבי עם החסם.', '**דוגמה פתורה:** $a_1 = 1$, $a_{n+1} = \sqrt{2 + a_n}$. הוכח שהסדרה מתכנסת ומצא גבולה.

1. **חסימות ($a_n < 2$):** $a_1 = 1 < 2$; אם $a_k < 2$ אז $a_{k+1} = \sqrt{2+a_k} < \sqrt{4} = 2$.
2. **עלייה:** $a_{n+1} - a_n = \frac{2 + a_n - a_n^2}{\sqrt{2+a_n}+a_n} = \frac{(2-a_n)(1+a_n)}{\sqrt{2+a_n}+a_n} > 0$ (כי $0 < a_n < 2$).
3. **גבול:** קיים $L \in [1,2]$ המקיים $L = \sqrt{2+L} \implies L^2 - L - 2 = 0 \implies L = 2$.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[18,19],"note":"סדרות מונוטוניות, רקורסיביות ומבחן המנה"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[16,17],"note":"תרגול סדרות רקורסיביות"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-03-U3', 'CALC-03', 3, 'למת קנטור, תת-סדרות, בולצאנו-ויירשטראס, קושי והיינה', '### משפטי השלמות הגדולים של $\mathbb{R}$
- **למת קנטור:** לכל סדרת קטעים סגורים ומכונסים שאורכם שואף ל-0 קיימת נקודה משותפת יחידה.
- **משפט בולצאנו-ויירשטראס:** לכל סדרה חסומה קיימת תת-סדרה מתכנסת.
- **קריטריון קושי:** סדרה מתכנסת ב-$\mathbb{R}$ $\iff$ היא סדרת קושי ($\forall\varepsilon>0\;\exists N\;\forall m,n>N,\; |a_n-a_m|<\varepsilon$).
- **משפט היינה:** $\lim_{x\to x_0} f(x) = L \iff$ לכל סדרה $x_n \to x_0$ ($x_n \neq x_0$) מתקיים $f(x_n) \to L$.', '**דוגמה פתורה (היינה):** הוכח שאין גבול ל-$f(x) = \sin\left(\frac{1}{x}\right)$ ב-$x \to 0$.

נבחר שתי סדרות השואפות ל-0: $x_n = \frac{1}{2\pi n} \to 0$ (כאן $f(x_n) = 0 \to 0$) ו-$y_n = \frac{1}{\frac{\pi}{2} + 2\pi n} \to 0$ (כאן $f(y_n) = 1 \to 1$). מאחר שהגבולות שונים, לפי היינה הגבול אינו קיים.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[20,21],"note":"קנטור, תת-סדרות, בולצאנו-ויירשטראס וקריטריון קושי"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[18],"note":"תת-סדרות ומשפט היינה"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-03-U4', 'CALC-03', 4, 'מבוא לטורים ("טורים בקטנה" — סכומים חלקיים וטור הנדסי)', '### טעימת טורים לפני רציפות ונגזרת
טור אינסופי $\sum_{n=1}^\infty a_n$ מוגדר כגבול סדרת הסכומים החלקיים $S_N = \sum_{n=1}^N a_n$.
- **הטור ההנדסי:** $\sum_{n=0}^\infty q^n = \frac{1}{1-q}$ אם ורק אם $|q| < 1$.
- **טור טלסקופי:** סכום חלקי המצטמצם לאיברים ראשונים ואחרונים.', '**דוגמה פתורה:** חשב את סכום הטור $\sum_{n=1}^\infty \frac{1}{n(n+1)}$.

נפרק: $\frac{1}{n(n+1)} = \frac{1}{n} - \frac{1}{n+1}$. הסכום החלקי הוא $S_N = 1 - \frac{1}{N+1} \xrightarrow{N\to\infty} 1$.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[22],"note":"הרצאה #22 — מבוא לטורים, סכומים חלקיים וטור הנדסי"}]'::jsonb, 35, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-04-U1', 'CALC-04', 1, 'רציפות בנקודה, מיון אי-רציפות, דיריכלה והיינה', '### רציפות ומיון נקודות אי-רציפות
$f$ רציפה ב-$x_0$ אם $\lim_{x\to x_0} f(x) = f(x_0)$.
1. **אי-רציפות סליקה:** הגבול הסופי $\lim_{x\to x_0} f(x)$ קיים אך שונה מ-$f(x_0)$ (או $f(x_0)$ לא מוגדר).
2. **אי-רציפות ממין ראשון (קפיצה):** הגבולות החד-צדדיים סופיים אך שונים.
3. **אי-רציפות ממין שני (עיקרית):** לפחות אחד מהגבולות החד-צדדיים אינו קיים או אינסופי.', '**דוגמה פתורה:** מיין את נקודות אי-הרציפות של $f(x) = \frac{\sin x}{x}$ ב-$x=0$ ושל $g(x) = \frac{|x|}{x}$ ב-$x=0$.

- ל-$f$: $\lim_{x\to 0}\frac{\sin x}{x}=1$ סופי אך $0 \notin D_f$ ← **סליקה**.
- ל-$g$: גבול ימני $1$, גבול שמאלי $-1$ ← **קפיצה (מין ראשון)**.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[23,24],"note":"רציפות, מיון אי-רציפות ודיריכלה"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[19,20],"note":"מיון אי-רציפות ומשפט היינה לרציפות"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-04-U2', 'CALC-04', 2, 'משפט ערך הביניים (IVT), בולצאנו והוכחת קיום פתרונות', '### משפט ערך הביניים
תהי $f$ רציפה בקטע סגור $[a,b]$. אז לכל $y$ בין $f(a)$ ל-$f(b)$ קיימת $c \in [a,b]$ כך ש-$f(c) = y$.
- **טריק מבחנים קלאסי:** כדי להוכיח שקיימת $c$ כך ש-$f(c) = g(c)$, מגדירים $h(x) = f(x) - g(x)$ ומראים החלפת סימן בקצוות.', '**דוגמה פתורה:** תהי $f:[0,1] \to [0,1]$ רציפה. הוכח שקיימת נקודת שבת $c \in [0,1]$ המקיימת $f(c) = c$.

נגדיר $h(x) = f(x) - x$ (רציפה ב-$[0,1]$). $h(0) = f(0) \ge 0$ ו-$h(1) = f(1) - 1 \le 0$.
אם אחד הקצוות הוא 0 סיימנו; אחרת מערך הביניים קיימת $c \in (0,1)$ עם $h(c) = 0 \implies f(c) = c$. $\blacksquare$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[25],"note":"משפט ערך הביניים והוכחתו"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[21],"note":"יישומי ערך הביניים ונקודות שבת"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-04-U3', 'CALC-04', 3, 'משפטי ויירשטראס א'' ו-ב'' (חסימות ומקסימום/מינימום)', '### משפטי ויירשטראס על קטע סגור $[a,b]$
- **ויירשטראס א'':** פונקציה רציפה ב-$[a,b]$ היא **חסומה** ב-$[a,b]$.
- **ויירשטראס ב'':** פונקציה רציפה ב-$[a,b]$ **מקבלת מקסימום ומינימום** ב-$[a,b]$.
- שתי דרישות חיוניות: הקטע **סגור וחסום** (קומפקטי), והפונקציה **רציפה בכל נקודה**.', '**דוגמה פתורה:** תהי $f:[0,\infty) \to \mathbb{R}$ רציפה כך ש-$\lim_{x\to\infty} f(x) = 0$ ו-$f(x) > 0$ לכל $x$. הוכח ש-$f$ מקבלת מקסימום ב-$[0,\infty)$.

עבור $\varepsilon = f(0) > 0$, קיים $M > 0$ כך שלכל $x > M$, $f(x) < f(0)$. ב-$[0,M]$ הרציפה $f$ מקבלת מקסימום ב-$c \in [0,M]$ (ויירשטראס ב''), ו-$f(c) \ge f(0) > f(x)$ לכל $x > M$. לכן $c$ מקסימום גלובלי.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[26],"note":"משפטי ויירשטראס א''+ב''"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[22],"note":"תרגול ויירשטראס והוכחות חסימות"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-04-U4', 'CALC-04', 4, '[השלמת פער + העשרה #46] רציפות במידה שווה ומשפט קנטור', '### רציפות במידה שווה (רבמ"ש)
$f$ רציפה במ"ש ב-$I$ אם $\forall\varepsilon>0\;\exists\delta>0\;\forall x,y\in I,\; (|x-y|<\delta \implies |f(x)-f(y)|<\varepsilon)$ (כאן $\delta$ **אינו תלוי** ב-$x$!).
- **משפט קנטור:** כל פונקציה רציפה על קטע סגור $[a,b]$ היא רציפה במ"ש.
- **תנאי שימושי בקטע פתוח $(a,b)$:** $f$ רציפה ב-$(a,b)$ היא רציפה במ"ש $\iff$ הגבולות החד-צדדיים $\lim_{x\to a^+} f(x)$ ו-$\lim_{x\to b^-} f(x)$ קיימים וסופיים.
- **שלילה בסדרות:** אם קיימות $x_n, y_n \in I$ עם $|x_n - y_n| \to 0$ אך $|f(x_n)-f(y_n)| \not\to 0$, אז $f$ **אינה** רבמ"ש.', '**דוגמה פתורה:** הוכח ש-$f(x) = x^2$ אינה רציפה במ"ש ב-$\mathbb{R}$, אך $g(x) = \sqrt{x}$ כן רציפה במ"ש ב-$[0,\infty)$.

1. ל-$x^2$: נבחר $x_n = n + \frac{1}{n},\; y_n = n$. אז $|x_n-y_n| = \frac{1}{n} \to 0$, אך $|x_n^2 - y_n^2| = 2 + \frac{1}{n^2} \ge 2 \not\to 0$ ← לא רבמ"ש.
2. ל-$\sqrt{x}$: לכל $x,y \ge 0$, $|\sqrt{x}-\sqrt{y}| \le \sqrt{|x-y|}$ (נבדוק בהעלאה בריבוע). לכל $\varepsilon>0$ נבחר $\delta = \varepsilon^2$ ונקבל $|\sqrt{x}-\sqrt{y}| < \varepsilon$. $\blacksquare$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[46],"note":"הרצאת העשרה #46 — רציפות במידה שווה ומשפט קנטור"}]'::jsonb, 50, 'gap_filler') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-05-U1', 'CALC-05', 1, 'הגדרת הנגזרת, כללי גזירה, כלל השרשרת ונגזרת פונקציה הפוכה', '### נגזרת וכללי גזירה
$f''(x_0) = \lim_{h\to 0}\frac{f(x_0+h)-f(x_0)}{h}$. גזירות ב-$x_0$ גוררת רציפות ב-$x_0$ (ההיפך אינו נכון, למשל $|x|$ ב-0).
- **כלל השרשרת:** $(f(g(x)))'' = f''(g(x))g''(x)$.
- **נגזרת הופכית:** אם $y_0 = f(x_0)$ ו-$f''(x_0) \neq 0$, אז $(f^{-1})''(y_0) = \frac{1}{f''(x_0)}$.
- **גזירה לוגריתמית:** עבור $u(x)^{v(x)} = e^{v(x)\ln u(x)}$.', '**דוגמה פתורה:** מצא את הנגזרת של $f(x) = \arctan(x)$ מתוך נוסחת הנגזרת ההפוכה.

עבור $y = \arctan x \iff x = \tan y$, $(\tan y)'' = \frac{1}{\cos^2 y} = 1 + \tan^2 y = 1 + x^2$.
לכן $(\arctan x)'' = \frac{1}{1 + x^2}$.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[27,28],"note":"הגדרת הנגזרת וכללי גזירה"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[23,24],"note":"תרגול גזירה לפי הגדרה וכללים"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-05-U2', 'CALC-05', 2, 'משפטי פרמה, רול ולגראנז'' (משפט הערך הממוצע)', '### שלישיית משפטי הנגזרת המרכזיים
- **פרמה:** אם ל-$f$ קיצון מקומי בנקודה פנימית $c$ ו-$f$ גזירה ב-$c$, אז $f''(c) = 0$.
- **רול:** $f$ רציפה ב-$[a,b]$, גזירה ב-$(a,b)$ ו-$f(a)=f(b) \implies \exists c\in(a,b),\; f''(c)=0$.
- **לגראנז'' (MVT):** $f$ רציפה ב-$[a,b]$ וגזירה ב-$(a,b) \implies \exists c\in(a,b),\; f''(c) = \frac{f(b)-f(a)}{b-a}$.', '**דוגמה פתורה:** הוכח באמצעות לגראנז'' כי לכל $x > 0$ מתקיים $\frac{x}{1+x} < \ln(1+x) < x$.

נפעיל לגראנז'' על $f(t) = \ln(1+t)$ בקטע $[0, x]$: קיימת $c \in (0,x)$ כך ש-$\frac{\ln(1+x) - 0}{x - 0} = \frac{1}{1+c}$.
מאחר ש-$0 < c < x$, נקבל $\frac{1}{1+x} < \frac{1}{1+c} < 1$, ומכפל ב-$x > 0$ נקבל $\frac{x}{1+x} < \ln(1+x) < x$. $\blacksquare$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[29,30,31],"note":"פרמה, רול, לגראנז'' והשלכות (מונוטוניות ואי-שוויונים)"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[25,26,27],"note":"תרגול הוכחות ברול ולגראנז''"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-05-U3', 'CALC-05', 3, 'כלל לופיטל (L''Hopital) והעשרה #37 (משפט קושי ועקומים פרמטריים)', '### משפט קושי וכלל לופיטל
- **כלל לופיטל:** בצורות $\frac{0}{0}$ או $\frac{\infty}{\infty}$, אם $\lim \frac{f''(x)}{g''(x)} = L$ (סופי או $\pm\infty$), אז $\lim \frac{f(x)}{g(x)} = L$.
- ⚠️ **מלכודת קלאסית:** אם $\lim \frac{f''}{g''}$ *אינו קיים*, הדבר **אינו** מוכיח שהגבול המקורי לא קיים (למשל $\frac{x+\sin x}{x}$ ב-$\infty$).
- חזקות $1^\infty, 0^0, \infty^0$: מעבירים תחילה ל-$e^{g(x)\ln f(x)}$.', '**דוגמה פתורה:** חשב $\lim_{x\to 0^+} x^x$.

נכתוב $x^x = e^{x\ln x}$. נחשב את המעריך בלופיטל ($\frac{-\infty}{\infty}$):
$$\lim_{x\to 0^+} \frac{\ln x}{1/x} \stackrel{L''H}{=} \lim_{x\to 0^+} \frac{1/x}{-1/x^2} = \lim_{x\to 0^+}(-x) = 0 \implies \lim_{x\to 0^+} x^x = e^0 = 1$$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[32,37],"note":"32 כלל לופיטל; 37 [העשרה]: משפט קושי, פרמטריים והוכחת לופיטל"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[28],"note":"תרגול #28 — כלל לופיטל וצורות אי-ודאות"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-06-U1', 'CALC-06', 1, 'פולינום טיילור/מקלורן ושארית לגראנז'' (הערכות שגיאה)', '### משפט טיילור עם שארית לגראנז''
$$f(x) = \sum_{k=0}^n \frac{f^{(k)}(x_0)}{k!}(x-x_0)^k + R_n(x), \qquad R_n(x) = \frac{f^{(n+1)}(c)}{(n+1)!}(x-x_0)^{n+1}$$
עבור נקודת ביניים $c$ בין $x_0$ ל-$x$.
- פיתוחים חובה בעל-פה סביב $0$: $e^x = 1+x+\frac{x^2}{2!}+\dots$, $\sin x = x-\frac{x^3}{3!}+\dots$, $\cos x = 1-\frac{x^2}{2!}+\frac{x^4}{4!}-\dots$, $\ln(1+x) = x-\frac{x^2}{2}+\frac{x^3}{3}-\dots$.', '**דוגמה פתורה:** קרב את $e^{0.1}$ ע"י פולינום מקלורן ממעלה 2 וחסום את השגיאה.

$P_2(0.1) = 1 + 0.1 + \frac{0.01}{2} = 1.105$. שארית לגראנז'': $|R_2(0.1)| = \frac{e^c}{6}(0.1)^3$ ל-$c\in(0,0.1)$.
מאחר ש-$e^{0.1} < 3$, נקבל $|R_2(0.1)| < \frac{3}{6}\cdot 10^{-3} = 5\cdot 10^{-4}$.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[33,34],"note":"פולינום טיילור ושארית לגראנז''"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[29],"note":"תרגול פיתוחי טיילור והערכת שגיאה"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-06-U2', 'CALC-06', 2, 'שארית פיאנו וחישוב גבולות מורכבים באמצעות טיילור', '### שארית פיאנו $o((x-x_0)^n)$
$g(x) = o(x^n)$ כש-$x\to 0$ משמעו $\lim_{x\to 0}\frac{g(x)}{x^n} = 0$.
- **יתרון ענק על לופיטל:** כשיש מכפלות והרכבות בגבול $\frac{0}{0}$ מסדר 3–5, פיתוח טיילור נקי ומהיר בהרבה מגזירה חוזרת!', '**דוגמה פתורה:** חשב $\lim_{x\to 0} \frac{\sin x - x\cos x}{x^3}$.

$\sin x = x - \frac{x^3}{6} + o(x^3)$, ו-$x\cos x = x\left(1 - \frac{x^2}{2} + o(x^2)\right) = x - \frac{x^3}{2} + o(x^3)$.
נחסר: $\frac{\left(-\frac{1}{6} + \frac{1}{2}\right)x^3 + o(x^3)}{x^3} \xrightarrow{x\to 0} \frac{1}{3}$.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[35],"note":"שארית פיאנו וגבולות בטיילור"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[30],"note":"גבולות ואי-שוויונים בטיילור"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-06-U3', 'CALC-06', 3, '[השלמת פער תרגול] קמירות, נקודות פיתול, אסימפטוטות וחקירת פונקציה', '### קמירות ומתודולוגיית חקירת פונקציה
- $f$ קמורה (כלפי מעלה) בקטע $\iff$ $f''''(x) \ge 0$ (כאשר גזירה פעמיים); נקודת פיתול היא נקודה שבה הקמירות משנה סימן.
- **אסימפטוטה משופעת** $y = mx + b$ ב-$\infty$: $m = \lim_{x\to\infty}\frac{f(x)}{x}$, $b = \lim_{x\to\infty}(f(x)-mx)$.
- **שלבי חקירה:** (1) תחום הגדרה וזוגיות, (2) נקודות חיתוך, (3) אסימפטוטות, (4) תחומי עלייה/ירידה וקיצון ($f''$), (5) קמירות ופיתול ($f''''$), (6) סקיצה.', '**דוגמה פתורה:** מצא את האסימפטוטות והקמירות של $f(x) = x e^{-x}$.

- אסימפטוטה ב-$\infty$: $\lim_{x\to\infty} \frac{x}{e^x} = 0$ ($y=0$ אופקית); ב-$-\infty$ שואפת ל-$-\infty$ (ללא משופעת).
- $f''(x) = (1-x)e^{-x}$ ← מקסימום ב-$x=1$ ($y=1/e$).
- $f''''(x) = (x-2)e^{-x}$ ← קעורה ב-$(-\infty,2)$, קמורה ב-$(2,\infty)$, פיתול ב-$x=2$.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[36],"note":"הרצאה #36 — קמירות/קעירות, פיתול וחקירת פונקציה"}]'::jsonb, 50, 'gap_filler') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-07-U1', 'CALC-07', 1, 'אינטגרלים מיידיים ואינטגרציה בחלקים', '### אינטגרציה בחלקים
$$\int u(x)v''(x)\,dx = u(x)v(x) - \int u''(x)v(x)\,dx$$
- סדר העדפה לבחירת $u$ (כלל **LIATE**): לוגריתמים ← טריגו'' הפוכות ← פולינומים ← טריגו'' ← אקספוננט.
- טריק "בומרנג": ב-$\int e^x\sin x\,dx$ מבצעים חלקים פעמיים ומעבירים אגף.', '**דוגמה פתורה:** חשב $\int \arctan x\,dx$.

נבחר $u = \arctan x,\; v'' = 1 \implies u'' = \frac{1}{1+x^2},\; v = x$:
$$\int \arctan x\,dx = x\arctan x - \int \frac{x}{1+x^2}\,dx = x\arctan x - \frac{1}{2}\ln(1+x^2) + C$$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[38],"note":"מיידיים ואינטגרציה בחלקים"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[31],"note":"תרגול #31 — מיידיים וחלקים"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-07-U2', 'CALC-07', 2, 'אינטגרציה של פונקציות רציונליות (פירוק לשברים חלקיים)', '### אלגוריתם פירוק לשברים חלקיים ל-$\frac{P(x)}{Q(x)}$
1. אם $\deg P \ge \deg Q$, מבצעים תחילה חילוק פולינומים.
2. מפרקים את $Q(x)$ מעל $\mathbb{R}$ לגורמים ליניאריים $(x-a)^k$ וריבועיים אי-פריקים $(x^2+px+q)^m$.
3. משלימים לריבוע במכנה הריבועי לקבלת $\ln$ ו-$\arctan$.', '**דוגמה פתורה:** חשב $\int \frac{1}{x^2 - 1}\,dx$.

$\frac{1}{(x-1)(x+1)} = \frac{1/2}{x-1} - \frac{1/2}{x+1}$, ולכן האינטגרל הוא $\frac{1}{2}\ln\left|\frac{x-1}{x+1}\right| + C$.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[39],"note":"הרצאה #39 — שברים חלקיים"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[32],"note":"תרגול #32 — שברים חלקיים"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-07-U3', 'CALC-07', 3, 'שיטת ההצבה, הצבות טריגונומטריות והצבה אוניברסלית', '### הצבות מפתח
- $\sqrt{a^2 - x^2} \mapsto x = a\sin t$; $\quad \sqrt{a^2 + x^2} \mapsto x = a\tan t$; $\quad \sqrt{x^2 - a^2} \mapsto x = \frac{a}{\cos t}$.
- **הצבה אוניברסלית** $t = \tan(x/2)$: $\sin x = \frac{2t}{1+t^2}$, $\cos x = \frac{1-t^2}{1+t^2}$, $dx = \frac{2\,dt}{1+t^2}$.', '**דוגמה פתורה:** חשב $\int \sqrt{1 - x^2}\,dx$.

נציב $x = \sin t,\; dx = \cos t\,dt$:
$$\int \cos^2 t\,dt = \int \frac{1+\cos 2t}{2}\,dt = \frac{t}{2} + \frac{\sin 2t}{4} + C = \frac{1}{2}\arcsin x + \frac{1}{2}x\sqrt{1-x^2} + C$$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[40],"note":"הרצאה #40 — שיטת ההצבה"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[33],"note":"תרגול #33 — הצבות שונות"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-07-U4', 'CALC-07', 4, 'אינטגרל רימן/דרבו, המשפט היסודי (FTC) ונוסחת ניוטון-לייבניץ', '### אינטגרל רימן והמשפט היסודי של החדו"א
- כל פונקציה רציפה (או מונוטונית, או רציפה למקוטעין) ב-$[a,b]$ היא אינטגרבילית רימן.
- **המשפט היסודי א'':** אם $f$ רציפה ב-$[a,b]$ ו-$F(x) = \int_a^x f(t)\,dt$, אז $F''(x) = f(x)$.
- **כלל לייבניץ לגזירה עם גבולות משתנים:** $\frac{d}{dx}\int_{u(x)}^{v(x)} f(t)\,dt = f(v(x))v''(x) - f(u(x))u''(x)$.
- **ניוטון-לייבניץ:** $\int_a^b f(x)\,dx = G(b) - G(a)$ לכל קדומה $G$ של $f$.', '**דוגמה פתורה:** חשב את הגבול $\lim_{x\to 0} \frac{\int_0^{x^2} \cos(t^2)\,dt}{x^2}$ וכן $\lim_{n\to\infty} \frac{1}{n}\sum_{k=1}^n \frac{1}{1 + k/n}$.

1. מלופיטל וכלל לייבניץ: $\lim_{x\to 0} \frac{\cos(x^4)\cdot 2x}{2x} = \cos(0) = 1$.
2. זהו סכום רימן של $f(x)=\frac{1}{1+x}$ ב-$[0,1]$: $\int_0^1 \frac{1}{1+x}\,dx = \ln 2$.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[41,42,43,44,45,46],"note":"41-45 רימן ומשפט יסודי (44); 46 העשרה (דרבו ואינטגרביליות)"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[34,35,36],"note":"34-36 מסוים, סכומי רימן והמשפט היסודי (35)"}]'::jsonb, 60, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-08-U1', 'CALC-08', 1, 'תנאי הכרחי, טורים חיוביים ומבחני ההשוואה (ראשון וגבולי)', '### טורים חיוביים ומבחני השוואה
- **תנאי הכרחי (מבחן האיבר הכללי):** אם $\sum a_n$ מתכנס אז $a_n \to 0$ (לכן $a_n \not\to 0 \implies$ הטור מתבדר!).
- **טורי $p$:** $\sum \frac{1}{n^p}$ מתכנס $\iff p > 1$ (הטור ההרמוני $p=1$ מתבדר!).
- **מבחן ההשוואה הגבולי:** לחיוביים $a_n, b_n$, אם $\lim \frac{a_n}{b_n} = c \in (0,\infty)$, אז $\sum a_n$ ו-$\sum b_n$ חברים (מתכנסים או מתבדרים יחד).', '**דוגמה פתורה:** קבע האם $\sum_{n=1}^\infty \sin\left(\frac{1}{n^2}\right)$ מתכנס.

האיברים חיוביים. נשווה גבולית לטור $\sum \frac{1}{n^2}$ המתכנס ($p=2>1$):
$\lim_{n\to\infty} \frac{\sin(1/n^2)}{1/n^2} = 1 \in (0,\infty) \implies$ הטור מתכנס.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[47],"note":"טורים חיוביים ומבחני השוואה"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[37,38],"note":"מבחן השוואה ראשון וגבולי"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-08-U2', 'CALC-08', 2, 'מבחן האינטגרל (עם אינטגרל מוכלל על קרן) ומבחני המנה והשורש', '### מבחן האינטגרל, מנה (דאלמבר) ושורש (קושי)
- **מבחן האינטגרל:** אם $f$ חיובית, רציפה ויורדת ב-$[N,\infty)$, אז $\sum_{n=N}^\infty f(n)$ מתכנס $\iff \int_N^\infty f(x)\,dx$ מתכנס.
- **מבחן המנה ($\lim\frac{a_{n+1}}{a_n}=L$) והשורש ($\lim\sqrt[n]{a_n}=L$):** $L<1$ מתכנס, $L>1$ מתבדר, $L=1$ לא מוכרע.', '**דוגמה פתורה:** קבע התכנסות של $\sum_{n=2}^\infty \frac{1}{n\ln n}$ ושל $\sum_{n=1}^\infty \frac{n!}{n^n}$.

1. מבחן האינטגרל: $\int_2^\infty \frac{dx}{x\ln x} = [\ln(\ln x)]_2^\infty = \infty \implies$ מתבדר.
2. מבחן המנה: $\frac{a_{n+1}}{a_n} = \frac{(n+1)!}{(n+1)^{n+1}}\cdot\frac{n^n}{n!} = \frac{1}{(1+1/n)^n} \to \frac{1}{e} < 1 \implies$ מתכנס.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[48,49],"note":"מבחן האינטגרל, מוכלל על קרן, מנה ושורש"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[39,40],"note":"מבחן האינטגרל, שורש ומנה"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-08-U3', 'CALC-08', 3, 'טורים כלליים, מבחן לייבניץ והתכנסות בהחלט מול בתנאי', '### התכנסות בהחלט ובתנאי
- **התכנסות בהחלט:** $\sum |a_n|$ מתכנס $\implies$ $\sum a_n$ מתכנס (וגם עמיד לשינוי סדר האיברים!).
- **התכנסות בתנאי:** $\sum a_n$ מתכנס אך $\sum |a_n|$ מתבדר.
- **מבחן לייבניץ:** אם $b_n \ge 0$ יורדת ו-$b_n \to 0$, אז $\sum (-1)^n b_n$ מתכנס (והשגיאה $|S - S_N| \le b_{N+1}$).', '**דוגמה פתורה:** סווג את $\sum_{n=1}^\infty \frac{(-1)^n}{\sqrt{n}}$ (מתכנס בהחלט / בתנאי / מתבדר).

1. בערך מוחלט: $\sum \frac{1}{n^{1/2}}$ מתבדר ($p = \frac{1}{2} \le 1$) ← לא מתכנס בהחלט.
2. $b_n = \frac{1}{\sqrt{n}} > 0$ יורדת ושואפת ל-0 ← לפי לייבניץ הטור מתכנס. לכן **מתכנס בתנאי**.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[50],"note":"הרצאה #50 — לייבניץ, התכנסות בהחלט ובתנאי"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[40],"note":"תרגול #40 — לייבניץ והתכנסות בתנאי"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-09-U1', 'CALC-09', 1, 'טורי חזקות: רדיוס התכנסות ותחום התכנסות (כולל קצוות)', '### רדיוס ותחום התכנסות
לטור חזקות $\sum_{n=0}^\infty a_n (x - x_0)^n$ קיים רדיוס $R \in [0, \infty]$ המחושב ע"י $R = \frac{1}{\lim |a_{n+1}/a_n|}$ או $R = \frac{1}{\lim \sqrt[n]{|a_n|}}$ (כשקיימים).
- מתכנס בהחלט לכל $|x-x_0| < R$, מתבדר לכל $|x-x_0| > R$.
- **חובה לבדוק ידנית את שני הקצוות** $x = x_0 \pm R$!', '**דוגמה פתורה:** מצא את תחום ההתכנסות של $\sum_{n=1}^\infty \frac{(x-2)^n}{n\cdot 3^n}$.

1. $\left|\frac{a_{n+1}}{a_n}\right| = \frac{n}{(n+1)\cdot 3} \to \frac{1}{3} \implies R = 3$, לכן הקטע הפתוח $(-1, 5)$.
2. קצה $x=5$: $\sum \frac{1}{n}$ מתבדר. קצה $x=-1$: $\sum \frac{(-1)^n}{n}$ מתכנס (לייבניץ).
3. תחום ההתכנסות: $[-1, 5)$.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[51,52],"note":"רדיוס ותחום התכנסות"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[41],"note":"תרגול מציאת תחום התכנסות ובדיקת קצוות"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-09-U2', 'CALC-09', 2, 'גזירה ואינטגרציה איבר-איבר, טורי טיילור וחישוב סכומי טורים', '### גזירה ואינטגרציה בתוך רדיוס ההתכנסות
בתוך $(x_0 - R, x_0 + R)$ מותר לגזור ולאנטגרל טור חזקות **איבר-איבר** והרדיוס $R$ נשמר (הקצוות עשויים להשתנות).
- מ-$\frac{1}{1-x} = \sum_{n=0}^\infty x^n$ ($|x|<1$) מקבלים מיד את $-\ln(1-x) = \sum_{n=1}^\infty \frac{x^n}{n}$ ואת $\arctan x = \sum_{n=0}^\infty (-1)^n\frac{x^{2n+1}}{2n+1}$.', '**דוגמה פתורה:** חשב את הסכום $\sum_{n=1}^\infty \frac{n}{2^n}$.

ל-$|x|<1$: $\frac{1}{1-x} = \sum_{n=0}^\infty x^n$. נגזור: $\frac{1}{(1-x)^2} = \sum_{n=1}^\infty n x^{n-1}$.
נכפול ב-$x$: $\frac{x}{(1-x)^2} = \sum_{n=1}^\infty n x^n$. נציב $x = \frac{1}{2}$: $\frac{1/2}{(1/2)^2} = 2$.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[53,54],"note":"גזירה/אינטגרציה איבר-איבר וטורי טיילור"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[42],"note":"תרגול פיתוח לטורים וחישוב סכומים"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-09-U3', 'CALC-09', 3, '[הרחבה / גשר לחדו"א 2ת''] סדרות וטורי פונקציות, התכנסות נקודתית ובמ"ש', '### התכנסות במידה שווה של טורי פונקציות
$f_n \rightrightarrows f$ ב-$I$ אם $\sup_{x\in I}|f_n(x)-f(x)| \to 0$.
- **מבחן ה-$M$ של ויירשטראס:** אם $|u_n(x)| \le M_n$ לכל $x\in I$ ו-$\sum M_n < \infty$, אז $\sum u_n(x)$ מתכנס בהחלט ובמ"ש ב-$I$.
- גבול במ"ש של פונקציות רציפות הוא רציף, ומותר להחליף סדר גבול ואינטגרל.', '**דוגמה פתורה:** הוכח ש-$\sum_{n=1}^\infty \frac{\cos(nx)}{n^2}$ מגדיר פונקציה רציפה בכל $\mathbb{R}$.

לכל $x\in\mathbb{R}$, $\left|\frac{\cos(nx)}{n^2}\right| \le \frac{1}{n^2} = M_n$, ו-$\sum M_n < \infty$. ממבחן $M$ של ויירשטראס הטור מתכנס במ"ש ב-$\mathbb{R}$, ומאחר שכל מחובר רציף — הסכום רציף בכל $\mathbb{R}$.', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[55,56],"note":"הרצאות #55-56 [הרחבה]: סדרות וטורי פונקציות, מבחן M של ויירשטראס"}]'::jsonb, 50, 'enrichment') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-10-U1', 'CALC-10', 1, 'אינטגרלים מוכללים מסוג ראשון ושני ונקודות סינגולריות פנימיות', '### הגדרות ואינטגרלי ייחוס ($p$-integrals)
- **סוג ראשון:** $\int_a^\infty f(x)\,dx = \lim_{R\to\infty}\int_a^R f(x)\,dx$.
- **סוג שני (סינגולריות ב-$a^+$):** $\int_a^b f(x)\,dx = \lim_{\varepsilon\to 0^+}\int_{a+\varepsilon}^b f(x)\,dx$.
- **כלל הפיצול:** אם יש מספר נקודות בעייתיות (כולל $-\infty$ ו-$\infty$), מפצלים לסכום אינטגרלים שלכל אחד בעיה **אחת בלבד** — כולם חייבים להתכנס בנפרד!
- **אינטגרלי הייחוס (זכרו את ההיפוך!):** $\int_1^\infty \frac{dx}{x^p}$ מתכנס $\iff p > 1$, ואילו $\int_0^1 \frac{dx}{x^p}$ מתכנס $\iff p < 1$.', '**דוגמה פתורה:** בדוק התכנסות של $\int_0^\infty \frac{dx}{x^p}$ לכל $p \in \mathbb{R}$.

נפצל ב-$x=1$: $\int_0^1 \frac{dx}{x^p} + \int_1^\infty \frac{dx}{x^p}$.
הראשון דורש $p < 1$, השני דורש $p > 1$ — אין $p$ המקיים את שניהם, ולכן האינטגרל **מתבדר לכל $p \in \mathbb{R}$**!', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[57],"note":"סוג ראשון, סוג שני ואינטגרלי p"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[43],"note":"חישוב ופיצול אינטגרלים מוכללים"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-10-U2', 'CALC-10', 2, 'מבחני ההשוואה (ראשון וגבולי) לאינטגרלים מוכללים', '### מבחני ההשוואה לאינטגרלים חיוביים
עבור $f, g \ge 0$ בעלי אותה נקודה בעייתית (כגון $\infty$ או $a^+$):
- אם $0 \le f(x) \le g(x)$: התכנסות הגדול גוררת התכנסות הקטן; התבדרות הקטן גוררת התבדרות הגדול.
- **מבחן גבולי:** אם $\lim \frac{f(x)}{g(x)} = c \in (0,\infty)$, שני האינטגרלים מתכנסים או מתבדרים יחד.', '**דוגמה פתורה:** בדוק התכנסות של $\int_0^\infty \frac{dx}{\sqrt{x}(1+x)}$.

נפצל ב-$x=1$:
1. ליד $0^+$: $\frac{1}{\sqrt{x}(1+x)} \sim \frac{1}{x^{1/2}}$ ($p=\frac{1}{2}<1$) ← מתכנס.
2. ליד $\infty$: $\frac{1}{\sqrt{x}(1+x)} \sim \frac{1}{x^{3/2}}$ ($p=\frac{3}{2}>1$) ← מתכנס.
לכן האינטגרל כולו מתכנס (ואף שווה ל-$\pi$ בהצבה $t=\sqrt{x}$).', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[58],"note":"מבחני השוואה לפונקציות חיוביות"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[44],"note":"תרגול מבחני השוואה במוכללים"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('CALC-10-U3', 'CALC-10', 3, 'התכנסות בהחלט ובתנאי באינטגרלים מוכללים (מבחן דיריכלה)', '### התכנסות בתנאי ואינטגרל דיריכלה
- אם $\int_a^\infty |f(x)|\,dx < \infty$ אז $\int_a^\infty f(x)\,dx$ מתכנס (בהחלט).
- **מבחן דיריכלה (או טכניקת אינטגרציה בחלקים):** אם $\int_a^R f(x)\,dx$ חסום לכל $R$ ו-$g(x) \searrow 0$ מונוטונית, אז $\int_a^\infty f(x)g(x)\,dx$ מתכנס.
- הדוגמה הקנונית: $\int_1^\infty \frac{\sin x}{x}\,dx$ **מתכנס בתנאי**.', '**דוגמה פתורה:** הוכח כי $\int_1^\infty \frac{\sin x}{x}\,dx$ מתכנס באמצעות אינטגרציה בחלקים.

$$\int_1^R \frac{\sin x}{x}\,dx = \left[-\frac{\cos x}{x}\right]_1^R - \int_1^R \frac{\cos x}{x^2}\,dx = \cos(1) - \frac{\cos R}{R} - \int_1^R \frac{\cos x}{x^2}\,dx$$
כש-$R\to\infty$: $\frac{\cos R}{R} \to 0$, והאינטגרל $\int_1^\infty \frac{\cos x}{x^2}\,dx$ מתכנס בהחלט כי $\left|\frac{\cos x}{x^2}\right| \le \frac{1}{x^2}$. $\blacksquare$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[58],"note":"התכנסות בהחלט ובתנאי, דוגמת sin(x)/x"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[44],"note":"תרגול התכנסות בתנאי באמצעות אינטגרציה בחלקים"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
