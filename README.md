# Technion EE Prep OS — פלטפורמת הכנה לסמסטר א' בהנדסת חשמל (ויטרבי, הטכניון)

מערכת למידה אישית מלאה (Learning OS) שנבנתה סביב תוכנית הלימודים הרשמית של **סמסטר א' בפקולטה להנדסת חשמל ומחשבים ע"ש ויטרבי, הטכניון** (18.0 נק"ז), בתוספת **שכבת גשר אקדמית (Layer 0)** ו-**Roadmap לסמסטר ב' (Layer 2, 22.0 נק"ז)**.

המערכת משמשת כ-**Single Source of Truth** מאומתת לסילבוס, מיפוי הרצאות ותרגולי הטכניון (צילג, מאלק, צנזור, מרמור, בר-יהודה, נבואני, קמפוס IL, דדו וליביו), גרף תלויות אציקלי (DAG), יחידות לימוד אטומיות קצרות, ובנק תרגילים תלת-שכבתי כולל קוד C99 מאומת ב-GCC.

---

## סטטוס ספרינטים

- **Sprint 1 — Cloud Architecture, Single Source of Truth & Curriculum Seeding (`הושלם ✅`)**
  - סכמת Supabase מבודדת (`ee_*`, 8 טבלאות עם RLS וטריגרים) בפרויקט `rkazsjjlhfshltfvywyz` ללא כל פגיעה בטבלאות קיימות.
  - מאגר קבצים מאורגן ב-Google Drive (`Technion_EE_Prep_Hub` + 6 תיקיות משנה).
  - קובץ `data/curriculum-lock.json` (גרסה `1.0.0`) מאומת אוטומטית + זריעה מלאה ואידמפוטנטית לענן (10 קורסים, 42 מודולים, 71 תלויות DAG, 138 יחידות אטומיות, 25 תרגילי פתיחה, ומצב ברירת מחדל ללומד).
- **Sprint 2 — Core RTL Web App, 1-Click Atomic Resume, Guided Queue, Free Explorer & Synced Study Workspace (`הושלם ✅`)**
  - אפליקציית Next.js 15 + React 19 + TypeScript + Tailwind CSS מלאה ב-RTL עברי (ערכת נושא כהה/בהירה בסגנון אקדמי טכניוני) עם רינדור KaTeX (`remark-math` + `rehype-katex`) ובידוד LTR מוחלט לנוסחאות וקוד C99.
  - חיבור חי ל-Supabase (`ee_*` בלבד) עם Fallback אוטומטי ל-`/api/curriculum` (`data/curriculum-lock.json`) וגיבוי `localStorage`.
  - כרטיס **1-Click Atomic Resume**, לוח התקדמות (שכבה 0 + 4 קורסי סמסטר א' + 138 יחידות + Tier 1/2/3), מנוע **Guided Queue** מבוסס 71 קשרי DAG, ו-**Free Explorer** לכל 10 הקורסים כולל תגיות השלמת פערים.
  - **סביבת לימוד אטומית (`/workspace/[unitId]`)** עם 3 לשוניות: תיאוריה + נגן YouTube IFrame API מסונכרן (החלפת הרצאה/תרגול בלחיצה ושמירת חותמת זמן אוטומטית), תרגול מדורג 3-Tier + טיוטות Markdown/C99 מסונכרנות, וספריית Google Drive + נוסחאון + מחברת אישית (`ee_unit_progress.notes_md`).
  - תמיכת Windows Desktop PWA (`public/manifest.webmanifest` + אייקונים) וסקריפט הפעלה `start-ee-prep.bat` הפותח חלון אפליקציה נקי (`chrome --app=http://localhost:3000` / Edge fallback).
- **Sprint 3 — C99 Live GCC IDE & Auto-Grader, Quick LaTeX Toolbar, Academic Proof/Physics Grader & SM-2 SRS (`הושלם ✅`)**
  - **מעבדת C99 חיה (`/api/c-runner` + `C99IdePanel`):** קומפילציה אמיתית בשרת עם `gcc -std=c99 -O2 -Wall -Wextra -pedantic-errors -lm` בתיקייה זמנית מבודדת (`/tmp/ee-c-runner-*`), Timeout קשיח של `3000ms`, הגבלת פלט וניקוי אוטומטי; הרצה מול קלט חופשי (`run_custom`) ו-Auto-Grader מלא מול `test_cases_json` (`run_tests`) כולל סימון Tier אוטומטי ושמירה ל-`ee_submissions`.
  - **מקלדת מתמטית מהירה (`MathLatexToolbar`) ומנוע בדיקה אקדמי (`/api/grade-submission`):** הכנסת סמלי לוגיקה, חדו״א, אלגברה ופיזיקה בלחיצה אחת במיקום הסמן + מנוע הערכה היברידי מול `grading_rubric` ו-`official_solution_md` (עם תמיכה אופציונלית ב-LLM API) המחזיר ציון `0–100`, חוזקות, נקודות לשיפור ופירוט סעיפי רובריקה.
  - **מערכת חזרה מרווחת SM-2 SRS (`src/lib/engine/srsEngine.ts` + `SRSReviewWidget`) והיסטוריית הגשות (`ee_submissions`):** חישוב אוטומטי של `mastery_score` ו-`next_review_at` (1 → 3 → 7 → 14 → 30 ימים), ווידג'ט חזרה חכמה בדשבורד עם דירוג `קשה / בינוני / קל`, והצגת היסטוריית הגשות תחת כל תרגיל עם טעינה חוזרת לעורך.
- **Sprint 4 — Mass Exercise Bank (129 Exercises / 42 Modules), Technion Exam Simulator, Global Formula Sheet Drawer & Google Drive Cloud Backup (`הושלם ✅`)**
  - **הרחבת מאגר התרגילים המלא (`ee_exercises` — 129 תרגילים):** 100% כיסוי תלת-שכבתי (Tier 1 + Tier 2 + Tier 3) בכל 42 המודולים כולל כיסוי עומק מלא ל-5 מודולי השלמת הפערים (`ALG-07`, `CALC-04`, `CALC-06`, `CS-11`, `PHYS-09`).
  - **24 תרגילי C99 מאומתים ב-GCC:** כל פתרונות הייחוס מקומפלים ב-`gcc -std=c99 -O2 -Wall -Wextra -Werror -pedantic-errors -lm` ועוברים **90/90 מקרי בדיקה** (כולל מקרי קצה וטסטים נסתרים) ללא אזהרה אחת.
  - **סימולטור מבחנים טכניוני (`/exam-simulator`):** בחירת קורס או מבחן מעורב, אורך מבחן (בוחן מהיר 3 שאלות / בוחן אמצע 5 שאלות / מבחן מלא 8 שאלות), סינון Tier 2+3 ותיעדוף פערי סילבוס, טיימר אופציונלי עם השהייה, סימון שאלות לחזרה, סביבת `C99IdePanel` + `MathLatexToolbar` מלאה, בדיקת אצווה מלאה (`/api/c-runner` + `/api/grade-submission`), דוח ציונים טכניוני מול פתרון רשמי, ושמירה אוטומטית ל-`ee_submissions` ולתור החזרה `SM-2 SRS`.
  - **נוסחאון טכניוני גלובלי (`📐 נוסחאון טכניוני`):** מגירת צד נשלפת מהסרגל העליון בכל דף (תוך שמירה מלאה על טיוטות קוד, הוכחות ומצב מבחן) עם חיפוש מיידי, כרטיסי KaTeX מסודרים לפי אלגברה 1מ1, חדו״א 1ת׳, פיזיקה 1מ׳ ומדמ״ח C99, וכפתור העתקת LaTeX/קוד בלחיצה.
  - **גיבוי וייצוא מחברות ל-Google Drive (`/api/drive-backup`):** מקמפל את כל המחברות האישיות (`notes_md`), מטריצת 42 המודולים ויומן ההגשות ל-`Technion_EE_My_Notebook_and_Progress.md`, תומך בהעלאה ישירה ל-Drive v3 (עם `GOOGLE_DRIVE_ACCESS_TOKEN`) או הורדה מיידית + קישור ישיר לתיקיית `Technion_EE_Prep_Hub`.

---

## 🌐 גישה ישירה אונליין (GitHub Pages — ללא שרת מקומי!)

האפליקציה תומכת ב-**Dual-Mode Architecture** מלאה ופרוסה ישירות ב-GitHub Pages בכתובת:

👉 **[https://amos992005.github.io/learning_app/](https://amos992005.github.io/learning_app/)**

- **ללא `.bat` וללא שרת מקומי:** נפתחת מכל דפדפן, מחשב, טאבלט או טלפון (כולל התקנה כ-PWA) עם סנכרון מלא וישיר ל-Supabase (`ee_*`), בדיקת תרגילים והוכחות בדפדפן (`academicGrader.ts` + `srsEngine.ts`), מהדר **C99 GCC חי בענן (Wandbox API)** עם Auto-Grader לכל מקרי הבדיקה, וייצוא מחברת Markdown ישיר ל-Google Drive.
- **בניית Static Export ל-GitHub Pages:** `npm run build:pages` מייצר את תיקיית `out/` כולל `.nojekyll`, `/` , `/exam-simulator` וכל **138 דפי היחידות האטומיות** תחת `basePath: '/learning_app'`, ומפרוס אוטומטית דרך `.github/workflows/deploy-pages.yml` בכל Push ל-`main`.

---

## הפעלה מקומית ו-Windows Desktop Launcher

### הפעלה מהירה ב-Windows (חלון אפליקציה ייעודי)
לחצו פעמיים על הקובץ **`start-ee-prep.bat`** בשורש המאגר — הסקריפט מתקין תלויות בהרצה ראשונה, מרים את השרת על `http://localhost:3000`, ממתין ל-`/api/health` ופותח חלון אפליקציה נקי ללא שורת כתובת ב-Chrome (או ב-Microsoft Edge). ניתן גם להתקין כ-PWA ישירות מהדפדפן.

### הפעלה דרך שורת הפקודה (Dev / Prod / GitHub Pages)

```bash
npm install
npm run dev         # שרת פיתוח על http://localhost:3000
npm run typecheck   # בדיקת TypeScript מחמירה
npm run build       # בניית ייצור לשרת מקומי (Dual-Mode עם /api/*)
npm run build:pages # בניית Static Export ל-GitHub Pages (/learning_app -> out/)
npm run start       # הרצת שרת ייצור על http://localhost:3000
```

> מפתחות ה-Supabase הציבוריים (RLS על טבלאות `ee_*` בלבד) מוגדרים ב-`.env.example` (ניתן להעתיק ל-`.env.local` לעקיפה). לעולם אין לכלול מפתחות `service_role` או `sb_secret_` בקוד הלקוח.

---

## מיפוי הקורסים במערכת

| שכבה | קוד קורס | שם הקורס | נק"ז | סטטוס | מודולים | יחידות אטומיות | תרגילים (T1/T2/T3) |
| :--- | :--- | :--- | :---: | :--- | :---: | :---: | :---: |
| Layer 0 | `00000001` | הגשר האקדמי להנדסת חשמל | 0.0 | `active` | 3 | 11 | 9 |
| Layer 1 | `01040064` | אלגברה 1מ1 | 5.0 | `active` | 7 | 24 | 22 |
| Layer 1 | `01040012` | חדו"א 1ת' | 5.5 | `active` | 10 | 34 | 32 |
| Layer 1 | `02340117` | מבוא למדעי המחשב ח' (C) | 4.0 | `active` | 11 | 33 | 33 |
| Layer 1 | `01140071` | פיזיקה 1מ' | 3.5 | `active` | 11 | 36 | 33 |
| Layer 2 | `00440252` | מערכות ספרתיות ומבנה המחשב | 5.0 | `roadmap` | — | — | — |
| Layer 2 | `01040013` | חדו"א 2ת' | 5.5 | `roadmap` | — | — | — |
| Layer 2 | `01040038` | אלגברה 2מ' | 2.5 | `roadmap` | — | — | — |
| Layer 2 | `01040136` | משוואות דיפרנציאליות רגילות מ' | 4.0 | `roadmap` | — | — | — |
| Layer 2 | `01140075` | פיזיקה 2ממ' | 5.0 | `roadmap` | — | — | — |
| **סה"כ** | **10 קורסים** | **סמסטר א': 18.0 נק"ז · סמסטר ב': 22.0 נק"ז** | **40.0** | | **42** | **138** | **129** |

---

## מבנה המאגר (Repository Structure)

```text
learning_app/
├── README.md                              # סקירת הפרויקט ומדריך עבודה
├── docs/
│   └── ARCHITECTURE.md                    # ארכיטקטורת ענן, סכמת DB, DAG ומנוע למידה
├── data/
│   └── curriculum-lock.json               # Single Source of Truth JSON (schema v1.0.0)
├── supabase/
│   ├── ee_schema.sql                      # DDL תוספתי ומבודד לכל 8 טבלאות ee_* + RLS
│   ├── ee_seed.sql                        # סקריפט UPSERT מאוחד ואידמפוטנטי לכל הסילבוס
│   └── seed_batches/                      # 7 קבצי UPSERT מחולקים לזריעה מבוקרת לענן
│       ├── 01_courses_and_modules.sql
│       ├── 02_dependencies.sql
│       ├── 03_units_brg_alg.sql
│       ├── 04_units_calc.sql
│       ├── 05_units_cs.sql
│       ├── 06_units_phys.sql
│       └── 07_exercises_and_state.sql
└── scripts/
    ├── build_curriculum_lock.py           # ולידטור DAG + קומפילציית GCC C99 + יצירת JSON/SQL
    └── seed_data/
        ├── __init__.py
        ├── courses_and_deps.py            # 10 קורסים, מזהי Drive, פלייליסטים, ו-71 קשתות DAG
        ├── bridge_and_algebra.py          # BRG-01..03 + ALG-01..07 (35 יחידות)
        ├── calculus.py                    # CALC-01..10 (34 יחידות)
        ├── cs_c.py                        # CS-01..11 (33 יחידות)
        ├── physics.py                     # PHYS-01..11 (36 יחידות)
        └── starter_exercises.py           # 25 תרגילי פתיחה (כולל 5 תרגילי C99) + default_learner
```

---

## בנייה מחדש ואימות (Rebuild & Verification)

כל שינוי בסילבוס או בתרגילים מתבצע בקבצי המקור תחת `scripts/seed_data/` ולאחר מכן נבנה ומאומת אוטומטית באמצעות:

```bash
python3 scripts/build_curriculum_lock.py
```

הסקריפט מבצע אוטומטית:
1. בדיקת שלמות מזהים (FK integrity) בין קורסים, מודולים, תלויות, יחידות אטומיות ותרגילים.
2. אימות אציקליות הגרף (Kahn's Topological Sort על כל 42 המודולים ו-71 הקשתות).
3. קומפילציה והרצה בפועל של כל פתרונות הייחוס בשפת C תחת `gcc -std=c99 -Wall -Werror -pedantic-errors` מול כל מקרי הבדיקה (`test_cases_json`).
4. יצירה מחדש של `data/curriculum-lock.json`, `supabase/ee_seed.sql` ו-7 קבצי `supabase/seed_batches/*.sql`.

---

## משאבי ענן מקושרים

- **Supabase Project:** `rkazsjjlhfshltfvywyz` (`eu-west-1`, PostgreSQL 17.12) — מיגרציה פעילה `create_ee_prep_os_tables`, 8 טבלאות `ee_*` מאוכלסות ומאומתות תחת RLS מלא.
- **Google Drive Hub:** [`Technion_EE_Prep_Hub`](https://drive.google.com/drive/folders/12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3) (כולל 6 תיקיות משנה לקורסים ולדפי נוסחאות/מבחנים — ראו פירוט מזהים מלא ב-`docs/ARCHITECTURE.md`).
