-- ============================================================================
-- Technion EE Prep OS — Idempotent Curriculum Seed (ee_* tables ONLY)
-- Strictly UPSERT (ON CONFLICT DO UPDATE / DO NOTHING). Zero destructive SQL.
-- ============================================================================

BEGIN;

-- Seed: ee_courses (10 courses across Layers 0, 1, 2)
INSERT INTO public.ee_courses (id, course_code, title_he, title_en, credits, layer, status, display_order, description_he, resources_meta) VALUES ('00000001', '00000001', 'הגשר האקדמי להנדסת חשמל', 'Academic Bridge for Electrical Engineering', 0.0, 0, 'active', 0, 'קורס הכנה ממוקד (שכבה 0) המגשר בין תיכון לרמה האוניברסיטאית בטכניון: לוגיקה ושיטות הוכחה, ריענון אלגברי וטריגונומטרי חד, וגשר מתמטי-וקטורי המונע חסימה בתחילת פיזיקה 1מ'' לפני לימוד הנגזרת והאינטגרל בחדו"א 1ת''.', '{"google_drive_folder_id":"1-NWijLxYPLixZkGyD9ZgiJJ6ctA6gw-R","google_drive_folder_name":"00_Academic_Bridge","google_drive_folder_url":"https://drive.google.com/drive/folders/1-NWijLxYPLixZkGyD9ZgiJJ6ctA6gw-R","hub_root_folder_id":"12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3","formula_sheets_folder_id":"1WHvPG5ovuMp_9SIVX6u9kQE-tX_ajtJW","primary_lectures":[{"instructor":"פרופ'' מריו ליביו","title":"השלמות פיסיקה 1 (113013, הטכניון)","playlist_id":"PLC5F5D57E843B310B","url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","total_videos":44,"course_cutoff":44,"relevant_videos":[1,2,30,38],"note":"וקטורים (#01-02), מכפלה וקטורית (#38), ואתנחתא מתמטית בנגזרות ואינטגרלים (#30)"}],"reference_notes":["חוברות מכינה וריענון מתמטיקה — הטכניון","סיכומי לוגיקה ושיטות הוכחה (בסיס לאלגברה 1מ1 וחדו\"א 1ת'')"]}'::jsonb) ON CONFLICT (id) DO UPDATE SET course_code = EXCLUDED.course_code, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, credits = EXCLUDED.credits, layer = EXCLUDED.layer, status = EXCLUDED.status, display_order = EXCLUDED.display_order, description_he = EXCLUDED.description_he, resources_meta = EXCLUDED.resources_meta;
INSERT INTO public.ee_courses (id, course_code, title_he, title_en, credits, layer, status, display_order, description_he, resources_meta) VALUES ('01040064', '01040064', 'אלגברה 1מ1', 'Algebra 1m1', 5.0, 1, 'active', 1, 'קורס היסוד באלגברה ליניארית להנדסת חשמל בטכניון: שדות ומספרים מרוכבים, מערכות משוואות ליניאריות ומטריצות, מרחבים וקטוריים, דטרמיננטות, העתקות ליניאריות, ייצוג מטריציוני, ערכים ווקטורים עצמיים, לכסון ומשפט קיילי-המילטון.', '{"google_drive_folder_id":"1CMJKnLDCHsAIBCTpZNwp5RSJ6u2C4nbr","google_drive_folder_name":"01_Algebra_1M1_01040064","google_drive_folder_url":"https://drive.google.com/drive/folders/1CMJKnLDCHsAIBCTpZNwp5RSJ6u2C4nbr","hub_root_folder_id":"12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3","formula_sheets_folder_id":"1WHvPG5ovuMp_9SIVX6u9kQE-tX_ajtJW","primary_lectures":[{"instructor":"פרופ'' דוד צילג","title":"אלגברה 1מ'' (הטכניון)","playlist_id":"PL3FE95A15AFC19789","url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","total_videos":53,"course_cutoff":35}],"primary_recitations":[{"instructor":"אילנה מאלק","title":"תרגולים באלגברה 1מ'' (הטכניון)","playlist_id":"PLC29CB5253267E4F0","url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","total_videos":33,"course_cutoff":29}],"textbooks":[{"author":"פרופ'' אמנון יקותיאלי","title":"אלגברה ליניארית 1 (מהדורה 5, 21.10.2011)","url":"https://www.math.bgu.ac.il/~amyekut/book/book.pdf","chapters_in_scope":"פרקים א''–ז'' (עמ'' 3–97)","out_of_scope":"פרק ח'' (מרחבי מכפלה פנימית, עמ'' 98+)"}],"out_of_scope_boundaries":{"chilag":"הרצאות 36–53 (פולינום מינימלי, ז''ורדן, מכפלה פנימית ותבניות ריבועיות — אלגברה 2מ'')","malek":"תרגולים 30–33 (מכפלה פנימית ולכסון אורתוגונלי — אלגברה 2מ'')","yekutieli":"פרק ח'' (מרחבי מכפלה פנימית)"},"verified_gaps":["תרגול משפט קיילי-המילטון (ALG-07) — נלמד אצל צילג #34-35, חסר אצל מאלק ויקותיאלי."]}'::jsonb) ON CONFLICT (id) DO UPDATE SET course_code = EXCLUDED.course_code, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, credits = EXCLUDED.credits, layer = EXCLUDED.layer, status = EXCLUDED.status, display_order = EXCLUDED.display_order, description_he = EXCLUDED.description_he, resources_meta = EXCLUDED.resources_meta;
INSERT INTO public.ee_courses (id, course_code, title_he, title_en, credits, layer, status, display_order, description_he, resources_meta) VALUES ('01040012', '01040012', 'חדו"א 1ת''', 'Calculus 1t', 5.5, 1, 'active', 2, 'חשבון דיפרנציאלי ואינטגרלי למשתנה יחיד ברמה הנדסית-מתמטית גבוהה (מסלול ת''): חסמים ופונקציות, גבול פונקציה לפני סדרות (סדר צנזור-מרמור), רציפות ורציפות במ"ש, נגזרת ומשפטי ערך ממוצע, טיילור, אינטגרל רימן, טורים מספריים וטורי חזקות ואינטגרלים מוכללים.', '{"google_drive_folder_id":"1WYCxYZ-gcSk6qBFnc919YgxKV0Iyu6xY","google_drive_folder_name":"02_Calculus_1T_01040012","google_drive_folder_url":"https://drive.google.com/drive/folders/1WYCxYZ-gcSk6qBFnc919YgxKV0Iyu6xY","hub_root_folder_id":"12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3","formula_sheets_folder_id":"1WHvPG5ovuMp_9SIVX6u9kQE-tX_ajtJW","primary_lectures":[{"instructor":"פרופ'' אביב צנזור","title":"חדו\"א 1ת'' (הטכניון)","playlist_id":"PLF11B3F0849F4A503","url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","total_videos":58,"course_cutoff":58}],"primary_recitations":[{"instructor":"חן מרמור","title":"תרגולים בחדו\"א 1ת'' (הטכניון)","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","total_videos":44,"course_cutoff":44}],"pedagogical_order_note":"צנזור ומרמור מלמדים גבול של פונקציה (06-13) לפני סדרות (14-21), ומשבצים הרצאות העשרה ב-#37 (משפט קושי/הוכחות לופיטל וטיילור) וב-#46 (דרבו ורציפות במ\"ש).","enrichment_lectures":[37,46,55,56],"verified_gaps":["תרגול ייעודי לרציפות במ\"ש (CALC-04) ולחקירת פונקציה מלאה (CALC-06) — חסרים כיחידות נפרדות אצל מרמור."]}'::jsonb) ON CONFLICT (id) DO UPDATE SET course_code = EXCLUDED.course_code, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, credits = EXCLUDED.credits, layer = EXCLUDED.layer, status = EXCLUDED.status, display_order = EXCLUDED.display_order, description_he = EXCLUDED.description_he, resources_meta = EXCLUDED.resources_meta;
INSERT INTO public.ee_courses (id, course_code, title_he, title_en, credits, layer, status, display_order, description_he, resources_meta) VALUES ('02340117', '02340117', 'מבוא למדעי המחשב ח'' (C)', 'Introduction to Computer Science H (C)', 4.0, 1, 'active', 3, 'מבוא למדעי המחשב ותכנות מובנה בשפת C למהנדסי חשמל: ייצוג מידע, בקרת זרימה, מערכים ופונקציות, מצביעים והקצאת זיכרון דינמית, מחרוזות, ניתוח סיבוכיות וחיפוש בינארי, רקורסיה, מיונים מתקדמים, Backtracking וגשר ל-struct ומבני נתונים.', '{"google_drive_folder_id":"1UJCmZMG7-5iQcoYjfeq2ZwlslRswX6bS","google_drive_folder_name":"03_Intro_CS_C_02340117","google_drive_folder_url":"https://drive.google.com/drive/folders/1UJCmZMG7-5iQcoYjfeq2ZwlslRswX6bS","hub_root_folder_id":"12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3","formula_sheets_folder_id":"1WHvPG5ovuMp_9SIVX6u9kQE-tX_ajtJW","primary_lectures":[{"instructor":"פרופ'' ראובן בר-יהודה","title":"מבוא למדעי המחשב בשפת C (הטכניון)","playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","total_videos":87,"course_cutoff":87}],"primary_recitations":[{"instructor":"נימר נבואני","title":"תרגולים במבוא למדעי המחשב C (הטכניון)","playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","total_videos":30,"course_cutoff":30}],"interactive_platform":{"name":"קמפוס IL — מבוא למדעי המחשב בשפת C (הטכניון)","url":"https://campus.gov.il/course/iit-acd-rfp4-computerscienceintroc-he/","weeks":11},"verified_gaps":["מודול CS-11 (struct, typedef, מבוא לרשימות מקושרות ו-FILE*) חסר בבר-יהודה, נבואני וקמפוס IL — הושלם כמודול גשר."]}'::jsonb) ON CONFLICT (id) DO UPDATE SET course_code = EXCLUDED.course_code, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, credits = EXCLUDED.credits, layer = EXCLUDED.layer, status = EXCLUDED.status, display_order = EXCLUDED.display_order, description_he = EXCLUDED.description_he, resources_meta = EXCLUDED.resources_meta;
INSERT INTO public.ee_courses (id, course_code, title_he, title_en, credits, layer, status, display_order, description_he, resources_meta) VALUES ('01140071', '01140071', 'פיזיקה 1מ''', 'Physics 1m (Mechanics & Special Relativity)', 3.5, 1, 'active', 4, 'מכניקה קלאסית ותורת היחסות הפרטית למהנדסים במסלול 1מ'': וקטורים ופסבדו-וקטורים, קואורדינטות קוטביות, דינמיקה וחוקי ניוטון, מערכות מסתובבות וקוריוליס, עבודה ואנרגיה, תנע ומסה משתנה, תנע זוויתי וגוף צפיד, כבידה וחוקי קפלר, תנודות הרמוניות ויחסות פרטית מלאה.', '{"google_drive_folder_id":"1PH1jzDlfba8clTmr2eRdcNnug1pzMZ4f","google_drive_folder_name":"04_Physics_1M_01140071","google_drive_folder_url":"https://drive.google.com/drive/folders/1PH1jzDlfba8clTmr2eRdcNnug1pzMZ4f","hub_root_folder_id":"12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3","formula_sheets_folder_id":"1WHvPG5ovuMp_9SIVX6u9kQE-tX_ajtJW","primary_lectures":[{"instructor":"פרופ'' שלמה דדו","title":"פיסיקה 1 + 1מ'' (114051 + 114071, הטכניון)","playlist_id":"PLF24AB788F5E9C493","url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","total_videos":42,"course_cutoff":42}],"complementary_foundation_lectures":[{"instructor":"פרופ'' מריו ליביו","title":"השלמות פיסיקה 1 (113013, הטכניון)","playlist_id":"PLC5F5D57E843B310B","url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","total_videos":44,"course_cutoff":44}],"critical_ordering_corrections":{"dado_17":"הרצאה #17 (המשך כוח קוריוליס 1מ'') הוזזה מפרק מסה משתנה אל PHYS-04 מיד אחרי #11-12.","dado_29_30":"הרצאות #29-30 (גוף צפיד ומשפט הצירים המקבילים 1מ'') הוזזו מלב יחסות פרטית אל PHYS-07 מיד אחרי #21-24.","livio_34_37":"הרצאות #34-37 של ליביו משמשות כמקור ראשי ל-PHYS-08 (כבידה וקפלר)."},"verified_gaps":["תנודות מאולצות ותהודה (PHYS-09) — דדו עוצר בריסון (#26) וליביו ב-SHM (#33).","אין פלייליסט תרגולים מצולם מלא ל-1מ'' (קוריוליס, מסה משתנה, גוף צפיד, יחסות) — מגובה בבנק תרגילים ומבחני עבר."]}'::jsonb) ON CONFLICT (id) DO UPDATE SET course_code = EXCLUDED.course_code, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, credits = EXCLUDED.credits, layer = EXCLUDED.layer, status = EXCLUDED.status, display_order = EXCLUDED.display_order, description_he = EXCLUDED.description_he, resources_meta = EXCLUDED.resources_meta;
INSERT INTO public.ee_courses (id, course_code, title_he, title_en, credits, layer, status, display_order, description_he, resources_meta) VALUES ('00440252', '00440252', 'מערכות ספרתיות ומבנה המחשב', 'Digital Systems and Computer Structure', 5.0, 2, 'roadmap', 5, 'סמסטר ב'' (Roadmap): אלגברה בוליאנית, מערכות צירופיות וסדרתיות, מכונות מצבים, מיקרו-ארכיטקטורה ואסמבלי.', '{"semester":"B","hub_root_folder_id":"12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3","prerequisites_semester_a":["02340117"]}'::jsonb) ON CONFLICT (id) DO UPDATE SET course_code = EXCLUDED.course_code, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, credits = EXCLUDED.credits, layer = EXCLUDED.layer, status = EXCLUDED.status, display_order = EXCLUDED.display_order, description_he = EXCLUDED.description_he, resources_meta = EXCLUDED.resources_meta;
INSERT INTO public.ee_courses (id, course_code, title_he, title_en, credits, layer, status, display_order, description_he, resources_meta) VALUES ('01040013', '01040013', 'חדו"א 2ת''', 'Calculus 2t', 5.5, 2, 'roadmap', 6, 'סמסטר ב'' (Roadmap): פונקציות מרובות משתנים, נגזרות חלקיות וגרדיאנט, אינטגרלים כפולים ומשולשים, אנליזה וקטורית (גרין, גאוס, סטוקס).', '{"semester":"B","hub_root_folder_id":"12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3","prerequisites_semester_a":["01040012","01040064"]}'::jsonb) ON CONFLICT (id) DO UPDATE SET course_code = EXCLUDED.course_code, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, credits = EXCLUDED.credits, layer = EXCLUDED.layer, status = EXCLUDED.status, display_order = EXCLUDED.display_order, description_he = EXCLUDED.description_he, resources_meta = EXCLUDED.resources_meta;
INSERT INTO public.ee_courses (id, course_code, title_he, title_en, credits, layer, status, display_order, description_he, resources_meta) VALUES ('01040038', '01040038', 'אלגברה 2מ''', 'Algebra 2m', 2.5, 2, 'roadmap', 7, 'סמסטר ב'' (Roadmap): פולינום מינימלי, צורת ז''ורדן, מרחבי מכפלה פנימית, תהליך גראם-שמידט, אופרטורים הרמיטיים ואוניטריים ותבניות ריבועיות.', '{"semester":"B","hub_root_folder_id":"12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3","prerequisites_semester_a":["01040064"],"playlist_continuation_note":"המשך ישיר של צילג (#36-53), מאלק (#30-33) ויקותיאלי (פרק ח'')."}'::jsonb) ON CONFLICT (id) DO UPDATE SET course_code = EXCLUDED.course_code, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, credits = EXCLUDED.credits, layer = EXCLUDED.layer, status = EXCLUDED.status, display_order = EXCLUDED.display_order, description_he = EXCLUDED.description_he, resources_meta = EXCLUDED.resources_meta;
INSERT INTO public.ee_courses (id, course_code, title_he, title_en, credits, layer, status, display_order, description_he, resources_meta) VALUES ('01040136', '01040136', 'משוואות דיפרנציאליות רגילות מ'' (מד"ר מ'')', 'Ordinary Differential Equations M', 4.0, 2, 'roadmap', 8, 'סמסטר ב'' (Roadmap): מד"ר מסדר ראשון, קיום ויחידות, מד"ר ליניאריות מסדר גבוה, מערכות מד"ר, התמרת לפלס ופתרון באמצעות טורי חזקות.', '{"semester":"B","hub_root_folder_id":"12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3","prerequisites_semester_a":["01040012","01040064"]}'::jsonb) ON CONFLICT (id) DO UPDATE SET course_code = EXCLUDED.course_code, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, credits = EXCLUDED.credits, layer = EXCLUDED.layer, status = EXCLUDED.status, display_order = EXCLUDED.display_order, description_he = EXCLUDED.description_he, resources_meta = EXCLUDED.resources_meta;
INSERT INTO public.ee_courses (id, course_code, title_he, title_en, credits, layer, status, display_order, description_he, resources_meta) VALUES ('01140075', '01140075', 'פיזיקה 2ממ''', 'Physics 2mm (Electricity & Magnetism)', 5.0, 2, 'roadmap', 9, 'סמסטר ב'' (Roadmap): אלקטרוסטטיקה, חוק גאוס, פוטנציאל וקבלים, מעגלי זרם, שדה מגנטי, השראה אלקטרומגנטית ומשוואות מקסוול.', '{"semester":"B","hub_root_folder_id":"12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3","prerequisites_semester_a":["01140071","01040012"]}'::jsonb) ON CONFLICT (id) DO UPDATE SET course_code = EXCLUDED.course_code, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, credits = EXCLUDED.credits, layer = EXCLUDED.layer, status = EXCLUDED.status, display_order = EXCLUDED.display_order, description_he = EXCLUDED.description_he, resources_meta = EXCLUDED.resources_meta;

-- Seed: ee_modules (42 modules)
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('BRG-01', '00000001', 1, 'השפה המתמטית, לוגיקה ושיטות הוכחה', 'Mathematical Language, Logic, and Proof Techniques', 'פסוקים, קשרים לוגיים וטבלאות אמת, כמתים (∀, ∃) ושלילתם, קבוצות ופונקציות (חח"ע/על/הפיכה), הוכחה ישירה, הוכחה בשלילה, הפרכה בדוגמה נגדית ואינדוקציה מתמטית.', 5.0, 0, '{"recommended_prep":["יחידת בסיס מובנית באפליקציה (לפני צילג #01 וצנזור #01)","סינרגיה ישירה עם צנזור #05 (חח\"ע, על והפיכות)"]}'::jsonb, '{"references":["מבוא ללוגיקה ושיטות הוכחה — חוברת הכנה טכניונית"]}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('BRG-02', '00000001', 2, 'ריענון אלגברי וטריגונומטרי חד', 'Sharp Algebraic & Trigonometric Refresher', 'אי-שוויונות רציונליים, ערך מוחלט ואי-שוויון המשולש (כולל אי-שוויון המשולש ההפוך), זהויות טריגונומטריות ופונקציות טריגונומטריות הפוכות (arcsin, arccos, arctan), אקספוננט ולוגריתם.', 4.5, 0, '{"recommended_prep":["ריענון טכני ממוקד לפני CALC-01, ALG-01 ו-PHYS-01"]}'::jsonb, '{"references":["דף זהויות טריגונומטריות ואלגבריות — תיקיית 05_Formula_Sheets_and_Exams"]}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('BRG-03', '00000001', 3, 'גשר מתמטי לפיזיקה 1מ'' (וקטורים, גזירה, קוטביות ומד"ר)', 'Mathematical Bridge for Physics 1m', 'וקטורים ב-2D/3D (מכפלה סקלרית ווקטורית), גזירה ואינטגרציה טכנית של פונקציות ווקטורים תלויי-זמן r(t), קואורדינטות פולריות (r̂, θ̂) וגזירתן, אינטגרל קווי בסיסי, ומבוא טכני למד"ר פשוטות (הפרדת משתנים ומתנד הרמוני).', 6.0, 0, '{"livio_113013":{"playlist_id":"PLC5F5D57E843B310B","videos":[1,2,30,38],"breakdown":{"vectors_and_ops":[1,2],"cross_product":[38],"calculus_interlude_for_kinematics":[30]}}}'::jsonb, '{"references":["דף נוסחאות פיזיקה 1מ'' (114071) — חלק קינמטיקה ווקטורים"]}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('ALG-01', '01040064', 1, 'שדות, פולינומים ומספרים מרוכבים', 'Fields, Polynomials, and Complex Numbers', 'אקסיומות שדה, C, צמוד וערך מוחלט, הצגה קוטבית/טריגונומטרית, נוסחת דה-מואבר, שורשים מרוכבים מסדר n, פולינומים והמשפט היסודי של האלגברה.', 8.0, 1, '{"chilag":{"playlist_id":"PL3FE95A15AFC19789","videos":[1,2,3,4,5],"notes":"04 הצגה טריגונומטרית, 05 שורשים מרוכבים"},"malek":{"playlist_id":"PLC29CB5253267E4F0","videos":[1,2,3,4],"notes":"כולל פולינומים וחילוק פולינומים"}}'::jsonb, '{"yekutieli":{"chapter":"א''","pages":"3–10","title":"שדות ומספרים מרוכבים"}}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('ALG-02', '01040064', 2, 'מטריצות, מערכות משוואות ליניאריות ומטריצות הפיכות', 'Matrices, Linear Systems, and Invertible Matrices', 'פעולות במטריצות, שחלוף, דירוג גאוס-ז''ורדן, צורה קנונית, מרחב פתרונות למערכת הומוגנית ולא-הומוגנית, מטריצות אלמנטריות ואלגוריתם מציאת מטריצה הפוכה.', 10.0, 2, '{"chilag":{"playlist_id":"PL3FE95A15AFC19789","videos":[6,7,8,9,10,15,16,17],"notes":"06–10 אלגברה של מטריצות; 15–16 מערכות ודירוג; 17 מטריצות הפיכות (צילג משבץ מ\"ו 11–14 באמצע)"},"malek":{"playlist_id":"PLC29CB5253267E4F0","videos":[5,6,7,8,9,19],"notes":"05–06 מטריצות; 07–09 מערכות (סוף #9 מתחיל מ\"ו); 19 הפיכות"}}'::jsonb, '{"yekutieli":[{"chapter":"ב''","pages":"11–24","title":"משוואות ליניאריות"},{"chapter":"ד''","pages":"47–58","title":"מטריצות והפיכות"}]}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('ALG-03', '01040064', 3, 'מרחבים וקטוריים, תת-מרחבים, תלות ליניארית, בסיס וממד', 'Vector Spaces, Subspaces, Independence, Basis, and Dimension', 'מרחב וקטורי ותת-מרחב, צירוף ליניארי ופרישה (Span), סכום וסכום ישר, מרחב שורה/עמודה ודרגה, תלות ואי-תלות ליניארית, בסיס, ממד, משפט הממדים לסכום תת-מרחבים, קואורדינטות ומטריצת מעבר.', 14.0, 4, '{"chilag":{"playlist_id":"PL3FE95A15AFC19789","videos":[11,12,13,14,18,19,20,21],"notes":"11–14 מ\"ו/ת\"מ/סכום ישר/צירופים; 18–21 תלות, בסיס, ממד, קואורדינטות"},"malek":{"playlist_id":"PLC29CB5253267E4F0","videos":[9,10,11,12,13,14,15,16,17,18],"notes":"09–11 מ\"ו ות\"מ, 12–14 פרישה ושורה/עמודה, 15–18 תלות/בסיס/ממד/קואורדינטות"}}'::jsonb, '{"yekutieli":{"chapter":"ג''","pages":"25–46","title":"מרחבים וקטוריים"}}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('ALG-04', '01040064', 4, 'דטרמיננטות ושימושיהן', 'Determinants and Applications', 'תמורות וסימן תמורה, הגדרת הדטרמיננטה ותכונותיה, חישוב באמצעות דירוג ופיתוח לפי שורה/עמודה, דטרמיננטה של מכפלה det(AB)=det(A)det(B), מטריצה מצורפת (adj), נוסחת ההפוכה וכלל קרמר.', 8.0, 6, '{"chilag":{"playlist_id":"PL3FE95A15AFC19789","videos":[27,28,29,30],"notes":"30: כלל קרמר, adj ופולינומים של מטריצות"},"malek":{"playlist_id":"PLC29CB5253267E4F0","videos":[20,21,22],"notes":"20–21 דטרמיננטות; תחילת 22 עוסקת ב-adj"}}'::jsonb, '{"yekutieli":{"chapter":"ה''","pages":"59–64","title":"דטרמיננטות"}}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('ALG-05', '01040064', 5, 'העתקות (טרנספורמציות) ליניאריות', 'Linear Transformations', 'הגדרת העתקה ליניארית, קביעה יחידה ע"פ בסיס, גרעין (ker) ותמונה (Im), משפט הממדים (הדרגה והאפסיות), חח"ע/על/איזומורפיזם, הרכבה והפיכות.', 9.0, 7, '{"chilag":{"playlist_id":"PL3FE95A15AFC19789","videos":[22,23,24],"notes":"22–24 הגדרות, גרעין, תמונה, משפט הממדים ואיזומורפיזם"},"malek":{"playlist_id":"PLC29CB5253267E4F0","videos":[22,23,24],"notes":"תרגולי העתקות ליניאריות"}}'::jsonb, '{"yekutieli":{"chapter":"ו'' (חלק א'')","pages":"65–72","title":"טרנספורמציות ליניאריות"}}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('ALG-06', '01040064', 6, 'ייצוג מטריציוני של העתקות, החלפת בסיס ודמיון מטריצות', 'Matrix Representation, Change of Basis, and Matrix Similarity', 'מטריצה מייצגת [T]_B^C, הקשר בין הרכבה לכפל מטריצות, נוסחת החלפת בסיס [T]_{B''} = P^{-1}[T]_B P, יחס הדמיון ואינווריאנטים של דמיון (דרגה, עקבה, דטרמיננטה).', 8.0, 9, '{"chilag":{"playlist_id":"PL3FE95A15AFC19789","videos":[25,26],"notes":"25 מטריצה מייצגת; 26 החלפת בסיס ודמיון"},"malek":{"playlist_id":"PLC29CB5253267E4F0","videos":[25,26],"notes":"25–26 תרגול ייצוג מטריציוני והחלפת בסיס"}}'::jsonb, '{"yekutieli":{"chapter":"ו'' (חלק ב'')","pages":"73–79","title":"ייצוג מטריציוני ודמיון"}}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('ALG-07', '01040064', 7, 'ערכים ווקטורים עצמיים, לכסון ומשפט קיילי-המילטון', 'Eigenvalues, Eigenvectors, Diagonalization & Cayley-Hamilton', 'ערכים ווקטורים עצמיים, פולינום אופייני, מרחב עצמי, ריבוי אלגברי וגאומטרי, קריטריוני לכסון ויישומים (חזקות מטריצה), משפט קיילי-המילטון [פער תרגול מושלם].', 11.0, 11, '{"chilag":{"playlist_id":"PL3FE95A15AFC19789","videos":[31,32,33,34,35],"notes":"31–33 ע\"ע/ו\"ע ולכסון; 34–35 משפט קיילי-המילטון וסיום אלגברה 1 (36–53 שייך לאלגברה 2מ'')"},"malek":{"playlist_id":"PLC29CB5253267E4F0","videos":[27,28,29],"notes":"27–29 ע\"ע, לכסון ודמיון (ללא קיילי-המילטון; 30–33 שייך לאלגברה 2מ'')"}}'::jsonb, '{"yekutieli":{"chapter":"ז''","pages":"80–97","title":"ערכים עצמיים ולכסון (ללא קיילי-המילטון)"}}'::jsonb, TRUE, 'תרגול משפט קיילי-המילטון (ALG-07-U4) נלמד בהרצאות צילג #34-35 אך נעדר מתרגולי מאלק ומספרו של יקותיאלי; הושלם באפליקציה כיחידת Gap Filler + תרגילי Tier 1–3.', FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CALC-01', '01040012', 1, 'המספרים הממשיים, חסמים ופונקציות', 'Real Numbers, Bounds (Sup/Inf), and Functions', 'אי-שוויונים וערך מוחלט, חסם עליון/תחתון (sup/inf), אקסיומת השלמות, פונקציה חסומה, חח"ע, על, הרכבה, פונקציה הפוכה ופונקציות אלמנטריות.', 7.0, 1, '{"censor":{"playlist_id":"PLF11B3F0849F4A503","videos":[1,2,3,4,5],"notes":"04 פונקציה חסומה; 05 חח\"ע/על/הפיכות"},"marmor":{"playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","videos":[1,2,3,4,5],"notes":"05 חח\"ע/על/הפיכות"}}'::jsonb, '{"notes":"תואם ישירות ל-BRG-01 ו-BRG-02"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CALC-02', '01040012', 2, 'גבול של פונקציה (סדר צנזור-מרמור: לפני סדרות!)', 'Limits of Functions (ε-δ, Before Sequences)', 'הגדרת הגבול לפי קושי (ε-δ), יחידות הגבול, אריתמטיקה של גבולות, כלל הסנדוויץ'', גבולות חד-צדדיים ובאינסוף, גבולות מיוחדים (sin(x)/x), פונקציות מונוטוניות וחסומות.', 11.0, 2, '{"censor":{"playlist_id":"PLF11B3F0849F4A503","videos":[6,7,8,9,10,11,12,13],"notes":"06 הגדרת ε-δ; 07-12 חישובים וסנדוויץ''; 13 מונוטונית וחסומה + sup/inf"},"marmor":{"playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","videos":[6,7,8,9,10,11,12],"notes":"06 ε-δ; 11-12 חסמים וסופרימום בגבולות"}}'::jsonb, '{"pedagogical_note":"בחדו\"א 1ת'' גבול פונקציה נלמד לפני סדרות"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CALC-03', '01040012', 3, 'סדרות, תת-סדרות, קריטריון קושי וטעימת טורים', 'Sequences, Subsequences, Cauchy Criterion & Intro to Series', 'הגדרת גבול סדרה, אריתמטיקה וסנדוויץ'', המספר e, סדרות מונוטוניות, הלמה של קנטור, תת-סדרות ומשפט בולצאנו-ויירשטראס, קריטריון קושי, משפט היינה ומבוא לטורים (הרצאה #22).', 11.0, 4, '{"censor":{"playlist_id":"PLF11B3F0849F4A503","videos":[14,15,16,17,18,19,20,21,22],"notes":"14 הגדרת גבול סדרה; 15-19 אריתמטיקה/e; 20 קנטור ובולצאנו-ויירשטראס; 21 קושי; 22 טורים בקטנה"},"marmor":{"playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","videos":[13,14,15,16,17,18],"notes":"13-17 סדרות; 18 תת-סדרות ומשפט היינה"}}'::jsonb, '{}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CALC-04', '01040012', 4, 'רציפות של פונקציות ורציפות במידה שווה', 'Continuity and Uniform Continuity', 'הגדרת רציפות, מיון נקודות אי-רציפות (סליקה/קפיצה/עיקרית), פונקציית דיריכלה, רציפות לפי היינה, משפט ערך הביניים (ובולצאנו), משפטי ויירשטראס א''+ב'' ורציפות במידה שווה (צנזור #46 + פער תרגול).', 8.0, 5, '{"censor":{"playlist_id":"PLF11B3F0849F4A503","videos":[23,24,25,26,46],"notes":"23-24 הגדרות ומיון; 25-26 ערך הביניים וויירשטראס; 46 (העשרה): רציפות במ\"ש"},"marmor":{"playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","videos":[19,20,21,22],"notes":"20 היינה לרציפות; 21-22 ערך הביניים וויירשטראס (ללא תרגול ייעודי לרציפות במ\"ש)"}}'::jsonb, '{}'::jsonb, TRUE, 'רציפות במידה שווה מופיעה כהרצאת העשרה אצל צנזור (#46) ואין לה תרגול ייעודי אצל מרמור; הושלמה ב-CALC-04-U4 + בנק תרגול.', FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CALC-05', '01040012', 5, 'חשבון דיפרנציאלי ומשפטי הערך הממוצע', 'Differential Calculus, Mean Value Theorems & L''Hopital', 'הגדרת הנגזרת, גזירות גוררת רציפות, כללי גזירה (שרשרת, הופכית, לוגריתמית), נקודות קיצון, פרמה, רול, לגראנז'', כלל לופיטל; העשרה #37 (משפט קושי, עקומים פרמטריים והוכחות לופיטל/טיילור).', 11.0, 6, '{"censor":{"playlist_id":"PLF11B3F0849F4A503","videos":[27,28,29,30,31,32,37],"notes":"27-32 נגזרת עד לופיטל; 37 (העשרה): קושי, פרמטריים, הוכחות לופיטל וטיילור"},"marmor":{"playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","videos":[23,24,25,26,27,28],"notes":"23 נגזרת, 24 כללי גזירה, 25-27 פרמה/רול/לגראנז'', 28 לופיטל"}}'::jsonb, '{}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CALC-06', '01040012', 6, 'פולינום ומשפט טיילור, קמירות וחקירת פונקציה', 'Taylor Polynomials, Convexity, and Curve Sketching', 'קירוב ליניארי ופולינום טיילור/מקלורן, שארית לגראנז'' ושארית פיאנו, חישוב גבולות והערכות שגיאה בטיילור, קמירות/קעירות, נקודות פיתול, אסימפטוטות וחקירת פונקציה מלאה [פער תרגול חקירה מושלם].', 8.0, 8, '{"censor":{"playlist_id":"PLF11B3F0849F4A503","videos":[33,34,35,36],"notes":"33-35 פולינום טיילור ושארית לגראנז''; 36 קמירות, פיתול וחקירת פונקציה"},"marmor":{"playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","videos":[29,30],"notes":"29-30 טיילור וגבולות בטיילור (אין תרגול נפרד לחקירת פונקציה)"}}'::jsonb, '{}'::jsonb, TRUE, 'לחקירת פונקציה מלאה (צנזור #36) אין יחידת תרגול נפרדת אצל מרמור; הושלמה ב-CALC-06-U3.', FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CALC-07', '01040012', 7, 'אינטגרל לא מסוים, אינטגרל רימן והמשפט היסודי', 'Indefinite Integrals, Riemann Integral, and FTC', 'פונקציה קדומה, טכניקות אינטגרציה (מיידיים, חלקים, שברים חלקיים, הצבה ורציונליות בטריגו''), אינטגרל רימן/דרבו (#46), משפט הערך הממוצע, המשפט היסודי של החדו"א וניוטון-לייבניץ.', 13.0, 9, '{"censor":{"playlist_id":"PLF11B3F0849F4A503","videos":[38,39,40,41,42,43,44,45,46],"notes":"38-40 לא מסוים (39 שברים חלקיים, 40 הצבה); 41-45 מסוים (44 משפט יסודי); 46 העשרה (דרבו ואינטגרביליות)"},"marmor":{"playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","videos":[31,32,33,34,35,36],"notes":"31 חלקים, 32 שברים חלקיים, 33 הצבה, 34-36 מסוים (35 משפט יסודי)"}}'::jsonb, '{}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CALC-08', '01040012', 8, 'טורים מספריים אינסופיים', 'Infinite Numerical Series', 'תנאי הכרחי להתכנסות, טורים חיוביים, מבחני השוואה (ראשון וגבולי), מבחן האינטגרל (+ הגדרת אינטגרל מוכלל על קרן), מבחני המנה והשורש, טורים מתחלפים ומבחן לייבניץ, התכנסות בהחלט ובתנאי.', 10.0, 11, '{"censor":{"playlist_id":"PLF11B3F0849F4A503","videos":[47,48,49,50],"notes":"47 חיוביים/השוואה; 48-49 מבחן האינטגרל + מוכלל על קרן; 50 לייבניץ/בהחלט/בתנאי"},"marmor":{"playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","videos":[37,38,39,40],"notes":"37 השוואה א'', 38 גבולי, 39 מבחן האינטגרל, 40 שורש/מנה/לייבניץ"}}'::jsonb, '{}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CALC-09', '01040012', 9, 'טורי חזקות, טורי טיילור (+ הרחבה: טורי פונקציות)', 'Power Series, Taylor Series & Function Series Extension', 'רדיוס ותחום התכנסות של טור חזקות, בדיקת קצוות, גזירה ואינטגרציה איבר-איבר, פיתוחי טיילור ידועים וחישוב סכומים; [הרחבה #55-56]: סדרות וטורי פונקציות והתכנסות נקודתית/במ"ש (תפר לחדו"א 2ת'').', 10.0, 12, '{"censor":{"playlist_id":"PLF11B3F0849F4A503","videos":[51,52,53,54,55,56],"notes":"51-54 טורי חזקות וטיילור; 55-56 [הרחבה]: סדרות וטורי פונקציות ובמ\"ש"},"marmor":{"playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","videos":[41,42],"notes":"41-42 טורי חזקות וטיילור בלבד"}}'::jsonb, '{}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CALC-10', '01040012', 10, 'אינטגרלים מוכללים (דיון מלא)', 'Improper Integrals (Type I, Type II & Convergence Tests)', 'אינטגרל מוכלל מסוג ראשון (קטע אינסופי), אינטגרל מוכלל מסוג שני (פונקציה לא חסומה בקצה או בפנים), אינטגרלים משולבים, מבחני השוואה וגבולי, התכנסות בהחלט ובתנאי.', 7.0, 13, '{"censor":{"playlist_id":"PLF11B3F0849F4A503","videos":[57,58],"notes":"57-58 דיון מלא (בהמשך להגדרה על קרן ב-#48-49)"},"marmor":{"playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","videos":[43,44],"notes":"43-44 אינטגרלים מוכללים"}}'::jsonb, '{}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CS-01', '02340117', 1, 'מבוא למחשב, ייצוג מידע, משתנים וטיפוסי בסיס', 'Computer Fundamentals, Data Representation, Variables & Types', 'ארכיטקטורת פון-נוימן, ייצוג בינארי והקסדצימלי, קומפילציה, int/double/char, טבלת ASCII, קלט/פלט (scanf/printf), ביטויים, קדימות אופרטורים והמרות טיפוסים (casting).', 6.0, 1, '{"bar_yehuda":{"playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","units":["1.1-1.8","2.1-2.4"]},"nabwani":{"playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","videos":["Intro",1,2,3,4]},"campus_il":{"weeks":[1,2],"notes":"שבוע 1 מבוא; שבוע 2 יסודות ו-ASCII"}}'::jsonb, '{"campus_il_syllabus":"Units 1–2","kr_reference":"K&R Chapters 1–2"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CS-02', '02340117', 2, 'בקרת זרימה, ביטויים בוליאניים ולולאות', 'Control Flow, Boolean Logic, and Loops', 'משפטי תנאי (if/else/switch), לוגיקה בוליאנית והערכה מקוצרת (short-circuit), לולאות (while, for, do-while), לולאות מקוננות, break/continue ואלגוריתם אוקלידס (GCD).', 7.0, 2, '{"bar_yehuda":{"playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","units":["3.1-3.12"]},"nabwani":{"playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","videos":[5,7]},"campus_il":{"weeks":[3],"notes":"שבוע 3 — בקרת זרימה ולולאות"}}'::jsonb, '{"campus_il_syllabus":"Unit 3","kr_reference":"K&R Chapter 3"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CS-03', '02340117', 3, 'מערכים חד-ממדיים ורב-ממדיים', '1D and Multidimensional Arrays', 'מערכים בזיכרון רציף, אינדוקס (0..n-1) ומניעת גלישת מערך, מערכי מונים (היסטוגרמות), נפת ארתוסתנס, מערכים דו-ממדיים (מטריצות) והעברת מערכים לפונקציות.', 6.5, 3, '{"bar_yehuda":{"playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","units":["4.1-4.3","5.2-5.3"]},"nabwani":{"playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","videos":[8]},"campus_il":{"weeks":[4],"notes":"שבוע 4 — מערכים"}}'::jsonb, '{"campus_il_syllabus":"Unit 4"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CS-04', '02340117', 4, 'פונקציות, מחסנית הקריאות (Call Stack) ו-Scope', 'Functions, Call Stack, and Variable Scope', 'הצהרה והגדרה (prototypes), העברה לפי ערך (pass by value), מבנה מחסנית הקריאות (Stack Frames), תחומי הכרה (scope), משתנים לוקליים/סטטיים/גלובליים ופירוק מודולרי.', 7.0, 4, '{"bar_yehuda":{"playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","units":["4.4-4.12","5.1"]},"nabwani":{"playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","videos":[6,9,10]},"campus_il":{"weeks":[5],"notes":"שבוע 5 — פונקציות"}}'::jsonb, '{"campus_il_syllabus":"Unit 5","kr_reference":"K&R Chapter 4"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CS-05', '02340117', 5, 'מצביעים (Pointers) וקשר למערכים', 'Pointers, Pointer Arithmetic, and Arrays', 'כתובות זיכרון, אופרטורים & ו-*, העברה לפי כתובת, אריתמטיקת מצביעים, דעיכת מערך למצביע, const עם מצביעים ומצביעים למצביעים (int**).', 8.0, 6, '{"bar_yehuda":{"playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","units":["6.1-6.6"]},"nabwani":{"playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","videos":[13,14]},"campus_il":{"weeks":[6],"notes":"שבוע 6 — מצביעים"}}'::jsonb, '{"campus_il_syllabus":"Unit 6","kr_reference":"K&R Chapter 5"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CS-06', '02340117', 6, 'הקצאת זיכרון דינמית (Heap) ומחרוזות (Strings)', 'Dynamic Memory Allocation and C Strings', 'הערימה (Heap) מול המחסנית (Stack), malloc/calloc/realloc/free, מניעת דליפות זיכרון ו-dangling pointers, מחרוזות ב-C (''\0''), ספריית <string.h>, מערכי מחרוזות (char**) ועקרונות Debugging.', 8.0, 7, '{"bar_yehuda":{"playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","units":["6.7","6.8"]},"nabwani":{"playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","videos":[15,16,17]},"campus_il":{"weeks":[7],"notes":"שבוע 7 — הקצאה דינמית ומחרוזות"}}'::jsonb, '{"campus_il_syllabus":"Unit 7"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CS-07', '02340117', 7, 'ניתוח סיבוכיות, חיפוש בינארי ומיונים בסיסיים', 'Complexity Analysis, Binary Search, and Elementary Sorts', 'סימון אסימפטוטי O(·), סיבוכיות זמן ומקום במקרה גרוע, חיפוש בינארי O(log n) והתאמותיו, ומיונים איטרטיביים O(n^2) (Bubble, Insertion, Selection / Max-Sort).', 8.0, 8, '{"bar_yehuda":{"playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","units":["5.4","7.1-7.10","8.1-8.7"]},"nabwani":{"playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","videos":[11,12,18,19,28]},"campus_il":{"weeks":[8],"notes":"שבוע 8 — סיבוכיות וחיפוש בינארי"}}'::jsonb, '{"campus_il_syllabus":"Unit 8"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CS-08', '02340117', 8, 'רקורסיה (Recursion)', 'Recursion and Recursive Problem Solving', 'תנאי עצירה, הנחת האינדוקציה הרקורסיבית, מעקב מחסנית ועץ קריאות, רקורסיה על מערכים/מחרוזות, מגדלי האנוי, חיפוש בינארי רקורסיבי וסיבוכיות זמן ומקום של רקורסיה.', 8.0, 9, '{"bar_yehuda":{"playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","units":["9.1-9.7"]},"nabwani":{"playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","videos":[20,21]},"campus_il":{"weeks":[9],"notes":"שבוע 9 — רקורסיה"}}'::jsonb, '{"campus_il_syllabus":"Unit 9"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CS-09', '02340117', 9, 'אלגוריתמי מיון מתקדמים (Merge, Quick, Bucket/Counting)', 'Advanced Sorting (Merge Sort, Quick Sort, Bucket/Counting Sort)', 'הפרד ומשול, Merge Sort (O(n log n) תמיד, מיזוג מערכים וזיכרון עזר), Quick Sort (חלוקה/Partition, בחירת Pivot, ממוצע מול מקרה גרוע), ומיון ליניארי Bucket/Counting Sort O(n+k).', 8.0, 10, '{"bar_yehuda":{"playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","units":["10.1-10.9"]},"nabwani":{"playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","videos":[24,25]},"campus_il":{"weeks":[10],"notes":"שבוע 10 — מיונים יעילים"}}'::jsonb, '{"campus_il_syllabus":"Unit 10"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CS-10', '02340117', 10, 'חיפוש עם חזרה אחורה (Backtracking) וחזרה למבחן', 'Backtracking, Pruning, and Exam Review', 'עצי החלטה וחיפוש ממצה, תבנית Choose-Explore-Unchoose, גיזום (Pruning), בעיית N המלכות, מבוכים ותת-קבוצות/פרמוטציות, ושאלות מבחן מסכמות בטכניון.', 9.0, 12, '{"bar_yehuda":{"playlist_id":"PLW3u28VuDAHInHGvrNUncL40o3JAOnWLf","units":["11.1-11.6"]},"nabwani":{"playlist_id":"PLW3u28VuDAHLuAGw-62QyWby24RwvN7YE","videos":[22,23,26,27,29],"notes":"22-23 + 29 Backtracking; 26-27 חזרה למבחן"},"campus_il":{"weeks":[11],"notes":"שבוע 11 — Backtracking"}}'::jsonb, '{"campus_il_syllabus":"Unit 11"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('CS-11', '02340117', 11, '[פער סילבוס / גשר] מבנים (struct), typedef, רשימות מקושרות וקבצים', '[Gap Filler / Bridge] Structs, Typedef, Linked Lists & Files', 'הגדרת struct ו-typedef, גישה לשדות (. ו-->), מערכי מבנים והקצאה דינמית של מבנים, מבוא לרשימות מקושרות (Node, הוספה/מעבר/שחרור) ועבודה בסיסית עם קבצי טקסט (FILE*).', 5.0, 13, '{"gap_notice":"אינו מופיע בבר-יהודה, נבואני או קמפוס IL — מודול השלמה ייעודי וגשר חיוני למת\"מ / 02340124","supplementary_references":["CS50 Week 4-5 (Memory & Data Structures)","K&R Chapter 6 (Structures) & Ch. 7.5 (Files)"]}'::jsonb, '{"kr_reference":"K&R Chapter 6 & Section 7.5"}'::jsonb, TRUE, 'מודול CS-11 (struct ומבני נתונים מותאמים) נעדר מכל 3 מקורות הווידאו של 02340117 והוקם במלואו כמודול Gap Filler + תרגילי C באפליקציה.', TRUE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('PHYS-01', '01140071', 1, 'וקטורים, מכפלות ופסבדו-וקטורים', 'Vectors, Vector Products, and Pseudovectors', 'חיבור ופירוק לרכיבים, מכפלה סקלרית, מכפלה וקטורית ומכפלה מעורבת, שימושים פיזיקליים (עבודה, כוח לורנץ), ודמויי-וקטורים (פסבדו-וקטורים תחת שיקוף).', 5.0, 1, '{"dado":{"playlist_id":"PLF24AB788F5E9C493","videos":[1,2,3],"notes":"01-02 וקטורים ומכפלות; 03 מכפלה מעורבת ופסבדו-וקטורים"},"livio":{"playlist_id":"PLC5F5D57E843B310B","videos":[1,2,38],"notes":"01-02 וקטורים בסיס; 38 מכפלה וקטורית"}}'::jsonb, '{"formula_sheet":"דף נוסחאות 114071 — חלק וקטורים"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('PHYS-02', '01140071', 2, 'קינמטיקה קלאסית וקינמטיקה בקואורדינטות קוטביות (1מ'')', 'Kinematics & Polar Coordinates (1m)', 'תנועה ב-1D ו-2D (זריקה משופעת, מהירות יחסית), תנועה מעגלית, קואורדינטות קוטביות (r̂, θ̂), גזירת וקטורי יחידה, מהירות ותאוצה רדיאלית ומשיקית.', 7.5, 2, '{"dado":{"playlist_id":"PLF24AB788F5E9C493","videos":[5,6],"notes":"05-06 קואורדינטות קוטביות (1מ'') — דדו מניח רקע תיכוני בקינמטיקה"},"livio":{"playlist_id":"PLC5F5D57E843B310B","videos":[3,4,5,6,7,8,9,10,21,22,23,24],"notes":"השלמת בסיס מלאה: 03-06 קו ישר, 07 מהירות יחסית, 08-10 זריקה בזווית, 21-24 תנועה מעגלית"}}'::jsonb, '{"formula_sheet":"דף נוסחאות 114071 — קינמטיקה ומערכת קוטבית"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('PHYS-03', '01140071', 3, 'דינמיקה — חוקי ניוטון ומשוואות תנועה', 'Dynamics — Newton''s Laws and Equations of Motion', 'אינרציה, חוקי ניוטון א''-ג'', מתיחות, נורמל, חיכוך סטטי וקינטי, משוואות דיפרנציאליות של תנועה (כוח תלוי מהירות/זמן/מיקום), תנאי התחלה וכוח מחומר זורם.', 8.0, 3, '{"dado":{"playlist_id":"PLF24AB788F5E9C493","videos":[4,7,8],"notes":"04 חוקי ניוטון; 07-08 משוואות תנועה, תנאי התחלה וכוח מחומר זורם"},"livio":{"playlist_id":"PLC5F5D57E843B310B","videos":[11,12,13,14,15,16],"notes":"11-16 חוקי ניוטון, מתיחות, חיכוך ובעיות רב-גופיות"}}'::jsonb, '{"formula_sheet":"דף נוסחאות 114071 — דינמיקה"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('PHYS-04', '01140071', 4, 'מערכות ייחוס לא-אינרציאליות, גליליי וכוח קוריוליס (1מ'')', 'Non-Inertial Frames, Galilean Transform & Coriolis Force (1m)', 'מערכות אינרציאליות וטרנספורמציית גליליי, מערכות מואצות ליניארית (כוח מדומה -ma_0), מערכות מסתובבות, כוח צנטריפוגלי וכוח קוריוליס (-2m ω×v'') — כולל דדו #17 (1מ'')!', 8.0, 4, '{"dado":{"playlist_id":"PLF24AB788F5E9C493","videos":[9,10,11,12,17],"ordering_correction":"חשוב! הרצאה #17 (המשך כוח קוריוליס — תרגיל נהר מתוקן 1מ'') שובצה בפלייליסט באמצע פרק מסה משתנה; הוזזה לכאן מיד אחרי #11-12.","notes":"09 גליליי; 10 מואצות ליניארית; 11-12 + 17 מערכות מסתובבות, צנטריפוגלי וקוריוליס (1מ'')"},"livio":{"playlist_id":"PLC5F5D57E843B310B","videos":[42],"notes":"42 סטטיקה במערכות מואצות ליניארית בלבד (ללא קוריוליס)"}}'::jsonb, '{"formula_sheet":"דף נוסחאות 114071 — מערכות לא אינרציאליות"}'::jsonb, FALSE, 'לפרקי 1מ'' (קוריוליס) אין תרגול מצולם אצל ליביו; מגובה בבנק תרגילים ומבחני עבר 01140071.', FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('PHYS-05', '01140071', 5, 'עבודה, אנרגיה, כוח משמר ופוטנציאל', 'Work, Energy, Conservative Forces, and Potential Energy', 'אינטגרל קווי של עבודה, משפט עבודה-אנרגיה קינטית, כוחות משמרים ואי-תלות במסלול, אנרגיה פוטנציאלית (F = -∇U), שימור אנרגיה, נקודות שיווי משקל (יציב/רופף), אנרגיית קשר והספק.', 7.0, 5, '{"dado":{"playlist_id":"PLF24AB788F5E9C493","videos":[13,14,15],"notes":"13 עבודה/כוח משמר/פוטנציאל; 14 שימור אנרגיה/שיווי משקל/אנרגיית קשר; 15 דוגמאות"},"livio":{"playlist_id":"PLC5F5D57E843B310B","videos":[17,18,19,20],"notes":"17-20 עבודה, אנרגיה, קפיצים והספק (#20)"}}'::jsonb, '{"formula_sheet":"דף נוסחאות 114071 — עבודה ואנרגיה"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('PHYS-06', '01140071', 6, 'תנע קווי, מרכז מסה, התנגשויות ומערכות עם מסה משתנה (1מ'')', 'Linear Momentum, Center of Mass, Collisions & Variable Mass (1m)', 'מתקף ותנע, שימור תנע במערכת מרובת גופים, מרכז מסה ותנועתו, התנגשויות אלסטיות ופלסטיות (1D/2D), משוואת הטיל של ציאולקובסקי ומערכות עם מסה משתנה (דדו #16, #18).', 8.0, 6, '{"dado":{"playlist_id":"PLF24AB788F5E9C493","videos":[19,20,16,18],"ordering_correction":"מומלץ לצפות ב-#19-20 (מרכז מסה ותנע קווי) לפני #16 ו-#18 (מסה משתנה 1מ''); #17 שייך לקוריוליס ב-PHYS-04!"},"livio":{"playlist_id":"PLC5F5D57E843B310B","videos":[25,26,27,28,29,43],"notes":"25-29 מתקף, תנע והתנגשויות; 43 מרכז מסה"}}'::jsonb, '{"formula_sheet":"דף נוסחאות 114071 — תנע, התנגשויות ומסה משתנה"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('PHYS-07', '01140071', 7, 'תנועה סיבובית, תנע זוויתי ודינמיקה של גוף צפיד (1מ'')', 'Rotational Motion, Angular Momentum & Rigid Body Dynamics (1m)', 'מומנט כוח (τ = r×F), תנע זוויתי (L) ושימורו, מומנט התמדה (I), משפט שטיינר (הצירים המקבילים), גלגול ללא החלקה, אנרגיה קינטית סיבובית ומשפט הצירים המקבילים לתנע זוויתי ומומנטים — כולל דדו #29-30 (1מ'')!', 11.0, 8, '{"dado":{"playlist_id":"PLF24AB788F5E9C493","videos":[21,22,23,24,29,30],"ordering_correction":"חשוב! הרצאות #29-30 (משפט הצירים המקבילים לתנע זוויתי ומומנטים ודוגמאות גוף צפיד 1מ'') שובצו בפלייליסט בלב יחסות פרטית; הוזזו לכאן מיד אחרי #21-24!","notes":"21 מומנט התמדה; 22 שימור L ושטיינר; 23-24 גוף צפיד וגלגול (1מ''); 29-30 משפטים ודוגמאות גוף צפיד (1מ'')"},"livio":{"playlist_id":"PLC5F5D57E843B310B","videos":[38,39,40,41],"notes":"38-41 סטטיקה, מומנטים ושיווי משקל של גוף צפיד (ללא דינמיקה סיבובית)"}}'::jsonb, '{"formula_sheet":"דף נוסחאות 114071 — גוף צפיד וטבלת מומנטי התמדה"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('PHYS-08', '01140071', 8, 'כבידה (גרביטציה), שדה מרכזי וחוקי קפלר', 'Gravitation, Central Forces, and Kepler''s Laws', 'חוק הכבידה העולמי של ניוטון, משפט הקליפות הכדוריות, אנרגיה פוטנציאלית כבידתית (-GMm/r), מסלולים קשורים (E<0), מהירות מילוט, שלושת חוקי קפלר וחוק השטחים משימור תנע זוויתי.', 6.5, 9, '{"livio":{"playlist_id":"PLC5F5D57E843B310B","videos":[34,35,36,37],"notes":"מקור ראשי מלא! 34 קפלר וכבידה; 35 אנרגיה כבידתית ומסלולים; 36 משפט הקליפות; 37 דוגמאות"},"dado":{"playlist_id":"PLF24AB788F5E9C493","videos":[22],"notes":"דדו #22 מוכיח את חוק קפלר השני מתוך שימור תנע זוויתי בכוח מרכזי"}}'::jsonb, '{"formula_sheet":"דף נוסחאות 114071 — כבידה וחוקי קפלר"}'::jsonb, FALSE, 'ליביו #34-37 משמש כאן כמקור ההרצאות הראשי המלא מאחר שדדו נוגע בכבידה רק כדוגמה לשימור L ב-#22.', FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('PHYS-09', '01140071', 9, 'תנודות הרמוניות פשוטות, מרוסנות ו[פער] מאולצות/תהודה', 'Simple, Damped, and [Gap] Forced Harmonic Oscillations & Resonance', 'משוואת המתנד ההרמוני (ẍ + ω₀²x = 0), אנרגיה, מטוטלת מתמטית ופיזיקלית, חיבור קפיצים, תנודות מרוסנות (תת/קריטי/על-ריסון); [פער השלמה]: תנודות מאולצות, אמפליטודת מצב מתמיד ותהודה (Resonance).', 7.5, 10, '{"dado":{"playlist_id":"PLF24AB788F5E9C493","videos":[25,26],"notes":"25 תנודות הרמוניות פשוטות; 26 תנודות מרוסנות (ללא מאולצות ותהודה)"},"livio":{"playlist_id":"PLC5F5D57E843B310B","videos":[30,31,32,33],"notes":"30-33 SHM וחיבור קפיצים (ללא ריסון ומאולצות)"}}'::jsonb, '{"formula_sheet":"דף נוסחאות 114071 — תנודות","gap_reference":"Kleppner & Kolenkow Ch. 10 / MIT 8.03 (Forced Oscillations & Resonance)"}'::jsonb, TRUE, 'תנודות מאולצות ותהודה חסרות אצל דדו (#26 עוצר בריסון) ואצל ליביו (#33 עוצר ב-SHM); הושלמו במלואן ב-PHYS-09-U3 + תרגול ייעודי.', FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('PHYS-10', '01140071', 10, 'תורת היחסות הפרטית — קינמטיקה וטרנספורמציית לורנץ', 'Special Relativity — Kinematics & Lorentz Transformation', 'פוסטולטים של איינשטיין, סינכרון שעונים, התארכות הזמן והתקצרות האורך, אפקט דופלר קלאסי ויחסותי, טרנספורמציית לורנץ, חיבור מהירויות (מקביל וניצב) ופרדוקסים ביחסות (תאומים, סולם-אסם 1מ'').', 10.0, 11, '{"dado":{"playlist_id":"PLF24AB788F5E9C493","videos":[27,28,31,32,33,34,35,36],"ordering_correction":"מדלגים מעל #29-30 (שכבר נלמדו ב-PHYS-07: גוף צפיד 1מ'')!","notes":"27-28 פוסטולטים והתארכות זמן; 31 התקצרות אורך ודופלר קלאסי; 32 דופלר יחסותי ומהירויות; 33-34 לורנץ ומהירות ניצבת; 35-36 פרדוקסים (1מ'')"},"livio":{"note":"לא נלמד אצל ליביו (113013)"}}'::jsonb, '{"formula_sheet":"דף נוסחאות 114071 — יחסות פרטית קינמטיקה"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;
INSERT INTO public.ee_modules (id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ('PHYS-11', '01140071', 11, 'תורת היחסות הפרטית — דינמיקה יחסותית (1מ'')', 'Special Relativity — Relativistic Dynamics (1m)', 'תנע יחסותי (p = γmv), אנרגיה יחסותית (E = γmc²), הקשר E² = (pc)² + (mc²)², 4-וקטור תנע-אנרגיה ומערכת CM, פיזור קומפטון, יצירה והשמדת חלקיקים, אנרגיית סף ואינווריאנטיות המסה (1מ'').', 10.0, 13, '{"dado":{"playlist_id":"PLF24AB788F5E9C493","videos":[37,38,39,40,41,42],"notes":"37 תנע/אנרגיה יחסותיים; 38 טרנספורמציית לורנץ ל-(p,E) ומרכז מסה; 39 קומפטון וחלקיקים; 40 אנרגיית סף; 41 אינווריאנטיות מסה (1מ''); 42 תרגילים (1מ'')"},"livio":{"playlist_id":"PLC5F5D57E843B310B","videos":[44],"notes":"בונוס חזרה כללית במכניקה קלאסית (#44); ללא יחסות"}}'::jsonb, '{"formula_sheet":"דף נוסחאות 114071 — דינמיקה יחסותית"}'::jsonb, FALSE, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, is_optional_enrichment = EXCLUDED.is_optional_enrichment;

-- Seed: ee_module_dependencies (71 directed prerequisite edges)
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('BRG-02', 'BRG-01', 'soft', 'שליטה בלוגיקה ובאי-שוויונות פורמליים מקלה על ריענון אלגברי') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('BRG-03', 'BRG-02', 'hard', 'זהויות טריגונומטריות נדרשות לפירוק וקטורים וקואורדינטות קוטביות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('ALG-01', 'BRG-01', 'cross_course_bridge', 'לוגיקה, כמתים ושיטות הוכחה נדרשים להוכחות באלגברה ליניארית') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('ALG-01', 'BRG-02', 'cross_course_bridge', 'טריגונומטריה וזהויות זווית נדרשות להצגה קוטבית ודה-מואבר במרוכבים') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-01', 'BRG-01', 'cross_course_bridge', 'שלילת כמתים (ε-δ) ופונקציות חח"ע/על הן תשתית ישירה לחדו"א 1ת''') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-01', 'BRG-02', 'cross_course_bridge', 'אי-שוויונות, ערך מוחלט, אי-שוויון המשולש ופונקציות הפוכות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-02', 'BRG-01', 'cross_course_bridge', 'קשרים לוגיים, חוקי דה-מורגן ואינדוקציה תומכים בתנאים ולולאות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-01', 'BRG-03', 'cross_course_bridge', 'היכרות מוקדמת עם וקטורים ב-2D/3D ומכפלות סקלרית/וקטורית') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-02', 'BRG-03', 'cross_course_bridge', 'גזירה טכנית של וקטורי יחידה קוטביים (r̂, θ̂) לפני CALC-05') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-03', 'BRG-03', 'cross_course_bridge', 'הפרדת משתנים ואינטגרציה טכנית במשוואות תנועה של ניוטון לפני CALC-07') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-05', 'BRG-03', 'cross_course_bridge', 'אינטגרל קווי בסיסי לחישוב עבודה לפני השלמת CALC-07') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('ALG-02', 'ALG-01', 'hard', 'עבודה מעל שדות כלליים (R ו-C) במערכות משוואות ומטריצות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('ALG-03', 'ALG-02', 'hard', 'דירוג גאוס משמש לבדיקת תלות ליניארית, מציאת בסיס ודרגה') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('ALG-04', 'ALG-02', 'hard', 'חישוב דטרמיננטות באמצעות פעולות שורה אלמנטריות ומטריצות הפיכות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('ALG-04', 'ALG-03', 'soft', 'הקשר בין דטרמיננטה שונה מאפס לאי-תלות ליניארית של שורות/עמודות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('ALG-05', 'ALG-03', 'hard', 'גרעין, תמונה ומשפט הממדים מבוססים על בסיס וממד של תת-מרחבים') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('ALG-06', 'ALG-03', 'hard', 'וקטורי קואורדינטות ומטריצות מעבר בין בסיסים') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('ALG-06', 'ALG-05', 'hard', 'ייצוג העתקה ליניארית באמצעות מטריצה תלוית-בסיסים') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('ALG-07', 'ALG-04', 'hard', 'פולינום אופייני p_A(λ) = det(λI - A) מבוסס על דטרמיננטות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('ALG-07', 'ALG-06', 'hard', 'לכסון הוא דמיון למטריצה אלכסונית והחלפת בסיס לבסיס עצמי') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-02', 'CALC-01', 'hard', 'חסמים, ערך מוחלט והגדרת פונקציה הם הבסיס לגבול ε-δ') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-03', 'CALC-02', 'hard', 'בסדר צנזור-מרמור סדרות נבנות לאחר גבולות פונקציות וחסמים') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-04', 'CALC-02', 'hard', 'רציפות בנקודה מוגדרת כגבול הפונקציה השווה לערכה') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-04', 'CALC-03', 'hard', 'משפט היינה לרציפות וויירשטראס משתמשים בסדרות ותת-סדרות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-05', 'CALC-04', 'hard', 'גזירות גוררת רציפות ומשפטי רול/לגראנז'' דורשים רציפות על קטע סגור') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-06', 'CALC-05', 'hard', 'פולינום טיילור, שארית לגראנז'' וקמירות מבוססים על נגזרות גבוהות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-07', 'CALC-05', 'hard', 'פונקציה קדומה והמשפט היסודי מקשרים אינטגרציה לגזירה') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-07', 'CALC-06', 'soft', 'טכניקות הערכה והיכרות עם התנהגות פונקציות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-08', 'CALC-03', 'hard', 'טור מוגדר כגבול סדרת הסכומים החלקיים (בהמשך להרצאה #22)') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-08', 'CALC-07', 'hard', 'מבחן האינטגרל דורש אינטגרציה ואינטגרל מוכלל על קרן') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-09', 'CALC-06', 'hard', 'טור טיילור הוא הגבול של פולינומי טיילור עם שארית השואפת ל-0') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-09', 'CALC-08', 'hard', 'רדיוס ותחום התכנסות מבוססים על מבחני המנה, השורש ולייבניץ') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-10', 'CALC-07', 'hard', 'אינטגרל מוכלל מוגדר כגבול של אינטגרלים מסוימים') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CALC-10', 'CALC-08', 'hard', 'מבחני ההשוואה לאינטגרלים מוכללים מקבילים למבחני התכנסות טורים') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-02', 'CS-01', 'hard', 'משתנים, טיפוסים וביטויים הם הבסיס לתנאים ולולאות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-03', 'CS-02', 'hard', 'מעבר על מערכים חד/רב-ממדיים דורש לולאות ותנאים') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-04', 'CS-02', 'hard', 'פירוק לוגיקה לפונקציות וזרימת בקרה') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-04', 'CS-03', 'hard', 'העברת מערכים לפונקציות וניהול scope') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-05', 'CS-03', 'hard', 'דעיכת מערך למצביע ואריתמטיקת מצביעים') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-05', 'CS-04', 'hard', 'העברה לפי כתובת (pass by pointer) ומחסנית הקריאות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-06', 'CS-05', 'hard', 'malloc/free ומחרוזות (char*) נשענים ישירות על מצביעים') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-07', 'CS-04', 'hard', 'מימוש חיפוש בינארי ומיונים כפונקציות מודולריות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-07', 'CS-05', 'soft', 'ניתוח עבודה עם מערכים ומצביעים בלולאות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-08', 'CS-04', 'hard', 'הבנת מחסנית הקריאות (Call Stack) הכרחית למעקב רקורסיבי') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-08', 'CS-07', 'soft', 'השוואת סיבוכיות וחיפוש בינארי איטרטיבי מול רקורסיבי') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-09', 'CS-06', 'hard', 'Merge Sort משתמש במערך עזר בהקצאה דינמית') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-09', 'CS-07', 'hard', 'ניתוח O(n log n) מול O(n^2) ומיון ליניארי O(n+k)') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-09', 'CS-08', 'hard', 'Merge Sort ו-Quick Sort ממומשים ברקורסיה (הפרד ומשול)') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-10', 'CS-08', 'hard', 'Backtracking הוא רקורסיה עם בחירה, ביטול וגיזום') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-10', 'CS-09', 'soft', 'יישום אלגוריתמים מתקדמים בשאלות מבחן מסכמות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-11', 'CS-06', 'hard', 'struct עם הקצאה דינמית ומצביעי חץ (->) לרשימות מקושרות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-02', 'PHYS-01', 'hard', 'קינמטיקה קוטבית ו-2D נשענות על וקטורים ופירוק לרכיבים') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-03', 'PHYS-02', 'hard', 'חוק שני של ניוטון קושר שקול כוחות לתאוצה קינמטית') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-04', 'PHYS-02', 'hard', 'גזירת וקטורי יחידה מסתובבים במערכות לא-אינרציאליות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-04', 'PHYS-03', 'hard', 'הכללת חוקי ניוטון עם כוחות מדומים וקוריוליס') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-05', 'PHYS-03', 'hard', 'משפט עבודה-אנרגיה נגזר ישירות מהחוק השני של ניוטון') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-06', 'PHYS-05', 'hard', 'התנגשויות אלסטיות משלבות שימור תנע ושימור אנרגיה') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-07', 'PHYS-06', 'hard', 'תנע זוויתי וגוף צפיד מרחיבים מערכות מרובות חלקיקים ומרכז מסה') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-08', 'PHYS-05', 'hard', 'אנרגיה פוטנציאלית כבידתית ומהירות מילוט') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-08', 'PHYS-07', 'hard', 'חוק קפלר השני נובע ישירות משימור תנע זוויתי בכוח מרכזי') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-09', 'PHYS-03', 'hard', 'ניסוח משוואת המתנד ההרמוני והמרוסן מהחוק השני של ניוטון') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-09', 'PHYS-05', 'hard', 'שימור אנרגיה במתנד וניתוח סביב מינימום פוטנציאל') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-10', 'PHYS-04', 'hard', 'טרנספורמציית לורנץ מחליפה את טרנספורמציית גליליי במהירויות גבוהות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-11', 'PHYS-06', 'hard', 'הכללת שימור תנע והתנגשויות לדינמיקה יחסותית ומערכת מרכז מסה') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-11', 'PHYS-10', 'hard', 'תנע ואנרגיה יחסותיים בנויים על גורם לורנץ וטרנספורמציית לורנץ') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-02', 'CALC-05', 'soft', 'נגזרת פורמלית וכלל השרשרת מעמיקים גזירה קינמטית (מגובים תחילה ע"י BRG-03)') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-05', 'CALC-07', 'soft', 'אינטגרל רימן והמשפט היסודי מבססים חישוב עבודה ופוטנציאל (מגובים תחילה ע"י BRG-03)') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('PHYS-09', 'ALG-01', 'synergy', 'מספרים מרוכבים (e^{iωt}) מפשטים מאוד פתרון מתנד מרוסן ומאולץ') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-07', 'CALC-02', 'synergy', 'גבולות יחסים וקצבי גדילה בחדו"א מבססים ניתוח סיבוכיות אסימפטוטית O(·)') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('CS-07', 'CALC-03', 'synergy', 'סכומים חלקיים וסדרות (כגון טור הנדסי וחשבוני) לחישוב זמן ריצה של לולאות') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;
INSERT INTO public.ee_module_dependencies (module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ('ALG-04', 'PHYS-01', 'synergy', 'מכפלה וקטורית ומעורבת בפיזיקה ממחישות דטרמיננטות 3x3 ונפח מקבילון') ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;

-- Seed: ee_atomic_units (All 138 Atomic Units)
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('BRG-01-U1', 'BRG-01', 1, 'פסוקים, סימנים מתמטיים, קשרים לוגיים וקונטרה-פוזיטיב', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
בתיכון (5 יח"ל) פותרים בעיקר משוואות, גוזרים פונקציות ומוצאים שטחים. באוניברסיטה, כבר מהשיעור הראשון באלגברה ובחדו"א, המרצה כותב על הלוח משפטים שלמים בסימנים מקוצרים כמו $\implies$, $\land$ ו-$\in$ ומבקש **להוכיח** טענות ולא רק לחשב מספר.

אל תיבהל מהסימנים האלה — אין כאן שום קסם! אלו בסך הכול קיצורים של מילים יומיומיות בעברית ("וגם", "או", "אם... אז...", "שייך ל..."). ברגע שתכיר את המילון הקצר שלמטה, כל משפט על הלוח יהפוך מ"ג''יבריש" לעברית צלולה וברורה.

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו בעברית | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| $\neg P$ | "לא $P$" (שלילה) | הופך אמת לשקר ושקר לאמת | אם $P$: "יורד גשם", אז $\neg P$: "לא יורד גשם" |
| $P \land Q$ | "$P$ **וגם** $Q$" | נכון רק אם **שני** החלקים נכונים יחד (זכור: צורה של גג/אוהל — "ג" של ו**ג**ם) | "המספר זוגי $\land$ גדול מ-5" (נכון ל-6, שקר ל-4) |
| $P \lor Q$ | "$P$ **או** $Q$" | נכון אם **לפחות אחד** מהחלקים נכון (גם אם שניהם נכונים!) | "המספר זוגי $\lor$ מתחלק ב-3" (נכון ל-4, ל-9 וגם ל-6) |
| $P \implies Q$ | "אם $P$ אז $Q$" (גרירה) | אם התנאי $P$ מתקיים, התוצאה $Q$ **חייבת** להתקיים | "$x = 3 \implies x^2 = 9$" |
| $P \iff Q$ | "$P$ **אם ורק אם** $Q$" (שקילות) | שני המשפטים נכונים או שקריים בדיוק באותם מקרים (גרירה לשני הכיוונים) | "$x > 0 \iff 2x > 0$" |
| $x \in A$ | "$x$ **שייך** לקבוצה $A$" | המספר $x$ הוא אחד האיברים בתוך הקבוצה $A$ | $5 \in \mathbb{N}$ (5 הוא מספר טבעי) |
| $\mathbb{N}, \mathbb{Z}, \mathbb{R}$ | טבעיים, שלמים, ממשיים | $\mathbb{N} = \{1,2,3,\dots\}$, $\mathbb{Z} = \{\dots,-2,-1,0,1,2,\dots\}$, $\mathbb{R} =$ כל המספרים על הציר | $-3 \in \mathbb{Z}$, $\sqrt{2} \in \mathbb{R}$ |

---

### 📖 הסבר מלא שלב-אחר-שלב (כמו מורה פרטי)

#### 1. מהו פסוק?
**פסוק** (באנגלית: Statement) הוא משפט שאפשר לקבוע בוודאות אם הוא **אמת** ($T$ — True) או **שקר** ($F$ — False).
- "$2 + 2 = 4$" ← פסוק (אמת).
- "$7$ הוא מספר זוגי" ← פסוק (שקר).
- "מה השעה?" או "$x + 1 = 5$" (בלי לדעת מהו $x$) ← **לא** פסוקים, כי אי אפשר לומר אם הם אמת או שקר.

#### 2. טבלת האמת המלאה של כל הקשרים
נבדוק את כל 4 האפשרויות לשילוב ערכי האמת של שני פסוקים $P$ ו-$Q$:

| $P$ | $Q$ | שלילה $\neg P$ | וגם $P \land Q$ | או $P \lor Q$ | גרירה $P \implies Q$ | שקילות $P \iff Q$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| אמת ($T$) | אמת ($T$) | $F$ | $T$ | $T$ | $T$ | $T$ |
| אמת ($T$) | שקר ($F$) | $F$ | $F$ | $T$ | **$F$** | $F$ |
| שקר ($F$) | אמת ($T$) | $T$ | $F$ | $T$ | **$T$** | $F$ |
| שקר ($F$) | שקר ($F$) | $T$ | $F$ | $F$ | **$T$** | $T$ |

#### 3. השאלה שמבלבלת כל סטודנט בשבוע הראשון: למה $P \implies Q$ היא "אמת" כשהתנאי $P$ הוא שקר?!
חשוב על **הבטחה של אבא**: *"אם תקבל מעל 90 במבחן ($P$), אז אקנה לך אופניים ($Q$)"*.
מתי אפשר להאשים את אבא שהוא **שיקר** (הפר את ההבטחה)?
- קיבלת 95 ($P$ אמת) ואבא קנה אופניים ($Q$ אמת) ← אבא עמד במילה (**אמת**).
- קיבלת 95 ($P$ אמת) ואבא **לא** קנה אופניים ($Q$ שקר) ← אבא הפר את ההבטחה (**שקר!** — זה המקרה היחיד!).
- קיבלת 75 ($P$ שקר) ואבא בכל זאת קנה אופניים ($Q$ אמת) ← האם הוא שיקר? לא! הוא היה נדיב (**אמת**).
- קיבלת 75 ($P$ שקר) ואבא לא קנה אופניים ($Q$ שקר) ← האם הוא שיקר? לא! התנאי לא התקיים (**אמת**).

לכן הגרירה $P \implies Q$ שקרית **רק במצב אחד**: כשהתנאי $P$ אמת אבל התוצאה $Q$ שקר. כש-$P$ שקר, ההבטחה מתקיימת אוטומטית ("באופן ריק").

#### 4. חוקי דה-מורגן (איך שוללים "וגם" ו"או")
תאר לעצמך חוק כניסה למועדון: *"כדי להיכנס צריך גם תעודת זהות ($P$) וגם נעליים סגורות ($Q$)"*.
מתי **לא** תיכנס (שלילת $P \land Q$)? מספיק שאין לך ת"ז **או** שאין לך נעליים סגורות! לכן:
$$\neg(P \land Q) \iff (\neg P) \lor (\neg Q)$$
ובאופן הפוך: מתי הטענה *"או יורד גשם או נושבת רוח"* היא שקרית? רק כש**גם** לא יורד גשם **וגם** לא נושבת רוח:
$$\neg(P \lor Q) \iff (\neg P) \land (\neg Q)$$
> **כלל אצבע לזכירה:** כששוללים סוגריים, השלילה נכנסת פנימה והופכת $\land$ ל-$\lor$ ו-$\lor$ ל-$\land$.

#### 5. קונטרה-פוזיטיב (הטריק הכי שימושי בהוכחות בטכניון!)
הסתכל על שני המשפטים הבאים:
1. **המקורי ($P \implies Q$):** "אם יורד גשם בחוץ, אז הכביש רטוב."
2. **הקונטרה-פוזיטיב ($\neg Q \implies \neg P$):** "אם הכביש **לא** רטוב, אז **לא** יורד גשם בחוץ."

שים לב ששני המשפטים אומרים **בדיוק אותו דבר**! במתמטיקה קוראים ל-$\neg Q \implies \neg P$ **קונטרה-פוזיטיב** (הופכים את כיוון החץ ושוללים את שני הצדדים). לפעמים קשה מאוד להוכיח ישירות $P \implies Q$, אבל קל להפליא להוכיח את $\neg Q \implies \neg P$ — וכיוון שהם שקולים לוגית, הוכחת האחד מוכיחה מיד את השני!

> **זהירות ממלכודת נפוצה!** אל תתבלבל בין קונטרה-פוזיטיב ($\neg Q \implies \neg P$, **שקול!**) לבין המשפט ההפוך ($Q \implies P$, **לא שקול!**). אם הכביש רטוב, לא בהכרח ירד גשם — אולי מישהו שטף את הרכב.', '**שאלה:** הוכח כי לכל מספר שלם $n$ (כלומר $n \in \mathbb{Z}$), אם $n^2$ הוא מספר זוגי — אז גם $n$ עצמו הוא מספר זוגי.

**למה לא קל להוכיח ישירות?**
אם נתחיל מההנחה ש-$n^2$ זוגי, כלומר $n^2 = 2m$, וננסה להוציא שורש $n = \sqrt{2m}$, לא ברור מיד למה השורש של $2m$ הוא בכלל מספר שלם זוגי. לעומת זאת, הרבה יותר קל להעלות מספר בריבוע מאשר להוציא ממנו שורש! לכן נשתמש ב**קונטרה-פוזיטיב**.

**שלב 1 — ניסוח הקונטרה-פוזיטיב:**
- הטענה המקורית היא: ($n^2$ זוגי) $\implies$ ($n$ זוגי).
- שלילת "זוגי" (עבור מספר שלם) היא "אי-זוגי".
- לכן הקונטרה-פוזיטיב הוא: **אם $n$ אי-זוגי, אז $n^2$ אי-זוגי.** (אם נוכיח את זה, הוכחנו את השאלה המקורית!)

**שלב 2 — איך כותבים מתמטית שמספר הוא זוגי או אי-זוגי?**
- כל מספר זוגי מתחלק ב-2 ללא שארית, ולכן אפשר לכתוב אותו כ-$2k$ עבור מספר שלם כלשהו $k \in \mathbb{Z}$ (למשל $6 = 2\cdot 3$, $0 = 2\cdot 0$, $-4 = 2\cdot(-2)$).
- באותו אופן, כל מספר **אי-זוגי** הוא מספר זוגי ועוד 1, ולכן קיים מספר שלם $k \in \mathbb{Z}$ כך ש:
$$n = 2k + 1$$

**שלב 3 — מעלים בריבוע ומסדרים לצורה של מספר אי-זוגי:**
נשתמש בנוסחת הכפל המקוצר מהתיכון $(a+b)^2 = a^2 + 2ab + b^2$:
$$n^2 = (2k + 1)^2 = 4k^2 + 4k + 1$$
כדי להראות ש-$n^2$ הוא אי-זוגי, המטרה שלנו היא להביא אותו לצורה $2\cdot(\text{מספר שלם}) + 1$. נוציא גורם משותף $2$ משני האיברים הראשונים:
$$n^2 = 2(2k^2 + 2k) + 1$$

**שלב 4 — סיכום ומסקנה:**
נסמן $m = 2k^2 + 2k$. מכיוון ש-$k$ הוא מספר שלם, גם הכפל והחיבור שלו נותנים מספר שלם ($m \in \mathbb{Z}$). לכן קיבלנו $n^2 = 2m + 1$, כלומר **$n^2$ הוא מספר אי-זוגי**.

הוכחנו את הקונטרה-פוזיטיב ("אם $n$ אי-זוגי אז $n^2$ אי-זוגי"), ומכיוון שהקונטרה-פוזיטיב שקול לוגית לטענה המקורית — הוכחנו שאם $n^2$ זוגי אז בהכרח $n$ זוגי. $\blacksquare$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[1],"note":"הרצאה #01 של פרופ'' אביב צנזור — כניסה לשפה המתמטית האוניברסיטאית, אקסיומות והמספרים הממשיים"},{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[1],"note":"הרצאה #01 של פרופ'' דוד צילג — פתיחה לאלגברה לינארית והשימוש בשפה מתמטית מדויקת"}]'::jsonb, 40, 'bridge') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('BRG-01-U2', 'BRG-01', 2, 'כמתים (לכל וקיים), סדר כמתים ושלילת משפטים מתמטיים', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
בחדו"א ובאלגברה כמעט כל הגדרה חשובה (כמו גבול של פונקציה, רציפות או תלות לינארית) מתחילה בסימנים שנראים כמו האות A הפוכה ($\forall$) והאות E הפוכה ($\exists$). אלו נקראים **כמתים** — מילים שאומרות "על כמה איברים" אנחנו מדברים (על כולם, או על לפחות אחד). בשיעור הזה נלמד לקרוא אותם בטבעיות, נבין למה הסדר שלהם קריטי, ונלמד טריק פשוט ב-3 שניות לשלילת כל משפט כזה.

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו בעברית | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| $\forall$ | "**לכל**" (כמת כולל — A הפוכה מ-All) | הטענה נכונה לכל איבר בלי יוצא מן הכלל | $\forall x \in \mathbb{R},\; x^2 \ge 0$ ("לכל מספר ממשי, הריבוע שלו לא שלילי") |
| $\exists$ | "**קיים**" (כמת ישי — E הפוכה מ-Exists) | יש לפחות איבר אחד שמקיים את התנאי (יכולים להיות גם יותר!) | $\exists x \in \mathbb{R},\; x^2 = 9$ (אמת! למשל $x = 3$) |
| $\exists!$ | "**קיים יחיד**" | יש בדיוק איבר **אחד ויחיד** שמקיים את התנאי | $\exists!\, x \in \mathbb{R},\; 2x = 10$ (רק $x = 5$) |
| $\varepsilon, \delta$ | אפסילון, דלתא | אותיות יווניות שנהוג לסמן בהן מספרים חיוביים קטנים מאוד ("מרחק קטן כרצוננו") | $\forall \varepsilon > 0$ ("לכל מרחק חיובי $\varepsilon$") |

---

### 📖 הסבר מלא שלב-אחר-שלב (כמו מורה פרטי)

#### 1. למה סדר הכמתים משנה הכול?
השווה בין שני משפטים שנראים כמעט זהים — רק החלפנו את סדר $\forall$ ו-$\exists$:
1. **$\forall$ ואחריו $\exists$:** *"לכל אדם בעולם ($\forall x$), קיימת אישה ($\exists y$) שהיא אמא שלו"* — **אמת!** (לכל אדם מותר לבחור אמא *אחרת* שתלויה בו).
2. **$\exists$ ואחריו $\forall$:** *"קיימת אישה אחת ($\exists y$), שעבור כל אדם בעולם ($\forall x$) היא אמא שלו"* — **שקר!** (כאן צריך אישה **אחת קבועה** שמתאימה לכולם יחד).

עכשיו תראה את אותו הדבר במספרים:
- $\forall x \in \mathbb{R}\; \exists y \in \mathbb{R},\; y > x$ — **אמת!** תן לי כל מספר $x$, ואבחר $y = x + 1$ שהוא גדול ממנו.
- $\exists y \in \mathbb{R}\; \forall x \in \mathbb{R},\; y > x$ — **שקר!** זה טוען שיש מספר $y$ אחד שגדול מ**כל** המספרים בעולם (אין מספר "הכי גדול").

> **כלל זהב:** הכמת שבא **אחרי** יכול להשתמש ולהיות תלוי בבחירה של הכמת שבא **לפניו**. הכמת שבא **ראשון** חייב להיבחר מראש בלי לדעת מה ייבחר אחר כך.

#### 2. איך שוללים משפט עם כמתים? (חוק המראה)
תחשוב בעברית פשוטה:
- מה ההפך מהטענה *"**כל** התלמידים בכיתה עברו את המבחן"*? ההפך הוא: *"**קיים** לפחות תלמיד אחד ש**לא** עבר את המבחן"*! (לא צריך שכולם ייכשלו — מספיק אחד).
$$\neg(\forall x,\; P(x)) \iff \exists x,\; \neg P(x)$$
- ומה ההפך מהטענה *"**קיים** בכיתה תלמיד שקיבל 100"*? ההפך הוא: *"**כל** התלמידים בכיתה **לא** קיבלו 100"*!
$$\neg(\exists x,\; P(x)) \iff \forall x,\; \neg P(x)$$

#### 3. המתכון המהיר לשלילת משפט ארוך (גם עם 3 כמתים!)
1. עוברים משמאל לימין והופכים כל $\forall$ ל-$\exists$, וכל $\exists$ ל-$\forall$ (התחומים כמו $\varepsilon > 0$ נשארים בדיוק אותו דבר — **לא** הופכים $\varepsilon > 0$ ל-$\varepsilon \le 0$!).
2. שוללים את המשפט שבסוף.
3. **בונוס קריטי:** אם המשפט שבסוף הוא גרירה $A \implies B$, זכור מטבלת האמת שהמצב היחיד שבו גרירה נכשלת הוא כש-$A$ אמת **וגם** $B$ שקר:
$$\neg(A \implies B) \iff A \land (\neg B)$$', '**שאלה:** בחדו"א 1ת'' תפגוש את הגדרת הגבול של פונקציה $\lim_{x \to a} f(x) = L$:
$$\forall \varepsilon > 0\; \exists \delta > 0\; \forall x \in D,\; \big(0 < |x - a| < \delta \implies |f(x) - L| < \varepsilon\big)$$
קרא את המשפט בעברית פשוטה, ולאחר מכן רשום את **השלילה** שלו (כלומר מה זה אומר שהגבול **אינו** $L$).

**שלב 1 — תרגום המשפט המקורי לעברית פשוטה:**
"**לכל** רמת דיוק $\varepsilon > 0$ שתבקש ממני, **קיים** מרחק $\delta > 0$ סביב הנקודה $a$, כך ש**לכל** $x$ בתחום $D$: אם $x$ קרוב ל-$a$ במרחק קטן מ-$\delta$ (אך שונה מ-$a$), אז הערך $f(x)$ קרוב ל-$L$ במרחק קטן מ-$\varepsilon$."

**שלב 2 — הופכים את שלושת הכמתים משמאל לימין:**
- $\forall \varepsilon > 0$ הופך ל-**$\exists \varepsilon > 0$** (שים לב: התנאי $\varepsilon > 0$ נשאר, כי $\varepsilon$ הוא עדיין מרחק חיובי!).
- $\exists \delta > 0$ הופך ל-**$\forall \delta > 0$**.
- $\forall x \in D$ הופך ל-**$\exists x \in D$**.

**שלב 3 — שוללים את הגרירה שבתוך הסוגריים:**
החלק הפנימי הוא מהצורה $A \implies B$, כאשר $A$ הוא "$0 < |x - a| < \delta$" ו-$B$ הוא "$|f(x) - L| < \varepsilon$".
נשתמש בכלל $\neg(A \implies B) \iff A \land (\neg B)$:
- $A$ נשאר כמו שהוא: $0 < |x - a| < \delta$.
- שלילת $|f(x) - L| < \varepsilon$ היא $|f(x) - L| \ge \varepsilon$ (שים לב: שלילת "קטן ממש" היא "גדול **או שווה**"!).

**תוצאה סופית (שלילת הגבול):**
$$\exists \varepsilon > 0\; \forall \delta > 0\; \exists x \in D,\; \big(0 < |x - a| < \delta \;\land\; |f(x) - L| \ge \varepsilon\big)$$
ובעברית: "קיים מרחק בעייתי $\varepsilon > 0$, שלא משנה כמה קרוב ל-$a$ ניקח סביבה $\delta$, תמיד נמצא בה נקודה $x$ שבה $f(x)$ עדיין רחוקה מ-$L$ בלפחות $\varepsilon$." $\blacksquare$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[2],"note":"הרצאה #02 של פרופ'' אביב צנזור — טענות פורמליות, אי-שוויונות ומעבר לשפה מדויקת"},{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[2],"note":"הרצאה #02 של פרופ'' דוד צילג — עבודה עם הגדרות אקסיומטיות והוכחות ראשונות"}]'::jsonb, 45, 'bridge') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('BRG-01-U3', 'BRG-01', 3, 'קבוצות, יחסים ופונקציות: חד-חד-ערכית, על והפיכה', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
בתיכון הכרת פונקציות בעיקר כנוסחאות כמו $y = x^2$ או $y = \sin x$. באוניברסיטה, פונקציה היא התאמה מדויקת בין שתי **קבוצות** (תחום וטווח). שלושה מושגים קצרים — **חד-חד-ערכית (חח"ע)**, **על** ו**הפיכה** — יופיעו אצלך גם בחדו"א 1ת'' וגם באלגברה לינארית 1מ1 (בהעתקות לינאריות ומטריצות הפיכות). בשיעור הזה נבין אותם מאפס עם ציור מילולי ברור.

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו בעברית | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| $\mathbb{Q}$ | "המספרים הרציונליים" | כל השברים $\frac{p}{q}$ של מספרים שלמים ($q \neq 0$) | $\frac{3}{4} \in \mathbb{Q}$, $5 = \frac{5}{1} \in \mathbb{Q}$, אך $\sqrt{2} \notin \mathbb{Q}$ |
| $A \subseteq B$ | "$A$ **מוכלת** ב-$B$" | כל איבר שנמצא בקבוצה $A$ נמצא גם ב-$B$ | $\mathbb{N} \subseteq \mathbb{Z} \subseteq \mathbb{Q} \subseteq \mathbb{R}$ |
| $A \cup B$ | "איחוד" (Union) | כל האיברים שנמצאים ב-$A$ **או** ב-$B$ (או בשתיהן) | $\{1,2\} \cup \{2,3\} = \{1,2,3\}$ |
| $A \cap B$ | "חיתוך" (Intersection) | רק האיברים שנמצאים **גם** ב-$A$ **וגם** ב-$B$ | $\{1,2\} \cap \{2,3\} = \{2\}$ |
| $A \setminus B$ | "$A$ פחות $B$" (הפרש) | האיברים שב-$A$ אבל **לא** ב-$B$ | $\mathbb{R} \setminus \{0\}$ = כל הממשיים חוץ מאפס |
| $f: A \to B$ | "פונקציה מ-$A$ ל-$B$" | כלל שמתאים לכל איבר ב**תחום** $A$ בדיוק איבר אחד ב**טווח** $B$ | $f: \mathbb{R} \to \mathbb{R},\; f(x) = x^2$ |

---

### 📖 הסבר מלא שלב-אחר-שלב (כמו מורה פרטי)

#### 1. ההבדל החשוב בין שייכות ($\in$) להכלה ($\subseteq$)
- **$x \in A$** משמש ל**איבר בודד** בתוך קבוצה: למשל $3 \in \{1, 2, 3\}$.
- **$A \subseteq B$** משמש ל**קבוצה בתוך קבוצה**: למשל $\{1, 3\} \subseteq \{1, 2, 3\}$.
- שימו לב: $3 \subseteq \{1,2,3\}$ היא טעות כתיב (3 הוא מספר, לא קבוצה), אבל $\{3\} \subseteq \{1,2,3\}$ נכון!

#### 2. מהי פונקציה חד-חד-ערכית (חח"ע)?
דמיין את הפונקציה כחצים שיוצאים מאנשים בקבוצה $A$ אל כיסאות בקבוצה $B$.
- **חד-חד-ערכית (חח"ע):** אסור ששני אנשים שונים ישבו על אותו כיסא! כלומר קלטים שונים תמיד נותנים פלטים שונים.
- **איך מוכיחים זאת במתמטיקה?** לוקחים שני קלטים $x_1, x_2 \in A$, מניחים שקיבלו אותו פלט $f(x_1) = f(x_2)$, ומוכיחים שבהכרח $x_1 = x_2$.
- **דוגמה למה שלא חח"ע:** $f(x) = x^2$ מעל $\mathbb{R}$ **אינה** חח"ע כי $f(2) = 4$ וגם $f(-2) = 4$ (שני קלטים שונים הגיעו ל-4).

#### 3. מהי פונקציה "על" (Surjective)?
- **על:** אין אף כיסא ריק בקבוצה $B$! כל איבר $y \in B$ מתקבל כפלט של לפחות איבר אחד $x \in A$:
$$\forall y \in B\; \exists x \in A,\; f(x) = y$$
- **דוגמה:** $f: \mathbb{R} \to \mathbb{R}$ עם $f(x) = x^2$ **אינה** על, כי אין שום מספר ממשי שריבועו הוא $-1$. אבל אם נצמצם את הטווח ל-$[0, \infty)$, אז $f: \mathbb{R} \to [0, \infty)$ כבר **כן** על!

#### 4. מתי פונקציה היא הפיכה ($f^{-1}$)?
פונקציה $f: A \to B$ היא **הפיכה** אם אפשר "להפוך את כל החצים" חזרה מ-$B$ ל-$A$ ולקבל פונקציה תקינה $f^{-1}: B \to A$.
- כדי שכל איבר ב-$B$ יוציא חץ חזרה — $f$ חייבת להיות **על**.
- כדי שאף איבר ב-$B$ לא יפצל את החץ חזרה לשני איברים שונים — $f$ חייבת להיות **חח"ע**.
- **מסקנה:** פונקציה הפיכה **אם ורק אם** היא **גם חח"ע וגם על**! ואז מתקיים $f^{-1}(f(x)) = x$ ו-$f(f^{-1}(y)) = y$.', '**שאלה:** נתונה הפונקציה $f: \mathbb{R} \setminus \{1\} \to \mathbb{R} \setminus \{2\}$ המוגדרת על ידי $f(x) = \frac{2x + 1}{x - 1}$.
הוכח ש-$f$ הפיכה, ומצא נוסחה מפורשת לפונקציה ההפוכה $f^{-1}(y)$.

**תוכנית הפעולה:** כדי להוכיח ש-$f$ הפיכה, עלינו לבדוק שני דברים: (1) שהיא **חח"ע**, ו-(2) שהיא **על** (וגם לוודא שה-$x$ שמצאנו באמת שייך לתחום, כלומר $x \neq 1$!).

**חלק 1 — הוכחה ש-$f$ חד-חד-ערכית (חח"ע):**
ניקח שני מספרים $x_1, x_2 \in \mathbb{R} \setminus \{1\}$ ונניח ש-$f(x_1) = f(x_2)$. המטרה: להגיע ל-$x_1 = x_2$.
$$\frac{2x_1 + 1}{x_1 - 1} = \frac{2x_2 + 1}{x_2 - 1}$$
כיוון ש-$x_1 \neq 1$ ו-$x_2 \neq 1$, המכנים שונים מאפס ומותר לכפול בהצלבה:
$$(2x_1 + 1)(x_2 - 1) = (2x_2 + 1)(x_1 - 1)$$
נפתח סוגריים בשני האגפים:
$$2x_1 x_2 - 2x_1 + x_2 - 1 = 2x_1 x_2 - 2x_2 + x_1 - 1$$
האיברים $2x_1 x_2$ ו-$-1$ מצטמצמים משני הצדדים! נאסוף $x_1$ בצד אחד ו-$x_2$ בצד השני:
$$3x_2 = 3x_1 \implies x_1 = x_2$$
קיבלנו ש-$f$ היא **חח"ע** ✓.

**חלק 2 — הוכחה ש-$f$ על ומציאת $f^{-1}(y)$:**
ניקח כל ערך מטרה $y \in \mathbb{R} \setminus \{2\}$ (כלומר $y \neq 2$). נרצה לבודד את $x$ מהמשוואה $y = \frac{2x+1}{x-1}$:
1. נכפול ב-$(x-1)$: $y(x - 1) = 2x + 1 \implies yx - y = 2x + 1$.
2. נעביר את כל מה שיש בו $x$ לאגף שמאל, ואת השאר לימין: $yx - 2x = y + 1$.
3. נוציא $x$ כגורם משותף: $x(y - 2) = y + 1$.
4. כיוון ש-$y \neq 2$, מותר לחלק ב-$(y - 2)$:
$$x = \frac{y + 1}{y - 2}$$

**שלב קריטי שסטודנטים שוכחים:** צריך לבדוק שה-$x$ שמצאנו באמת נמצא בתחום $\mathbb{R} \setminus \{1\}$ (כלומר $x \neq 1$)! נניח בשלילה ש-$\frac{y+1}{y-2} = 1$. אז $y + 1 = y - 2 \implies 1 = -2$, סתירה! לכן תמיד $x \neq 1$.

**מסקנה:** $f$ גם חח"ע וגם על, ולכן היא הפיכה והופכיתה היא $f^{-1}(y) = \frac{y + 1}{y - 2}$. $\blacksquare$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[5],"note":"הרצאה #05 של פרופ'' אביב צנזור — פונקציות, חד-חד-ערכיות, על ופונקציה הפוכה"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[5],"note":"תרגול #05 של חן מרמור — פתרון תרגילים בפונקציות חח\"ע, על והופכיות"}]'::jsonb, 45, 'bridge') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('BRG-01-U4', 'BRG-01', 4, 'שיטות הוכחה: ישירה, בשלילה, דוגמה נגדית ואינדוקציה מתמטית', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
בתיכון פגשת אולי אינדוקציה ברמת בסיס, אבל בטכניון כל תרגיל בית וכל מבחן דורשים לדעת **איך לבחור את כלי ההוכחה הנכון**. החדשות הטובות הן שרוב ההוכחות בסמסטר א'' נשענות על **ארבע תבניות פשוטות וקבועות** בלבד. ברגע שתכיר את ארבעתן, תדע מיד איך להתחיל כל שאלת הוכחה במקום לבהות בדף הריק.

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| המושג / הסימן | איך קוראים אותו | מה הוא אומר במילים פשוטות | מתי משתמשים בו |
| :---: | :--- | :--- | :--- |
| $\blacksquare$ או מש"ל | "מה שצריך להוכיח" | הסימן הרשמי לסיום הוכחה מלאה | בסוף כל הוכחה מוצלחת |
| הוכחה ישירה | — | מתחילים מהנתון ומתקדמים בצעדים אלגבריים עד למסקנה | כשיש דרך ישירה וברורה מהנתון לתוצאה |
| הוכחה בשלילה | — | מניחים שההפך נכון ומגיעים לאבסורד (כמו $1 = 0$) | להוכחת אי-רציונליות (כמו $\sqrt{2}$), יחידות, או כשקשה להוכיח ישירות |
| דוגמה נגדית | — | מספר אחד קונקרטי שמפיל טענת "לכל" | כשמבקשים **להפריך** טענה שקרית |
| אינדוקציה | — | שיטת הדומינו להוכחת טענה לכל המספרים הטבעיים $n = 1, 2, 3, \dots$ | כשמופיע $n \in \mathbb{N}$, סכומים $\sum$, או אי-שוויונות עם חזקה $n$ |

---

### 📖 הסבר מלא שלב-אחר-שלב (כמו מורה פרטי)

#### 1. הוכחה ישירה
יוצאים מההנחה $P$ ומשתמשים בחוקי אלגברה והגדרות כדי להגיע ל-$Q$. לדוגמה: "סכום שני מספרים זוגיים הוא זוגי" — כותבים $a = 2k, b = 2m$, מחברים $a + b = 2(k+m)$, ורואים מיד שהוא זוגי.

#### 2. הוכחה בשלילה (Proof by Contradiction)
רוצים להוכיח שטענה $Q$ נכונה? עושים "הפוך על הפוך": מניחים ש-$Q$ **שקרית** ($\neg Q$), משחקים לפי כללי המתמטיקה, ומגיעים לסתירה מוחלטת (למשל שמספר הוא גם זוגי וגם אי-זוגי, או ש-$0 > 1$). מכיוון שההנחה הובילה לאבסורד — ההנחה חייבת להיות שקרית, ולכן $Q$ **חייבת להיות אמת**!

#### 3. הפרכה באמצעות דוגמה נגדית
אם מישהו טוען: *"לכל מספר ממשי $x$, מתקיים $x^2 > x$"* — איך מפריכים את זה? לא צריך נאום ארוך! פשוט מציבים $x = \frac{1}{2}$: מצד אחד $x^2 = \frac{1}{4}$, מצד שני $x = \frac{1}{2}$, ו-$\frac{1}{4} < \frac{1}{2}$. דוגמה אחת הפילה טענת "לכל" שלמה!

#### 4. אינדוקציה מתמטית — עיקרון אבני הדומינו
דמיין שורה אינסופית של אבני דומינו ממוספרות $1, 2, 3, \dots$ איך תדע בוודאות ש**כל** האבנים ייפלו?
מספיק לבדוק שני דברים:
1. **בסיס האינדוקציה ($n = 1$):** דוחפים את אבן מספר 1 והיא נופלת.
2. **צעד האינדוקציה ($k \implies k+1$):** מוכיחים שאם אבן מספר $k$ כלשהי נפלה (**הנחת האינדוקציה**), אז היא בהכרח מפילה את האבן הבאה אחריה, מספר $k+1$.

ברגע ששני אלה נכונים: 1 מפילה את 2, 2 מפילה את 3, 3 מפילה את 4 — וכך עד אינסוף!
> **טיפ לאינדוקציה שלמה:** לפעמים כדי להפיל את אבן $k+1$ לא מספיק לדעת שאבן $k$ נפלה, אלא צריך להניח ש**כל** האבנים $1, 2, \dots, k$ נפלו. זה נקרא **אינדוקציה שלמה** והוא חוקי בדיוק באותה מידה.', '**שאלה (אי-שוויון ברנולי — משפט שימושי מאוד בחדו"א 1ת''): הוכח באינדוקציה שלכל מספר טבעי $n \in \mathbb{N}$ ולכל מספר ממשי $x > -1$, מתקיים:**
$$(1 + x)^n \ge 1 + nx$$

**למה דורשים בשאלה $x > -1$?**
כי אם $x > -1$, אז הביטוי $(1 + x)$ הוא **חיובי ממש** ($1 + x > 0$). נצטרך את זה בעוד רגע כשנכפול אי-שוויון ב-$(1+x)$ כדי שסימן האי-שוויון לא יתהפך!

**שלב 1 — בסיס האינדוקציה ($n = 1$):**
נציב $n = 1$ בשני אגפי האי-שוויון:
- אגף שמאל: $(1 + x)^1 = 1 + x$.
- אגף ימין: $1 + 1 \cdot x = 1 + x$.
כיוון ש-$1 + x \ge 1 + x$ (שוויון מתקיים!), אבן הדומינו הראשונה נפלה ✓.

**שלב 2 — הנחת האינדוקציה (ל-$n = k$):**
נניח שהטענה נכונה עבור מספר טבעי כלשהו $k \ge 1$, כלומר נניח ש:
$$(1 + x)^k \ge 1 + kx$$

**שלב 3 — צעד האינדוקציה (צריך להוכיח עבור $n = k + 1$):**
המטרה שלנו היא להגיע ל-$(1 + x)^{k+1} \ge 1 + (k+1)x$. נתחיל מאגף שמאל ונפרק את החזקה כדי שנוכל "להלביש" עליה את הנחת האינדוקציה:
$$(1 + x)^{k+1} = (1 + x)^k \cdot (1 + x)$$
כעת נחליף את $(1+x)^k$ בביטוי הקטן או שווה לו מהנחת האינדוקציה ($1 + kx$). מותר לכפול ב-$(1+x)$ בלי להפוך את האי-שוויון כי נתון $1 + x > 0$:
$$(1 + x)^k \cdot (1 + x) \ge (1 + kx)(1 + x)$$
נפתח סוגריים רגיל מהתיכון:
$$(1 + kx)(1 + x) = 1 + x + kx + kx^2 = 1 + (k + 1)x + kx^2$$
כעת נסתכל על התוספת $kx^2$: כיוון ש-$k \ge 1$ חיובי ו-$x^2 \ge 0$ (ריבוע של כל מספר ממשי אינו שלילי), מתקיים $kx^2 \ge 0$. לכן אם נוריד את $kx^2$, הביטוי רק קטן (או נשאר זהה):
$$1 + (k + 1)x + kx^2 \ge 1 + (k + 1)x$$

**מסקנה:** קיבלנו $(1 + x)^{k+1} \ge 1 + (k + 1)x$. לפי עקרון האינדוקציה המתמטית, האי-שוויון נכון לכל $n \in \mathbb{N}$. $\blacksquare$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[3],"note":"הרצאה #03 של פרופ'' אביב צנזור — טכניקות הוכחה, אינדוקציה וחסמים"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[1],"note":"תרגול #01 של חן מרמור — תרגול שיטות הוכחה ואינדוקציה מתמטית"}]'::jsonb, 50, 'bridge') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('BRG-02-U1', 'BRG-02', 1, 'אי-שוויונות, ערך מוחלט ואי-שוויון המשולש', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
בתיכון הכרת ערך מוחלט בעיקר כ"להוריד את המינוס" ($|-5| = 5$). בחדו"א 1ת'', ערך מוחלט הוא **המד-מרחק של ציר המספרים**: במקום לשאול "מה שווה ל-מה", שואלים "כמה $x$ קרוב ל-$a$?". שליטה בערך מוחלט ובאי-שוויון המשולש היא הסוד להבנת כל פרק הגבולות בלי להיתקע על אלגברה.

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו בעברית | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| $|x|$ | "הערך המוחלט של $x$" | המרחק של המספר $x$ מהאפס (תמיד $\ge 0$) | $|-7| = 7$, $|4| = 4$ |
| $|x - a|$ | "המרחק בין $x$ ל-$a$" | כמה רחוק $x$ מהנקודה $a$ על ציר המספרים | $|x - 3| < 2$ פירושו מרחק קטן מ-2 מ-3, כלומר $1 < x < 5$ |
| $(a, b)$ | "קטע פתוח מ-$a$ עד $b$" | כל המספרים בין $a$ ל-$b$, **לא כולל** הקצוות | $x \in (1, 5) \iff 1 < x < 5$ |
| $[a, b]$ | "קטע סגור מ-$a$ עד $b$" | כל המספרים בין $a$ ל-$b$, **כולל** הקצוות | $x \in [1, 5] \iff 1 \le x \le 5$ |

---

### 📖 הסבר מלא שלב-אחר-שלב (כמו מורה פרטי)

#### 1. ההגדרה המדויקת והמלכודת של השורש
$$|x| = \begin{cases} x, & x \ge 0 \\ -x, & x < 0 \end{cases}$$
> **המלכודת הכי נפוצה במבחני שנה א'':** מהו $\sqrt{x^2}$? **לא $x$!** אם $x = -3$, אז $\sqrt{(-3)^2} = \sqrt{9} = +3 = |-3|$. לכן תמיד $\sqrt{x^2} = |x|$.

#### 2. פירוק אי-שוויונות עם ערך מוחלט
עבור מספר חיובי $r > 0$:
- **קטן מ-$r$ ("בפנים"):** $|x - a| < r \iff a - r < x < a + r$.
- **גדול מ-$r$ ("בחוץ"):** $|x - a| > r \iff x > a + r \text{ או } x < a - r$.

#### 3. אי-שוויון המשולש (והגרסה ההפוכה שלו)
אם הולכים מ-$0$ ל-$a$ ואז ממשיכים עוד $b$, המרחק הסופי מהאפס אף פעם לא יכול להיות גדול מסכום אורכי שני הצעדים (אם הלכת קדימה ואז אחורה, המרחק אפילו קטן יותר!):
$$|a + b| \le |a| + |b|$$
למשל עבור $a = 5, b = -3$: $|5 + (-3)| = 2 \le |5| + |-3| = 8$.

וממנו נובע מיד גם **אי-שוויון המשולש ההפוך** (נותן חסם תחתון):
$$\big||a| - |b|\big| \le |a - b|$$', '**שאלה:** נתון שהמספר $x$ נמצא קרוב מאוד ל-$2$, כך ש-$|x - 2| < \frac{1}{2}$.
הוכח שמתקיים $|x^2 - 4| < \frac{9}{2}|x - 2|$.

**למה שאלה כזו חשובה?**
כשנרצה להוכיח בחדו"א ש-$\lim_{x \to 2} x^2 = 4$, נצטרך לחסום את $|x^2 - 4|$ בעזרת כפולה של $|x - 2|$. הנה איך עושים את זה בצורה מסודרת:

**שלב 1 — פירוק לגורמים כדי "לחלץ" את $|x - 2|$:**
נשתמש בנוסחת הפרש ריבועים מהתיכון $a^2 - b^2 = (a - b)(a + b)$ ובתכונה $|u \cdot v| = |u| \cdot |v|$:
$$|x^2 - 4| = |(x - 2)(x + 2)| = |x - 2| \cdot |x + 2|$$

**שלב 2 — מציאת חסם מספרי על הגורם ה"מיותר" $|x + 2|$:**
המטרה שלנו היא להחליף את $|x + 2|$ במספר קבוע. נשתמש בנתון $|x - 2| < \frac{1}{2}$:
1. נפתח את הערך המוחלט: $-\frac{1}{2} < x - 2 < \frac{1}{2}$.
2. נוסיף $2$ לכל האגפים כדי לבודד את $x$: $\frac{3}{2} < x < \frac{5}{2}$.
3. נוסיף עוד $2$ לכל האגפים כדי לבנות את $(x + 2)$: $\frac{7}{2} < x + 2 < \frac{9}{2}$.
4. כיוון ש-$x + 2$ חיובי וקטן מ-$\frac{9}{2}$, מתקיים $|x + 2| < \frac{9}{2}$.

**שלב 3 — חיבור החלקים:**
נציב את החסם שמצאנו לתוך השוויון משלב 1:
$$|x^2 - 4| = |x - 2| \cdot |x + 2| < |x - 2| \cdot \frac{9}{2} = \frac{9}{2}|x - 2|$$
שים לב איך טכניקה פשוטה של 3 שורות הופכת ביטוי ריבועי לביטוי לינארי נוח! $\blacksquare$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[2,3],"note":"הרצאות #02–#03 של פרופ'' אביב צנזור — ערך מוחלט, אי-שוויון המשולש ואי-שוויונות"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[1,2],"note":"תרגולים #01–#02 של חן מרמור — פתרון אי-שוויונות ושימוש בערך מוחלט"}]'::jsonb, 45, 'bridge') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('BRG-02-U2', 'BRG-02', 2, 'טריגונומטריה ברדיאנים, זהויות מפתח ופונקציות הפוכות (arcsin, arccos, arctan)', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
טריגונומטריה מ-5 יח"ל חוזרת בטכניון ב**כל ארבעת הקורסים**: בהצגה קוטבית של מספרים מרוכבים (אלגברה), בנגזרות ואינטגרלים (חדו"א) ובפירוק כוחות ותנועה מעגלית (פיזיקה). שני השינויים המרכזיים לעומת התיכון: עובדים **רק ברדיאנים**, ומשתמשים הרבה בפונקציות ההפוכות $\arcsin, \arccos, \arctan$ (שבמחשבון נקראו $\sin^{-1}, \cos^{-1}, \tan^{-1}$).

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| $\text{rad}$ (רדיאן) | רדיאן | יחידת זווית שבה חצי מעגל ($180^\circ$) שווה ל-$\pi$ | $90^\circ = \frac{\pi}{2}$, $60^\circ = \frac{\pi}{3}$, $45^\circ = \frac{\pi}{4}$, $30^\circ = \frac{\pi}{6}$ |
| $\arcsin(x)$ | "ארק-סינוס של $x$" | הזווית בין $-\frac{\pi}{2}$ ל-$\frac{\pi}{2}$ שהסינוס שלה הוא $x$ | $\arcsin(\tfrac{1}{2}) = \frac{\pi}{6}$ (כי $\sin(\tfrac{\pi}{6}) = \tfrac{1}{2}$) |
| $\arccos(x)$ | "ארק-קוסינוס של $x$" | הזווית בין $0$ ל-$\pi$ שהקוסינוס שלה הוא $x$ | $\arccos(0) = \frac{\pi}{2}$ |
| $\arctan(x)$ | "ארק-טנגנס של $x$" | הזווית בין $-\frac{\pi}{2}$ ל-$\frac{\pi}{2}$ שהטנגנס שלה הוא $x$ | $\arctan(1) = \frac{\pi}{4}$ |

---

### 📖 הסבר מלא שלב-אחר-שלב (כמו מורה פרטי)

#### 1. למה באוניברסיטה עובדים רק ברדיאנים?
הנוסחה הנקייה $(\sin x)'' = \cos x$ והגבול $\lim_{x\to 0}\frac{\sin x}{x} = 1$ נכונים **רק** כש-$x$ ברדיאנים (במעלות היה נדבק קבוע מכוער $\frac{\pi}{180}$ בכל נגזרת!).

#### 2. ארבע קבוצות הזהויות שצריך לשלוף מהשרוול
1. **פיתגורס:** $\sin^2 x + \cos^2 x = 1$, ואם מחלקים ב-$\cos^2 x$ מקבלים $1 + \tan^2 x = \frac{1}{\cos^2 x}$.
2. **סכום והפרש זוויות:**
$$\sin(\alpha \pm \beta) = \sin\alpha\cos\beta \pm \cos\alpha\sin\beta, \qquad \cos(\alpha \pm \beta) = \cos\alpha\cos\beta \mp \sin\alpha\sin\beta$$
3. **זווית כפולה:** $\sin(2x) = 2\sin x\cos x$, ו-$\cos(2x) = \cos^2 x - \sin^2 x = 2\cos^2 x - 1 = 1 - 2\sin^2 x$.
4. **הורדת מעלה (מציל חיים באינטגרלים!):** בידוד של $\cos^2 x$ ו-$\sin^2 x$ מהשורה הקודמת:
$$\cos^2 x = \frac{1 + \cos(2x)}{2}, \qquad \sin^2 x = \frac{1 - \cos(2x)}{2}$$

#### 3. למה לפונקציות ההפוכות יש טווח מצומצם?
זוכר מ-`BRG-01-U3` שפונקציה הפיכה רק אם היא **חח"ע**? $\sin x$ חוזרת על עצמה אינסוף פעמים, ולכן כדי להפוך אותה חייבים "לגזור" ממנה חתיכה אחת שבה היא עולה ברצף:
- $\arcsin: [-1, 1] \to \big[-\frac{\pi}{2}, \frac{\pi}{2}\big]$ (ברביעים 1 ו-4 — שם הקוסינוס תמיד $\ge 0$!).
- $\arccos: [-1, 1] \to [0, \pi]$ (ברביעים 1 ו-2 — שם הסינוס תמיד $\ge 0$!).
- $\arctan: \mathbb{R} \to \big(-\frac{\pi}{2}, \frac{\pi}{2}\big)$.', '**שאלה:** פשט את הביטויים $\cos(\arcsin x)$ (עבור $|x| \le 1$) ו-$\sin(2\arctan x)$ (עבור כל $x \in \mathbb{R}$) לביטויים אלגבריים פשוטים בלי פונקציות טריגונומטריות.

**הטריק המנצח לכל שאלה כזו:** תמיד נותנים שם של זווית (למשל $\theta$) לפונקציה ההפוכה, מציירים בראש משולש ישר-זווית, ובודקים את הסימן לפי הרביע!

**חלק 1 — חישוב $\cos(\arcsin x)$:**
1. נסמן $\theta = \arcsin x$. המשמעות של זה היא שני דברים יחד: $\sin\theta = x$ וגם הזווית נמצאת בטווח $\theta \in \big[-\frac{\pi}{2}, \frac{\pi}{2}\big]$.
2. מזהות פיתגורס: $\cos^2\theta = 1 - \sin^2\theta = 1 - x^2$, לכן $\cos\theta = \pm\sqrt{1 - x^2}$.
3. **איך בוחרים בין פלוס למינוס?** כיוון ש-$\theta \in \big[-\frac{\pi}{2}, \frac{\pi}{2}\big]$ (רביע ראשון או רביעי), ערך הקוסינוס הוא תמיד **אי-שלילי** ($\cos\theta \ge 0$)! לכן בוחרים את הפלוס:
$$\cos(\arcsin x) = \sqrt{1 - x^2}$$

**חלק 2 — חישוב $\sin(2\arctan x)$:**
1. נסמן $\alpha = \arctan x$. כלומר $\tan\alpha = x = \frac{x}{1}$ וגם $\alpha \in \big(-\frac{\pi}{2}, \frac{\pi}{2}\big)$ (שוב, $\cos\alpha > 0$!).
2. נשתמש בזהות $1 + \tan^2\alpha = \frac{1}{\cos^2\alpha}$ כדי למצוא את $\cos\alpha$:
$$\cos^2\alpha = \frac{1}{1 + x^2} \implies \cos\alpha = \frac{1}{\sqrt{1 + x^2}}$$
3. מכיוון ש-$\sin\alpha = \tan\alpha \cdot \cos\alpha$, נקבל $\sin\alpha = \frac{x}{\sqrt{1 + x^2}}$.
4. כעת נציב בזהות הזווית הכפולה $\sin(2\alpha) = 2\sin\alpha\cos\alpha$:
$$\sin(2\arctan x) = 2 \cdot \frac{x}{\sqrt{1 + x^2}} \cdot \frac{1}{\sqrt{1 + x^2}} = \frac{2x}{1 + x^2} \quad \blacksquare$$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[4,5],"note":"הרצאות #04–#05 של פרופ'' אביב צנזור — פונקציות אלמנטריות והגדרת פונקציות הפוכות"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[2],"note":"תרגול #02 של חן מרמור — עבודה עם פונקציות ואי-שוויונות יסוד"}]'::jsonb, 50, 'bridge') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('BRG-02-U3', 'BRG-02', 3, 'אקספוננט ($e^x$), לוגריתם טבעי ($\ln x$) ופונקציות היפרבוליות', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
פונקציית האקספוננט $e^x$ והלוגריתם הטבעי $\ln x$ נמצאות בכל מקום בהנדסת חשמל: בטעינה ופריקה של קבלים, בדעיכה של אותות, בחישוב סיבוכיות זמן ריצה ב-C ($O(n \log n)$), ובחדו"א. בנוסף נכיר כאן שתי "אחיות" חדשות שלא לומדים בתיכון — $\sinh x$ ו-$\cosh x$ — שהן בסך הכול קיצור כתיבה לשילוב של $e^x$ ו-$e^{-x}$.

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| $e$ | מספר אוילר ($\approx 2.718$) | בסיס החזקה "הטבעי" — הפונקציה $e^x$ שווה לנגזרת של עצמה! | $e^0 = 1$, $e^1 \approx 2.718$ |
| $\ln x$ | "לאן של $x$" ($\log_e x$) | הפונקציה ההפוכה ל-$e^x$: "באיזו חזקה צריך להעלות את $e$ כדי לקבל $x$?" | $\ln 1 = 0$, $\ln e = 1$, מוגדר **רק** ל-$x > 0$ |
| $\sinh x$ | "סינוס היפרבולי" | קיצור ל-$\frac{e^x - e^{-x}}{2}$ (פונקציה אי-זוגית) | $\sinh 0 = 0$ |
| $\cosh x$ | "קוסינוס היפרבולי" | קיצור ל-$\frac{e^x + e^{-x}}{2}$ (פונקציה זוגית, תמיד $\ge 1$) | $\cosh 0 = 1$ |

---

### 📖 הסבר מלא שלב-אחר-שלב (כמו מורה פרטי)

#### 1. כללי הברזל של $e^x$ ו-$\ln x$
- **ביטול הדדי:** $e^{\ln x} = x$ (לכל $x > 0$) ו-$\ln(e^y) = y$ (לכל $y \in \mathbb{R}$).
- **לוגריתם הופך כפל לחיבור וחזקה לכפל:**
$$\ln(ab) = \ln a + \ln b, \qquad \ln\left(\frac{a}{b}\right) = \ln a - \ln b, \qquad \ln(a^p) = p\ln a$$
- **מעבר בסיס (טריק חובה בנגזרות ובמדמ"ח!):** כל חזקה עם בסיס חיובי $a > 0$ אפשר לכתוב בעזרת $e$ ו-$\ln$:
$$a^x = e^{x\ln a}, \qquad \log_a x = \frac{\ln x}{\ln a}$$
למה זה מדהים? כי ברגע שאתה יודע לגזור $e^u$, אתה יודע אוטומטית לגזור גם $2^x$ ואפילו $x^x = e^{x\ln x}$!

#### 2. הזהות ההיפרבולית (התאומה של פיתגורס)
אם מעלים בריבוע ומחסרים (שים לב: **מינוס** ולא פלוס!), מקבלים:
$$\cosh^2 x - \sinh^2 x = 1$$
וגם הנגזרות שלהן הכי נוחות בעולם (בלי מינוסים!): $(\sinh x)'' = \cosh x$ ו-$(\cosh x)'' = \sinh x$.', '**שאלה:**
א. פתור את המשוואה $e^{2x} - 5e^x + 6 = 0$.
ב. פשט את הביטוי $x^{\log_2 8} \cdot 2^{\log_2(x+1)}$ עבור $x > 0$.

**פתרון חלק א'' — זיהוי משוואה ריבועית מוסווית:**
1. נשים לב שלפי חוקי חזקות, $e^{2x} = (e^x)^2$. לכן נסמן משתנה עזר $t = e^x$.
2. **בדיקת תחום חשובה:** לכל $x$ ממשי, $e^x$ תמיד **חיובי ממש**, לכן $t > 0$.
3. נציב $t$ במשוואה ונקבל משוואה ריבועית רגילה מהתיכון:
$$t^2 - 5t + 6 = 0 \implies (t - 2)(t - 3) = 0$$
4. קיבלנו שני פתרונות חיוביים (שניהם תקינים!): $t = 2$ או $t = 3$.
5. נחזור למשתנה $x$ ע"י הפעלת $\ln$ על שני האגפים (כי $\ln(e^x) = x$):
$$e^x = 2 \implies x = \ln 2, \qquad e^x = 3 \implies x = \ln 3$$

**פתרון חלק ב'' — פישוט לוגריתמים בשני צעדים:**
1. מהו $\log_2 8$? השאלה היא "באיזו חזקה מעלים את $2$ כדי לקבל $8$?" התשובה היא $3$ (כי $2^3 = 8$). לכן $x^{\log_2 8} = x^3$.
2. מהו $2^{\log_2(x+1)}$? מכיוון שהעלאה בחזקת $2$ ו-$\log_2$ הן פונקציות הפוכות שמבטלות זו את זו (ו-$x+1 > 0$ כי $x > 0$), מקבלים פשוט $x + 1$.
3. נכפול את שתי התוצאות:
$$x^3 \cdot (x + 1) = x^4 + x^3 \quad \blacksquare$$', '[{"source":"censor","instructor":"פרופ'' אביב צנזור","playlist_id":"PLF11B3F0849F4A503","playlist_url":"https://www.youtube.com/playlist?list=PLF11B3F0849F4A503","items":[4],"note":"הרצאה #04 של פרופ'' אביב צנזור — פונקציות אלמנטריות, מונוטוניות וחסמים"},{"source":"marmor","instructor":"חן מרמור","playlist_id":"PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","playlist_url":"https://www.youtube.com/playlist?list=PLW3u28VuDAHKC7ZzVOCx05m5S-s7vmuAl","items":[2],"note":"תרגול #02 של חן מרמור — מניפולציות אלגבריות ופונקציות יסוד"}]'::jsonb, 40, 'bridge') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('BRG-03-U1', 'BRG-03', 1, 'וקטורים ב-2D ו-3D, מכפלה סקלרית ומכפלה וקטורית', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
בפיזיקה בתיכון עבדת בעיקר עם חצים על דף דו-ממדי ($x$ ו-$y$) ופירוק בעזרת $\sin\theta$ ו-$\cos\theta$. בטכניון (פיזיקה 1מ'') עוברים מיד לשלושה ממדים ($x, y, z$) ומוסיפים שני כלים חדשים שמחברים פיזיקה ואלגברה: **מכפלה סקלרית** (שנותנת מספר, למשל עבודה ואנרגיה) ו**מכפלה וקטורית** (שנותנת וקטור ניצב, למשל מומנט כוח ותנע זוויתי).

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| $\hat{i}, \hat{j}, \hat{k}$ | "איי-כובע, ג''יי-כובע, קיי-כובע" | וקטורי יחידה (באורך 1) בכיוון ציר $x$, ציר $y$ וציר $z$ | $\vec{A} = 3\hat{i} - 2\hat{j} + 5\hat{k}$ הוא פשוט $(3, -2, 5)$ |
| $|\vec{A}|$ | "הגודל (אורך) של $\vec{A}$" | משפט פיתגורס בתלת-ממד: $\sqrt{A_x^2 + A_y^2 + A_z^2}$ | עבור $(3,4,0)$: $|\vec{A}| = \sqrt{9+16} = 5$ |
| $\vec{A} \cdot \vec{B}$ | "מכפלה סקלרית" (Dot Product) | מכפלה של שני וקטורים שנותנת **מספר אחד (סקלר)** | עבודה: $W = \vec{F} \cdot \Delta\vec{r}$ |
| $\vec{A} \times \vec{B}$ | "מכפלה וקטורית" (Cross Product) | מכפלה של שני וקטורים שנותנת **וקטור חדש** שניצב לשניהם | מומנט כוח: $\vec{\tau} = \vec{r} \times \vec{F}$ |

---

### 📖 הסבר מלא שלב-אחר-שלב (כמו מורה פרטי)

#### 1. מכפלה סקלרית ($\vec{A} \cdot \vec{B}$)
יש לה שתי נוסחאות שוות (גאומטרית ואלגברית):
$$\vec{A} \cdot \vec{B} = |\vec{A}||\vec{B}|\cos\theta = A_x B_x + A_y B_y + A_z B_z$$
- **מבחן ניצבות מהיר:** שני וקטורים (שונים מאפס) ניצבים זה לזה **אם ורק אם** $\vec{A} \cdot \vec{B} = 0$ (כי $\cos 90^\circ = 0$!).

#### 2. מכפלה וקטורית ($\vec{A} \times \vec{B}$)
- **גודל:** $|\vec{A} \times \vec{B}| = |\vec{A}||\vec{B}|\sin\theta$ (זהו שטח המקבילית ששני הוקטורים פורשים!). אם הוקטורים מקבילים ($\theta = 0^\circ$), המכפלה היא $\vec{0}$.
- **כיוון:** ניצב לשני הוקטורים לפי **כלל יד ימין** (אצבעות מ-$\vec{A}$ אל $\vec{B}$ ← האגודל מצביע על כיוון $\vec{A} \times \vec{B}$).
- **הסדר משנה סימן!** $\vec{B} \times \vec{A} = -(\vec{A} \times \vec{B})$.
- **נוסחת החישוב ברכיבים (דטרמיננטה 3×3):**
$$\vec{A} \times \vec{B} = \begin{vmatrix} \hat{i} & \hat{j} & \hat{k} \\ A_x & A_y & A_z \\ B_x & B_y & B_z \end{vmatrix} = (A_y B_z - A_z B_y)\hat{i} - (A_x B_z - A_z B_x)\hat{j} + (A_x B_y - A_y B_x)\hat{k}$$
> **טיפ חישובי:** שים לב תמיד ל**מינוס** לפני רכיב $\hat{j}$! זהו המקום היחיד שבו טועים בחישוב מכפלה וקטורית.', '**שאלה:** כוח $\vec{F} = (0, 3, 4)\text{ N}$ פועל על מוט בנקודה $\vec{r} = (2, -1, 0)\text{ m}$.
חשב את וקטור מומנט הכוח $\vec{\tau} = \vec{r} \times \vec{F}$, ובדוק באמצעות מכפלה סקלרית שהוא אכן ניצב ל-$\vec{r}$.

**שלב 1 — כתיבת הטבלה (הדטרמיננטה) לפי הסדר $\vec{r}$ למעלה ו-$\vec{F}$ למטה:**
$$\vec{\tau} = \begin{vmatrix} \hat{i} & \hat{j} & \hat{k} \\ 2 & -1 & 0 \\ 0 & 3 & 4 \end{vmatrix}$$

**שלב 2 — חישוב כל רכיב בנפרד (מכסים את העמודה שלו ועושים "הצלבה"):**
- **רכיב $\hat{i}$:** מכסים את עמודה 1. נשארו $(-1, 0)$ ו-$(3, 4)$ ← $(-1)\cdot 4 - 0 \cdot 3 = -4$.
- **רכיב $\hat{j}$ (זכור את המינוס החיצוני!):** מכסים את עמודה 2. נשארו $(2, 0)$ ו-$(0, 4)$ ← $-(2 \cdot 4 - 0 \cdot 0) = -8$.
- **רכיב $\hat{k}$:** מכסים את עמודה 3. נשארו $(2, -1)$ ו-$(0, 3)$ ← $2 \cdot 3 - (-1)\cdot 0 = +6$.

לכן וקטור המומנט הוא:
$$\vec{\tau} = (-4, -8, 6)\text{ N}\cdot\text{m}$$

**שלב 3 — בדיקת שפיות (ניצבות ל-$\vec{r}$):**
נחשב את המכפלה הסקלרית $\vec{\tau} \cdot \vec{r}$ (כופלים רכיב ברכיב ומחברים):
$$\vec{\tau} \cdot \vec{r} = (-4)(2) + (-8)(-1) + (6)(0) = -8 + 8 + 0 = 0$$
קיבלנו $0$ — המומנט אכן ניצב ל-$\vec{r}$ (בדיקה מצוינת שתופסת טעויות סימן במבחן!). $\blacksquare$', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[1,2],"note":"הרצאות #01–#02 של פרופ'' שלמה דדו — מבוא לוקטורים, פירוק לרכיבים ומכפלות"},{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[1,2,38],"note":"השלמה מעולה של פרופ'' מריו ליביו — וקטורים (#01–#02) ומכפלה וקטורית (#38)"}]'::jsonb, 50, 'bridge') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('BRG-03-U2', 'BRG-03', 2, 'גזירה ואינטגרציה טכנית של מיקום, מהירות ותאוצה תלויי-זמן', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
בתיכון רוב בעיות התנועה היו עם **תאוצה קבועה** ($x = x_0 + v_0 t + \frac{1}{2}at^2$). בטכניון התאוצה משתנה בזמן — למשל $a(t) = 6t - 2$ — ופיזיקה 1מ'' מתחילה להשתמש בנגזרות ואינטגרלים עוד לפני שתגיע אליהם בחדו"א! בשיעור הקצר הזה ננעל בדיוק את כלי הגזירה והאינטגרציה הטכניים שצריך כדי לטוס בפיזיקה מהיום הראשון.

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| $\dot{x}$ (נקודה מעל) | "איקס-דוט" | סימון ניוטון ל**נגזרת לפי הזמן** $\frac{dx}{dt}$ (= מהירות $v_x$) | אם $x(t) = 5t^2$, אז $\dot{x}(t) = 10t$ |
| $\ddot{x}$ (שתי נקודות) | "איקס-דאבל-דוט" | **נגזרת שנייה לפי הזמן** $\frac{d^2 x}{dt^2}$ (= תאוצה $a_x$) | אם $x(t) = 5t^2$, אז $\ddot{x}(t) = 10$ |
| $\vec{r}(t)$ | "וקטור המיקום בזמן $t$" | $(x(t), y(t), z(t))$ — שלוש פונקציות של זמן יחד | $\vec{r}(t) = t^2\hat{i} + 3t\hat{j}$ |
| $\int_{t_0}^{t} a(\tau)\,d\tau$ | "אינטגרל מ-$t_0$ עד $t$" | השינוי המצטבר (השטח מתחת לגרף התאוצה) מרגע ההתחלה $t_0$ עד הרגע $t$ | $\Delta v = \int_0^t a(\tau)\,d\tau$ |

---

### 📖 הסבר מלא שלב-אחר-שלב (כמו מורה פרטי)

#### 1. איך גוזרים וקטור $\vec{r}(t)$?
במערכת צירים רגילה (קרטזית, שבה $\hat{i}, \hat{j}, \hat{k}$ קבועים ולא זזים), פשוט גוזרים כל רכיב בנפרד:
$$\vec{v}(t) = \dot{\vec{r}}(t) = \dot{x}(t)\hat{i} + \dot{y}(t)\hat{j} + \dot{z}(t)\hat{k}, \qquad \vec{a}(t) = \ddot{\vec{r}}(t) = \ddot{x}(t)\hat{i} + \ddot{y}(t)\hat{j} + \ddot{z}(t)\hat{k}$$

#### 2. איך חוזרים אחורה (מתאוצה למהירות ולמיקום)?
במקום להשתמש בקבוע אינטגרציה $+C$ ואז להציב $t=0$, בפיזיקה הרבה יותר נקי להשתמש ב**אינטגרל מסוים** מרגע ההתחלה $t_0$:
$$v(t) = v(t_0) + \int_{t_0}^{t} a(\tau)\,d\tau, \qquad x(t) = x(t_0) + \int_{t_0}^{t} v(\tau)\,d\tau$$
(משתמשים באות $\tau$ — "טאו" — בתוך האינטגרל רק כדי לא לכתוב את אותה אות $t$ גם בגבול העליון וגם בפנים.)

#### 3. כלל המכפלה לוקטורים
עובד בדיוק כמו נגזרת מכפלה מהתיכון $(fg)'' = f''g + fg''$:
$$\frac{d}{dt}(\vec{A} \cdot \vec{B}) = \dot{\vec{A}} \cdot \vec{B} + \vec{A} \cdot \dot{\vec{B}}, \qquad \frac{d}{dt}(\vec{A} \times \vec{B}) = \dot{\vec{A}} \times \vec{B} + \vec{A} \times \dot{\vec{B}}$$
(במכפלה וקטורית שומרים על הסדר $\vec{A}$ משמאל ו-$\vec{B}$ מימין!)', '**שאלה:** חלקיק נע על ציר $x$ בתאוצה משתנה $a(t) = 6t - 2\;\text{m/s}^2$.
ידוע שברגע $t = 0$ מהירותו היא $v(0) = 3\;\text{m/s}$ ומיקומו $x(0) = 1\;\text{m}$. מצא את $v(t)$ ואת $x(t)$ לכל זמן $t$.

**למה אסור להשתמש בנוסחת התיכון $x = x_0 + v_0 t + \frac{1}{2}at^2$?**
כי התאוצה $a(t) = 6t - 2$ תלויה ב-$t$ (לא קבועה!). לכן נעבור מתאוצה למהירות ולמיקום בעזרת אינטגרציה.

**שלב 1 — מציאת המהירות $v(t)$ מאינטגרציה של התאוצה:**
נזכור את כלל האינטגרל של חזקה מהתיכון: $\int \tau^n\,d\tau = \frac{\tau^{n+1}}{n+1}$.
$$v(t) = v(0) + \int_0^t (6\tau - 2)\,d\tau = 3 + \Big[3\tau^2 - 2\tau\Big]_0^t = 3 + 3t^2 - 2t$$
*בדיקה מהירה:* נגזור את $v(t) = 3t^2 - 2t + 3$ ← מקבלים $6t - 2 = a(t)$, וב-$t=0$ מקבלים $3$ ✓!

**שלב 2 — מציאת המיקום $x(t)$ מאינטגרציה של המהירות:**
$$x(t) = x(0) + \int_0^t (3\tau^2 - 2\tau + 3)\,d\tau = 1 + \Big[\tau^3 - \tau^2 + 3\tau\Big]_0^t = t^3 - t^2 + 3t + 1$$
*בדיקה מהירה:* נגזור את $x(t)$ ← מקבלים $3t^2 - 2t + 3 = v(t)$, וב-$t=0$ מקבלים $x(0) = 1$ ✓! $\blacksquare$', '[{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[30],"note":"הרצאה #30 של פרופ'' מריו ליביו — אתנחתא מתמטית: נגזרות ואינטגרלים בקינמטיקה"},{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[3],"note":"הרצאה #03 של פרופ'' שלמה דדו — שימוש בנגזרות וקטוריות בפיזיקה 1מ''"}]'::jsonb, 45, 'bridge') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('BRG-03-U3', 'BRG-03', 3, 'קואורדינטות פולריות (קוטביות) וגזירת וקטורי יחידה מסתובבים', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
כשחלקיק נע במסלול מעגלי, על מוט מסתובב או מסביב לכוכב, שימוש בצירים קבועים $(x, y)$ הופך את המשוואות לסיוט. במקום זה עוברים ל**קואורדינטות פולריות (קוטביות)** $(r, \theta)$: המרחק מהראשית והזווית! הרעיון המבריק כאן (שלא נלמד בתיכון) הוא שוקטורי הכיוון $\hat{r}$ ו-$\hat{\theta}$ **מסתובבים יחד עם החלקיק**, ולכן יש להם נגזרת שאינה אפס!

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| $r, \theta$ | "אר ותטא" | $r =$ מרחק מהראשית, $\theta =$ זווית מציר $x$ החיובי (ברדיאנים) | נקודה $(0, 5)$ היא $r = 5, \theta = \frac{\pi}{2}$ |
| $\hat{r}$ | "אר-כובע" (רדיאלי) | וקטור באורך 1 המצביע **החוצה** מהראשית דרך החלקיק | $\hat{r} = \cos\theta\,\hat{i} + \sin\theta\,\hat{j}$ |
| $\hat{\theta}$ | "תטא-כובע" (משיקי) | וקטור באורך 1 הניצב ל-$\hat{r}$ בכיוון **הגדלת הזווית** (נגד השעון) | $\hat{\theta} = -\sin\theta\,\hat{i} + \cos\theta\,\hat{j}$ |
| $\dot{\theta}$ (או $\omega$) | "מהירות זוויתית" | קצב שינוי הזווית ברדיאנים לשנייה | סיבוב קבוע: $\dot{\theta} = \omega, \ddot{\theta} = 0$ |

---

### 📖 הסבר מלא שלב-אחר-שלב (כמו מורה פרטי)

#### 1. גזירת וקטורי היחידה (כלל השרשרת מהתיכון!)
בואו נגזור את $\hat{r} = \cos\theta(t)\,\hat{i} + \sin\theta(t)\,\hat{j}$ לפי הזמן $t$. נזכור ש-$\frac{d}{dt}(\cos\theta) = -\sin\theta \cdot \dot{\theta}$:
$$\dot{\hat{r}} = (-\sin\theta\,\hat{i} + \cos\theta\,\hat{j})\dot{\theta} = \dot{\theta}\,\hat{\theta}$$
ובאותה דרך בדיוק עבור $\hat{\theta}$:
$$\dot{\hat{\theta}} = (-\cos\theta\,\hat{i} - \sin\theta\,\hat{j})\dot{\theta} = -\dot{\theta}\,\hat{r}$$
> **דרך קלה לזכור:** גזירה של $\hat{r}$ או $\hat{\theta}$ לפי הזמן פשוט "מסובבת" את הוקטור ב-$90^\circ$ נגד השעון וכופלת ב-$\dot{\theta}$!

#### 2. נוסחאות המהירות והתאוצה הפולריות (מופיעות בדף הנוסחאות של פיזיקה 1מ''!)
וקטור המיקום הוא פשוט $\vec{r} = r\hat{r}$. נגזור אותו לפי כלל המכפלה:
$$\vec{v} = \dot{r}\hat{r} + r\dot{\hat{r}} = \dot{r}\hat{r} + r\dot{\theta}\hat{\theta}$$
נגזור עוד פעם ונקבץ את האיברים של $\hat{r}$ ושל $\hat{\theta}$:
$$\vec{a} = (\ddot{r} - r\dot{\theta}^2)\hat{r} + (r\ddot{\theta} + 2\dot{r}\dot{\theta})\hat{\theta}$$
- שים לב! בתנועה מעגלית קבועה מהתיכון ($r = R$ קבוע, $\dot{r} = \ddot{r} = 0$, $\dot{\theta} = \omega$ קבוע) הנוסחה מצטמצמת ל-$\vec{a} = -R\omega^2\hat{r}$ — בדיוק התאוצה הצנטריפטלית פנימה שאתה כבר מכיר!', '**שאלה:** מוט ישר מסתובב במישור במהירות זוויתית קבועה $\dot{\theta} = \omega$. על המוט מושחל חרוז שמתרחק מהציר בקצב קבוע כך שמרחקו הוא $r(t) = v_0 t$. מצא את וקטורי המהירות $\vec{v}(t)$ והתאוצה $\vec{a}(t)$.

**שלב 1 — הכנת 4 הנגזרות של $r$ ושל $\theta$ (הדרך הכי נקייה למנוע טעויות!):**
- נתון $r(t) = v_0 t$ ← נגזרת ראשונה $\dot{r} = v_0$ (קבוע) ← נגזרת שנייה $\ddot{r} = 0$.
- נתון $\dot{\theta} = \omega$ (קבוע) ← נגזרת שנייה $\ddot{\theta} = 0$.

**שלב 2 — הצבה בנוסחת המהירות:**
$$\vec{v}(t) = \dot{r}\hat{r} + r\dot{\theta}\hat{\theta} = v_0\hat{r} + (v_0 t\,\omega)\hat{\theta}$$
*משמעות פיזיקלית:* החרוז גם מתרחק החוצה לאורך המוט במהירות $v_0$, וגם נסחף הצידה במהירות משיקית $v_0\omega t$ שגדלה ככל שהוא מתרחק מהמרכז.

**שלב 3 — הצבה בנוסחת התאוצה:**
$$\vec{a}(t) = (\ddot{r} - r\dot{\theta}^2)\hat{r} + (r\ddot{\theta} + 2\dot{r}\dot{\theta})\hat{\theta}$$
נציב $\ddot{r} = 0$ ו-$\ddot{\theta} = 0$:
$$\vec{a}(t) = (-v_0 t\,\omega^2)\hat{r} + (2v_0\omega)\hat{\theta}$$
האיבר הראשון הוא התאוצה הצנטריפטלית פנימה, והאיבר השני $2v_0\omega\hat{\theta}$ הוא **תאוצת קוריוליס** (המוט חייב לדחוף את החרוז הצידה כדי לשמור על מהירות זוויתית קבועה בזמן שהוא מתרחק!). $\blacksquare$', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[5],"note":"הרצאה #05 של פרופ'' שלמה דדו — קואורדינטות קוטביות (פיזיקה 1מ'')"},{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[21,22],"note":"השלמת רקע של פרופ'' מריו ליביו — תנועה מעגלית ותאוצה רדיאלית (#21–#22)"}]'::jsonb, 45, 'bridge') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('BRG-03-U4', 'BRG-03', 4, 'אינטגרל קווי בסיסי ומבוא טכני למשוואות דיפרנציאליות פשוטות (מד"ר)', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
כשחוק שני של ניוטון ($F = ma$) פוגש כוח שאינו קבוע — כמו התנגדות אוויר $F = -bv$ או קפיץ $F = -kx$ — מקבלים **משוואה דיפרנציאלית (מד"ר)**: משוואה שבה הנעלם הוא לא מספר, אלא **פונקציה** שלמה (כמו $v(t)$ או $x(t)$) יחד עם הנגזרת שלה! בשיעור הזה נלמד שתי שיטות פשוטות שמכסות 90% מהמשוואות בפיזיקה 1מ''.

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| מד"ר | משוואה דיפרנציאלית רגילה | משוואה הקושרת פונקציה (כמו $v(t)$) לנגזרת שלה ($\frac{dv}{dt}$) | $m\frac{dv}{dt} = -bv$ |
| $d\vec{r}$ | "העתק אינפיניטסימלי" | צעד זעיר לאורך המסלול: $d\vec{r} = \vec{v}(t)\,dt$ | $dW = \vec{F} \cdot d\vec{r}$ (עבודה בצעד קטנטן) |
| $\int_A^B \vec{F} \cdot d\vec{r}$ | "אינטגרל קווי" | סכום כל העבודות הקטנטנות של הכוח לאורך המסלול מ-$A$ ל-$B$ | אם הכוח קבוע בקו ישר: פשוט $\vec{F} \cdot \Delta\vec{r}$ |
| $\omega_0$ | "תדירות עצמית" | הקצב הטבעי שבו קפיץ מתנדנד: $\omega_0 = \sqrt{\frac{k}{m}}$ | $x(t) = A\cos(\omega_0 t + \varphi)$ |

---

### 📖 הסבר מלא שלב-אחר-שלב (כמו מורה פרטי)

#### 1. הפרדת משתנים (השיטה השימושית ביותר בפיזיקה 1מ''!)
כשיש לנו משוואה מהצורה $\frac{dv}{dt} = f(v) \cdot g(t)$, פשוט מעבירים את כל מה שתלוי ב-$v$ (כולל $dv$) לצד שמאל, ואת כל מה שתלוי ב-$t$ (כולל $dt$) לצד ימין, ועושים אינטגרל לשני הצדדים:
$$\int_{v_0}^{v} \frac{dv''}{f(v'')} = \int_{t_0}^{t} g(t'')\,dt''$$

#### 2. הטריק לכוח תלוי מיקום $F(x)$
אם הכוח תלוי במיקום $x$ ולא בזמן $t$, משתמשים בכלל השרשרת כדי להעלים את $t$:
$$a = \frac{dv}{dt} = \frac{dv}{dx}\cdot\frac{dx}{dt} = v\frac{dv}{dx}$$
ואז מפרידים משתנים: $m v\,dv = F(x)\,dx$, ואינטגרציה נותנת מיד את **משפט עבודה-אנרגיה**: $\frac{1}{2}mv^2 - \frac{1}{2}mv_0^2 = \int_{x_0}^{x} F(x'')\,dx''$!

#### 3. משוואת המתנד ההרמוני (הקפיץ)
מחוק הוק $m\ddot{x} = -kx$ מקבלים $\ddot{x} + \omega_0^2 x = 0$ (כאשר $\omega_0 = \sqrt{k/m}$). זו משוואה ששואלת: "איזו פונקציה כשגוזרים אותה פעמיים מקבלים מינוס קבוע כפול עצמה?" התשובה: סינוס וקוסינוס!
$$x(t) = A\cos(\omega_0 t + \varphi)$$', '**שאלה:** סירה שמסתה $m$ מכבה מנוע ברגע $t = 0$ במהירות התחלתית $v_0 > 0$. המים מפעילים עליה כוח התנגדות (גרר) שמתכונתי למהירות: $F = -bv$ (כאשר $b > 0$ קבוע). מצא את המהירות $v(t)$ כפונקציה של הזמן.

**שלב 1 — כתיבת החוק השני של ניוטון כמד"ר:**
$$m a = F \implies m\frac{dv}{dt} = -bv$$

**שלב 2 — הפרדת משתנים (כל ה-$v$ שמאלה, כל ה-$t$ ימינה):**
נחלק ב-$m$ וב-$v$, ונכפול ב-$dt$:
$$\frac{dv}{v} = -\frac{b}{m}\,dt$$

**שלב 3 — אינטגרציה של שני האגפים מהמצב ההתחלתי $(t=0, v=v_0)$ עד מצב כללי $(t, v)$:**
נזכור ש-$\int \frac{1}{v}\,dv = \ln|v|$ (וכאן $v > 0$):
$$\int_{v_0}^{v} \frac{dv''}{v''} = \int_{0}^{t} \left(-\frac{b}{m}\right)dt''$$
$$\ln v - \ln v_0 = -\frac{b}{m}t$$

**שלב 4 — בידוד $v(t)$ בעזרת כללי הלוגריתם והאקספוננט (מ-`BRG-02-U3`!):**
1. נאחד את הפרש הלוגריתמים: $\ln\left(\frac{v}{v_0}\right) = -\frac{b}{m}t$.
2. נעלה את $e$ בחזקת שני האגפים כדי לבטל את ה-$\ln$:
$$\frac{v(t)}{v_0} = e^{-\frac{b}{m}t} \implies v(t) = v_0 e^{-\frac{b}{m}t}$$
*בדיקה פיזיקלית:* ב-$t = 0$ מקבלים $v(0) = v_0 e^0 = v_0$, וככל ש-$t \to \infty$ המהירות דועכת בהדרגה לאפס! $\blacksquare$', '[{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[30],"note":"הרצאה #30 של פרופ'' מריו ליביו — אינטגרלים בפיזיקה ומשוואות תנועה"},{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[7,8],"note":"הרצאות #07–#08 של פרופ'' שלמה דדו — פתרון משוואות ניוטון עם כוחות תלויי מהירות ומיקום"}]'::jsonb, 50, 'bridge') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-01-U1', 'ALG-01', 1, 'אקסיומות שדה ומבנה המספרים המרוכבים C', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
באלגברה בתיכון עבדת בעיקר עם מספרים רגילים (ממשיים) וקצת עם מספרים מרוכבים ($i^2 = -1$). בשיעור הראשון באלגברה 1מ1 בטכניון, פרופ'' צילג עושה צעד אחורה ושואל: *"מה בעצם מאפשר לנו לחבר, לחסר, לכפול ולחלק מספרים?"* התשובה נקראת **שדה** — וזהו הבסיס שעליו נבנה את כל המטריצות והמרחבים הוקטוריים בסמסטר.

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| $\mathbb{F}$ | "שדה כללי" (Field) | קבוצת מספרים שאפשר לחבר, לחסר, לכפול ולחלק (חוץ מ-0) לפי כללי האלגברה הרגילים | $\mathbb{Q}, \mathbb{R}, \mathbb{C}$ הם שדות; $\mathbb{Z}$ **אינו** שדה (אין הופכי ל-2) |
| $\mathbb{C}$ | "המספרים המרוכבים" | כל המספרים מהצורה $a + bi$ כאשר $a, b \in \mathbb{R}$ ו-$i^2 = -1$ | $3 - 4i \in \mathbb{C}$ |
| $\bar{z}$ | "הצמוד של $z$" | הופכים את הסימן של החלק המדומה בלבד: $\overline{a + bi} = a - bi$ | $\overline{3 + 4i} = 3 - 4i$ |
| $|z|$ | "הערך המוחלט של $z$" | המרחק של $z$ מהראשית במישור: $\sqrt{a^2 + b^2}$ | $|3 + 4i| = \sqrt{9 + 16} = 5$ |
| $\mathbb{Z}_p$ | "שדה שאריות מודולו $p$" | המספרים $\{0, 1, \dots, p-1\}$ עם חיבור וכפל בשארית חלוקה בראשוני $p$ | ב-$\mathbb{Z}_2$: $1 + 1 = 0$ (כמו ביטים במחשב!) |

---

### 📖 הסבר מלא שלב-אחר-שלב

#### 1. למה $\mathbb{Z}$ (השלמים) אינו שדה?
בשדה חייב להיות לכל איבר $a \neq 0$ איבר **הופכי** $a^{-1}$ כך ש-$a \cdot a^{-1} = 1$. בשלמים $\mathbb{Z}$, למספר $2$ אין הופכי שלם (כי $\frac{1}{2} \notin \mathbb{Z}$). לכן $\mathbb{Z}$ אינו שדה, אבל $\mathbb{Q}, \mathbb{R}, \mathbb{C}$ הם כן שדות!

#### 2. הקסם של הצמוד בחילוק מרוכבים
כשכופלים מספר מרוכב $z = a + bi$ בצמוד שלו $\bar{z} = a - bi$, החלק המדומה נעלם לגמרי ומקבלים מספר ממשי חיובי:
$$z \cdot \bar{z} = (a + bi)(a - bi) = a^2 - (bi)^2 = a^2 + b^2 = |z|^2$$
לכן כדי לחלק ב-$w$, פשוט כופלים מונה ומכנה ב-$\bar{w}$ — המכנה הופך למספר ממשי נקי $|w|^2$!
- **תכונות צמוד שימושיות:** $\overline{z + w} = \bar{z} + \bar{w}$, $\overline{z \cdot w} = \bar{z} \cdot \bar{w}$, ו-$z$ הוא ממשי אם ורק אם $z = \bar{z}$.', '**שאלה:** הבא את המספר $z = \frac{3 + 4i}{1 - 2i}$ לצורה אלגברית נקייה $a + bi$, ומצא את $|z|$.

**שלב 1 — למה כופלים בצמוד של המכנה?**
המכנה הוא $1 - 2i$, ואנחנו לא יודעים "לחלק במספר עם $i$". הצמוד של המכנה הוא $1 + 2i$, וכפל בו יהפוך את המכנה למספר ממשי רגיל.

**שלב 2 — כפל מונה ומכנה ב-$(1 + 2i)$:**
$$z = \frac{(3 + 4i)(1 + 2i)}{(1 - 2i)(1 + 2i)}$$
- **מכנה:** $1^2 + (-2)^2 = 1 + 4 = 5$.
- **מונה (פתיחת סוגריים רגילה + שימוש ב-$i^2 = -1$):**
  $$(3 + 4i)(1 + 2i) = 3 + 6i + 4i + 8i^2 = 3 + 10i - 8 = -5 + 10i$$

**שלב 3 — חלוקה ב-5:**
$$z = \frac{-5 + 10i}{5} = -1 + 2i$$

**שלב 4 — חישוב הערך המוחלט ובדיקה כפולה:**
$$|z| = \sqrt{(-1)^2 + 2^2} = \sqrt{1 + 4} = \sqrt{5}$$
*בדיקה מהירה (טריק מבחנים):* $\left|\frac{3+4i}{1-2i}\right| = \frac{|3+4i|}{|1-2i|} = \frac{\sqrt{9+16}}{\sqrt{1+4}} = \frac{5}{\sqrt{5}} = \sqrt{5}$ ✓! $\blacksquare$', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[1,2],"note":"הקדמה, שדות והגדרת שדה המרוכבים"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[1],"note":"תרגול מבוא לשדות ומרוכבים"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-01-U2', 'ALG-01', 2, 'הצגה קוטבית (טריגונומטרית) ונוסחת דה-מואבר', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
לחבר מספרים מרוכבים זה קל בצורה $a + bi$, אבל לנסות לחשב $(1 + i\sqrt{3})^{12}$ בפתיחת 12 סוגריים זה סיוט. בשיעור הזה עוברים ל**הצגה קוטבית (טריגונומטרית)** — במקום לתת "ימינה ולמעלה" $(a, b)$, נותנים **אורך $r$ וזווית $\theta$** — וכך העלאה בחזקת 12 לוקחת בדיוק שתי שניות!

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| $\text{cis}\,\theta$ | "סיס של תטא" | קיצור ל-$\cos\theta + i\sin\theta$ (נקודה על מעגל היחידה בזווית $\theta$) | $\text{cis}\,\frac{\pi}{2} = 0 + i\cdot 1 = i$ |
| $e^{i\theta}$ | נוסחת אוילר | זהה לחלוטין ל-$\text{cis}\,\theta = \cos\theta + i\sin\theta$! | $e^{i\pi} = -1$ |
| $\arg(z)$ | "הארגומנט של $z$" | הזווית $\theta$ של הוקטור $z$ מציר $x$ החיובי (ברדיאנים) | $\arg(1 + i) = \frac{\pi}{4}$ |

---

### 📖 הסבר מלא שלב-אחר-שלב

1. **מעבר מהצגה אלגברית לקוטבית:** לכל $z = a + bi \neq 0$:
   $$r = |z| = \sqrt{a^2 + b^2}, \qquad \cos\theta = \frac{a}{r}, \quad \sin\theta = \frac{b}{r}$$
   *(זהירות! תמיד בדוק באיזה רביע הנקודה $(a, b)$ נמצאת לפני שקובעים את $\theta$!)*
2. **כפל = כופלים אורכים, מחברים זוויות:**
   $$(r_1\,\text{cis}\,\theta_1)(r_2\,\text{cis}\,\theta_2) = (r_1 r_2)\,\text{cis}(\theta_1 + \theta_2)$$
3. **נוסחת דה-מואבר (לחזקות גבוהות):** לכל מספר שלם $n \in \mathbb{Z}$:
   $$(r\,\text{cis}\,\theta)^n = r^n\,\text{cis}(n\theta)$$', '**שאלה:** חשב בצורה אלגברית את $(1 + i\sqrt{3})^{12}$.

**שלב 1 — מעבר של הבסיס $z = 1 + i\sqrt{3}$ להצגה קוטבית:**
- האורך: $r = \sqrt{1^2 + (\sqrt{3})^2} = \sqrt{1 + 3} = 2$.
- הרביע: גם $a = 1 > 0$ וגם $b = \sqrt{3} > 0$, לכן הנקודה ברביע הראשון.
- הזווית: $\cos\theta = \frac{1}{2}$ ו-$\sin\theta = \frac{\sqrt{3}}{2}$, כלומר $\theta = \frac{\pi}{3}$ ($60^\circ$).
לכן $1 + i\sqrt{3} = 2\,\text{cis}\left(\frac{\pi}{3}\right)$.

**שלב 2 — הפעלת נוסחת דה-מואבר לחזקת 12:**
$$(1 + i\sqrt{3})^{12} = 2^{12}\,\text{cis}\left(12 \cdot \frac{\pi}{3}\right) = 4096\,\text{cis}(4\pi)$$

**שלב 3 — חזרה למספר רגיל:**
הזווית $4\pi$ היא שני סיבובים שלמים סביב המעגל, כלומר בדיוק כמו זווית $0$: $\cos(4\pi) = 1, \sin(4\pi) = 0$.
לכן התשובה היא $4096 \cdot (1 + 0i) = 4096$. $\blacksquare$', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[3,4],"note":"צמוד, ערך מוחלט והצגה טריגונומטרית"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[2],"note":"תרגול הצגה קוטבית ודה-מואבר"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-01-U3', 'ALG-01', 3, 'שורשים מרוכבים מסדר n ושורשי היחידה', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
בתיכון למדת ש-$x^2 = -1$ "אין לה פתרון". במספרים מרוכבים מתגלה סדר גאומטרי יפהפה: למשוואה $z^n = w$ (עבור $w \neq 0$) יש **תמיד בדיוק $n$ פתרונות**, והם יושבים בצורה סימטרית מושלמת כקודקודים של מצולע משוכלל על מעגל!

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| $\sqrt[n]{R}$ | "השורש הממשי החיובי מסדר $n$" | שורש רגיל של מספר חיובי (אורך הרדיוס) | $\sqrt[4]{16} = 2$ |
| $2\pi k$ | "כפולות של סיבוב שלם" | הוספת $k$ סיבובים מלאים לזווית לא משנה את המספר, אבל **אחרי חלוקה ב-$n$** היא נותנת שורשים חדשים! | ל-$n=4$ מציבים $k = 0, 1, 2, 3$ |
| שורשי היחידה | פתרונות $z^n = 1$ | $n$ נקודות מפוזרות שווה בשווה על מעגל היחידה ($r=1$) | ל-$n=4$: $1, i, -1, -i$ |

---

### 📖 הסבר מלא שלב-אחר-שלב

כדי לפתור $z^n = w$ כאשר $w = R\,\text{cis}\,\varphi$:
$$z_k = \sqrt[n]{R}\;\text{cis}\left(\frac{\varphi + 2\pi k}{n}\right), \qquad k = 0, 1, 2, \dots, n-1$$
- **אינטואיציה גאומטרית:** מוצאים את השורש הראשון ($k=0$), ואז פשוט מסובבים כל פעם בקפיצה קבועה של $\frac{2\pi}{n}$ (למשל $90^\circ$ כש-$n=4$, או $120^\circ$ כש-$n=3$).
- **תכונה יפה שמופיעה במבחנים:** סכום כל $n$ השורשים של $z^n = w$ הוא תמיד **אפס** (עבור $n \ge 2$) — כי מרכז הכובד של מצולע משוכלל נמצא בראשית!', '**שאלה:** מצא את כל 4 הפתרונות של המשוואה $z^4 = -16$.

**שלב 1 — המרת אגף ימין ($-16$) להצגה קוטבית:**
המספר $-16$ נמצא על ציר $x$ השלילי במרחק $R = 16$ מהראשית, כלומר בזווית $\varphi = \pi$ ($180^\circ$):
$$-16 = 16\,\text{cis}(\pi)$$

**שלב 2 — הצבה בנוסחת השורשים עבור $n = 4$:**
הרדיוס של כל השורשים הוא $\sqrt[4]{16} = 2$, והזוויות הן $\theta_k = \frac{\pi + 2\pi k}{4}$ עבור $k = 0, 1, 2, 3$:
- $k = 0$: $\theta_0 = \frac{\pi}{4} \implies z_0 = 2(\frac{\sqrt{2}}{2} + i\frac{\sqrt{2}}{2}) = \sqrt{2} + i\sqrt{2}$
- $k = 1$: $\theta_1 = \frac{3\pi}{4} \implies z_1 = -\sqrt{2} + i\sqrt{2}$
- $k = 2$: $\theta_2 = \frac{5\pi}{4} \implies z_2 = -\sqrt{2} - i\sqrt{2}$
- $k = 3$: $\theta_3 = \frac{7\pi}{4} \implies z_3 = \sqrt{2} - i\sqrt{2}$

*בדיקה:* שים לב שהם יוצרים ריבוע סימטרי מושלם סביב הראשית וסכומם אכן $0$ ✓! $\blacksquare$', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[5],"note":"הרצאה #05 — שורשים של מספרים מרוכבים"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[3],"note":"תרגול הוצאת שורשים ומשוואות במרוכבים"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-01-U4', 'ALG-01', 4, 'פולינומים מעל שדה והמשפט היסודי של האלגברה', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
פולינומים (כמו $x^3 - 2x + 1$) מוכרים לך מהתיכון, אבל באלגברה 1מ1 הם מופיעים שוב בפרק הערכים העצמיים ("הפולינום האופייני"). בשיעור הזה נבין את חילוק הפולינומים עם שארית, את הקשר בין שורש לגורם $(x - \alpha)$, ואת הכלל המועיל של שורשים צמודים.

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן | איך קוראים אותו | מה הוא אומר במילים פשוטות | דוגמה פשוטה |
| :---: | :--- | :--- | :--- |
| $\mathbb{F}[x]$ | "אוסף הפולינומים מעל השדה $\mathbb{F}$" | כל הפולינומים שהמקדמים שלהם לקוחים מהשדה $\mathbb{F}$ | $x^2 + 1 \in \mathbb{R}[x]$ |
| $\deg p$ | "המעלה של הפולינום $p$" | החזקה הגבוהה ביותר של $x$ שמופיעה עם מקדם שונה מאפס | $\deg(3x^4 - x + 2) = 4$ |
| $d(x) \mid p(x)$ | "$d$ מחלק את $p$" | כשמחלקים את $p$ ב-$d$, השארית היא אפס | $(x - 2) \mid (x^2 - 4)$ |

---

### 📖 הסבר מלא שלב-אחר-שלב

1. **משפט בזו (השורש והחלוקה):** מספר $\alpha$ הוא שורש של $p(x)$ (כלומר $p(\alpha) = 0$) **אם ורק אם** $(x - \alpha)$ מחלק את $p(x)$ ללא שארית.
2. **המשפט היסודי של האלגברה:** לכל פולינום ממעלה $n \ge 1$ מעל $\mathbb{C}$ יש בדיוק $n$ שורשים מרוכבים (כולל ריבוי), ולכן הוא מתפרק לגמרי לגורמים לינאריים $(x - z_1)\cdots(x - z_n)$.
3. **חוק הזוגות הממשי (שימושי מאוד!):** אם כל המקדמים של $p(x)$ הם **ממשיים** ($p \in \mathbb{R}[x]$) ומצאת שורש מרוכב $z_0$ — אז גם **הצמוד $\overline{z_0}$** הוא אוטומטית שורש שלו! ומכפלת שני הגורמים שלהם תמיד נותנת פולינום ריבועי **ממשי**:
$$(x - z_0)(x - \overline{z_0}) = x^2 - (2\,\text{Re}(z_0))x + |z_0|^2$$', '**שאלה:** נתון כי $z_0 = 1 + i$ הוא שורש של הפולינום $p(x) = x^4 - 2x^3 + 3x^2 - 2x + 2$.
פרק את $p(x)$ לגורמים מעל $\mathbb{R}$ ומעל $\mathbb{C}$.

**שלב 1 — ניצול חוק השורש הצמוד:**
כל המקדמים של $p(x)$ הם מספרים ממשיים ($1, -2, 3, -2, 2$). לכן אם $1 + i$ שורש, גם הצמוד שלו **$1 - i$** חייב להיות שורש!

**שלב 2 — איחוד שני השורשים לגורם ריבועי ממשי:**
$$(x - (1+i))(x - (1-i)) = ((x-1) - i)((x-1) + i) = (x-1)^2 - i^2 = x^2 - 2x + 1 + 1 = x^2 - 2x + 2$$
לכן $(x^2 - 2x + 2)$ מחלק את $p(x)$ ללא שארית.

**שלב 3 — חילוק פולינומים ארוך:**
נחלק $x^4 - 2x^3 + 3x^2 - 2x + 2$ ב-$(x^2 - 2x + 2)$:
- $x^2(x^2 - 2x + 2) = x^4 - 2x^3 + 2x^2$. נחסר מ-$p(x)$ ← נשאר בדיוק $x^2 - 2x + 2$!
- לכן המנה היא $x^2 + 1$, וקיבלנו:
$$p(x) = (x^2 - 2x + 2)(x^2 + 1)$$
זהו הפירוק המלא מעל $\mathbb{R}$ (לאף אחד מהגורמים אין שורש ממשי).

**שלב 4 — פירוק מלא מעל $\mathbb{C}$:**
נפרק גם את $x^2 + 1 = (x - i)(x + i)$:
$$p(x) = (x - 1 - i)(x - 1 + i)(x - i)(x + i) \quad \blacksquare$$', '[{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[4],"note":"תרגול פולינומים, שורשים צמודים ופירוק לגורמים"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-02-U1', 'ALG-02', 1, 'אלגברה של מטריצות, כפל מטריצות ושחלוף', '### פעולות במטריצות מעל $\mathbb{F}$
ל-$A \in M_{m\times n}(\mathbb{F})$ ו-$B \in M_{n\times p}(\mathbb{F})$, הכפל מוגדר ע"י $(AB)_{ij} = \sum_{k=1}^n A_{ik}B_{kj}$.
- **אין חילופיות:** באופן כללי $AB \neq BA$, וייתכן $AB = 0$ אף ש-$A \neq 0, B \neq 0$.
- **שחלוף (Transpose):** $(AB)^T = B^T A^T$ (סדר מתהפך!).
- **עקבה (Trace):** $\text{tr}(AB) = \text{tr}(BA)$ לכל מטריצות תואמות.', '**דוגמה פתורה:** הוכח שלכל מטריצה ריבועית $A$ מעל $\mathbb{R}$, $A + A^T$ סימטרית ו-$A - A^T$ אנטי-סימטרית, וכל מטריצה היא סכום יחיד של סימטרית ואנטי-סימטרית.

1. $(A+A^T)^T = A^T + A = A + A^T$, ו-$(A-A^T)^T = A^T - A = -(A-A^T)$.
2. הפירוק: $A = \frac{1}{2}(A+A^T) + \frac{1}{2}(A-A^T)$. ליחידות: אם $A = S + K$ אז $A^T = S - K$, ומחיבור/חיסור $S = \frac{A+A^T}{2}, K = \frac{A-A^T}{2}$.', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[6,7,8,9,10],"note":"אלגברה של מטריצות, כפל, שחלוף, סימטריות ועקבה"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[5,6],"note":"תרגול פעולות במטריצות"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-02-U2', 'ALG-02', 2, 'דירוג גאוס-ז''ורדן, צורה קנונית ופרמטרים במערכת ליניארית', '### דירוג מטריצה ומרחב הפתרונות
פעולות השורה האלמנטריות (החלפת שורות, כפל בסקלר $c\neq 0$, הוספת כפולה של שורה לאחרת) שומרות על קבוצת הפתרונות של $Ax=b$.
- **יחידות הצורה הקנונית (RREF):** לכל מטריצה קיימת צורה מדורגת קנונית יחידה.
- **משפט רושה-קפלי:** ל-$Ax=b$ יש פתרון $\iff \text{rank}(A) = \text{rank}(A|b)$. מספר הפרמטרים החופשיים הוא $n - \text{rank}(A)$.
- **מבנה הפתרון:** כל פתרון של $Ax=b$ הוא מהצורה $x = x_p + x_h$, כאשר $x_p$ פתרון פרטי ו-$x_h$ פתרון המערכת ההומוגנית $Ax=0$.', '**דוגמה פתורה:** קבע עבור אילו ערכי $a \in \mathbb{R}$ למערכת $\begin{cases} x + y + z = 1 \\ x + 2y + az = 2 \\ 2x + 3y + 2z = a+2 \end{cases}$ יש פתרון יחיד, אינסוף פתרונות, או אף פתרון.

נדרג את המטריצה המורחבת:
$$\left(\begin{array}{ccc|c} 1 & 1 & 1 & 1 \\ 1 & 2 & a & 2 \\ 2 & 3 & 2 & a+2 \end{array}\right) \xrightarrow{R_2-R_1,\; R_3-2R_1} \left(\begin{array}{ccc|c} 1 & 1 & 1 & 1 \\ 0 & 1 & a-1 & 1 \\ 0 & 1 & 0 & a \end{array}\right) \xrightarrow{R_3-R_2} \left(\begin{array}{ccc|c} 1 & 1 & 1 & 1 \\ 0 & 1 & a-1 & 1 \\ 0 & 0 & 1-a & a-1 \end{array}\right)$$
- אם $a \neq 1$: יש 3 איברים מובילים ← **פתרון יחיד**.
- אם $a = 1$: השורה השלישית היא $(0,0,0\mid 0)$ ← **אינסוף פתרונות** (פרמטר חופשי אחד).
- אין ערך של $a$ ללא פתרון.', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[15,16],"note":"מערכות משוואות ליניאריות, דירוג וצורה קנונית"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[7,8,9],"note":"תרגול דירוג, מערכות עם פרמטרים ופתרון כללי"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-02-U3', 'ALG-02', 3, 'מטריצות אלמנטריות, מטריצות הפיכות ואלגוריתם [A|I] → [I|A⁻¹]', '### מטריצות הפיכות ושקילות הפיכות
מטריצה $A \in M_n(\mathbb{F})$ נקראת **הפיכה** אם קיימת $B$ כך ש-$AB = BA = I_n$.
- **תכונות:** $(AB)^{-1} = B^{-1}A^{-1}$, $(A^T)^{-1} = (A^{-1})^T$.
- **מטריצות אלמנטריות:** ביצוע פעולת שורה אלמנטרית על $A$ שקול לכפל משמאל במטריצה אלמנטרית $E$ (שהיא תמיד הפיכה).
- **המשפט השקול להפיכות:** $A$ הפיכה $\iff$ הצורה הקנונית של $A$ היא $I_n$ $\iff$ $A$ היא מכפלת מטריצות אלמנטריות $\iff$ ל-$Ax=0$ פתרון טריוויאלי בלבד.', '**דוגמה פתורה:** מצא את ההופכית של $A = \begin{pmatrix} 1 & 2 \\ 3 & 7 \end{pmatrix}$ וכתוב את $A$ כמכפלת מטריצות אלמנטריות.

$$[A\mid I] = \left(\begin{array}{cc|cc} 1 & 2 & 1 & 0 \\ 3 & 7 & 0 & 1 \end{array}\right) \xrightarrow{R_2 \leftarrow R_2 - 3R_1} \left(\begin{array}{cc|cc} 1 & 2 & 1 & 0 \\ 0 & 1 & -3 & 1 \end{array}\right) \xrightarrow{R_1 \leftarrow R_1 - 2R_2} \left(\begin{array}{cc|cc} 1 & 0 & 7 & -2 \\ 0 & 1 & -3 & 1 \end{array}\right)$$
לכן $A^{-1} = \begin{pmatrix} 7 & -2 \\ -3 & 1 \end{pmatrix}$, ומתוך $E_2 E_1 A = I$ מקבלים $A = E_1^{-1} E_2^{-1} = \begin{pmatrix} 1 & 0 \\ 3 & 1 \end{pmatrix}\begin{pmatrix} 1 & 2 \\ 0 & 1 \end{pmatrix}$.', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[17],"note":"הרצאה #17 — מטריצות הפיכות ומטריצות אלמנטריות"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[19],"note":"תרגול #19 — מטריצות הפיכות ואלמנטריות"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-03-U1', 'ALG-03', 1, 'מרחבים וקטוריים, תת-מרחבים, סכום וסכום ישר', '### תת-מרחב וקריטריון מקוצר
תת-קבוצה $W \subseteq V$ היא **תת-מרחב** ($W \le V$) אם ורק אם: (1) $0_V \in W$, ו-(2) לכל $u, v \in W$ ו-$\alpha, \beta \in \mathbb{F}$, $\alpha u + \beta v \in W$.
- חיתוך של תת-מרחבים הוא תמיד תת-מרחב; איחוד אינו תת-מרחב אלא אם אחד מוכל בשני.
- **סכום ישר ($V = U \oplus W$):** מתקיים $\iff$ $V = U + W$ וגם $U \cap W = \{0\}$ (כל וקטור מתפרק באופן יחיד כ-$u+w$).', '**דוגמה פתורה:** ב-$V = \mathbb{R}^3$, בדוק האם $U = \{(x,y,z) : x+y+z=0\}$ ו-$W = \text{Span}\{(1,1,1)\}$ מקיימים $\mathbb{R}^3 = U \oplus W$.

1. **חיתוך:** אם $v = (t,t,t) \in U \cap W$, אז $t+t+t = 3t = 0 \implies t=0 \implies U \cap W = \{0\}$.
2. **סכום:** לכל $v=(x,y,z)$, נבחר $t = \frac{x+y+z}{3}$, ו-$u = v - (t,t,t)$. סכום רכיבי $u$ הוא $x+y+z - 3t = 0$, לכן $u \in U$ ו-$v = u + w \in U + W$. מש"ל.', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[11,12,13],"note":"מרחב וקטורי, תת-מרחבים, חיתוך וסכום ישר"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[9,10,11],"note":"תרגול בדיקת תת-מרחבים וסכום ישר"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-03-U2', 'ALG-03', 2, 'צירופים ליניאריים, פרישה (Span), מרחב שורה ועמודה', '### פרישה ומרחבי המטריצה
$\text{Span}\{v_1,\dots,v_k\}$ הוא התת-מרחב הקטן ביותר המכיל את $v_1,\dots,v_k$.
- **מרחב שורה ($R(A)$):** פעולות שורה אלמנטריות **אינן משנות** את $R(A)$; השורות השונות מאפס בצורה מדורגת מהוות בסיס ל-$R(A)$.
- **מרחב עמודה ($C(A)$):** עמודות $A$ המתאימות לעמודות האיברים המובילים בצורה המדורגת מהוות בסיס ל-$C(A)$.
- **משפט יסודי:** $\dim R(A) = \dim C(A) = \text{rank}(A)$.', '**דוגמה פתורה:** מצא בסיס למרחב השורה ולמרחב העמודה של $A = \begin{pmatrix} 1 & 2 & 1 \\ 2 & 4 & 3 \\ 3 & 6 & 4 \end{pmatrix}$.

נדרג: $A \sim \begin{pmatrix} 1 & 2 & 1 \\ 0 & 0 & 1 \\ 0 & 0 & 0 \end{pmatrix}$. האיברים המובילים בעמודות 1 ו-3.
- בסיס ל-$R(A)$: $\{(1,2,1), (0,0,1)\}$.
- בסיס ל-$C(A)$ (מהמטריצה המקורית!): $\{(1,2,3)^T, (1,3,4)^T\}$, ולכן $\text{rank}(A)=2$.', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[14],"note":"צירופים ליניאריים ופרישה"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[12,13,14],"note":"פרישה, מרחב שורה ומרחב עמודה"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-03-U3', 'ALG-03', 3, 'תלות ואי-תלות ליניארית, בסיס, ממד ומשפט הממדים לסכום', '### בסיס וממד
קבוצה $B$ היא **בסיס** ל-$V$ אם היא גם פורשת וגם בלתי-תלויה ליניארית (בת"ל). כל שני בסיסים של $V$ הם בעלי אותו גודל — זהו $\dim V$.
- **משפט שטייניץ (החלפה):** גודל כל קבוצה בת"ל $\le$ גודל כל קבוצה פורשת.
- **כלל הזהב (2 מתוך 3):** אם $\dim V = n$ ו-$|S|=n$, אז $S$ בת"ל $\iff$ $S$ פורשת $\iff$ $S$ בסיס.
- **משפט הממדים לסכום תת-מרחבים:**
$$\dim(U + W) = \dim U + \dim W - \dim(U \cap W)$$', '**דוגמה פתורה:** יהיו $U, W \le \mathbb{R}^5$ כך ש-$\dim U = 3$ ו-$\dim W = 4$. מהם הערכים האפשריים של $\dim(U \cap W)$?

מאחר ש-$U+W \le \mathbb{R}^5$, מתקיים $\dim(U+W) \le 5$, ומאחר ש-$W \subseteq U+W$, מתקיים $\dim(U+W) \ge 4$.
מנוסחת הממדים: $\dim(U \cap W) = 3 + 4 - \dim(U+W) = 7 - \dim(U+W)$.
לכן $\dim(U \cap W) \in \{2, 3\}$ (בפרט החיתוך אינו יכול להיות טריוויאלי!).', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[18,19,20],"note":"תלות ליניארית, בסיס, ממד ומשפט שטייניץ"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[15,16,17],"note":"תרגול תלות, בסיס, ממד ונוסחת הממדים"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-03-U4', 'ALG-03', 4, 'וקטור קואורדינטות ומטריצת מעבר בין בסיסים', '### קואורדינטות ומטריצת מעבר
עבור בסיס סדור $B = (v_1,\dots,v_n)$ של $V$, לכל $v = \sum \alpha_i v_i$ וקטור הקואורדינטות הוא $[v]_B = (\alpha_1,\dots,\alpha_n)^T \in \mathbb{F}^n$.
- **מטריצת מעבר** $P = [I]_{B''}^{B}$ (עמודותיה הן $[v''_j]_B$ — איברי הבסיס החדש בבסיס הישן) מקיימת:
$$[v]_B = P\,[v]_{B''}, \qquad [v]_{B''} = P^{-1}[v]_B$$', '**דוגמה פתורה:** ב-$\mathbb{R}^2$, יהי $E$ הבסיס הסטנדרטי ו-$B = ((1,1), (1,-1))$. מצא את $[(4,2)]_B$.

מטריצת המעבר מ-$B$ ל-$E$ היא $P = \begin{pmatrix} 1 & 1 \\ 1 & -1 \end{pmatrix}$, והופכיתה $P^{-1} = \frac{1}{2}\begin{pmatrix} 1 & 1 \\ 1 & -1 \end{pmatrix}$.
לכן $[(4,2)]_B = P^{-1}\begin{pmatrix} 4 \\ 2 \end{pmatrix} = \begin{pmatrix} 3 \\ 1 \end{pmatrix}$. בדיקה: $3(1,1) + 1(1,-1) = (4,2)$. $\checkmark$', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[21],"note":"הרצאה #21 — וקטורי קואורדינטות ומטריצת מעבר"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[18],"note":"תרגול #18 — קואורדינטות והחלפת בסיס"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-04-U1', 'ALG-04', 1, 'תמורות, סימן תמורה והגדרת הדטרמיננטה', '### הגדרת לייבניץ ותכונות מולטי-ליניאריות
$$\det(A) = \sum_{\sigma \in S_n} \text{sgn}(\sigma)\, a_{1,\sigma(1)} a_{2,\sigma(2)} \cdots a_{n,\sigma(n)}$$
- **השפעת פעולות שורה:** החלפת שתי שורות כופלת ב-$(-1)$; כפל שורה ב-$c$ כופל ב-$c$; הוספת כפולה של שורה לאחרת **אינה משנה** את הדטרמיננטה.
- **זהויות מפתח:** $\det(cA) = c^n \det(A)$ (זהירות מהחזקה $n$!), ו-$\det(A^T) = \det(A)$.', '**דוגמה פתורה:** תהי $A \in M_3(\mathbb{R})$ אנטי-סימטרית ($A^T = -A$). הוכח ש-$\det(A) = 0$.

$\det(A) = \det(A^T) = \det(-A) = (-1)^3 \det(A) = -\det(A) \implies 2\det(A) = 0 \implies \det(A) = 0$.', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[27,28],"note":"תמורות והגדרת הדטרמיננטה לפי לייבניץ"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[20],"note":"תרגול תכונות בסיסיות וחישוב דטרמיננטות"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-04-U2', 'ALG-04', 2, 'פיתוח לפי שורה/עמודה, דטרמיננטה של מכפלה ומטריצות בלוקים', '### פיתוח לפלס וכפליות
- **פיתוח לפי שורה $i$:** $\det(A) = \sum_{j=1}^n (-1)^{i+j} a_{ij} M_{ij}$ ($M_{ij}$ הוא המינור).
- **כפליות:** $\det(AB) = \det(A)\det(B)$, ומכאן $A$ הפיכה $\iff \det(A) \neq 0$, ואז $\det(A^{-1}) = \frac{1}{\det(A)}$.
- **מטריצת בלוקים משולשית:** $\det\begin{pmatrix} A & B \\ 0 & D \end{pmatrix} = \det(A)\det(D)$.', '**דוגמה פתורה:** חשב את דטרמיננטת ונדרמונד מסדר 3: $\det\begin{pmatrix} 1 & a & a^2 \\ 1 & b & b^2 \\ 1 & c & c^2 \end{pmatrix}$.

נחסר $R_1$ מ-$R_2$ ומ-$R_3$: $\det\begin{pmatrix} 1 & a & a^2 \\ 0 & b-a & b^2-a^2 \\ 0 & c-a & c^2-a^2 \end{pmatrix}$.
נוציא $(b-a)$ משורה 2 ו-$(c-a)$ משורה 3: $(b-a)(c-a)\det\begin{pmatrix} 1 & b+a \\ 1 & c+a \end{pmatrix} = (b-a)(c-a)(c-b)$.', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[29],"note":"פיתוח לפי שורה/עמודה ומשפט det(AB)=det(A)det(B)"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[21],"note":"תרגול חישובי דטרמיננטה $n\\times n$ (ונדרמונד, בלוקים)"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-04-U3', 'ALG-04', 3, 'מטריצה מצורפת (adj), נוסחת ההופכית וכלל קרמר', '### המטריצה המצורפת $\text{adj}(A)$ וכלל קרמר
נגדיר $(\text{adj}(A))_{ij} = (-1)^{i+j} M_{ji}$ (שימו לב לשחלוף האינדקסים!).
- **הזהות היסודית:** $A\cdot\text{adj}(A) = \text{adj}(A)\cdot A = \det(A)\,I_n$.
- אם $\det(A) \neq 0$: $A^{-1} = \frac{1}{\det(A)}\text{adj}(A)$ וכן $\det(\text{adj}(A)) = (\det A)^{n-1}$.
- **כלל קרמר:** עבור $Ax=b$ עם $\det(A) \neq 0$, $x_j = \frac{\det(A_j)}{\det(A)}$ ($A_j$ מתקבלת מהחלפת עמודה $j$ ב-$b$).', '**דוגמה פתורה:** תהי $A \in M_4(\mathbb{R})$ עם $\det(A) = 2$. חשב $\det(3\,\text{adj}(A))$.

$$\det(3\,\text{adj}(A)) = 3^4\,\det(\text{adj}(A)) = 81\cdot (\det A)^{4-1} = 81 \cdot 2^3 = 81 \cdot 8 = 648$$', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[30],"note":"הרצאה #30 — כלל קרמר, מטריצה מצורפת (adj) ופולינומי מטריצות"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[22],"note":"תחילת תרגול #22 — תרגיל על מטריצה מצורפת"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-05-U1', 'ALG-05', 1, 'הגדרת העתקה ליניארית והמשפט היסודי (קביעה על בסיס)', '### ליניאריות וקביעה ע"פ בסיס
$T: V \to W$ היא **העתקה ליניארית** אם לכל $u,v \in V$ ו-$\alpha, \beta \in \mathbb{F}$: $T(\alpha u + \beta v) = \alpha T(u) + \beta T(v)$ (בפרט $T(0_V)=0_W$).
- **קביעה על בסיס:** לכל בסיס $\{v_1,\dots,v_n\}$ של $V$ וכל $w_1,\dots,w_n \in W$, קיימת העתקה ליניארית **יחידה** $T: V \to W$ המקיימת $T(v_i) = w_i$.', '**דוגמה פתורה:** מצא העתקה ליניארית $T: \mathbb{R}^2 \to \mathbb{R}^2$ המקיימת $T(1,1) = (3,1)$ ו-$T(1,-1) = (1,5)$, וחשב את $T(x,y)$.

נבטא $(x,y) = \frac{x+y}{2}(1,1) + \frac{x-y}{2}(1,-1)$. מליניאריות:
$$T(x,y) = \frac{x+y}{2}(3,1) + \frac{x-y}{2}(1,5) = (2x+y,\; 3x-2y)$$', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[22],"note":"הגדרה, דוגמאות וקביעת העתקה ע\"פ בסיס"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[22],"note":"תרגול בדיקת ליניאריות ובניית העתקות"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-05-U2', 'ALG-05', 2, 'גרעין (ker), תמונה (Im) ומשפט הממדים (Rank-Nullity)', '### גרעין, תמונה ומשפט הממדים
- $\ker(T) = \{v \in V : T(v) = 0_W\} \le V$, ו-$\text{Im}(T) = \{T(v) : v \in V\} \le W$.
- **קריטריון חח"ע:** $T$ חח"ע $\iff \ker(T) = \{0_V\}$.
- **משפט הממדים (דרגה + אפסיות):** אם $\dim V < \infty$, אז
$$\dim\ker(T) + \dim\text{Im}(T) = \dim V$$', '**דוגמה פתורה:** תהי $T: \mathbb{R}_2[x] \to \mathbb{R}_2[x]$ המוגדרת ע"י $T(p(x)) = p''(x) + p(0)$. מצא בסיסים ל-$\ker(T)$ ול-$\text{Im}(T)$.

עבור $p(x) = a + bx + cx^2$: $T(p) = (a+b) + 2cx$.
- $\ker(T)$: $a+b=0, 2c=0 \implies b=-a, c=0$, לכן $\ker(T) = \text{Span}\{1-x\}$ (ממד 1).
- $\text{Im}(T) = \text{Span}\{1, x\}$ (ממד 2). בדיקה: $1 + 2 = 3 = \dim \mathbb{R}_2[x]$. $\checkmark$', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[23],"note":"גרעין, תמונה והוכחת משפט הממדים"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[23],"note":"חישוב בסיס לגרעין ולתמונה ויישומי משפט הממדים"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-05-U3', 'ALG-05', 3, 'איזומורפיזם, הפיכות והרכבת העתקות ליניאריות', '### איזומורפיזם בין מרחבים
- אם $\dim V = \dim W < \infty$, אז עבור $T: V \to W$: $T$ חח"ע $\iff$ $T$ על $\iff$ $T$ הפיכה (איזומורפיזם).
- שני מרחבים סוף-ממדיים מעל $\mathbb{F}$ הם איזומורפיים $\iff$ יש להם אותו ממד (בפרט $V \cong \mathbb{F}^n$ באמצעות מפת הקואורדינטות $[\cdot]_B$).
- הרכבת העתקות ליניאריות $S \circ T$ היא ליניארית, ו-$(S \circ T)^{-1} = T^{-1} \circ S^{-1}$.', '**דוגמה פתורה:** יהי $T: V \to V$ אופרטור ליניארי המקיים $T^2 - 3T + 2I = 0$. הוכח כי $T$ הפיכה ומצא ביטוי ל-$T^{-1}$.

נעביר אגפים: $T(3I - T) = 2I \implies T\left(\frac{3I-T}{2}\right) = I$ (וכן משמאל).
לכן $T$ הפיכה ו-$T^{-1} = \frac{3}{2}I - \frac{1}{2}T$.', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[24],"note":"איזומורפיזם, מרחבים איזומורפיים והרכבה"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[24],"note":"תרגול איזומורפיזם והפיכות של העתקות"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-06-U1', 'ALG-06', 1, 'בניית המטריצה המייצגת [T]_B^C והקשר להרכבה', '### המטריצה המייצגת $[T]_B^C$
ל-$T: V \to W$ עם בסיסים $B=(v_1,\dots,v_n)$ ו-$C=(w_1,\dots,w_m)$, העמודה ה-$j$ של $[T]_B^C$ היא $[T(v_j)]_C$.
- **נוסחת הפעולה:** $[T(v)]_C = [T]_B^C \cdot [v]_B$.
- **הרכבה = כפל:** $[S \circ T]_B^D = [S]_C^D \cdot [T]_B^C$, וכן $[T^{-1}]_C^B = ([T]_B^C)^{-1}$.', '**דוגמה פתורה:** מצא את המטריצה המייצגת של אופרטור הגזירה $D: \mathbb{R}_2[x] \to \mathbb{R}_2[x]$ בבסיס הסטנדרטי $B=(1,x,x^2)$.

$D(1)=0, D(x)=1, D(x^2)=2x$. נציב כעמודות בקואורדינטות $B$:
$$[D]_B = \begin{pmatrix} 0 & 1 & 0 \\ 0 & 0 & 2 \\ 0 & 0 & 0 \end{pmatrix}$$
שימו לב כי $[D]_B^3 = 0$ (נילפוטנטית), התואם לעובדה שנגזרת שלישית של פולינום ממעלה $\le 2$ היא 0.', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[25],"note":"בניית המטריצה המייצגת ואיזומורפיזם להרכבה"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[25],"note":"חישוב [T]_B^C עבור פולינומים ומטריצות"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-06-U2', 'ALG-06', 2, 'נוסחת החלפת בסיס לאופרטור ליניארי', '### החלפת בסיס לאופרטור $T: V \to V$
אם $P = [I]_{B''}^B$ היא מטריצת המעבר מ-$B''$ ל-$B$ (עמודותיה הם איברי $B''$ בבסיס $B$), אז:
$$[T]_{B''} = P^{-1}[T]_B P$$
עבור שני מרחבים שונים $T: V \to W$ עם בסיסים $B, B''$ ו-$C, C''$: $[T]_{B''}^{C''} = Q^{-1}[T]_B^C P$.', '**דוגמה פתורה:** נתון $[T]_E = \begin{pmatrix} 2 & 1 \\ 1 & 2 \end{pmatrix}$. חשב את $[T]_B$ עבור $B = ((1,1), (1,-1))$.

$P = \begin{pmatrix} 1 & 1 \\ 1 & -1 \end{pmatrix}$, $P^{-1} = \frac{1}{2}\begin{pmatrix} 1 & 1 \\ 1 & -1 \end{pmatrix}$.
$$[T]_B = P^{-1}[T]_E P = \frac{1}{2}\begin{pmatrix} 1 & 1 \\ 1 & -1 \end{pmatrix}\begin{pmatrix} 3 & 1 \\ 3 & -1 \end{pmatrix} = \begin{pmatrix} 3 & 0 \\ 0 & 1 \end{pmatrix}$$
בבסיס $B$ המטריצה הפכה לאלכסונית — זוהי ההקדמה הישירה ל-`ALG-07`!', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[26],"note":"החלפת בסיס ונוסחת [T]_{B''} = P^{-1}[T]_B P"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[26],"note":"תרגול החלפת בסיסים"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-06-U3', 'ALG-06', 3, 'דמיון מטריצות ואינווריאנטים של דמיון', '### יחס הדמיון
$A$ ו-$B$ **דומות** ($A \sim B$) אם קיימת $P$ הפיכה כך ש-$B = P^{-1}AP$ (שקול לכך שהן מייצגות אותו אופרטור בבסיסים שונים).
- **אינווריאנטים (תנאים הכרחיים לדמיון):** למטריצות דומות יש אותה **דרגה**, אותה **דטרמיננטה**, אותה **עקבה**, אותו **פולינום אופייני** ואותן חזקות ($B^k = P^{-1}A^k P$).', '**דוגמה פתורה:** האם $A = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$ דומה ל-$I_2 = \begin{pmatrix} 1 & 0 \\ 0 & 1 \end{pmatrix}$?

לשתיהן אותה דרגה (2), עקבה (2) ודטרמיננטה (1), **אך הן אינן דומות!**
הוכחה: לכל $P$ הפיכה, $P^{-1}I_2 P = I_2 \neq A$. לכן האינווריאנטים הכרחיים אך לא מספיקים.', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[26],"note":"יחס הדמיון ותכונות שמורות תחת דמיון"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[26,29],"note":"שימוש באינווריאנטים להפרכת דמיון"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-07-U1', 'ALG-07', 1, 'ערכים עצמיים, וקטורים עצמיים ופולינום אופייני', '### משוואת הערכים העצמיים
$\lambda \in \mathbb{F}$ הוא **ערך עצמי** של $A$ אם קיים $v \neq 0$ כך ש-$Av = \lambda v \iff (\lambda I - A)v = 0$.
- **הפולינום האופייני:** $p_A(\lambda) = \det(\lambda I - A)$. שורשיו בשדה $\mathbb{F}$ הם בדיוק הערכים העצמיים.
- **קשרים מהירים:** סכום הע"ע (כולל ריבוי ב-$\mathbb{C}$) הוא $\text{tr}(A)$, ומכפלתם היא $\det(A)$.
- **המרחב העצמי:** $V_\lambda = \ker(\lambda I - A)$.', '**דוגמה פתורה:** מצא את הערכים והמרחבים העצמיים של $A = \begin{pmatrix} 4 & 1 \\ 2 & 3 \end{pmatrix}$.

1. $p_A(\lambda) = (\lambda-4)(\lambda-3) - 2 = \lambda^2 - 7\lambda + 10 = (\lambda-5)(\lambda-2) \implies \lambda \in \{5, 2\}$.
2. $V_5 = \ker\begin{pmatrix} 1 & -1 \\ -2 & 2 \end{pmatrix} = \text{Span}\{(1,1)^T\}$, $V_2 = \ker\begin{pmatrix} -2 & -1 \\ -2 & -1 \end{pmatrix} = \text{Span}\{(1,-2)^T\}$.', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[31,32],"note":"הגדרות ע\"ע/ו\"ע, פולינום אופייני ומרחבים עצמיים"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[27],"note":"תרגול מציאת ע\"ע וו\"ע"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-07-U2', 'ALG-07', 2, 'ריבוי אלגברי וגאומטרי וקריטריון הלכסון', '### לכסון מטריצה
$A$ **לכסינה מעל $\mathbb{F}$** אם קיימות $P$ הפיכה ו-$D$ אלכסונית כך ש-$P^{-1}AP = D$ (שקול לקיום בסיס של $\mathbb{F}^n$ המורכב מו"ע של $A$).
- **ריבוי גאומטרי מול אלגברי:** תמיד $1 \le g(\lambda) = \dim V_\lambda \le a(\lambda)$.
- **קריטריון הלכסון:** $A$ לכסינה מעל $\mathbb{F}$ $\iff$ (1) $p_A(x)$ מתפרק לגורמים ליניאריים מעל $\mathbb{F}$, וגם (2) לכל ע"ע מתקיים $g(\lambda) = a(\lambda)$.
- **מקרה פרטי חשוב:** אם ל-$A$ יש $n$ ע"ע שונים בשדה, היא בוודאות לכסינה.', '**דוגמה פתורה:** קבע עבור אילו $k \in \mathbb{R}$ המטריצה $A = \begin{pmatrix} 2 & k & 0 \\ 0 & 2 & 0 \\ 0 & 0 & 3 \end{pmatrix}$ לכסינה.

$p_A(\lambda) = (\lambda-2)^2(\lambda-3)$, לכן $a(2)=2, a(3)=1$.
ל-$\lambda=2$: $2I - A = \begin{pmatrix} 0 & -k & 0 \\ 0 & 0 & 0 \\ 0 & 0 & -1 \end{pmatrix}$.
נדרש $g(2) = 3 - \text{rank}(2I-A) = 2 \iff \text{rank}(2I-A) = 1 \iff k = 0$.', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[32,33],"note":"אי-תלות ו\"ע של ע\"ע שונים וקריטריון לכסון"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[28],"note":"תרגול בדיקת לכסינות ומציאת P, D"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-07-U3', 'ALG-07', 3, 'יישומי לכסון: חזקות מטריצה A^k ודמיון מטריצות', '### חזקות מטריצה ודמיון באמצעות לכסון
אם $A = PDP^{-1}$ עם $D = \text{diag}(\lambda_1,\dots,\lambda_n)$, אז לכל $k \in \mathbb{N}$:
$$A^k = P D^k P^{-1} = P\,\text{diag}(\lambda_1^k,\dots,\lambda_n^k)\,P^{-1}$$
- **דמיון של מטריצות לכסינות:** שתי מטריצות לכסינות מעל $\mathbb{F}$ דומות $\iff$ יש להן אותו פולינום אופייני!', '**דוגמה פתורה:** עבור $A = \begin{pmatrix} 4 & 1 \\ 2 & 3 \end{pmatrix}$ מ-U1, חשב את $A^n$.

$P = \begin{pmatrix} 1 & 1 \\ 1 & -2 \end{pmatrix}$, $P^{-1} = \frac{1}{3}\begin{pmatrix} 2 & 1 \\ 1 & -1 \end{pmatrix}$, $D = \begin{pmatrix} 5 & 0 \\ 0 & 2 \end{pmatrix}$.
$$A^n = \frac{1}{3}\begin{pmatrix} 1 & 1 \\ 1 & -2 \end{pmatrix}\begin{pmatrix} 5^n & 0 \\ 0 & 2^n \end{pmatrix}\begin{pmatrix} 2 & 1 \\ 1 & -1 \end{pmatrix} = \frac{1}{3}\begin{pmatrix} 2\cdot 5^n + 2^n & 5^n - 2^n \\ 2\cdot 5^n - 2^{n+1} & 5^n + 2^{n+1} \end{pmatrix}$$', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[33],"note":"יישומי לכסון"},{"source":"malek","instructor":"אילנה מאלק","playlist_id":"PLC29CB5253267E4F0","playlist_url":"https://www.youtube.com/playlist?list=PLC29CB5253267E4F0","items":[29],"note":"תרגול חזקות מטריצה ובדיקת דמיון דרך לכסון"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('ALG-07-U4', 'ALG-07', 4, '[השלמת פער] משפט קיילי-המילטון ויישומיו לחישוב A⁻¹ ו-A^k', '### משפט קיילי-המילטון (Cayley-Hamilton)
**המשפט:** כל מטריצה ריבועית $A \in M_n(\mathbb{F})$ מאפסת את הפולינום האופייני שלה: $p_A(A) = 0$.

⚠️ **זהירות ממלכודת קלאסית:** אסור "להציב" $A$ בתוך $\det(\lambda I - A)$! יש לפתח תחילה את הפולינום $p_A(\lambda) = \lambda^n + c_{n-1}\lambda^{n-1} + \dots + c_0$ ורק אז להחליף $\lambda \mapsto A$ ו-$c_0 \mapsto c_0 I_n$.
- **חישוב $A^{-1}$:** אם $c_0 = (-1)^n\det(A) \neq 0$, אז $A^{-1} = -\frac{1}{c_0}(A^{n-1} + c_{n-1}A^{n-2} + \dots + c_1 I)$.
- **צמצום חזקות גבוהות:** מחלקים $x^k = q(x)p_A(x) + r(x)$ עם $\deg r < n$, ומקבלים $A^k = r(A)$.', '**דוגמה פתורה (רמת מבחן טכניון):** נתונה $A = \begin{pmatrix} 1 & 2 \\ 3 & 4 \end{pmatrix}$. חשב את $A^{-1}$ ואת $A^4$ באמצעות קיילי-המילטון בלבד.

1. $p_A(\lambda) = \lambda^2 - 5\lambda - 2$, לכן $A^2 - 5A - 2I = 0 \implies A^2 = 5A + 2I$.
2. להופכית: $A(A - 5I) = 2I \implies A^{-1} = \frac{1}{2}(A - 5I) = \frac{1}{2}\begin{pmatrix} -4 & 2 \\ 3 & -1 \end{pmatrix}$.
3. ל-$A^4$: $A^4 = (A^2)^2 = (5A+2I)^2 = 25A^2 + 20A + 4I = 25(5A+2I) + 20A + 4I = 145A + 54I = \begin{pmatrix} 199 & 290 \\ 435 & 634 \end{pmatrix}$.', '[{"source":"chilag","instructor":"פרופ'' דוד צילג","playlist_id":"PL3FE95A15AFC19789","playlist_url":"https://www.youtube.com/playlist?list=PL3FE95A15AFC19789","items":[34,35],"note":"הרצאות #34-35 — משפט קיילי-המילטון (חסר אצל מאלק ויקותיאלי!)"}]'::jsonb, 50, 'gap_filler') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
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
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-01-U1', 'PHYS-01', 1, 'וקטורים, קואורדינטות וטרנספורמציית רכיבים בסיבוב', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
בתיכון למדת ש"וקטור הוא גודל וכיוון" — וזה לגמרי נכון לאינטואיציה! בשיעור הראשון בפיזיקה 1מ'', פרופ'' דדו מעלה את הרמה בצעד אחד: אם שתי מעבדות מודדות את אותה תנועה, אבל מערכת הצירים של מעבדה אחת **מסובבת בזווית $\theta$** ביחס לשנייה, הרכיבים $(v_x, v_y)$ משתנים — אבל הגודל $|\vec{v}|$ וחוקי הפיזיקה **נשארים זהים**!

---

### 🔤 מילון סימנים ומושגים חדשים (מאפס)

| הסימן / מושג | איך קוראים | מה הוא אומר במילים פשוטות | דוגמה |
| :---: | :--- | :--- | :--- |
| $v''_x, v''_y$ | "וי-תג" (במערכת המסובבת) | הרכיבים של **אותו וקטור** במערכת צירים שסובבה בזווית $\theta$ | $v''_x = v_x\cos\theta + v_y\sin\theta$ |
| אינווריאנט | גודל שמור | גודל מספרי שלא משתנה בכלל כשמסובבים את מערכת הצירים | אורך וקטור $|\vec{v}|$ ומכפלה סקלרית $\vec{A}\cdot\vec{B}$ |

---

### 📖 הסבר מלא שלב-אחר-שלב

כאשר מסובבים את צירי $x, y$ נגד כיוון השעון בזווית $\theta$ למערכת $(x'', y'')$, רכיבי כל וקטור $\vec{v}$ מתחלפים לפי:
$$v''_x = v_x\cos\theta + v_y\sin\theta, \qquad v''_y = -v_x\sin\theta + v_y\cos\theta$$
- **בדיקת שפיות:** נסה להציב $\theta = 0$ ← מקבלים $v''_x = v_x, v''_y = v_y$. נסה להציב $\theta = 90^\circ$ ← ציר $x''$ החדש הוא ציר $y$ הישן, ואכן $v''_x = v_y$ ו-$v''_y = -v_x$!', '**שאלה:** הוכח ישירות מנוסחאות הסיבוב שאורך הוקטור בריבוע ($v_x^2 + v_y^2$) הוא **אינווריאנט** — כלומר $(v''_x)^2 + (v''_y)^2 = v_x^2 + v_y^2$ לכל זווית $\theta$.

**שלב 1 — פתיחת הריבועים של $v''_x$ ו-$v''_y$:**
$$(v''_x)^2 = v_x^2\cos^2\theta + 2v_x v_y\cos\theta\sin\theta + v_y^2\sin^2\theta$$
$$(v''_y)^2 = v_x^2\sin^2\theta - 2v_x v_y\sin\theta\cos\theta + v_y^2\cos^2\theta$$

**שלב 2 — חיבור שתי השורות (האיברים המעורבים מתבטלים בדיוק!):**
$$(v''_x)^2 + (v''_y)^2 = v_x^2(\cos^2\theta + \sin^2\theta) + v_y^2(\sin^2\theta + \cos^2\theta)$$

**שלב 3 — שימוש בזהות פיתגורס $\cos^2\theta + \sin^2\theta = 1$:**
$$(v''_x)^2 + (v''_y)^2 = v_x^2 + v_y^2$$
אורך הוקטור באמת לא תלוי בזווית שבה בחרנו להניח את הסרגל! $\blacksquare$', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[1],"note":"הרצאה #01 — מבוא, סקלרים, וקטורים ופירוק"},{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[1,2],"note":"השלמה: ליביו #01-02 וקטורים ופעולות"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-01-U2', 'PHYS-01', 2, 'מכפלה סקלרית, מכפלה וקטורית ומכפלה מעורבת בפיזיקה', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
לאחר שהכרנו ב-`BRG-03-U1` את המכפלה הסקלרית והוקטורית, נחבר אותן עכשיו ל**מכפלה מעורבת** $\vec{A} \cdot (\vec{B} \times \vec{C})$ ונראה הוכחה פיזיקלית אלגנטית שלוקחת שורה אחת: למה שדה מגנטי יכול לסובב מטען חשמלי, אבל **לעולם לא יכול לשנות את המהירות (גודל המהירות) שלו**!

---

### 🔤 מילון סימנים ומושגים חדשים

| הסימן | איך קוראים אותו | מה הוא אומר במילים פשוטות | משמעות גאומטרית / פיזיקלית |
| :---: | :--- | :--- | :--- |
| $\vec{A}\cdot(\vec{B}\times\vec{C})$ | "מכפלה מעורבת" | קודם מכפלה וקטורית ואז סקלרית (נותן מספר!) | נפח המקבילון ששלושת הוקטורים פורשים |
| $\vec{F}_B = q\vec{v}\times\vec{B}$ | כוח לורנץ מגנטי | הכוח שמפעיל שדה מגנטי $\vec{B}$ על מטען $q$ הנע במהירות $\vec{v}$ | תמיד ניצב גם ל-$\vec{v}$ וגם ל-$\vec{B}$! |

---

### 📖 הסבר מלא שלב-אחר-שלב

- **תכונת מפתח של מכפלה מעורבת:** אם שניים מתוך שלושת הוקטורים זהים (או מקבילים), המכפלה המעורבת היא **תמיד $0$**! (כי $\vec{v} \times \vec{B}$ ניצב ל-$\vec{v}$, ומכפלה סקלרית של שני וקטורים ניצבים היא אפס.)
- **התוצאה הפיזיקלית (דדו #03):** עבודת הכוח המגנטי בצעד $d\vec{r} = \vec{v}\,dt$ היא:
$$dW = \vec{F}_B \cdot d\vec{r} = q(\vec{v} \times \vec{B}) \cdot \vec{v}\,dt = 0$$
אין עבודה ← האנרגיה הקינטית $\frac{1}{2}mv^2$ קבועה!', '**שאלה:** חלקיק שמסתו $m$ ומטענו $q$ נע בהשפעת כוח מגנטי בלבד $\vec{F} = q\vec{v} \times \vec{B}$. הוכח ישירות שגודל המהירות שלו נשאר קבוע בזמן (כלומר $\frac{d}{dt}(v^2) = 0$).

**שלב 1 — כתיבת $v^2$ כמכפלה סקלרית וגזירה לפי כלל המכפלה (מ-`BRG-03-U2`):**
נזכור ש-$v^2 = \vec{v} \cdot \vec{v}$ ו-$\dot{\vec{v}} = \vec{a}$:
$$\frac{d}{dt}(v^2) = \frac{d}{dt}(\vec{v} \cdot \vec{v}) = \dot{\vec{v}} \cdot \vec{v} + \vec{v} \cdot \dot{\vec{v}} = 2\vec{v} \cdot \vec{a}$$

**שלב 2 — הצבת החוק השני של ניוטון $\vec{a} = \frac{\vec{F}}{m} = \frac{q}{m}(\vec{v} \times \vec{B})$:**
$$\frac{d}{dt}(v^2) = \frac{2q}{m}\,\vec{v} \cdot (\vec{v} \times \vec{B})$$

**שלב 3 — שימוש בתכונת המכפלה המעורבת:**
הוקטור $(\vec{v} \times \vec{B})$ ניצב ל-$\vec{v}$, ולכן המכפלה הסקלרית שלהם היא $0$:
$$\frac{d}{dt}(v^2) = 0 \implies v(t) = \text{const} \quad \blacksquare$$', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[2,3],"note":"הרצאות #02-03 — מכפלות והוכחה שכוח מגנטי אינו מבצע עבודה"},{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[38],"note":"מכפלה וקטורית וכלל יד ימין"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-01-U3', 'PHYS-01', 3, 'דמויי-וקטורים (פסבדו-וקטורים) תחת שיקוף', '### 🎯 על מה השיעור הזה ולמה הוא חשוב?
זהו נושא מיוחד לפיזיקה 1מ'' (הרצאה #03 של דדו) שלא פוגשים בתיכון, והוא מפתיע בפשטותו: מה קורה לוקטור כשמסתכלים עליו דרך **מראה** (או כשמחליפים את הכיוון של כל שלושת הצירים: $\vec{r} \mapsto -\vec{r}$)? מתברר שחלק מה"וקטורים" בפיזיקה מתנהגים אחרת לגמרי — להם קוראים **פסבדו-וקטורים (דמויי-וקטורים)**.

---

### 🔤 מילון מושגים חדשים

| המושג | מה קורה בשיקוף ($\vec{r} \mapsto -\vec{r}$) | דוגמאות בפיזיקה |
| :---: | :--- | :--- |
| **וקטור אמיתי** (פולרי) | **הופך סימן:** $\vec{A}'' = -\vec{A}$ | מיקום $\vec{r}$, מהירות $\vec{v}$, תאוצה $\vec{a}$, כוח $\vec{F}$, תנע $\vec{p}$ |
| **פסבדו-וקטור** (אקסיאלי) | **לא הופך סימן!** $\vec{C}'' = +\vec{C}$ | מכפלה וקטורית של שני אמיתיים: מומנט $\vec{\tau} = \vec{r}\times\vec{F}$, תנע זוויתי $\vec{L} = \vec{r}\times\vec{p}$, מהירות זוויתית $\vec{\omega}$, שדה מגנטי $\vec{B}$ |
| **פסבדו-סקלר** | מספר ש**הופך סימן** בשיקוף! | מכפלה סקלרית של אמיתי × פסבדו (למשל $\vec{v}\cdot\vec{L}$) |

---

### 📖 הסבר מלא שלב-אחר-שלב

למה מכפלה וקטורית של שני וקטורים אמיתיים **לא** הופכת סימן? פשוט עושים אלגברה של מינוס כפול מינוס:
$$\vec{C}'' = \vec{A}'' \times \vec{B}'' = (-\vec{A}) \times (-\vec{B}) = (-1)(-1)(\vec{A} \times \vec{B}) = +\vec{A} \times \vec{B} = +\vec{C}$$
כלל אצבע מהיר למבחן: תחת שיקוף, אמיתי מקבל `(-)` ופסבדו מקבל `(+)`, ואז פשוט כופלים את הסימנים!', '**שאלה:** סווג תחת שיקוף בראשית את הגדלים הבאים: (א) $\vec{v} \cdot \vec{L}$, (ב) $\vec{\omega} \times \vec{r}$ (המהירות המשיקית).

**פתרון (א) — $\vec{v} \cdot \vec{L}$:**
1. $\vec{v}$ הוא וקטור אמיתי ← תחת שיקוף הופך ל-$-\vec{v}$.
2. $\vec{L} = \vec{r} \times \vec{p}$ הוא פסבדו-וקטור ← תחת שיקוף נשאר $+\vec{L}$.
3. מכפלתם הסקלרית: $(-\vec{v}) \cdot (+\vec{L}) = -(\vec{v} \cdot \vec{L})$.
זהו מספר שהופך סימן בשיקוף ← **פסבדו-סקלר**.

**פתרון (ב) — $\vec{\omega} \times \vec{r}$:**
1. $\vec{\omega}$ הוא פסבדו-וקטור (`+`), ו-$\vec{r}$ הוא וקטור אמיתי (`-`).
2. מכפלתם: $(+\vec{\omega}) \times (-\vec{r}) = -(\vec{\omega} \times \vec{r})$.
הופך סימן בשיקוף ← **וקטור אמיתי** (ובאמת — זוהי מהירות $\vec{v}$, וחייבת להיות וקטור אמיתי!). $\blacksquare$', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[3],"note":"הרצאה #03 — דמויי-וקטורים (פסבדו-וקטורים)"}]'::jsonb, 40, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-02-U1', 'PHYS-02', 1, 'קינמטיקה קלאסית ב-1D/2D: שוות-תאוצה, מהירות יחסית וזריקה משופעת', '### משוואות התנועה בקואורדינטות קרטזיות
כאשר $\vec{a}$ קבועה: $\vec{v}(t) = \vec{v}_0 + \vec{a}t$, $\vec{r}(t) = \vec{r}_0 + \vec{v}_0 t + \frac{1}{2}\vec{a}t^2$, ובמימד אחד $v^2 = v_0^2 + 2a\Delta x$.
- בזריקה משופעת (ללא גרר), ציר $x$ במהירות קבועה $v_0\cos\alpha$ וציר $y$ בתאוצה $-g$; הטווח האופקי $R = \frac{v_0^2\sin(2\alpha)}{g}$ מקסימלי ב-$\alpha=45^\circ$.', '**דוגמה פתורה:** קליע נורה בזווית $\alpha$ ובמהירות $v_0$ מצוק בגובה $H$. מצא את משוואת המסלול $y(x)$.

מ-$x = (v_0\cos\alpha)t \implies t = \frac{x}{v_0\cos\alpha}$, נציב ב-$y = H + (v_0\sin\alpha)t - \frac{1}{2}gt^2$:
$$y(x) = H + x\tan\alpha - \frac{g}{2v_0^2\cos^2\alpha}x^2$$', '[{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[3,4,5,6,7,8,9,10],"note":"ליביו #03-10 — השלמה מלאה לקינמטיקה ב-1D, מהירות יחסית וזריקה בזווית"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-02-U2', 'PHYS-02', 2, 'תנועה מעגלית קצובה ולא-קצובה (תאוצה רדיאלית ומשיקית)', '### רכיבי תאוצה בתנועה מעגלית ברדיוס $R$
- **תאוצה רדיאלית (צנטריפטלית):** $a_r = -\frac{v^2}{R} = -\omega^2 R$ (תמיד אל מרכז המעגל, משנה את *כיוון* המהירות).
- **תאוצה משיקית:** $a_\theta = R\dot{\omega} = \frac{dv}{dt}$ (משנה את *גודל* המהירות).', '**דוגמה פתורה (ליביו #24):** מסה נקודתית מחליקה ממנוחה מראש כיפה כדורית חלקה ברדיוס $R$. באיזה גובה היא מתנתקת?

משימור אנרגיה: $\frac{1}{2}mv^2 = mgR(1-\sin\theta)$. ברדיאלי: $mg\sin\theta - N = \frac{mv^2}{R}$.
בהתנתקות $N=0 \implies g\sin\theta = 2g(1-\sin\theta) \implies \sin\theta = \frac{2}{3} \implies h = \frac{2}{3}R$.', '[{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[21,22,23,24],"note":"ליביו #21-24 — תנועה מעגלית ודוגמאות (מטוטלת קונית, כיפה)"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-02-U3', 'PHYS-02', 3, 'קינמטיקה בקואורדינטות קוטביות (1מ''): גזירת r̂, θ̂ ובעיות רדיוס משתנה', '### נוסחאות הזהב של המערכת הקוטבית (`1מ''`)
$$\vec{r} = r\hat{r}, \qquad \vec{v} = \dot{r}\hat{r} + r\dot{\theta}\hat{\theta}, \qquad \vec{a} = (\ddot{r} - r\dot{\theta}^2)\hat{r} + (r\ddot{\theta} + 2\dot{r}\dot{\theta})\hat{\theta}$$
- שימו לב ל-4 איברי התאוצה: רדיאלית ישירה ($\ddot{r}$), צנטריפטלית ($-r\dot{\theta}^2$), זוויתית ($r\ddot{\theta}$), וקוריוליס ($2\dot{r}\dot{\theta}$).', '**דוגמה פתורה:** חלקיק נע על ספירלה $r(\theta) = k\theta$ כך ש-$\dot{\theta} = \omega = \text{const}$. מצא $|\vec{v}|$ ו-$\vec{a}$.

$r(t) = k\omega t \implies \dot{r} = k\omega,\; \ddot{r} = 0$. לכן $\vec{v} = k\omega\hat{r} + k\omega^2 t\hat{\theta}$, $|\vec{v}| = k\omega\sqrt{1 + \omega^2 t^2}$, ו-$\vec{a} = (-k\omega^3 t)\hat{r} + (2k\omega^2)\hat{\theta}$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[5,6],"note":"דדו #05-06 — קינמטיקה בקואורדינטות קוטביות (1מ'')"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-03-U1', 'PHYS-03', 1, 'חוקי ניוטון, תרשים כוחות (FBD), אילוצים וחיכוך סטטי/קינטי', '### מתודולוגיית תרשים כוחות (FBD) וחיכוך
- **חיכוך סטטי:** $f_s \le \mu_s N$ — ערכו נקבע משיווי המשקל (ולא אוטומטית $\mu_s N$, רק על סף החלקה!).
- **חיכוך קינטי:** $f_k = \mu_k N$ בכיוון מנוגד למהירות היחסית.
- בגלגלות נעות: רשמו תחילה את **משוואת אילוץ אורך החוט** וגזרו פעמיים למציאת קשר התאוצות!', '**דוגמה פתורה:** בלוק $m$ על משטח אופקי עם $\mu_s = 0.5$ נמשך בזווית $\theta$ מעל האופק. מהו הכוח המינימלי $F_{\min}$ להתחלת תנועה?

$N = mg - F\sin\theta$. סף תנועה: $F\cos\theta = \mu_s(mg - F\sin\theta) \implies F(\theta) = \frac{\mu_s mg}{\cos\theta + \mu_s\sin\theta}$.
המכנה מקסימלי כאשר $\tan\theta = \mu_s$, ואז $F_{\min} = \frac{\mu_s mg}{\sqrt{1 + \mu_s^2}}$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[4],"note":"דדו #04 — חוקי התנועה של ניוטון"},{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[11,12,13,14,15,16],"note":"ליביו #11-16 — חוקי ניוטון, מתיחות וחיכוך"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-03-U2', 'PHYS-03', 2, 'משוואות תנועה דיפרנציאליות (כוח תלוי מהירות/זמן) ותנאי התחלה', '### פתרון $m\dot{v} = F(v, t, x)$
- כוח גרר ליניארי בנפילה: $m\dot{v} = mg - bv \implies v(t) = v_T(1 - e^{-bt/m})$ כאשר **מהירות סופית (טרמינלית)** $v_T = \frac{mg}{b}$.
- כוח תלוי מיקום $F(x)$: משתמשים ב-$a = v\frac{dv}{dx} \implies \frac{1}{2}m(v^2 - v_0^2) = \int_{x_0}^x F(x'')\,dx''$.', '**דוגמה פתורה:** חלקיק שמסתו $m$ מוטל ממנוחה בנוזל עם $F_{\text{drag}} = -cv^2$. מצא את המהירות הטרמינלית $v_T$.

בשיווי משקל דינמי ($\dot{v}=0$): $mg - cv_T^2 = 0 \implies v_T = \sqrt{\frac{mg}{c}}$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[7],"note":"דדו #07 — משוואות תנועה, תנאי התחלה ואינטגרציה"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-03-U3', 'PHYS-03', 3, 'חוק שני כקצב שינוי תנע וכוח מחומר זורם', '### כוח מסילון/חומר זורם
כאשר זרם מים/חול בקצב מסה $\dot{m} = \rho A v$ פוגע בקיר ונעצר (או מוחזר), הכוח על הקיר הוא:
$$F = \left|\frac{\Delta p}{\Delta t}\right| = \dot{m}|\Delta v|$$', '**דוגמה פתורה:** סילון מים במהירות $v = 10\text{ m/s}$ וספיקת מסה $\dot{m} = 2\text{ kg/s}$ פוגע אנכית בקיר ומחליק לאורכו ($v_{\text{final},\perp} = 0$). מה הכוח על הקיר?

$F = \dot{m}\Delta v = 2 \cdot 10 = 20\text{ N}$ (אם היה ניתז לאחור אלסטית באותה מהירות — הכוח היה כפול: $40\text{ N}$).', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[8],"note":"דדו #08 — המשך משוואות תנועה וכוח מחומר זורם"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-04-U1', 'PHYS-04', 1, 'מערכות אינרציאליות, טרנספורמציית גליליי ומערכות מואצות ליניארית', '### גליליי וכוח מדומה במערכת מואצת ליניארית
- במערכת הנעה בתאוצה קווית $\vec{a}_0$ יחסית למערכת אינרציאלית, החוק השני של ניוטון במערכת המואצת הוא:
$$m\vec{a}'' = \vec{F}_{\text{real}} - m\vec{a}_0$$
- עקרון השקילות (מקומי): במעלית/קרון בתאוצה $\vec{a}_0$, מגדירים $\vec{g}_{\text{eff}} = \vec{g} - \vec{a}_0$.', '**דוגמה פתורה:** מטוטלת תלויה בתקרת קרון המאיץ אופקית בתאוצה $a_0$. מצא את זווית שיווי המשקל $\theta$ והמתיחות $T$.

במערכת הקרון: $T\sin\theta = ma_0$ ו-$T\cos\theta = mg$. לכן $\tan\theta = \frac{a_0}{g}$ ו-$T = m\sqrt{g^2 + a_0^2}$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[9,10],"note":"דדו #09 גליליי; #10 מערכות מואצות ליניארית"},{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[42],"note":"ליביו #42 — מערכות מואצות"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-04-U2', 'PHYS-04', 2, 'מערכות מסתובבות (1מ''): כוח צנטריפוגלי וכוח קוריוליס', '### משוואת התנועה במערכת מסתובבת בקצב קבוע $\vec{\omega}$
$$m\vec{a}'' = \vec{F}_{\text{real}} \underbrace{- m\vec{\omega}\times(\vec{\omega}\times\vec{r}'')}_{\vec{F}_{\text{cf}} \text{ (צנטריפוגלי)}} \underbrace{- 2m\vec{\omega}\times\vec{v}''}_{\vec{F}_{\text{cor}} \text{ (קוריוליס)}}$$
- אם $\vec{\omega}$ משתנה בזמן נוסף גם כוח אוילר $-m\dot{\vec{\omega}}\times\vec{r}''$.
- **תכונת מפתח:** כוח קוריוליס ניצב ל-$\vec{v}''$ ולכן **אינו מבצע עבודה** במערכת המסתובבת; כוח צנטריפוגלי הוא כוח משמר שפוטנציאלו $U_{\text{cf}} = -\frac{1}{2}m\omega^2 r_\perp^2$!', '**דוגמה פתורה:** חרוז משוחרר ממנוחה במרחק $r_0$ על מוט אופקי חלק המסתובב במהירות זוויתית קבועה $\omega$. מצא את מהירותו הרדיאלית $\dot{r}$ כפונקציה של $r$ ואת הכוח הנורמלי מהמוט.

1. משימור אנרגיה במערכת המסתובבת (קוריוליס והנורמל לא עושים עבודה!): $\frac{1}{2}m\dot{r}^2 - \frac{1}{2}m\omega^2 r^2 = -\frac{1}{2}m\omega^2 r_0^2 \implies \dot{r} = \omega\sqrt{r^2 - r_0^2}$.
2. בכיוון $\hat{\theta}$: $N + F_{\text{cor},\theta} = 0 \implies N = 2m\omega\dot{r} = 2m\omega^2\sqrt{r^2 - r_0^2}$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[11,12],"note":"דדו #11-12 — מערכות מסתובבות, כוח צנטריפוגלי וקוריוליס (1מ'')"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-04-U3', 'PHYS-04', 3, '[סדר מתוקן: דדו #17] יישומי כוח קוריוליס על פני כדור הארץ', '### קוריוליס בחצי הכדור הצפוני והדרומי
בחצי הכדור הצפוני, רכיב $\vec{\omega}$ האנכי מצביע החוצה (מעלה) בקו רוחב $\lambda$: $\omega_z = \omega\sin\lambda$.
- לכן $\vec{F}_{\text{cor}} = -2m\vec{\omega}\times\vec{v}''$ מסיט גוף הנע אופקית **ימינה** לכיוון תנועתו בחצי הכדור הצפוני (ושמאלה בדרומי), וגוף נופל חופשית מוסט **מזרחה**!', '**דוגמה פתורה:** גוף נופל ממנוחה מגובה $h$ בקו המשווה ($\lambda=0$, $\vec{\omega}$ צפונה). לאיזה כיוון הוא סוטה ומה סדר הגודל?

$\vec{v}'' \approx -gt\hat{z}$, $\vec{\omega} = \omega\hat{y}$ (צפונה). לכן $-2m(\omega\hat{y})\times(-gt\hat{z}) = +2m\omega g t\,\hat{x}$ (**מזרחה**!). באינטגרציה כפולה: $\Delta x = \frac{1}{3}\omega g t^3$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[17],"note":"דדו #17 (1מ'') — המשך כוח קוריוליס ותרגיל הנהר המתוקן (הוזז מסדר הפלייליסט לכאן!)"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-05-U1', 'PHYS-05', 1, 'עבודה כאינטגרל קווי, משפט עבודה-אנרגיה קינטית והספק', '### משפט עבודה-אנרגיה
$$W_{\text{total}} = \int_A^B \vec{F}_{\text{net}}\cdot d\vec{r} = \Delta E_k = \frac{1}{2}mv_B^2 - \frac{1}{2}mv_A^2$$
- **הספק רגעי:** $P = \frac{dW}{dt} = \vec{F}\cdot\vec{v}$.', '**דוגמה פתורה:** חשב את העבודה של $\vec{F} = (2xy, x^2)$ לאורך המסלול $y = x^2$ מ-$(0,0)$ ל-$(1,1)$.

$d\vec{r} = (dx, 2x\,dx)$, לכן $\vec{F}\cdot d\vec{r} = (2x^3 + 2x^3)\,dx = 4x^3\,dx \implies W = \int_0^1 4x^3\,dx = 1\text{ J}$ (שימו לב: $\vec{F} = \nabla(x^2 y)$ משמר, ואכן $x^2 y|_{(0,0)}^{(1,1)} = 1$!).', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[13],"note":"דדו #13 — עבודה, משפט עבודה-אנרגיה וכוח משמר"},{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[17,18,20],"note":"ליביו #17-18, #20 (הספק)"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-05-U2', 'PHYS-05', 2, 'כוחות משמרים, פונקציית פוטנציאל U(r) ושימור אנרגיה מכנית', '### כוח משמר ופוטנציאל
כוח משמר מקיים: עבודתו תלויה רק בנקודות הקצה ($\oint \vec{F}\cdot d\vec{r} = 0$), ומתקיים $\vec{F} = -\nabla U$ (במימד אחד: $F(x) = -\frac{dU}{dx}$).
- בהימצא כוחות לא-משמרים (כגון חיכוך): $\Delta E_{\text{mech}} = \Delta(E_k + U) = W_{\text{nc}}$.', '**דוגמה פתורה:** קפיץ קבוע $k$ מתוח מהארכה $x_1$ להארכה $x_2$. הראה מדוע העבודה היא $\frac{1}{2}k(x_2^2 - x_1^2)$ ולא $\frac{1}{2}k(x_2 - x_1)^2$.

$W_{\text{ext}} = \int_{x_1}^{x_2} kx\,dx = \frac{1}{2}k(x_2^2 - x_1^2)$ — משום שהכוח גדל ליניארית עם ההארכה (דגש מפורש אצל ליביו #20).', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[13,14],"note":"כוח משמר, פוטנציאל ושימור אנרגיה"},{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[19,20],"note":"דוגמאות שימור אנרגיה וקפיצים"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-05-U3', 'PHYS-05', 3, 'ניתוח עקומת פוטנציאל U(x): שיווי משקל יציב/רופף ונקודות מפנה', '### קריאת גרף $U(x)$
- **נקודות שיווי משקל:** $U''(x_0) = 0$ ($F = 0$). **יציב** אם $U''''(x_0) > 0$ (מינימום — ואז תנודות קטנות הן הרמוניות עם $\omega = \sqrt{U''''(x_0)/m}$!); **רופף** אם $U''''(x_0) < 0$.
- **אזורים מותרים:** $E \ge U(x)$; ב-$E = U(x)$ נמצאות **נקודות המפנה** ($v=0$).', '**דוגמה פתורה:** עבור $U(x) = \frac{a}{x^2} - \frac{b}{x}$ ($a,b>0$), מצא את נקודת שיווי המשקל וקבע יציבותה.

$U''(x) = -\frac{2a}{x^3} + \frac{b}{x^2} = 0 \implies x_0 = \frac{2a}{b}$. נגזרת שנייה: $U''''(x_0) = \frac{6a}{x_0^4} - \frac{2b}{x_0^3} = \frac{b^4}{8a^3} > 0$ ← **שיווי משקל יציב**.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[14,15],"note":"דדו #14-15 — שיווי משקל, אנרגיית קשר ודוגמאות"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-06-U1', 'PHYS-06', 1, 'מרכז מסה (בדיד ורציף) ותנועת מרכז המסה', '### מרכז המסה
$\vec{R}_{\text{cm}} = \frac{\sum m_i\vec{r}_i}{M} = \frac{1}{M}\int \vec{r}\,dm$.
- החוק השני למערכת: $\vec{F}_{\text{ext}} = M\vec{A}_{\text{cm}} = \frac{d\vec{P}_{\text{total}}}{dt}$ — כוחות פנימיים מתבטלים בזוגות (חוק ג'').', '**דוגמה פתורה:** מצא את מרכז המסה של מוט דק באורך $L$ שצפיפותו האורכית $\lambda(x) = \alpha x$.

$M = \int_0^L \alpha x\,dx = \frac{1}{2}\alpha L^2$, ו-$\int_0^L x(\alpha x)\,dx = \frac{1}{3}\alpha L^3 \implies x_{\text{cm}} = \frac{2}{3}L$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[19],"note":"דדו #19 — מרכז מסה ותנועת מערכת חלקיקים"},{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[43],"note":"ליביו #43 — מרכז המסה"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-06-U2', 'PHYS-06', 2, 'שימור תנע, התנגשויות אלסטיות/פלסטיות ומערכת מרכז המסה', '### התנגשויות ומערכת מרכז המסה (CM)
- בהתנגשות אלסטית 1D: המהירות היחסית מתהפכת ($v_1 - v_2 = -(u_1 - u_2)$) — ליניארי ומהיר בהרבה ממשוואת האנרגיה הריבועית!
- במערכת CM, בהתנגשות אלסטית 1D כל חלקיק פשוט הופך את מהירותו: $u_i^* = -v_i^*$.', '**דוגמה פתורה:** כדור $m$ במהירות $v_0$ מתנגש אלסטית מצחית בכדור $3m$ במנוחה. מצא את המהירויות לאחר ההתנגשות.

$v_{\text{cm}} = \frac{m v_0}{4m} = \frac{v_0}{4}$. ב-CM: $v_1^* = \frac{3}{4}v_0 \mapsto -\frac{3}{4}v_0$, $v_2^* = -\frac{1}{4}v_0 \mapsto +\frac{1}{4}v_0$.
בחזרה למעבדה: $u_1 = -\frac{1}{2}v_0$, $u_2 = +\frac{1}{2}v_0$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[20],"note":"דדו #20 — שימור תנע והתנגשויות"},{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[25,26,27,28,29],"note":"ליביו #25-29 — מתקף, תנע והתנגשויות"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-06-U3', 'PHYS-06', 3, 'מערכות עם מסה משתנה (1מ''): משוואת הטיל ושרשראות נופלות', '### משוואת התנועה למסה משתנה
⚠️ **זהירות!** ב-$F_{\text{ext}} = \frac{d(mv)}{dt}$ צריך לעקוב אחר *אותה* קבוצת מסה! המשוואה הנכונה למסה $m(t)$ הקולטת/פולטת מסה במהירות יחסית $\vec{u}_{\text{rel}} = \vec{v}_{\text{dm}} - \vec{v}$ היא:
$$m\frac{d\vec{v}}{dt} = \vec{F}_{\text{ext}} + \vec{u}_{\text{rel}}\frac{dm}{dt}$$
- **משוואת הטיל (ציאולקובסקי, $F_{\text{ext}}=0$):** $v(t) - v_0 = u_{\text{ex}}\ln\left(\frac{m_0}{m(t)}\right)$.', '**דוגמה פתורה:** טיל ממנוחה בחלל פולט גז במהירות יחסית $u_{\text{ex}} = 2000\text{ m/s}$ עד שמסתו יורדת ל-$\frac{1}{e}$ ממסתו ההתחלתית. מה מהירותו?

$v = u_{\text{ex}}\ln(m_0 / (m_0/e)) = 2000\ln(e) = 2000\text{ m/s}$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[16,18],"note":"דדו #16 ו-#18 — מערכות עם מסה משתנה (1מ'')"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-07-U1', 'PHYS-07', 1, 'מומנט התמדה (I), חישוב באינטגרציה ומשפט שטיינר', '### מומנט התמדה ומשפט שטיינר (הצירים המקבילים)
$I = \int r_\perp^2\,dm$. **משפט שטיינר:** $I_P = I_{\text{cm}} + Md^2$ (ציר מקביל במרחק $d$ ממרכז המסה!).
- ערכי יסוד חובה: מוט סביב מרכז $\frac{1}{12}ML^2$ (סביב קצה $\frac{1}{3}ML^2$); דסקה/גליל מלא $\frac{1}{2}MR^2$; טבעת $MR^2$; כדור מלא $\frac{2}{5}MR^2$.', '**דוגמה פתורה:** חשב את מומנט ההתמדה של דסקה מלאה $(M, R)$ סביב ציר ניצב לדסקה העובר בשפתה.

לפי שטיינר: $I_{\text{edge}} = I_{\text{cm}} + MR^2 = \frac{1}{2}MR^2 + MR^2 = \frac{3}{2}MR^2$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[21,22],"note":"דדו #21 מומנט התמדה; #22 שטיינר ושימור תנע זוויתי"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-07-U2', 'PHYS-07', 2, 'תנע זוויתי (L), שימור תנע זוויתי והתנגשויות עם גוף צפיד', '### משוואת התנע הזוויתי
$\vec{L}_O = \vec{r}\times\vec{p}$, ו-$\frac{d\vec{L}_O}{dt} = \vec{\tau}_{\text{ext}, O}$ (ביחס לראשית קבועה או למרכז המסה!).
- בהתנגשות קליע במוט תלוי על ציר: התנע הקווי **אינו נשמר** (יש כוח מהציר!), אך התנע הזוויתי סביב הציר **כן נשמר** כי למומנט כוח הציר זרוע 0!', '**דוגמה פתורה:** קליע $(m, v)$ נתקע בקצה התחתון של מוט $(M, L)$ התלוי על ציר בקצהו העליון. מצא את $\omega$ מיד לאחר ההתנגשות.

שימור $L$ סביב הציר: $mvL = \left(\frac{1}{3}ML^2 + mL^2\right)\omega \implies \omega = \frac{mv}{\left(\frac{M}{3} + m\right)L}$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[22],"note":"דדו #22 — שימור תנע זוויתי ומומנטים"},{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[38,39,40,41],"note":"ליביו #38-41 — מומנטים וסטטיקה"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-07-U3', 'PHYS-07', 3, 'דינמיקה של גוף צפיד (1מ''), אנרגיה וגלגול ללא החלקה', '### גלגול ללא החלקה ואנרגיה כוללת
- תנאי גלגול ללא החלקה על משטח נח: $v_{\text{cm}} = \omega R$ ו-$a_{\text{cm}} = \alpha R$.
- **אנרגיה קינטית (משפט קניג):** $E_k = \frac{1}{2}Mv_{\text{cm}}^2 + \frac{1}{2}I_{\text{cm}}\omega^2$.
- בגלגול ללא החלקה, החיכוך הוא **סטטי** ואינו מבצע עבודה (נקודת המגע במנוחה רגעית!).', '**דוגמה פתורה:** גליל מלא ($I = \frac{1}{2}MR^2$) מתגלגל ללא החלקה במורד מישור בזווית $\theta$. מצא $a_{\text{cm}}$ ואת $f_s$.

1. $Mg\sin\theta - f_s = Ma$, ומומנטים סביב CM: $f_s R = \frac{1}{2}MR^2 \cdot \frac{a}{R} \implies f_s = \frac{1}{2}Ma$.
2. נציב: $Mg\sin\theta = \frac{3}{2}Ma \implies a = \frac{2}{3}g\sin\theta$, ו-$f_s = \frac{1}{3}Mg\sin\theta$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[23,24],"note":"דדו #23-24 — דינמיקה של גופים צפידים וגלגול ללא החלקה (1מ'')"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-07-U4', 'PHYS-07', 4, '[סדר מתוקן: דדו #29-30] משפט הצירים המקבילים לתנע זוויתי ומומנטים (1מ'')', '### פירוק תנע זוויתי ומומנטים סביב נקודה כללית $O$
$$\vec{L}_O = \vec{R}_{\text{cm}}\times M\vec{V}_{\text{cm}} + \vec{L}_{\text{cm}}$$
- משוואת המומנטים $\vec{\tau}_{\text{ext},\text{cm}} = \frac{d\vec{L}_{\text{cm}}}{dt}$ תקפה **תמיד** סביב מרכז המסה — אפילו אם מרכז המסה מאיץ!
- לעומת זאת, סביב נקודה מאיצה שרירותית $Q$ מתווסף מומנט מדומה $-(\vec{R}_{\text{cm}}-\vec{r}_Q)\times M\vec{a}_Q$.', '**דוגמה פתורה:** גליל נזרק אופקית על משטח עם חיכוך $\mu_k$ במהירות $v_0$ וללא סיבוב ($\omega_0=0$). מתי יתחיל גלגול ללא החלקה?

$a = -\mu_k g \implies v(t) = v_0 - \mu_k g t$. סביב CM: $\alpha = \frac{\mu_k Mg R}{\frac{1}{2}MR^2} = \frac{2\mu_k g}{R} \implies \omega(t) = \frac{2\mu_k g}{R}t$.
גלגול ללא החלקה כש-$v(t) = \omega(t)R \implies v_0 - \mu_k g t = 2\mu_k g t \implies t^* = \frac{v_0}{3\mu_k g}$ ו-$v^* = \frac{2}{3}v_0$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[29,30],"note":"דדו #29-30 (1מ'') — משפטים ודוגמאות בגוף צפיד (הוזזו מלב יחסות פרטית לכאן!)"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-08-U1', 'PHYS-08', 1, 'חוק הכבידה העולמי של ניוטון ומשפט הקליפות הכדוריות', '### חוק הכבידה ומשפט הקליפות של ניוטון
$\vec{F} = -\frac{GMm}{r^2}\hat{r}$.
- **משפט הקליפות:** (1) מחוץ לקליפה כדורית אחידה, הכוח זהה לכוח ממסה נקודתית במרכז; (2) **בתוך** קליפה כדורית חלולה, הכוח השקול הוא **אפס**!
- מכאן שבתוך כדור אחיד ברדיוס $R$, הכוח פרופורציוני ל-$r$: $F(r) = -\frac{GMm}{R^3}r$ (מתנד הרמוני במנהרה דרך כדור הארץ!).', '**דוגמה פתורה:** מהו זמן המחזור של תנודה במנהרה קדוחה דרך מרכז כדור הארץ (צפיפות אחידה)?

$m\ddot{r} = -\frac{GMm}{R^3}r = -m\frac{g}{R}r \implies \omega = \sqrt{\frac{g}{R}} \implies T = 2\pi\sqrt{\frac{R}{g}} \approx 84\text{ דקות}$ (זהה לזמן הקפת לוויין נמוך!).', '[{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[34,36],"note":"ליביו #34 חוק הכבידה; #36 הוכחת משפט הקליפות הכדוריות"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-08-U2', 'PHYS-08', 2, 'אנרגיה פוטנציאלית כבידתית, מהירות מילוט ומסלולים קשורים', '### אנרגיה וסיווג מסלולים
$U(r) = -\frac{GMm}{r}$ (מאופסת באינסוף). האנרגיה הכוללת $E = \frac{1}{2}mv^2 - \frac{GMm}{r}$:
- $E < 0$: מסלול **קשור** (אליפסה/מעגל); במסלול מעגלי $E = -\frac{GMm}{2r} = -E_k$ (משפט הוויריאל).
- $E = 0$: **מהירות מילוט** $v_{\text{esc}} = \sqrt{\frac{2GM}{R}}$ (מסלול פרבולי); $E > 0$: מסלול היפרבולי.', '**דוגמה פתורה:** לוויין במסלול מעגלי ברדיוס $r$ מקבל דחף רגעי משיקי. בכמה יש להגדיל את מהירותו כדי שיימלט לחלל?

$v_{\text{circ}} = \sqrt{\frac{GM}{r}}$, $v_{\text{esc}} = \sqrt{\frac{2GM}{r}} = \sqrt{2}\,v_{\text{circ}}$, לכן יש להגדיל פי $\sqrt{2}$ (תוספת של כ-41.4%).', '[{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[35,37],"note":"ליביו #35 ו-#37 — אנרגיה כבידתית, מהירות מילוט ודוגמאות"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-08-U3', 'PHYS-08', 3, 'שלושת חוקי קפלר, שימור תנע זוויתי ופוטנציאל אפקטיבי', '### חוקי קפלר מתוך חוקי השימור
1. מסלולים אליפטיים כשהשמש במוקד ($E = -\frac{GMm}{2a}$ תלויה רק בחצי הציר הגדול $a$!).
2. **חוק השטחים:** בכוח מרכזי $\vec{\tau}=0 \implies \vec{L}=\text{const} \implies \frac{dA}{dt} = \frac{L}{2m} = \text{const}$ (בפרט $r_{\min}v_{\max} = r_{\max}v_{\min}$).
3. **חוק קפלר השלישי:** $T^2 = \frac{4\pi^2}{GM}a^3$.', '**דוגמה פתורה:** לוויין במסלול אליפטי סביב כוכב מגיע למרחק מינימלי $r_p$ ולמקסימלי $r_a = 3r_p$. מה היחס $\frac{v_p}{v_a}$?

משימור תנע זוויתי (בפריגיאה ואפוגיאה $\vec{v} \perp \vec{r}$): $m r_p v_p = m r_a v_a \implies \frac{v_p}{v_a} = \frac{r_a}{r_p} = 3$.', '[{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[34,37],"note":"ליביו #34, #37 — שלושת חוקי קפלר"},{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[22],"note":"דדו #22 — הוכחת חוק השטחים משימור L"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-09-U1', 'PHYS-09', 1, 'תנודות הרמוניות פשוטות (SHM), מטוטלת פיזיקלית וחיבור קפיצים', '### המתנד ההרמוני הפשוט
$\ddot{x} + \omega_0^2 x = 0 \implies x(t) = A\cos(\omega_0 t + \varphi)$.
- קפיץ-מסה: $\omega_0 = \sqrt{k/m}$; חיבור במקביל $k_{\text{eff}} = k_1+k_2$; בטור $\frac{1}{k_{\text{eff}}} = \frac{1}{k_1} + \frac{1}{k_2}$.
- **מטוטלת פיזיקלית (זוויות קטנות):** $I\ddot{\theta} = -Mgd\theta \implies \omega_0 = \sqrt{\frac{Mgd}{I}}$.', '**דוגמה פתורה:** מוט אחיד באורך $L$ תלוי כמטוטלת פיזיקלית מקצהו העליון. מצא את זמן המחזור לתנודות קטנות.

$I = \frac{1}{3}ML^2$ ו-$d = \frac{L}{2}$, לכן $\omega_0 = \sqrt{\frac{Mg(L/2)}{\frac{1}{3}ML^2}} = \sqrt{\frac{3g}{2L}} \implies T = 2\pi\sqrt{\frac{2L}{3g}}$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[25],"note":"דדו #25 — תנודות הרמוניות פשוטות"},{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[30,31,32,33],"note":"ליביו #30-33 — SHM, דוגמאות וחיבור קפיצים"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-09-U2', 'PHYS-09', 2, 'תנודות הרמוניות מרוסנות (תת-ריסון, ריסון קריטי ועל-ריסון)', '### משוואת המתנד המרוסן
$\ddot{x} + 2\gamma\dot{x} + \omega_0^2 x = 0$ (כאשר $2\gamma = b/m$). נציב $x = e^{\lambda t} \implies \lambda = -\gamma \pm \sqrt{\gamma^2 - \omega_0^2}$:
1. **תת-ריסון ($\gamma < \omega_0$):** תנודות דועכות $x(t) = Ae^{-\gamma t}\cos(\omega_d t + \varphi)$ עם $\omega_d = \sqrt{\omega_0^2 - \gamma^2}$.
2. **ריסון קריטי ($\gamma = \omega_0$):** החזרה המהירה ביותר לשיווי משקל ללא תנודות: $x(t) = (A + Bt)e^{-\gamma t}$.
3. **על-ריסון ($\gamma > \omega_0$):** דעיכה אקספוננציאלית איטית של שני קבועי זמן.', '**דוגמה פתורה:** למתנד $m=1\text{ kg}, k=25\text{ N/m}$ מוסיפים מרסן $F_d = -b\dot{x}$. מהו $b$ לריסון קריטי?

$\omega_0 = \sqrt{k/m} = 5\text{ rad/s}$. נדרש $\gamma = \frac{b}{2m} = \omega_0 \implies b = 2m\omega_0 = 10\text{ N}\cdot\text{s/m}$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[26],"note":"דדו #26 — תנודות הרמוניות מרוסנות"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-09-U3', 'PHYS-09', 3, '[השלמת פער] תנודות מאולצות, מצב מתמיד (Steady State) ותהודה (Resonance)', '### תנודות מאולצות בשיטת הפאזור המרוכב (סינרגיה עם `ALG-01` ומעגלי RLC!)
עבור $\ddot{x} + 2\gamma\dot{x} + \omega_0^2 x = \frac{F_0}{m}\cos(\omega t)$, במצב המתמיד (לאחר שהחלק החולף דועך) נציב $x(t) = \text{Re}(z_0 e^{i\omega t})$:
$$z_0 = \frac{F_0/m}{(\omega_0^2 - \omega^2) + 2i\gamma\omega} \implies A(\omega) = \frac{F_0/m}{\sqrt{(\omega_0^2 - \omega^2)^2 + 4\gamma^2\omega^2}}, \quad \tan\delta = \frac{2\gamma\omega}{\omega_0^2 - \omega^2}$$
- **תהודת אמפליטודה:** מתקבלת ב-$\omega_{\text{res}} = \sqrt{\omega_0^2 - 2\gamma^2}$ (כאשר $\omega_0 > \sqrt{2}\gamma$); **תהודת הספק/מהירות** מתקבלת בדיוק ב-$\omega = \omega_0$!
- **גורם איכות $Q$:** $Q = \frac{\omega_0}{2\gamma}$ — ככל ש-$Q$ גדול יותר, שיא התהודה חד וגבוה יותר (בסיס ישיר למסנני תדר בהנדסת חשמל!).', '**דוגמה פתורה:** מתנד עם $\omega_0 = 10\text{ rad/s}$ ו-$\gamma = 1\text{ s}^{-1}$ מאולץ ע"י $F_0/m = 20\text{ m/s}^2$. מצא את אמפליטודת המצב המתמיד ב-$\omega = \omega_0$ ואת תדר תהודת האמפליטודה.

1. ב-$\omega = \omega_0 = 10$: $A(\omega_0) = \frac{20}{2\gamma\omega_0} = \frac{20}{2\cdot 1\cdot 10} = 1\text{ m}$ (ופיגור פאזה $\delta = \frac{\pi}{2}$).
2. תדר שיא האמפליטודה: $\omega_{\text{res}} = \sqrt{100 - 2} = \sqrt{98} \approx 9.90\text{ rad/s}$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[26],"note":"הרצאה #26 של פרופ'' שלמה דדו — תנודות מרוסנות (הבסיס הישיר לתנודות מאולצות ותהודה)"},{"source":"livio","instructor":"פרופ'' מריו ליביו","playlist_id":"PLC5F5D57E843B310B","playlist_url":"https://www.youtube.com/playlist?list=PLC5F5D57E843B310B","items":[33],"note":"הרצאה #33 של פרופ'' מריו ליביו — מתנד הרמוני ותכונות התהודה"}]'::jsonb, 50, 'gap_filler') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-10-U1', 'PHYS-10', 1, 'פוסטולטים של איינשטיין, התארכות הזמן והתקצרות האורך', '### גורם לורנץ, זמן עצמי ואורך עצמי
$\beta = \frac{v}{c}$, $\gamma = \frac{1}{\sqrt{1 - \beta^2}} \ge 1$.
- **התארכות הזמן:** $\Delta t = \gamma \Delta\tau$, כאשר $\Delta\tau$ הוא **הזמן העצמי** (נמדד ע"י שעון אחד הנמצא בשני המאורעות).
- **התקצרות האורך:** $L = \frac{L_0}{\gamma}$ (רק לאורך כיוון התנועה!), כאשר $L_0$ הוא **האורך העצמי** במערכת המנוחה של העצם.', '**דוגמה פתורה:** מיואון בעל זמן חיים עצמי $\tau_0 = 2.2\,\mu\text{s}$ נע במהירות $v = 0.99c$ ($\gamma \approx 7.09$). מה המרחק הממוצע שיעבור במערכת כדור הארץ?

$\Delta t = \gamma\tau_0 \approx 15.6\,\mu\text{s} \implies d = v\Delta t \approx 0.99 \cdot 3\times 10^8 \cdot 15.6\times 10^{-6} \approx 4.63\text{ km}$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[27,28,31],"note":"דדו #27-28, #31 — פוסטולטים, התארכות זמן והתקצרות אורך"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-10-U2', 'PHYS-10', 2, 'טרנספורמציית לורנץ, יחסיות הבו-זמניות ואינווריאנט המרחב-זמן', '### טרנספורמציית לורנץ (תצורה סטנדרטית בכיוון $x$)
$$x'' = \gamma(x - vt), \qquad t'' = \gamma\left(t - \frac{vx}{c^2}\right), \qquad y'' = y, \qquad z'' = z$$
- **אינווריאנט המרחב-זמן:** $(\Delta s)^2 = (c\Delta t)^2 - (\Delta x)^2 - (\Delta y)^2 - (\Delta z)^2$ זהה בכל מערכת אינרציאלית!
- **הפרש סינכרון ("שעון מוביל מפגר"):** שני שעונים מסונכרנים במערכת $S''$ במרחק $L_0$ זה מזה נראים ב-$S$ כלא מסונכרנים בהפרש $\Delta t'' = \frac{vL_0}{c^2}$.', '**דוגמה פתורה:** שני מאורעות מתרחשים בו-זמנית ב-$S$ במרחק $\Delta x = 600\text{ m}$. מהו הפרש הזמנים $\Delta t''$ במערכת הנעה ב-$v = 0.6c$ ($\gamma = 1.25$)?

$\Delta t'' = \gamma\left(0 - \frac{v\Delta x}{c^2}\right) = -1.25 \cdot \frac{0.6 \cdot 600}{3\times 10^8} = -1.5\,\mu\text{s}$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[33,34],"note":"דדו #33-34 — טרנספורמציית לורנץ והשלכותיה"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-10-U3', 'PHYS-10', 3, 'אפקט דופלר היחסותי וחיבור מהירויות (מקביל וניצב)', '### חיבור מהירויות ודופלר יחסותי
$$u''_x = \frac{u_x - v}{1 - u_x v / c^2}, \qquad u''_y = \frac{u_y}{\gamma(1 - u_x v / c^2)}$$
- **דופלר יחסותי לאור (התקרבות במהירות $v$):** $f_{\text{obs}} = f_0\sqrt{\frac{1+\beta}{1-\beta}}$ (בהתרחקות מחליפים סימן $\beta$).', '**דוגמה פתורה:** שתי חלליות מתקרבות זו לזו, כל אחת במהירות $0.8c$ יחסית לכדור הארץ. מה מהירותה של אחת יחסית לשנייה?

$u_{\text{rel}} = \frac{0.8c + 0.8c}{1 + (0.8)(0.8)} = \frac{1.6c}{1.64} = \frac{40}{41}c \approx 0.976c < c$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[31,32,34],"note":"דדו #31-32 דופלר קלאסי ויחסותי; #32,#34 חיבור מהירויות מקביל וניצב"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-10-U4', 'PHYS-10', 4, 'פרדוקסים ביחסות פרטית (1מ''): פרדוקס התאומים, הסולם והאסם', '### פתרון הפרדוקסים הקלאסיים
- **פרדוקס התאומים:** אין סימטריה! התאום הטס מחליף מערכת אינרציאלית בנקודת ההיפוך (מאיץ), וכתוצאה מכך "מדלג" על פרק זמן שלם על שעון התאום שנשאר על כדור הארץ — לכן התאום הטס חוזר צעיר יותר.
- **פרדוקס הסולם והאסם:** נפתר במלואו דרך **יחסיות הבו-זמניות** (סגירת שתי הדלתות בו-זמנית במערכת האסם אינה בו-זמנית במערכת הסולם!).', '**דוגמה פתורה:** תאום טס לכוכב במרחק $4\text{ שנות אור}$ במהירות $0.8c$ ($\gamma = \frac{5}{3}$) וחוזר מיד באותה מהירות. בכמה הזדקן כל תאום?

- בכדור הארץ: $T_{\text{earth}} = 2 \cdot \frac{4}{0.8} = 10\text{ שנים}$.
- בתאום הטס: $T_{\text{twin}} = \frac{T_{\text{earth}}}{\gamma} = 10 \cdot \frac{3}{5} = 6\text{ שנים}$ (צעיר ב-4 שנים!).', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[35,36],"note":"דדו #35-36 — פרדוקסים בתורת היחסות הפרטית (1מ'')"}]'::jsonb, 45, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-11-U1', 'PHYS-11', 1, 'תנע יחסותי, אנרגיה יחסותית והקשר E² = (pc)² + (mc²)²', '### משוואות הדינמיקה היחסותית
$$\vec{p} = \gamma m\vec{v}, \qquad E = \gamma mc^2 = mc^2 + E_k, \qquad E^2 = (pc)^2 + (mc^2)^2$$
- קשר מהיר ושימושי ביותר: $\vec{v} = \frac{\vec{p}c^2}{E}$.
- **עבור פוטון ($m = 0$):** $E = pc = h\nu = \frac{hc}{\lambda}$.', '**דוגמה פתורה:** חלקיק שמסתו $m$ נע עם אנרגיה קינטית שווה לאנרגיית המנוחה שלו ($E_k = mc^2$). מצא את $\gamma$, $v$ ו-$p$.

$E = E_k + mc^2 = 2mc^2 \implies \gamma = 2 \implies v = \frac{\sqrt{3}}{2}c$, ו-$pc = \sqrt{E^2 - (mc^2)^2} = \sqrt{3}\,mc^2 \implies p = \sqrt{3}\,mc$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[37],"note":"דדו #37 — תנע ואנרגיה יחסותיים"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-11-U2', 'PHYS-11', 2, 'טרנספורמציית לורנץ ל-4-וקטור (E/c, p) ומערכת מרכז המסה היחסותית', '### 4-וקטור תנע-אנרגיה ומערכת CM
$$p''_x = \gamma\left(p_x - \frac{vE}{c^2}\right), \qquad E'' = \gamma(E - vp_x)$$
- **אינווריאנט המסה של מערכת חלקיקים:** $(E_{\text{tot}})^2 - (P_{\text{tot}} c)^2 = (M_{\text{inv}} c^2)^2$ שווה בכל מערכת אינרציאלית!
- מהירות מערכת מרכז המסה ($P^*_{\text{tot}} = 0$): $\vec{V}_{\text{cm}} = \frac{\vec{P}_{\text{tot}} c^2}{E_{\text{tot}}}$.', '**דוגמה פתורה:** שני פוטונים בעלי אנרגיה $E$ כל אחד נעים בזווית $90^\circ$ זה לזה. מהי המסה האינווריאנטית של המערכת?

$E_{\text{tot}} = 2E$, $|\vec{P}_{\text{tot}}|c = \sqrt{E^2 + E^2} = \sqrt{2}E$. לכן $M_{\text{inv}}c^2 = \sqrt{(2E)^2 - (\sqrt{2}E)^2} = \sqrt{2}E$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[38],"note":"דדו #38 — טרנספורמציית לורנץ לתנע ואנרגיה ומערכת CM"}]'::jsonb, 50, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-11-U3', 'PHYS-11', 3, 'פיזור קומפטון, התפרקויות ויצירה/השמדה של חלקיקים', '### פיזור קומפטון
פוטון באורך גל $\lambda$ הפוגע באלקטרון חופשי במנוחה ($m_e$) ומתפזר בזווית $\theta$ משנה את אורך גלו לפי:
$$\Delta\lambda = \lambda'' - \lambda = \frac{h}{m_e c}(1 - \cos\theta)$$
- **כלל חשוב:** פוטון יחיד בריק **אינו יכול** להפוך לזוג $e^+e^-$ (סתירה לשימור $E$ ו-$p$ יחד!) — נדרש גרעין סמוך לספיגת עודף התנע.', '**דוגמה פתורה:** פוזיטרוניום במנוחה ($m = 2m_e$) מתאיין לשני פוטונים. מה האנרגיה והזווית בין שני הפוטונים?

משימור תנע ($\vec{P}=0$): $\vec{p}_1 = -\vec{p}_2$ (זווית $180^\circ$, אנרגיות שוות). משימור אנרגיה: $2E_\gamma = 2m_e c^2 \implies E_\gamma = m_e c^2 = 0.511\text{ MeV}$.', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[39],"note":"דדו #39 — פיזור קומפטון ויצירה/השמדת חלקיקים"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;
INSERT INTO public.ee_atomic_units (id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ('PHYS-11-U4', 'PHYS-11', 4, 'אנרגיית סף (Threshold Energy) ואינווריאנטיות המסה (1מ'')', '### טריק הזהב של מבחני `01140071`: אנרגיית סף דרך אינווריאנט המסה!
בסף יצירת חלקיקים חדשים בתגובה $A + B \to C_1 + C_2 + \dots$, כל התוצרים נוצרים **במנוחה במערכת CM** ($P^*_{\text{tot}}=0$, $E^*_{\text{tot}} = \sum m_{\text{out}} c^2$).
משווים את האינווריאנט בין מערכת המעבדה (לפני) למערכת CM (אחרי):
$$E_{\text{lab,in}}^2 - (P_{\text{lab,in}} c)^2 = \left(\sum m_{\text{out}} c^2\right)^2$$', '**דוגמה פתורה (קלאסיקה בטכניון):** פרוטון ($m$) פוגע בפרוטון במנוחה ליצירת זוג פרוטון-אנטיפרוטון: $p + p \to p + p + p + \bar{p}$. מהי האנרגיה הקינטית המינימלית $E_{k,\text{th}}$ של הפרוטון הפוגע?

במעבדה: $E_{\text{tot}} = E_1 + mc^2$, $P_{\text{tot}}c = p_1 c$. אינווריאנט לפני:
$$(E_1 + mc^2)^2 - (p_1 c)^2 = \underbrace{E_1^2 - (p_1 c)^2}_{(mc^2)^2} + 2E_1 mc^2 + (mc^2)^2 = 2m^2c^4 + 2E_1 mc^2$$
בסף ב-CM: $(4mc^2)^2 = 16m^2c^4$. נשווה: $2E_1 mc^2 = 14m^2c^4 \implies E_1 = 7mc^2 \implies E_{k,\text{th}} = E_1 - mc^2 = 6mc^2$!', '[{"source":"dado","instructor":"פרופ'' שלמה דדו","playlist_id":"PLF24AB788F5E9C493","playlist_url":"https://www.youtube.com/playlist?list=PLF24AB788F5E9C493","items":[40,41,42],"note":"דדו #40 אנרגיית סף; #41 אינווריאנטיות המסה (1מ''); #42 תרגילים מסכמים (1מ'')"}]'::jsonb, 55, 'core') ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, checkpoint_type = EXCLUDED.checkpoint_type;

-- Seed: ee_exercises (129 All 129 Exercises)
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-01-T1-01', 'BRG-01', 'BRG-01-U1', 1, 'multiple_choice', 'שלילת טענה עם כמתים (ε-δ)', 'נתונה הטענה: $$\forall \varepsilon > 0 \; \exists \delta > 0 \; \forall x : (0 < |x - x_0| < \delta \implies |f(x) - L| < \varepsilon)$$
מהי **השלילה הלוגית המדויקת** של הטענה?', '[{"id":"A","label":"$\\exists \\varepsilon > 0 \\; \\forall \\delta > 0 \\; \\exists x : (0 < |x - x_0| < \\delta \\land |f(x) - L| \\ge \\varepsilon)$","is_correct":true},{"id":"B","label":"$\\exists \\varepsilon > 0 \\; \\forall \\delta > 0 \\; \\exists x : (0 < |x - x_0| < \\delta \\implies |f(x) - L| \\ge \\varepsilon)$","is_correct":false},{"id":"C","label":"$\\forall \\varepsilon > 0 \\; \\exists \\delta > 0 \\; \\exists x : (0 < |x - x_0| < \\delta \\land |f(x) - L| \\ge \\varepsilon)$","is_correct":false},{"id":"D","label":"$\\exists \\varepsilon \\le 0 \\; \\forall \\delta \\le 0 \\; \\exists x : (|f(x) - L| \\ge \\varepsilon)$","is_correct":false}]'::jsonb, '["בשלילת כמתים: $\\forall$ הופך ל-$\\exists$ ו-$\\exists$ הופך ל-$\\forall$, אך **תחום הכמת ($>0$) אינו מתהפך**.","שלילת גרירה $\\neg(P \\implies Q)$ שקולה ל-$P \\land \\neg Q$ (ולא לגרירה!)."]'::jsonb, 'התשובה הנכונה היא **A**.
1. הופכים כל כמת: $\forall\varepsilon>0 \mapsto \exists\varepsilon>0$, $\exists\delta>0 \mapsto \forall\delta>0$, $\forall x \mapsto \exists x$.
2. שוללים את הגרירה הפנימית: $\neg(P \implies Q) \equiv P \land \neg Q$, וכך מקבלים $0 < |x - x_0| < \delta \land |f(x) - L| \ge \varepsilon$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-01-T2-02', 'BRG-01', 'BRG-01-U4', 2, 'math_proof', 'אינדוקציה: אי-שוויון ברנולי', 'הוכח באינדוקציה מתמטית כי לכל מספר ממשי $x > -1$ ולכל $n \in \mathbb{N}$ מתקיים **אי-שוויון ברנולי**: $$(1 + x)^n \ge 1 + nx$$', NULL, '["בדוק את הבסיס $n=1$ (מתקיים שוויון).","בצעד האינדוקציה הכפל את הנחת האינדוקציה ב-$(1+x)$ — הסבר מדוע מותר לשמור על כיוון האי-שוויון!","פתח סוגריים ושים לב שהאיבר $nx^2 \\ge 0$."]'::jsonb, '**בסיס ($n=1$):** $(1+x)^1 = 1 + 1\cdot x$, מתקיים שוויון.

**הנחת אינדוקציה:** נניח של-$n \ge 1$ מתקיים $(1+x)^n \ge 1 + nx$.

**צעד האינדוקציה ($n+1$):** מאחר ש-$x > -1$, מתקיים $1+x > 0$, ולכן כפל ב-$(1+x)$ שומר על כיוון האי-שוויון:
$$(1+x)^{n+1} = (1+x)^n(1+x) \ge (1+nx)(1+x) = 1 + (n+1)x + nx^2 \ge 1 + (n+1)x$$
(כי $n \ge 1$ ו-$x^2 \ge 0$). מ.ש.ל.', 'בסיס (15%), ניסוח הנחה (15%), ציון מפורש ש-$1+x>0$ (30%), אלגברה והשמטת $nx^2 \ge 0$ (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-01-T3-01', 'BRG-01', 'BRG-01-U3', 3, 'math_proof', 'רמת מבחן: הוכחה בשלילה לאי-רציונליות של $\sqrt{3}$ ושימוש באינדוקציה שלמה', '1. הוכח בדרך השלילה כי $\sqrt{3} \notin \mathbb{Q}$.
2. נתונה סדרה המקיימת $a_1 = 1,\; a_2 = 3$ ו-$a_n = 2a_{n-1} - a_{n-2}$ לכל $n \ge 3$. הוכח באינדוקציה שלמה (חזקה) כי $a_n = 2n - 1$ לכל $n \in \mathbb{N}$.', NULL, '["בחלק 1: הנח $\\sqrt{3} = p/q$ בשבר מצומצם ($\\gcd(p,q)=1$) והראה שאם $3 \\mid p^2$ אז $3 \\mid p$.","בחלק 2: בדוק שני מקרי בסיס ($n=1, n=2$) משום שנוסחת הנסיגה תלויה בשני איברים קודמים."]'::jsonb, '**חלק 1 (שלילה):** נניח בשלילה כי $\sqrt{3} = \frac{p}{q}$ כאשר $p,q \in \mathbb{Z},\; q \ne 0$ ו-$\gcd(p,q) = 1$. נעלה בריבוע: $p^2 = 3q^2$, ולכן $3 \mid p^2$. מאחר ש-$3$ ראשוני, $3 \mid p$, כלומר $p = 3k$. הצבה נותנת $9k^2 = 3q^2 \implies q^2 = 3k^2 \implies 3 \mid q$. זו סתירה להנחת הצמצום $\gcd(p,q)=1$. לכן $\sqrt{3} \notin \mathbb{Q}$.

**חלק 2 (אינדוקציה שלמה):**
- **בסיס:** עבור $n=1$: $2(1)-1=1=a_1$; עבור $n=2$: $2(2)-1=3=a_2$.
- **הנחת אינדוקציה שלמה:** נניח כי לכל $1 \le k < n$ (עבור $n \ge 3$) מתקיים $a_k = 2k - 1$.
- **צעד:** $a_n = 2a_{n-1} - a_{n-2} = 2(2(n-1)-1) - (2(n-2)-1) = (4n-6) - (2n-5) = 2n - 1$. מש"ל.', 'הנחת שבר מצומצם וסתירת התחלקות ב-3 (50%), שני מקרי בסיס n=1,2 (20%), הנחת אינדוקציה שלמה וצעד אלגברי מדויק (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-02-T1-01', 'BRG-02', 'BRG-02-U2', 1, 'math_calc', 'חישוב מדויק של sin(arctan(x))', 'בטא באופן אלגברי סגור (ללא פונקציות טריגונומטריות) את $\sin(\arctan(x))$ לכל $x \in \mathbb{R}$, וחשב את הערך עבור $x = -\frac{3}{4}$.', NULL, '["סמן $\\theta = \\arctan(x) \\in (-\\frac{\\pi}{2}, \\frac{\\pi}{2})$, ואז $\\tan\\theta = x$ ו-$\\cos\\theta > 0$.","השתמש ב-$1 + \\tan^2\\theta = \\frac{1}{\\cos^2\\theta}$ ובכך שסימן $\\sin\\theta$ כסימן $x$."]'::jsonb, 'נסמן $\theta = \arctan(x) \in (-\frac{\pi}{2}, \frac{\pi}{2})$. אז $\cos\theta > 0$ ו-$\tan\theta = x$.
מ-$\cos\theta = \frac{1}{\sqrt{1+x^2}}$ מקבלים:
$$\sin(\arctan(x)) = \tan\theta\cos\theta = \frac{x}{\sqrt{1 + x^2}}$$
עבור $x = -\frac{3}{4}$: $\frac{-3/4}{\sqrt{1 + 9/16}} = \frac{-3/4}{5/4} = -\frac{3}{5}$.', 'קביעת תחום $\theta$ וחיוביות $\cos\theta$ (35%), נוסחה כללית (40%), הצבה מדויקת $-3/5$ (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-02-T2-01', 'BRG-02', 'BRG-02-U1', 2, 'math_calc', 'פתרון אי-שוויון עם ערכים מוחלטים ושורש ממשי', 'מצא את כל ערכי $x \in \mathbb{R}$ המקיימים את האי-שוויון:
$$|2x - 1| - |x + 2| < 3$$
הצג את הפתרון כאיחוד של קטעים.', NULL, '["חלק את הישר הממשי ל-3 תחומים לפי נקודות האיפוס $x = -2$ ו-$x = \\frac{1}{2}$.","בדוק את החיתוך של תנאי כל תחום עם הפתרון שהתקבל באותו תחום."]'::jsonb, 'נקודות איפוס: $x = -2,\; x = \frac{1}{2}$.
1. **תחום $x < -2$:** $-(2x-1) - (-(x+2)) = -x + 3 < 3 \implies x > 0$. אין חיתוך עם $x < -2$ ($\emptyset$).
2. **תחום $-2 \le x < \frac{1}{2}$:** $-(2x-1) - (x+2) = -3x - 1 < 3 \implies -3x < 4 \implies x > -\frac{4}{3}$. חיתוך: $(-\frac{4}{3}, \frac{1}{2})$.
3. **תחום $x \ge \frac{1}{2}$:** $(2x-1) - (x+2) = x - 3 < 3 \implies x < 6$. חיתוך: $[\frac{1}{2}, 6)$.

**איחוד התחומים:** $x \in \left(-\frac{4}{3}, 6\right)$.', 'חלוקה ל-3 תחומים לפי נקודות איפוס (30%), פתרון וחיתוך נכון בכל תחום (45%), איחוד סופי $(-4/3, 6)$ (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-02-T3-01', 'BRG-02', 'BRG-02-U3', 3, 'math_proof', 'רמת מבחן: זהות טריגונומטרית ומעבר לייצוג פרמטרי $t = \tan(\theta/2)$', 'יהי $\theta \in (-\pi, \pi)$ ונסמן $t = \tan\left(\frac{\theta}{2}\right)$.
1. הוכח את זהויות ויירשטראס: $\sin\theta = \frac{2t}{1+t^2}$ ו-$\cos\theta = \frac{1-t^2}{1+t^2}$.
2. השתמש בהן לפתרון המשוואה $3\sin\theta + 4\cos\theta = 5$ בקטע $(-\pi, \pi)$.', NULL, '["השתמש ב-$\\sin\\theta = 2\\sin(\\theta/2)\\cos(\\theta/2)$ וחלק ב-$1 = \\sin^2(\\theta/2) + \\cos^2(\\theta/2)$.","הצב את הביטויים במשוואה וראה שמתקבלת משוואה ריבועית עם שורש כפול ב-$t$."]'::jsonb, '1. נכתוב $\sin\theta = \frac{2\sin(\theta/2)\cos(\theta/2)}{\cos^2(\theta/2)+\sin^2(\theta/2)}$. חלוקת מונה ומכנה ב-$\cos^2(\theta/2) \ne 0$ נותנת $\sin\theta = \frac{2t}{1+t^2}$.
בדומה, $\cos\theta = \frac{\cos^2(\theta/2)-\sin^2(\theta/2)}{\cos^2(\theta/2)+\sin^2(\theta/2)} = \frac{1-t^2}{1+t^2}$.
2. הצבה במשוואה: $3\cdot\frac{2t}{1+t^2} + 4\cdot\frac{1-t^2}{1+t^2} = 5 \implies 6t + 4 - 4t^2 = 5 + 5t^2 \implies 9t^2 - 6t + 1 = 0 \implies (3t - 1)^2 = 0$.
לכן $t = \frac{1}{3} \implies \theta = 2\arctan\left(\frac{1}{3}\right)$.', 'הוכחת זהויות sin ו-cos דרך חלוקה ב-cos^2 (50%), הצבה וקבלת $(3t-1)^2=0$ (30%), מציאת $\theta = 2\arctan(1/3)$ (20%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-03-T1-01', 'BRG-03', 'BRG-03-U1', 1, 'multiple_choice', 'חימום: היטל וקטור ומכפלה וקטורית ב-$\mathbb{R}^3$', 'נתונים הווקטורים $\vec{u} = (1, 2, -1)$ ו-$\vec{v} = (2, -1, 0)$.
מהו ערך המכפלה הסקלרית $\vec{u}\cdot\vec{v}$ ומהו כיוון המכפלה הווקטורית $\vec{u}\times\vec{v}$?', '[{"id":"A","label":"$\\vec{u}\\cdot\\vec{v} = 0$, והווקטור $\\vec{u}\\times\\vec{v} = (-1, -2, -5)$ ניצב לשניהם.","is_correct":true},{"id":"B","label":"$\\vec{u}\\cdot\\vec{v} = 4$, והווקטור $\\vec{u}\\times\\vec{v} = (1, 2, 5)$.","is_correct":false},{"id":"C","label":"$\\vec{u}\\cdot\\vec{v} = 0$, ולכן $\\vec{u}\\times\\vec{v} = \\vec{0}$.","is_correct":false},{"id":"D","label":"$\\vec{u}\\cdot\\vec{v} = -1$, והווקטור $\\vec{u}\\times\\vec{v} = (-1, 2, -5)$.","is_correct":false}]'::jsonb, '["חשב $1\\cdot 2 + 2\\cdot(-1) + (-1)\\cdot 0$.","השתמש בדטרמיננטה עם $\\hat{i},\\hat{j},\\hat{k}$ עבור $\\vec{u}\\times\\vec{v}$."]'::jsonb, 'התשובה הנכונה היא **A**.
1. $\vec{u}\cdot\vec{v} = 1\cdot 2 + 2(-1) + (-1)\cdot 0 = 0$ (ניצבים, אך לא מקבילים ולכן המכפלה הווקטורית אינה אפס).
2. $\vec{u}\times\vec{v} = (2\cdot 0 - (-1)(-1),\; (-1)\cdot 2 - 1\cdot 0,\; 1(-1) - 2\cdot 2) = (-1, -2, -5)$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-03-T2-01', 'BRG-03', 'BRG-03-U3', 2, 'physics_problem', 'גשר לפיזיקה: גזירת וקטור מיקום בקואורדינטות קוטביות', 'חלקיק נע במסלול מעגלי ברדיוס קבוע $R$ אך בזווית משתנה $\theta(t) = \frac{1}{2}\alpha t^2$ ($\alpha > 0$ קבוע).
1. בטא את $\vec{v}(t)$ ואת $\vec{a}(t)$ בבסיס הקוטבי $(\hat{r}, \hat{\theta})$.
2. באיזה רגע $t^*$ יהיו גדלי התאוצה הרדיאלית והמשיקית שווים?', NULL, '["השתמש ב-$\\dot{\\hat{r}} = \\dot{\\theta}\\hat{\\theta}$ ו-$\\dot{\\hat{\\theta}} = -\\dot{\\theta}\\hat{r}$ כש-$r=R$ קבוע.","השווה $|a_r| = R\\dot{\\theta}^2$ ל-$|a_\\theta| = R\\ddot{\\theta}$."]'::jsonb, 'נתון $r = R$ (לכן $\dot{r}=\ddot{r}=0$), $\dot{\theta} = \alpha t$, $\ddot{\theta} = \alpha$.
1. $\vec{v}(t) = R\dot{\theta}\hat{\theta} = R\alpha t\,\hat{\theta}$.
גזירה שנייה: $\vec{a}(t) = R\ddot{\theta}\hat{\theta} + R\dot{\theta}(-\dot{\theta}\hat{r}) = (-R\alpha^2 t^2)\hat{r} + (R\alpha)\hat{\theta}$.
2. שוויון גדלים: $R\alpha^2 (t^*)^2 = R\alpha \implies t^* = \frac{1}{\sqrt{\alpha}}$.', 'ביטוי מהירות (25%), ביטוי תאוצה קוטבי (45%), מציאת $t^* = 1/\sqrt{\alpha}$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-BRG-03-T3-01', 'BRG-03', 'BRG-03-U4', 3, 'physics_problem', 'רמת מבחן: מד"ר מופרדת משתנים לגוף נופל עם גרר ליניארי', 'גוף במסה $m$ משוחרר ממנוחה ($v(0)=0$) בנפילה חופשית תחת כבידה $g$ והתנגדות אוויר ליניארית $f = -bv$ ($b > 0$).
1. רשום את משוואת התנועה ופתור את המד"ר למציאת $v(t)$.
2. מצא את המהירות הטרמינלית $v_\infty = \lim_{t\to\infty} v(t)$ וחשב את $v(t)$ בקירוב טיילור מסדר ראשון ל-$t \ll m/b$.', NULL, '["הפרד משתנים: $\\frac{dv}{g - (b/m)v} = dt$ ובצע אינטגרציה מ-$0$ עד $t$.","השתמש בפיתוח $e^{-u} \\approx 1 - u$ עבור $u = bt/m \\ll 1$."]'::jsonb, '1. $m\frac{dv}{dt} = mg - bv \implies \frac{dv}{g - \frac{b}{m}v} = dt$.
אינטגרציה עם $v(0)=0$: $-\frac{m}{b}\ln\left(1 - \frac{b}{mg}v\right) = t \implies v(t) = \frac{mg}{b}\left(1 - e^{-\frac{b}{m}t}\right)$.
2. עבור $t \to \infty$: $e^{-\frac{b}{m}t} \to 0 \implies v_\infty = \frac{mg}{b}$.
עבור $t \ll \frac{m}{b}$: $1 - e^{-\frac{b}{m}t} \approx \frac{b}{m}t \implies v(t) \approx \frac{mg}{b}\cdot\frac{b}{m}t = gt$ (נפילה חופשית ללא גרר).', 'רישום והפרדת משתנים (30%), פתרון מדויק $v(t)=\frac{mg}{b}(1-e^{-bt/m})$ עם תנאי התחלה (40%), מהירות טרמינלית וקירוב $gt$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-01-T1-01', 'ALG-01', 'ALG-01-U1', 1, 'multiple_choice', 'חימום: שדה סופי $\mathbb{Z}_p$ והופכי כפלי', 'בשדה $\mathbb{Z}_7$ (חיבור וכפל מודולו $7$), מהו האיבר ההופכי הכפלי של $5$, כלומר $5^{-1}$?', '[{"id":"A","label":"$3$, משום ש-$5 \\cdot 3 = 15 \\equiv 1 \\pmod{7}$.","is_correct":true},{"id":"B","label":"$2$, משום ש-$5 + 2 = 7 \\equiv 0 \\pmod{7}$.","is_correct":false},{"id":"C","label":"$4$, משום ש-$5 \\cdot 4 = 20 \\equiv 6 \\pmod{7}$.","is_correct":false},{"id":"D","label":"לא קיים הופכי ל-$5$ ב-$\\mathbb{Z}_7$.","is_correct":false}]'::jsonb, '["חפש $x \\in \\{1,\\dots,6\\}$ כך ש-$5x$ משאיר שארית $1$ בחלוקה ב-$7$."]'::jsonb, 'התשובה הנכונה היא **A**. מאחר ש-$7$ ראשוני, $\mathbb{Z}_7$ שדה ולכל איבר שונה מאפס קיים הופכי יחיד: $5 \cdot 3 = 15 = 2\cdot 7 + 1 \equiv 1 \pmod{7}$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-01-T2-01', 'ALG-01', 'ALG-01-U3', 2, 'math_calc', 'שורשי יחידה ומשוואה מרוכבת', 'מצא את כל הפתרונות ב-$\mathbb{C}$ של המשוואה $z^4 + 16 = 0$, וכתוב אותם הן בהצגה קוטבית והן בהצגה אלגברית $a + bi$.', NULL, '["כתוב $-16 = 16\\,\\text{cis}(\\pi + 2\\pi k)$.","הוצא שורש רביעי למודול ולזווית עבור $k = 0, 1, 2, 3$."]'::jsonb, '$z^4 = 16\,\text{cis}(\pi + 2\pi k) \implies z_k = 2\,\text{cis}\left(\frac{\pi}{4} + \frac{\pi k}{2}\right)$ לכל $k \in \{0,1,2,3\}$.
בהצגה אלגברית (מאחר ש-$\cos(\pm\pi/4) = \frac{\sqrt{2}}{2}$):
$$z \in \{\sqrt{2} + i\sqrt{2},\; -\sqrt{2} + i\sqrt{2},\; -\sqrt{2} - i\sqrt{2},\; \sqrt{2} - i\sqrt{2}\}$$', 'הצגה קוטבית של $-16$ (25%), כל 4 השורשים הקוטביים (40%), המרה מדויקת ל-$\pm\sqrt{2} \pm i\sqrt{2}$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-01-T3-01', 'ALG-01', 'ALG-01-U4', 3, 'math_proof', 'רמת מבחן: שורשים מרוכבים של פולינום ממשי ופירוק מעל $\mathbb{R}$ ו-$\mathbb{C}$', 'נתון הפולינום $p(z) = z^4 - 4z^3 + 9z^2 - 16z + 20 \in \mathbb{R}[z]$.
1. הוכח כי אם $z_0 \in \mathbb{C}$ שורש של פולינום עם מקדמים ממשיים, אז גם הצמוד $\overline{z_0}$ הוא שורש.
2. נתון כי $z_1 = 2i$ הוא שורש של $p(z)$. מצא את כל שורשי $p(z)$ ופרק אותו לגורמים אי-פריקים מעל $\mathbb{C}$ ומעל $\mathbb{R}$.', NULL, '["השתמש בתכונות ההצמדה $\\overline{u+v}=\\bar{u}+\\bar{v}$, $\\overline{uv}=\\bar{u}\\bar{v}$ ו-$\\bar{a}=a$ לכל $a\\in\\mathbb{R}$.","חלק את $p(z)$ בגורם $(z-2i)(z+2i) = z^2 + 4$."]'::jsonb, '1. יהי $p(z)=\sum_{k=0}^n a_k z^k$ עם $a_k \in \mathbb{R}$. אם $p(z_0)=0$, אז:
$p(\overline{z_0}) = \sum_{k=0}^n a_k (\overline{z_0})^k = \sum_{k=0}^n \overline{a_k} \overline{z_0^k} = \overline{\sum_{k=0}^n a_k z_0^k} = \overline{p(z_0)} = \overline{0} = 0$.
2. מאחר ש-$2i$ שורש והמקדמים ממשיים, גם $-2i$ שורש, ולכן $(z-2i)(z+2i) = z^2+4$ מחלק את $p(z)$.
חילוק פולינומים נותן: $p(z) = (z^2 + 4)(z^2 - 4z + 5)$.
שורשי $z^2 - 4z + 5 = 0$ הם $z = \frac{4 \pm \sqrt{-4}}{2} = 2 \pm i$.
- מעל $\mathbb{R}$: $p(z) = (z^2 + 4)(z^2 - 4z + 5)$.
- מעל $\mathbb{C}$: $p(z) = (z-2i)(z+2i)(z-2-i)(z-2+i)$.', 'הוכחת שורש צמוד באמצעות תכונות הצמדה (35%), חילוק ב-$z^2+4$ וקבלת $z^2-4z+5$ (35%), שורשים $2\pm i$ ופירוק מלא מעל R ו-C (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-02-T1-01', 'ALG-02', 'ALG-02-U1', 1, 'multiple_choice', 'חימום: מספר פתרונות של מערכת ליניארית מדורגת', 'למערכת משוואות $Ax = b$ עם $A \in M_{3\times 4}(\mathbb{R})$ מתקיים $\text{rank}(A) = \text{rank}(A|b) = 3$.
מה ניתן להסיק על קבוצת הפתרונות של המערכת?', '[{"id":"A","label":"קיימים אינסוף פתרונות התלויים במשתנה חופשי יחיד.","is_correct":true},{"id":"B","label":"קיים פתרון יחיד משום ש-$\\text{rank}(A) = 3$.","is_correct":false},{"id":"C","label":"אין פתרון משום ש-$A$ אינה ריבועית.","is_correct":false},{"id":"D","label":"קיימים אינסוף פתרונות התלויים בשני משתנים חופשיים.","is_correct":false}]'::jsonb, '["מספר המשתנים החופשיים במערכת עקבית הוא $n - \\text{rank}(A)$."]'::jsonb, 'התשובה הנכונה היא **A**. מאחר ש-$\text{rank}(A)=\text{rank}(A|b)$, המערכת עקבית (יש פתרון), ומספר המשתנים החופשיים הוא $n - r = 4 - 3 = 1$, לכן אינסוף פתרונות בדרגת חופש 1.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-02-T2-01', 'ALG-02', 'ALG-02-U2', 2, 'math_calc', 'דירוג גאוס עם פרמטר $a$: סיווג פתרונות', 'נתונה מערכת המשוואות מעל $\mathbb{R}$:
$$\begin{cases} x + y + z = 2 \\ 2x + 3y + 2z = 5 \\ x + y + (a^2 - 3)z = a \end{cases}$$
קבע עבור אילו ערכי $a \in \mathbb{R}$ למערכת יש פתרון יחיד, אינסוף פתרונות, או אף פתרון.', NULL, '["החסר את השורה הראשונה מהשלישית ($R_3 \\leftarrow R_3 - R_1$) ופעמיים הראשונה מהשנייה.","שים לב לפירוק $a^2 - 4 = (a-2)(a+2)$."]'::jsonb, 'נדרג את המטריצה המורחבת: $R_2 \leftarrow R_2 - 2R_1,\; R_3 \leftarrow R_3 - R_1$:
$$\left(\begin{array}{ccc|c} 1 & 1 & 1 & 2 \\ 0 & 1 & 0 & 1 \\ 0 & 0 & a^2 - 4 & a - 2 \end{array}\right)$$
- **פתרון יחיד:** $a^2 - 4 \ne 0 \iff a \ne 2$ וגם $a \ne -2$.
- **אינסוף פתרונות:** $a = 2$ (השורה השלישית הופכת ל-$0 = 0$).
- **אין פתרון:** $a = -2$ (השורה השלישית הופכת ל-$0 = -4$, סתירה).', 'דירוג נכון לשורה $(0,0,a^2-4|a-2)$ (40%), תנאי פתרון יחיד $a\ne \pm 2$ (20%), הבחנה מדויקת בין $a=2$ לאינסוף ו-$a=-2$ לאין פתרון (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-02-T3-01', 'ALG-02', 'ALG-02-U3', 3, 'math_proof', 'רמת מבחן: מטריצה הפיכה מתוך משוואה מטריציונית והפיכות של $I - A$', 'תהי $A \in M_n(\mathbb{R})$ מטריצה המקיימת $A^3 = 0$ (נילפוטנטית מסדר 3).
1. הוכח כי $I - A$ הפיכה ומצא ביטוי מפורש ל-$(I - A)^{-1}$ כפולינום ב-$A$.
2. הוכח כי $A$ עצמה אינה יכולה להיות הפיכה.', NULL, '["היזכר בנוסחת הסכום ההנדסי $(I - A)(I + A + A^2) = I - A^3$.","בחלק 2: הנח בשלילה ש-$A^{-1}$ קיימת והכפל את $A^3 = 0$ ב-$(A^{-1})^3$."]'::jsonb, '1. נחשב ישירות:
$$(I - A)(I + A + A^2) = I + A + A^2 - A - A^2 - A^3 = I - A^3 = I - 0 = I$$
ובדומה $(I + A + A^2)(I - A) = I$. לכן $I - A$ הפיכה והופכיתה היא $(I - A)^{-1} = I + A + A^2$.
2. נניח בשלילה כי $A$ הפיכה. נכפול את $A^3 = 0$ שלוש פעמים משמאל ב-$A^{-1}$ ונקבל $I = 0$, סתירה (כי במטריצות מעל שדה $1 \ne 0$). לכן $A$ אינה הפיכה.', 'בדיקת מכפלה $(I-A)(I+A+A^2)=I$ וציון $A^3=0$ (55%), מציאת ההופכית המפורשת (15%), הוכחת אי-הפיכות A בשלילה (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-03-T1-01', 'ALG-03', 'ALG-03-U1', 1, 'multiple_choice', 'חימום: זיהוי תת-מרחב וקטורי ב-$\mathbb{R}^3$', 'איזו מבין הקבוצות הבאות היא **תת-מרחב וקטורי** של $\mathbb{R}^3$?', '[{"id":"A","label":"$W_1 = \\{(x,y,z) \\in \\mathbb{R}^3 : 2x - y + 5z = 0\\}$","is_correct":true},{"id":"B","label":"$W_2 = \\{(x,y,z) \\in \\mathbb{R}^3 : x + y + z = 1\\}$","is_correct":false},{"id":"C","label":"$W_3 = \\{(x,y,z) \\in \\mathbb{R}^3 : x^2 + y^2 = z\\}$","is_correct":false},{"id":"D","label":"$W_4 = \\{(x,y,z) \\in \\mathbb{R}^3 : xyz = 0\\}$","is_correct":false}]'::jsonb, '["בדוק הכלה של וקטור האפס $(0,0,0)$ וסגירות לחיבור ולכפל בסקלר."]'::jsonb, 'התשובה הנכונה היא **A**. $W_1$ הוא מרחב הפתרונות של משוואה ליניארית הומוגנית (כולל $0$ וסגור לצירופים ליניאריים). $W_2$ לא כולל את $0$, $W_3$ לא סגור לכפל בסקלר, ו-$W_4$ לא סגור לחיבור (למשל $(1,1,0)+(0,0,1)=(1,1,1)\notin W_4$).', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-03-T2-01', 'ALG-03', 'ALG-03-U4', 2, 'math_proof', 'משפט הממדים לסכום תת-מרחבים (גראסמן)', 'יהיו $U, W \subseteq \mathbb{R}^5$ תת-מרחבים המקיימים $\dim U = 3$ ו-$\dim W = 4$.
1. מהם הערכים האפשריים של $\dim(U \cap W)$?
2. האם ייתכן כי $\mathbb{R}^5 = U \oplus W$? נמק.', NULL, '["השתמש ב-$\\dim(U+W) = \\dim U + \\dim W - \\dim(U\\cap W)$ ובחסמים $\\dim W \\le \\dim(U+W) \\le 5$."]'::jsonb, '1. מאחר ש-$W \subseteq U+W \subseteq \mathbb{R}^5$, מתקיים $4 \le \dim(U+W) \le 5$.
ממשפט גראסמן: $\dim(U\cap W) = \dim U + \dim W - \dim(U+W) = 7 - \dim(U+W)$.
לכן $\dim(U\cap W) \in \{2, 3\}$.
2. **לא ייתכן**, שכן לסכום ישר נדרש $\dim(U\cap W) = 0$, ואילו כאן $\dim(U\cap W) \ge 2$.', 'חסמי $\dim(U+W)$ (35%), שימוש בגראסמן לקבלת $\{2,3\}$ (40%), שלילת סכום ישר (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-03-T3-01', 'ALG-03', 'ALG-03-U3', 3, 'math_proof', 'רמת מבחן: בסיס לסכום וחיתוך תת-מרחבים ב-$\mathbb{R}^4$', 'ב-$\mathbb{R}^4$ נתונים תת-המרחבים:
$U = \text{Span}\{(1, 1, 0, 1),\; (1, 0, 1, 0)\}$ ו-$W = \{(x,y,z,w) \in \mathbb{R}^4 : x - y - z = 0,\; x - w = 0\}$.
1. מצא בסיס וממד ל-$U \cap W$.
2. השתמש במשפט גראסמן לחישוב $\dim(U + W)$ ומצא בסיס ל-$U + W$.', NULL, '["וקטור כללי ב-$U$ הוא $a(1,1,0,1) + b(1,0,1,0) = (a+b, a, b, a)$. הצב אותו במשוואות $W$.","מצא תחילה בסיס וממד ל-$W$ מפתרון המערכת ההומוגנית."]'::jsonb, '1. וקטור ב-$U$ הוא $(a+b, a, b, a)$. נדרוש שיקיים את משוואות $W$:
- $x - y - z = (a+b) - a - b = 0$ (מתקיים תמיד!).
- $x - w = (a+b) - a = b = 0 \implies b = 0$.
לכן $U \cap W = \text{Span}\{(1, 1, 0, 1)\}$, ו-$\dim(U \cap W) = 1$.
2. ב-$W$: $x=w$ ו-$z = x - y$, לכן פתרון כללי $(x, y, x-y, x) = x(1,0,1,1) + y(0,1,-1,0)$, כלומר $\dim W = 2$.
מאחר ששני הווקטורים הפורשים את $U$ בת"ל, $\dim U = 2$.
לפי גראסמן: $\dim(U + W) = \dim U + \dim W - \dim(U \cap W) = 2 + 2 - 1 = 3$.
בסיס ל-$U+W$: נרחיב בסיס של $U \cap W$ — למשל $\{(1,1,0,1), (1,0,1,0), (0,1,-1,0)\}$.', 'הצבת וקטור כללי מ-U במשוואות W ומציאת בסיס $U\cap W$ (40%), חישוב $\dim W = 2$ ו-$\dim(U+W) = 3$ מגראסמן (35%), בניית בסיס תקין ל-$U+W$ (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-04-T1-01', 'ALG-04', 'ALG-04-U1', 1, 'math_calc', 'חימום: תכונות הדטרמיננטה על מכפלות וכפל בסקלר', 'תהיינה $A, B \in M_3(\mathbb{R})$ מטריצות המקיימות $\det(A) = 2$ ו-$\det(B) = -3$.
חשב את $\det(2 A^T B^{-1} A^2)$.', NULL, '["זכור כי עבור מטריצה מסדר $n \\times n$ מתקיים $\\det(cM) = c^n \\det(M)$!","השתמש בכפליות הדטרמיננטה וב-$\\det(A^T) = \\det(A)$, $\\det(B^{-1}) = 1/\\det(B)$."]'::jsonb, 'מאחר שהסדר הוא $n = 3$, מוציאים $2^3 = 8$:
$$\det(2 A^T B^{-1} A^2) = 2^3 \cdot \det(A^T) \cdot \det(B^{-1}) \cdot (\det A)^2 = 8 \cdot 2 \cdot \left(-\frac{1}{3}\right) \cdot 2^2 = -\frac{64}{3}$$', 'הוצאת $2^3=8$ (35%), שימוש בכפליות, שחלוף והופכית (35%), חישוב סופי $-64/3$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-04-T2-01', 'ALG-04', 'ALG-04-U2', 2, 'math_calc', 'חישוב דטרמיננטה $4 \times 4$ באמצעות פעולות שורה ופיתוח לפי עמודה', 'חשב את הדטרמיננטה של המטריצה:
$$A = \begin{pmatrix} 1 & 2 & 0 & 3 \\ 2 & 5 & 1 & 6 \\ 0 & 1 & 2 & 1 \\ 1 & 3 & 0 & 4 \end{pmatrix}$$', NULL, '["אפס מתחת לאיבר הפיבוט בעמודה הראשונה ($R_2 \\leftarrow R_2 - 2R_1,\\; R_4 \\leftarrow R_4 - R_1$).","לאחר מכן פתח לפי העמודה הראשונה וקבל דטרמיננטה $3 \\times 3$ פשוטה."]'::jsonb, 'נבצע $R_2 \leftarrow R_2 - 2R_1$ ו-$R_4 \leftarrow R_4 - R_1$ (אינן משנות דטרמיננטה):
$$\det(A) = \det\begin{pmatrix} 1 & 2 & 0 & 3 \\ 0 & 1 & 1 & 0 \\ 0 & 1 & 2 & 1 \\ 0 & 1 & 0 & 1 \end{pmatrix} = 1\cdot \det\begin{pmatrix} 1 & 1 & 0 \\ 1 & 2 & 1 \\ 1 & 0 & 1 \end{pmatrix}$$
נחסר שורה 1 משורות 2 ו-3: $\det\begin{pmatrix} 1 & 1 & 0 \\ 0 & 1 & 1 \\ 0 & -1 & 1 \end{pmatrix} = 1 \cdot (1\cdot 1 - 1(-1)) = 2$.', 'פעולות שורה משמרות דטרמיננטה (40%), צמצום למטריצה $3\times 3$ (30%), תוצאה סופית $\det(A)=2$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-04-T3-01', 'ALG-04', 'ALG-04-U3', 3, 'math_proof', 'רמת מבחן: דטרמיננטה של מטריצה אנטי-סימטרית מסדר אי-זוגי ונוסחת $\text{adj}(A)$', '1. תהי $A \in M_n(\mathbb{R})$ מטריצה אנטי-סימטרית ($A^T = -A$) כאשר $n$ **אי-זוגי**. הוכח כי $A$ אינה הפיכה.
2. תהי $B \in M_n(\mathbb{R})$ הפיכה ($n \ge 2$). הוכח כי $\det(\text{adj}(B)) = (\det B)^{n-1}$.', NULL, '["בחלק 1: קח דטרמיננטה משני אגפי $A^T = -A$ והשתמש ב-$(-1)^n = -1$.","בחלק 2: קח דטרמיננטה משני אגפי הזהות $B \\cdot \\text{adj}(B) = \\det(B) \\cdot I_n$."]'::jsonb, '1. $\det(A) = \det(A^T) = \det(-A) = (-1)^n \det(A)$. מאחר ש-$n$ אי-זוגי, $(-1)^n = -1$, ולכן $\det(A) = -\det(A) \implies 2\det(A) = 0 \implies \det(A) = 0$. מכאן $A$ אינה הפיכה.
2. ידוע כי $B \cdot \text{adj}(B) = \det(B) I_n$. ניקח דטרמיננטה משני האגפים:
$\det(B) \cdot \det(\text{adj}(B)) = \det(\det(B) I_n) = (\det B)^n$.
מאחר ש-$B$ הפיכה, $\det(B) \ne 0$, ונחלק ב-$\det(B)$ לקבלת $\det(\text{adj}(B)) = (\det B)^{n-1}$.', 'שימוש ב-$\det(A^T)=\det(-A)=(-1)^n\det(A)$ והסקת $\det(A)=0$ (50%), זהות $B\cdot\text{adj}(B)=\det(B)I_n$ והסקת $(\det B)^{n-1}$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-05-T1-01', 'ALG-05', 'ALG-05-U1', 1, 'multiple_choice', 'חימום: משפט הממדים להעתקות ליניאריות (Rank-Nullity)', 'תהי $T: \mathbb{R}^5 \to \mathbb{R}^3$ העתקה ליניארית שהיא **על** (Surjective).
מהו ממד הגרעין $\dim(\ker T)$?', '[{"id":"A","label":"$2$, כי $\\dim(\\ker T) = 5 - \\dim(\\text{Im} T) = 5 - 3 = 2$.","is_correct":true},{"id":"B","label":"$0$, כי כל העתקה על היא גם חד-חד-ערכית.","is_correct":false},{"id":"C","label":"$3$, כי ממד הטווח הוא $3$.","is_correct":false},{"id":"D","label":"אי אפשר לדעת בלי נוסחת $T$ המפורשת.","is_correct":false}]'::jsonb, '["אם $T$ על $\\mathbb{R}^3$, אז $\\text{Im}(T) = \\mathbb{R}^3$ ולכן $\\dim(\\text{Im} T) = 3$."]'::jsonb, 'התשובה הנכונה היא **A**. לפי משפט הממדים $\dim(\ker T) + \dim(\text{Im} T) = \dim(\mathbb{R}^5) = 5$. מכיוון ש-$T$ על, $\dim(\text{Im} T) = 3$ ולכן $\dim(\ker T) = 2$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-05-T2-01', 'ALG-05', 'ALG-05-U2', 2, 'math_proof', 'גרעין, תמונה ומשפט הממדים בהעתקה ליניארית', 'תהי $T: V \to V$ העתקה ליניארית ממרחב ממימד סופי $V$ לעצמו המקיימת $T^2 = T$ (הטלה).
הוכח כי $V = \ker(T) \oplus \text{Im}(T)$.', NULL, '["כדי להראות $\\ker(T) \\cap \\text{Im}(T) = \\{0\\}$, קח $w = T(u)$ המקיים $T(w)=0$ והפעל $T^2=T$.","הוכח ש-$V = \\ker(T) + \\text{Im}(T)$ בעזרת פירוק מפורש $v = (v - T(v)) + T(v)$ (או בעזרת משפט הממדים!)."]'::jsonb, '**חיתוך טריוויאלי:** יהי $w \in \ker(T) \cap \text{Im}(T)$. אז $w = T(u)$ עבור $u\in V$ וכן $T(w) = 0$.
לכן $0 = T(w) = T(T(u)) = T^2(u) = T(u) = w$, כלומר $\ker(T) \cap \text{Im}(T) = \{0\}$.

**סכום מלא:** לכל $v \in V$ נכתוב $v = (v - T(v)) + T(v)$. אכן $T(v) \in \text{Im}(T)$, ו-$T(v - T(v)) = T(v) - T^2(v) = 0 \implies v - T(v) \in \ker(T)$.
(לחלופין, ממשפט הממדים $\dim(\ker T + \text{Im} T) = \dim\ker T + \dim\text{Im} T - 0 = \dim V$). מ.ש.ל.', 'הוכחת חיתוך אפס (50%), הוכחת פרישה/שוויון ממדים (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-05-T3-01', 'ALG-05', 'ALG-05-U3', 3, 'math_proof', 'רמת מבחן: בניית העתקה ליניארית מאופיינים של גרעין ותמונה (איזומורפיזם)', 'יהי $V = \mathbb{R}_2[x]$ מרחב הפולינומים ממעלה $\le 2$, ותוגדר $T: \mathbb{R}_2[x] \to \mathbb{R}^3$ ע"י:
$$T(p) = (p(0),\; p''(0),\; p(1))$$
1. הוכח כי $T$ ליניארית.
2. הוכח כי $T$ איזומורפיזם (ח"ע ועל) ומצא את $T^{-1}(a, b, c)$.', NULL, '["בדוק את $\\ker(T)$ עבור $p(x) = \\alpha + \\beta x + \\gamma x^2$ והראה שהפתרון יחיד ($0$).","השתמש בשוויון הממדים $\\dim(\\mathbb{R}_2[x]) = \\dim(\\mathbb{R}^3) = 3$ כדי להסיק ש-ח\"ע $\\iff$ על."]'::jsonb, '1. ליניאריות נובעת ישירות מליניאריות ההצבה והגזירה: $T(cp+q) = (cp(0)+q(0), cp''(0)+q''(0), cp(1)+q(1)) = cT(p)+T(q)$.
2. נסמן $p(x) = \alpha + \beta x + \gamma x^2$. אז $p(0)=\alpha,\; p''(0)=\beta,\; p(1)=\alpha+\beta+\gamma$.
אם $p \in \ker(T)$, אז $\alpha=0,\; \beta=0,\; \alpha+\beta+\gamma=0 \implies \gamma=0$, כלומר $\ker(T)=\{0\}$ ו-$T$ ח"ע.
מאחר ש-$\dim(\mathbb{R}_2[x]) = 3 = \dim(\mathbb{R}^3)$, $T$ היא גם על ולכן איזומורפיזם.
מתוך $\alpha=a,\; \beta=b,\; \gamma=c-a-b$ מקבלים: $T^{-1}(a,b,c) = a + bx + (c-a-b)x^2$.', 'הוכחת ליניאריות (20%), הוכחת $\ker(T)=\{0\}$ ושוויון ממדים להסקת איזומורפיזם (45%), מציאת $T^{-1}(a,b,c)$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-06-T1-01', 'ALG-06', 'ALG-06-U1', 1, 'math_calc', 'חימום: מציאת המטריצה המייצגת של העתקה בבסיס הסטנדרטי', 'תהי $T: \mathbb{R}^2 \to \mathbb{R}^3$ מוגדרת ע"י $T(x, y) = (2x - y,\; x + 3y,\; -4y)$.
מצא את המטריצה המייצגת $[T]_E^F$ ביחס לבסיסים הסטנדרטיים, וחשב את $[T(3, -1)]_F$ באמצעות כפל מטריצות.', NULL, '["עמודות המטריצה המייצגת הן $T(e_1) = T(1,0)$ ו-$T(e_2) = T(0,1)$."]'::jsonb, '$T(1,0) = (2, 1, 0)^T$ ו-$T(0,1) = (-1, 3, -4)^T$, לכן:
$$[T]_E^F = \begin{pmatrix} 2 & -1 \\ 1 & 3 \\ 0 & -4 \end{pmatrix}$$
כפל: $[T]_E^F \begin{pmatrix} 3 \\ -1 \end{pmatrix} = \begin{pmatrix} 7 \\ 0 \\ 4 \end{pmatrix}$.', 'חישוב תמונות וקטורי הבסיס ובניית מטריצה $3\times 2$ (60%), כפל מטריצות לקבלת $(7,0,4)^T$ (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-06-T2-01', 'ALG-06', 'ALG-06-U2', 2, 'math_calc', 'מטריצת מעבר ונוסחת דמיון $[T]_B = P^{-1}[T]_E P$', 'יהי $T: \mathbb{R}^2 \to \mathbb{R}^2$ אופרטור עם מטריצה בבסיס הסטנדרטי $E$: $[T]_E = \begin{pmatrix} 4 & -2 \\ 1 & 1 \end{pmatrix}$, ויהי הבסיס $B = \{(2, 1),\; (1, 1)\}$.
1. רשום את מטריצת המעבר $P = [I]_B^E$ ומצא את $P^{-1}$.
2. חשב את $[T]_B = P^{-1}[T]_E P$.', NULL, '["עמודות $P$ הן וקטורי הבסיס $B$: $P = \\begin{pmatrix} 2 & 1 \\\\ 1 & 1 \\end{pmatrix}$ עם $\\det(P)=1$.","בדוק שהמטריצה המתקבלת $[T]_B$ יוצאת אלכסונית!"]'::jsonb, '1. $P = \begin{pmatrix} 2 & 1 \\ 1 & 1 \end{pmatrix}$, $\det(P) = 2 - 1 = 1$, ולכן $P^{-1} = \begin{pmatrix} 1 & -1 \\ -1 & 2 \end{pmatrix}$.
2. $[T]_E P = \begin{pmatrix} 4 & -2 \\ 1 & 1 \end{pmatrix}\begin{pmatrix} 2 & 1 \\ 1 & 1 \end{pmatrix} = \begin{pmatrix} 6 & 2 \\ 3 & 2 \end{pmatrix}$.
כפל משמאל ב-$P^{-1}$: $[T]_B = \begin{pmatrix} 1 & -1 \\ -1 & 2 \end{pmatrix}\begin{pmatrix} 6 & 2 \\ 3 & 2 \end{pmatrix} = \begin{pmatrix} 3 & 0 \\ 0 & 2 \end{pmatrix}$.', 'בניית $P$ וחישוב $P^{-1}$ (40%), יישום נכון של $P^{-1}[T]_E P$ (30%), קבלת המטריצה האלכסונית $\text{diag}(3,2)$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-06-T3-01', 'ALG-06', 'ALG-06-U3', 3, 'math_proof', 'רמת מבחן: שמורות של מטריצות דומות ($\text{tr}, \det, \text{rank}$)', 'תהיינה $A, B \in M_n(\mathbb{R})$ מטריצות דומות, כלומר קיימת $P$ הפיכה כך ש-$B = P^{-1} A P$.
1. הוכח כי $\text{tr}(B) = \text{tr}(A)$ ו-$\det(B) = \det(A)$.
2. הוכח כי לכל פולינום $q(x) \in \mathbb{R}[x]$ מתקיים $q(B) = P^{-1} q(A) P$, והסק כי ל-$A$ ו-$B$ אותו פולינום אופייני.', NULL, '["השתמש בתכונת העקבה $\\text{tr}(XY) = \\text{tr}(YX)$ עבור $X = P^{-1}A$ ו-$Y = P$.","הראה באינדוקציה ש-$B^k = P^{-1} A^k P$, ובפולינום האופייני הוצא $P^{-1}$ ו-$P$ מתוך $\\lambda I - P^{-1}AP$."]'::jsonb, '1. $\text{tr}(B) = \text{tr}((P^{-1}A)P) = \text{tr}(P(P^{-1}A)) = \text{tr}(A)$.
$\det(B) = \det(P^{-1})\det(A)\det(P) = \det(P)^{-1}\det(A)\det(P) = \det(A)$.
2. באינדוקציה על $k$: $B^k = (P^{-1}AP)^k = P^{-1} A^k P$, ומליניאריות כפל מטריצות $q(B) = \sum c_k P^{-1}A^k P = P^{-1} q(A) P$.
פולינום אופייני: $p_B(\lambda) = \det(\lambda I - P^{-1}AP) = \det(P^{-1}(\lambda I - A)P) = \det(\lambda I - A) = p_A(\lambda)$.', 'הוכחת שוויון עקבה ודטרמיננטה (40%), הוכחת $q(B)=P^{-1}q(A)P$ (30%), הוכחת שוויון פולינום אופייני (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-07-T1-01', 'ALG-07', 'ALG-07-U1', 1, 'multiple_choice', 'חימום: ריבוי אלגברי מול ריבוי גיאומטרי ותנאי לכסון', 'למטריצה $A \in M_3(\mathbb{R})$ הפולינום האופייני הוא $p_A(\lambda) = (\lambda - 2)^2(\lambda + 1)$.
איזה תנאי הכרחי ומספיק כדי ש-$A$ תהיה **לכסינה** מעל $\mathbb{R}$?', '[{"id":"A","label":"$\\dim\\ker(A - 2I) = 2$ (הריבוי הגיאומטרי של $\\lambda = 2$ שווה לריבוי האלגברי $2$).","is_correct":true},{"id":"B","label":"$\\det(A) \\ne 0$, משום שכל מטריצה הפיכה היא לכסינה.","is_correct":false},{"id":"C","label":"$\\dim\\ker(A - 2I) = 1$, כדי שיהיו בדיוק שני וקטורים עצמיים.","is_correct":false},{"id":"D","label":"$A$ תמיד לכסינה משום שכל השורשים של $p_A(\\lambda)$ ממשיים.","is_correct":false}]'::jsonb, '["עבור $\\lambda = -1$ הריבוי האלגברי הוא $1$, ולכן הריבוי הגיאומטרי הוא אוטומטית $1$. מה קורה ב-$\\lambda = 2$?"]'::jsonb, 'התשובה הנכונה היא **A**. מטריצה לכסינה מעל $\mathbb{R}$ אם ורק אם $p_A(\lambda)$ מתפרק לגורמים ליניאריים מעל $\mathbb{R}$ ולכל ע"ע מתקיים $g_\lambda = a_\lambda$. ל-$-1$ מתקיים $1 \le g_{-1} \le 1$, לכן התנאי הוא $g_2 = \dim\ker(A-2I) = 2$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-07-T2-01', 'ALG-07', 'ALG-07-U2', 2, 'math_calc', 'לכסון מטריצה $3\times 3$ ובניית $P$ ו-$D$', 'נתונה המטריצה $A = \begin{pmatrix} 2 & 0 & 0 \\ 1 & 2 & 1 \\ -1 & 0 & 1 \end{pmatrix}$.
1. מצא את הפולינום האופייני ואת כל הערכים העצמיים של $A$.
2. בדוק האם $A$ לכסינה; אם כן, מצא מטריצה הפיכה $P$ ומטריצה אלכסונית $D$ כך ש-$P^{-1}AP = D$.', NULL, '["פתח את $\\det(\\lambda I - A)$ לפי השורה הראשונה.","מצא בסיס ל-$\\ker(A - 2I)$ — בדוק אם דרגת $A - 2I$ היא $1$ או $2$."]'::jsonb, '1. $p_A(\lambda) = (\lambda - 2)\det\begin{pmatrix} \lambda - 2 & -1 \\ 0 & \lambda - 1 \end{pmatrix} = (\lambda - 2)^2(\lambda - 1)$. ע"ע: $\lambda_1 = 2$ ($a=2$), $\lambda_2 = 1$ ($a=1$).
2. עבור $\lambda = 2$: $A - 2I = \begin{pmatrix} 0 & 0 & 0 \\ 1 & 0 & 1 \\ -1 & 0 & -1 \end{pmatrix}$, שדרגתה $1$, ולכן $\dim\ker(A-2I) = 3 - 1 = 2 = a_2$. המטריצה **לכסינה**!
וקטורים עצמיים ל-$\lambda = 2$: $(0,1,0)^T,\; (1,0,-1)^T$.
עבור $\lambda = 1$: $A - I = \begin{pmatrix} 1 & 0 & 0 \\ 1 & 1 & 1 \\ -1 & 0 & 0 \end{pmatrix} \implies v_3 = (0, -1, 1)^T$.
לכן $P = \begin{pmatrix} 0 & 1 & 0 \\ 1 & 0 & -1 \\ 0 & -1 & 1 \end{pmatrix}$ ו-$D = \text{diag}(2, 2, 1)$.', 'פולינום אופייני $(\lambda-2)^2(\lambda-1)$ (30%), חישוב מרחבים עצמיים ואימות לכסינות (40%), רישום $P$ ו-$D$ תואמים (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-07-T3-01', 'ALG-07', 'ALG-07-U4', 3, 'math_proof', '[השלמת פער] קיילי-המילטון: ביטוי A⁻¹ ו-A⁴ כפולינום ב-A', 'תהי $A = \begin{pmatrix} 2 & 1 \\ 1 & 3 \end{pmatrix}$.
1. חשב את הפולינום האופייני $p_A(\lambda)$.
2. השתמש **במשפט קיילי-המילטון בלבד** (ללא דירוג!) כדי לבטא את $A^{-1}$ ולחשב את $A^4 - 5A^3 + 5A^2 + A$.', NULL, '["למטריצה $2\\times 2$: $p_A(\\lambda) = \\lambda^2 - \\text{tr}(A)\\lambda + \\det(A)$.","הצב $p_A(A) = 0$, בודד את $I$ והכפל ב-$A^{-1}$.","הוצא גורם משותף $A^2$ משלושת האיברים הראשונים ב-$A^4 - 5A^3 + 5A^2 + A$."]'::jsonb, '1. $\text{tr}(A) = 5$, $\det(A) = 6 - 1 = 5$, לכן $p_A(\lambda) = \lambda^2 - 5\lambda + 5$.
2. לפי קיילי-המילטון: $A^2 - 5A + 5I = 0$.
- **מציאת $A^{-1}$:** $A(5I - A) = 5I \implies A^{-1} = \frac{1}{5}(5I - A) = I - \frac{1}{5}A = \frac{1}{5}\begin{pmatrix} 3 & -1 \\ -1 & 2 \end{pmatrix}$.
- **חישוב הביטוי:** $A^4 - 5A^3 + 5A^2 + A = A^2\underbrace{(A^2 - 5A + 5I)}_{0} + A = A = \begin{pmatrix} 2 & 1 \\ 1 & 3 \end{pmatrix}$.', 'פולינום אופייני (25%), מציאת $A^{-1}$ מקיילי-המילטון (40%), פישוט $A^4-5A^3+5A^2+A = A$ (35%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-ALG-07-T3-02', 'ALG-07', 'ALG-07-U4', 3, 'math_proof', '[השלמת פער] רמת מבחן: חישוב $A^{10}$ עם קיילי-המילטון והוכחת קשר ללכסון', 'נתונה המטריצה $A = \begin{pmatrix} 3 & -2 \\ 1 & 0 \end{pmatrix}$.
1. מצא את הפולינום האופייני $p_A(\lambda)$ והשתמש במשפט קיילי-המילטון ובחלוקת פולינומים עם שארית כדי למצוא ביטוי ליניארי $A^{10} = \alpha A + \beta I$.
2. חשב את המטריצה $A^{10}$ במפורש.', NULL, '["חלק את $x^{10}$ ב-$p_A(x) = (x-1)(x-2)$: $x^{10} = q(x)(x-1)(x-2) + \\alpha x + \\beta$.","הצב $x=1$ ו-$x=2$ למציאת $\\alpha$ ו-$\\beta$, ואז הצב את המטריצה $A$ לפי קיילי-המילטון ($p_A(A)=0$)."]'::jsonb, '1. $\text{tr}(A) = 3,\; \det(A) = 2 \implies p_A(\lambda) = \lambda^2 - 3\lambda + 2 = (\lambda - 1)(\lambda - 2)$.
נכתוב $x^{10} = q(x)p_A(x) + \alpha x + \beta$.
- הצבת $x=1$: $1 = \alpha + \beta$.
- הצבת $x=2$: $2^{10} = 1024 = 2\alpha + \beta$.
חיסור נותן $\alpha = 1023$ ו-$\beta = -1022$.
לפי קיילי-המילטון $p_A(A) = 0$, ולכן $A^{10} = 1023 A - 1022 I$.
2. הצבה: $A^{10} = \begin{pmatrix} 3069 - 1022 & -2046 \\ 1023 & -1022 \end{pmatrix} = \begin{pmatrix} 2047 & -2046 \\ 1023 & -1022 \end{pmatrix}$.', 'פולינום אופייני $(\lambda-1)(\lambda-2)$ (25%), חלוקת פולינומים ומציאת $\alpha=1023, \beta=-1022$ (40%), שימוש בקיילי-המילטון וחישוב המטריצה הסופית (35%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-01-T1-01', 'CALC-01', 'CALC-01-U1', 1, 'multiple_choice', 'חימום: חסם עליון (Supremum) מול מקסימום של קבוצה', 'תהי הקבוצה $A = \left\{ 2 - \frac{1}{n} : n \in \mathbb{N} \right\}$. מה נכון לגבי $\sup A$ ו-$\max A$?', '[{"id":"A","label":"$\\sup A = 2$, ואין לקבוצה מקסימום ($2 \\notin A$).","is_correct":true},{"id":"B","label":"$\\sup A = \\max A = 2$.","is_correct":false},{"id":"C","label":"$\\sup A = 1$, ו-$\\max A = 1$.","is_correct":false},{"id":"D","label":"הקבוצה אינה חסומה מלעיל.","is_correct":false}]'::jsonb, '["בדוק האם לכל $n \\in \\mathbb{N}$ מתקיים $2 - 1/n < 2$, והאם לכל $\\varepsilon > 0$ קיים $n$ עם $2 - 1/n > 2 - \\varepsilon$."]'::jsonb, 'התשובה הנכונה היא **A**. לכל $n \ge 1$, $2 - \frac{1}{n} < 2$ ולכן $2$ חסם מלעיל שאינו בקבוצה (אין מקסימום). מתכונת ארכימדס לכל $\varepsilon > 0$ קיים $n > 1/\varepsilon$ ולכן $2 - 1/n > 2 - \varepsilon$, מכאן $\sup A = 2$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-01-T2-01', 'CALC-01', 'CALC-01-U2', 2, 'math_proof', 'הוכחת $\inf$ ו-$\sup$ של קבוצה דו-פרמטרית דרך ארכימדס', 'תהי $S = \left\{ \frac{m}{m + n} : m, n \in \mathbb{N} \right\}$.
מצא והוכח מהם $\inf S$ ו-$\sup S$, וקבע האם קיימים $\min S$ או $\max S$.', NULL, '["הראה ראשית $0 < \\frac{m}{m+n} < 1$ לכל $m, n \\in \\mathbb{N}$.","לקבלת קרבה ל-$0$ בחר $m=1$ ו-$n$ גדול מאוד; לקרבה ל-$1$ בחר $n=1$ ו-$m$ גדול מאוד."]'::jsonb, 'לכל $m, n \in \mathbb{N}$ מתקיים $0 < m < m+n \implies 0 < \frac{m}{m+n} < 1$. לכן $0$ חסם מלרע ו-$1$ חסם מלעיל (ואינם ב-$S$, לכן אין min ואין max).
- **הוכחת $\inf S = 0$:** יהי $\varepsilon > 0$. מתכונת ארכימדס קיים $n \in \mathbb{N}$ כך ש-$n > \frac{1}{\varepsilon}$. נבחר $m=1$, ונקבל $\frac{1}{1+n} < \frac{1}{n} < \varepsilon = 0 + \varepsilon$.
- **הוכחת $\sup S = 1$:** יהי $\varepsilon > 0$. קיים $m > \frac{1}{\varepsilon}$. נבחר $n=1$: $\frac{m}{m+1} = 1 - \frac{1}{m+1} > 1 - \varepsilon$.', 'הוכחת חסמים $0 < x < 1$ ושלילת min/max (30%), הוכחת $\inf S = 0$ עם ארכימדס (35%), הוכחת $\sup S = 1$ עם ארכימדס (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-01-T3-01', 'CALC-01', 'CALC-01-U3', 3, 'math_proof', 'רמת מבחן: אקסיומת השלמות — $\sup(A + B) = \sup A + \sup B$', 'תהיינה $A, B \subseteq \mathbb{R}$ קבוצות לא ריקות וחסומות מלעיל, ונסמן $A + B = \{a + b : a \in A,\; b \in B\}$.
הוכח כי $A + B$ חסומה מלעיל וכי $\sup(A + B) = \sup A + \sup B$.', NULL, '["הוכח בשני כיוונים: ראשית ש-$\\sup A + \\sup B$ הוא חסם מלעיל של $A+B$ (ולכן $\\sup(A+B) \\le \\sup A + \\sup B$).","בכיוון ההפוך, לכל $\\varepsilon > 0$ בחר $a \\in A$ עם $a > \\sup A - \\varepsilon/2$ ו-$b \\in B$ עם $b > \\sup B - \\varepsilon/2$."]'::jsonb, 'נסמן $M_A = \sup A,\; M_B = \sup B$.
1. **חסם מלעיל:** לכל $a \in A$ ו-$b \in B$ מתקיים $a \le M_A$ ו-$b \le M_B$, לכן $a + b \le M_A + M_B$. לפיכך $A+B$ חסומה מלעיל (ולא ריקה) ולכן קיים $\sup(A+B) \le M_A + M_B$.
2. **החסם הקטן ביותר:** יהי $\varepsilon > 0$. מאפיון הסופרמום קיימים $a \in A$ עם $a > M_A - \frac{\varepsilon}{2}$ ו-$b \in B$ עם $b > M_B - \frac{\varepsilon}{2}$.
חיבור נותן $a + b > M_A + M_B - \varepsilon$, כאשר $a + b \in A+B$. לכן $M_A + M_B - \varepsilon$ אינו חסם מלעיל, ומכאן $\sup(A+B) = M_A + M_B$.', 'הוכחת $M_A+M_B$ כחסם מלעיל ואי-שוויון $\le$ (45%), שימוש ב-$\varepsilon/2$ למציאת $a\in A, b\in B$ (40%), סגירת השוויון (15%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-02-T1-01', 'CALC-02', 'CALC-02-U1', 1, 'math_calc', 'חימום: חישוב גבולות טריגונומטריים ואלגבריים בסיסיים', 'חשב את שני הגבולות הבאים:
1. $\lim_{x \to 0} \frac{\sin(5x)}{\tan(3x)}$
2. $\lim_{x \to 4} \frac{\sqrt{x} - 2}{x - 4}$', NULL, '["השתמש בגבול היסודי $\\lim_{u\\to 0}\\frac{\\sin u}{u} = 1$.","בחלק 2 פרק $x - 4 = (\\sqrt{x}-2)(\\sqrt{x}+2)$."]'::jsonb, '1. $\frac{\sin(5x)}{\tan(3x)} = \frac{\sin(5x)}{5x} \cdot \frac{3x}{\sin(3x)} \cdot \cos(3x) \cdot \frac{5}{3} \xrightarrow{x\to 0} 1 \cdot 1 \cdot 1 \cdot \frac{5}{3} = \frac{5}{3}$.
2. $\frac{\sqrt{x}-2}{x-4} = \frac{\sqrt{x}-2}{(\sqrt{x}-2)(\sqrt{x}+2)} = \frac{1}{\sqrt{x}+2} \xrightarrow{x\to 4} \frac{1}{4}$.', 'שימוש בגבול היסודי וקבלת $5/3$ (50%), פירוק לגורמים/צמוד וקבלת $1/4$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-02-T2-01', 'CALC-02', 'CALC-02-U2', 2, 'math_proof', 'הוכחת גבול לפי הגדרת ε-δ (פונקציה ריבועית)', 'הוכח ישירות לפי הגדרת קושי ($\varepsilon$-$\delta$) כי $$\lim_{x \to 3} (x^2 - 2x) = 3$$', NULL, '["פרק לגורמים: $|(x^2 - 2x) - 3| = |x - 3|\\cdot|x + 1|$.","דרוש תחילה $\\delta \\le 1$ כדי לחסום את $|x+1|$ מעל (מ-$|x-3|<1 \\implies 2<x<4 \\implies |x+1|<5$)."]'::jsonb, 'יהי $\varepsilon > 0$. נבחר $\delta = \min\left(1, \frac{\varepsilon}{5}\right) > 0$.
עבור כל $x$ המקיים $0 < |x - 3| < \delta$:
ראשית $|x - 3| < 1 \implies 2 < x < 4 \implies 3 < x + 1 < 5 \implies |x + 1| < 5$.
לכן:
$$|(x^2 - 2x) - 3| = |x - 3|\cdot|x + 1| < \frac{\varepsilon}{5} \cdot 5 = \varepsilon$$
מ.ש.ל.', 'פירוק לגורמים (25%), חסימת $|x+1|$ דרך $\delta \le 1$ (35%), בחירת $\delta = \min(1, \varepsilon/5)$ וסגירת האי-שוויון (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-02-T3-01', 'CALC-02', 'CALC-02-U4', 3, 'math_calc', 'רמת מבחן: גבול עם אי-וודאות $1^\infty$ ומשפט הסנדוויץ''', '1. חשב את הגבול $\lim_{x \to \infty} \left(\frac{x^2 + 3x + 1}{x^2 - x + 2}\right)^{2x - 1}$.
2. הוכח באמצעות משפט הסנדוויץ'' כי $\lim_{x \to 0} x^2 \cos\left(\frac{1}{x^3}\right) = 0$.', NULL, '["רשום $\\frac{x^2+3x+1}{x^2-x+2} = 1 + \\frac{4x-1}{x^2-x+2}$ והעבר לתבנית $(1 + u)^{1/u} \\to e$.","השתמש בחסם $-1 \\le \\cos(1/x^3) \\le 1$."]'::jsonb, '1. נכתוב $\frac{x^2+3x+1}{x^2-x+2} = 1 + \frac{4x-1}{x^2-x+2}$. נסמן $u(x) = \frac{4x-1}{x^2-x+2} \to 0$.
החזקה האפקטיבית היא $u(x)(2x-1) = \frac{(4x-1)(2x-1)}{x^2-x+2} = \frac{8x^2 - 6x + 1}{x^2 - x + 2} \xrightarrow{x\to\infty} 8$.
לכן הגבול הוא $e^8$.
2. לכל $x \ne 0$: $-x^2 \le x^2\cos(1/x^3) \le x^2$. מאחר ש-$\lim_{x\to 0}(-x^2) = \lim_{x\to 0} x^2 = 0$, ממשפט הסנדוויץ'' הגבול הוא $0$.', 'העברה לתבנית $1+u$ (30%), חישוב מעריך $8$ וקבלת $e^8$ (40%), חסמי סנדוויץ'' $-x^2 \le f(x) \le x^2$ ומסקנה (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-03-T1-01', 'CALC-03', 'CALC-03-U1', 1, 'multiple_choice', 'חימום: משפט בולצאנו-ויירשטראס וסדרות חסומות', 'איזו מהטענות הבאות **נכונה תמיד** עבור כל סדרה ממשית $(a_n)$?', '[{"id":"A","label":"אם $(a_n)$ חסומה, קיימת לה תת-סדרה מתכנסת.","is_correct":true},{"id":"B","label":"אם $(a_n)$ חסומה, אז היא בהכרח מתכנסת.","is_correct":false},{"id":"C","label":"אם $(a_n)$ מונוטונית, אז היא בהכרח מתכנסת לגבול סופי.","is_correct":false},{"id":"D","label":"אם $a_{n+1} - a_n \\to 0$, אז $(a_n)$ בהכרח סדרת קושי.","is_correct":false}]'::jsonb, '["זכור דוגמאות נגדיות: $(-1)^n$, $a_n = n$, ו-$a_n = \\ln n$."]'::jsonb, 'התשובה הנכונה היא **A** (זהו בדיוק משפט בולצאנו-ויירשטראס). B נפסלת ע"י $(-1)^n$, C נפסלת ע"י $a_n = n$, ו-D נפסלת ע"י $a_n = \ln n$ או $\sum_{k=1}^n \frac{1}{k}$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-03-T2-01', 'CALC-03', 'CALC-03-U2', 2, 'math_proof', 'סדרה רקורסיבית: הוכחת חסימות, מונוטוניות ומציאת הגבול', 'נתונה הסדרה $a_1 = 1,\; a_{n+1} = \sqrt{2 + a_n}$ לכל $n \ge 1$.
1. הוכח באינדוקציה כי $1 \le a_n < 2$ לכל $n \in \mathbb{N}$.
2. הוכח כי $(a_n)$ עולה מונוטונית, הסיק שהיא מתכנסת, ומצא את $\lim_{n\to\infty} a_n$.', NULL, '["בדוק את סימן $a_{n+1}^2 - a_n^2 = 2 + a_n - a_n^2 = (2 - a_n)(a_n + 1)$.","לאחר שהוכחת קיום גבול $L$, השווה $L = \\sqrt{2 + L}$ ופסול את השורש השלילי."]'::jsonb, '1. **חסימות באינדוקציה:** בסיס $n=1$: $1 \le a_1 = 1 < 2$. הנחה: $1 \le a_n < 2$. צעד: $3 \le 2 + a_n < 4 \implies 1 < \sqrt{3} \le a_{n+1} < 2$.
2. **מונוטוניות:** $a_{n+1}^2 - a_n^2 = 2 + a_n - a_n^2 = (2 - a_n)(a_n + 1) > 0$ כי $1 \le a_n < 2$. מאחר ש-$a_n > 0$, מתקיים $a_{n+1} > a_n$ (עולה).
סדרה עולה וחסומה מלעיל מתכנסת לגבול סופי $L \in [1, 2]$.
מעבר לגבול בנוסחת הנסיגה: $L = \sqrt{2 + L} \implies L^2 - L - 2 = 0 \implies (L-2)(L+1) = 0$. מאחר ש-$L \ge 1$, מתקיים $L = 2$.', 'הוכחת חסימות באינדוקציה (35%), הוכחת מונוטוניות עולה והסקת התכנסות (35%), פתרון $L=2$ ופסילת $-1$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-03-T3-01', 'CALC-03', 'CALC-03-U4', 3, 'math_proof', 'רמת מבחן: קריטריון קושי ודוגמה נגדית לסדרה מתבדרת', '1. תהי $S_n = \sum_{k=1}^n \frac{1}{k}$. הוכח ישירות בעזרת קריטריון קושי כי $(S_n)$ אינה מתכנסת.
2. תהי $(x_n)$ סדרה המקיימת $|x_{n+1} - x_n| \le \frac{1}{2^n}$ לכל $n \ge 1$. הוכח כי $(x_n)$ מתכנסת.', NULL, '["בחלק 1: הערך את ההפרש $|S_{2n} - S_n| = \\frac{1}{n+1} + \\dots + \\frac{1}{2n} \\ge n \\cdot \\frac{1}{2n} = \\frac{1}{2}$.","בחלק 2: השתמש באי-שוויון המשולש על $|x_m - x_n|$ וסכום טור הנדסי."]'::jsonb, '1. לכל $n \ge 1$: $S_{2n} - S_n = \sum_{k=n+1}^{2n} \frac{1}{k} \ge \sum_{k=n+1}^{2n} \frac{1}{2n} = n\cdot\frac{1}{2n} = \frac{1}{2}$.
לכן עבור $\varepsilon_0 = \frac{1}{2}$ לא קיים $N$ כך שלכל $m > n > N$ יתקיים $|S_m - S_n| < \frac{1}{2}$. לכן אינה סדרת קושי ואינה מתכנסת.
2. לכל $m > n \ge 1$, מאי-שוויון המשולש:
$|x_m - x_n| \le \sum_{k=n}^{m-1} |x_{k+1} - x_k| \le \sum_{k=n}^{m-1} \frac{1}{2^k} < \frac{1}{2^{n-1}} \xrightarrow{n\to\infty} 0$.
לכן $(x_n)$ סדרת קושי ב-$\mathbb{R}$, ומקריטריון קושי היא מתכנסת.', 'הוכחת $S_{2n}-S_n \ge 1/2$ ושלילת קושי (50%), אי-שוויון המשולש וטור הנדסי $1/2^{n-1}$ להוכחת התכנסות $(x_n)$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-04-T1-01', 'CALC-04', 'CALC-04-U1', 1, 'multiple_choice', 'חימום: מיון נקודות אי-רציפות', 'מהו סוג נקודת אי-הרציפות של $f(x) = \frac{\sin x}{x}$ ב-$x=0$, ושל $g(x) = \frac{|x|}{x}$ ב-$x=0$?', '[{"id":"A","label":"ב-$f$: סליקה; ב-$g$: קפיצה (מין ראשון).","is_correct":true},{"id":"B","label":"ב-$f$: מין שני; ב-$g$: סליקה.","is_correct":false},{"id":"C","label":"שתיהן נקודות אי-רציפות סליקות.","is_correct":false},{"id":"D","label":"ב-$f$: קפיצה; ב-$g$: אינסופית (מין שני).","is_correct":false}]'::jsonb, '["בדוק את הגבולות החד-צדדיים ב-$0^+$ וב-$0^-$."]'::jsonb, 'התשובה הנכונה היא **A**. ב-$f$, הגבול ב-$0$ קיים וסופי ($1$) ולכן זו אי-רציפות סליקה. ב-$g$, הגבול מימין $1$ ומשמאל $-1$ (שניהם סופיים אך שונים) ולכן זו אי-רציפות קפיצה (מין ראשון).', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-04-T2-01', 'CALC-04', 'CALC-04-U4', 2, 'math_proof', '[השלמת פער] רציפות במ"ש של √x ושלילת רציפות במ"ש של x²', '1. הוכח כי $f(x) = \sqrt{x}$ רציפה במ"ש בקטע $[0, \infty)$.
2. הוכח כי $g(x) = x^2$ **אינה** רציפה במ"ש ב-$[0, \infty)$.', NULL, '["לסעיף 1: השתמש ב-$|\\sqrt{x} - \\sqrt{y}| \\le \\sqrt{|x - y|}$ (או פרק ל-$[0,1]$ ע\"י קנטור ול-$[1,\\infty)$ ע\"י נגזרת חסומה!).","לסעיף 2: בחר שתי סדרות $x_n = n + \\frac{1}{n}$ ו-$y_n = n$."]'::jsonb, '1. **רציפות במ"ש של $\sqrt{x}$:** בקטע $[0, 1]$ הפונקציה רציפה בקטע סגור ולכן רציפה במ"ש (משפט קנטור). בקטע $[1, \infty)$ הנגזרת $|f''(x)| = \frac{1}{2\sqrt{x}} \le \frac{1}{2}$ חסומה ולכן היא ליפשיץ ורציפה במ"ש. מאיחוד שני קטעים חופפים (בנקודה $1$), $f$ רציפה במ"ש ב-$[0, \infty)$.
(לחלופין ישירות: $\delta = \varepsilon^2$, כי $|\sqrt{x}-\sqrt{y}|^2 \le |\sqrt{x}-\sqrt{y}|(\sqrt{x}+\sqrt{y}) = |x-y|$).

2. **שלילת רציפות במ"ש של $x^2$:** נבחר $x_n = n + \frac{1}{n}$ ו-$y_n = n$. מתקיים $|x_n - y_n| = \frac{1}{n} \to 0$, אולם:
$$|g(x_n) - g(y_n)| = \left(n + \frac{1}{n}\right)^2 - n^2 = 2 + \frac{1}{n^2} > 2 \not\to 0$$', 'הוכחה תקינה ל-$\sqrt{x}$ (50%), זוג סדרות תקין ושלילה מדויקת ל-$x^2$ (50%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-04-T3-01', 'CALC-04', 'CALC-04-U3', 3, 'math_proof', 'רמת מבחן: משפט ערך הביניים (נקודת שבת) ומשפט ויירשטראס', 'תהי $f: [0, 1] \to [0, 1]$ פונקציה רציפה.
1. הוכח כי קיימת נקודה $c \in [0, 1]$ כך ש-$f(c) = c$ (נקודת שבת).
2. נתון בנוסף ש-$f(x) > 0$ לכל $x \in [0, 1]$. הוכח כי קיים $\alpha > 0$ כך ש-$f(x) \ge \alpha$ לכל $x \in [0, 1]$.', NULL, '["הגדר פונקציית עזר $g(x) = f(x) - x$ ובדוק את סימנה בקצוות $0$ ו-$1$.","בחלק 2 הפעל את משפט ויירשטראס השני (קבלת מינימום) על הקטע הסגור $[0,1]$."]'::jsonb, '1. נגדיר $g(x) = f(x) - x$. כפונקציה הפרש של רציפות, $g$ רציפה ב-$[0,1]$.
מתקיים $g(0) = f(0) \ge 0$ (כי $f(0) \in [0,1]$) ו-$g(1) = f(1) - 1 \le 0$ (כי $f(1) \le 1$).
אם $g(0)=0$ או $g(1)=0$ מצאנו נקודת שבת; אחרת $g(0)>0>g(1)$ וממשפט ערך הביניים קיים $c \in (0,1)$ עם $g(c)=0 \implies f(c)=c$.
2. מאחר ש-$f$ רציפה בקטע סגור $[0,1]$, לפי משפט ויירשטראס $f$ מקבלת מינימום גלובלי בנקודה $x_0 \in [0,1]$. נבחר $\alpha = f(x_0) > 0$, ואז $f(x) \ge \alpha > 0$ לכל $x \in [0,1]$.', 'בניית $g(x)=f(x)-x$ ואימות תנאי ערך הביניים (55%), יישום משפט ויירשטראס לבחירת $\alpha = f(x_0) > 0$ (45%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-04-T3-02', 'CALC-04', 'CALC-04-U4', 3, 'math_proof', '[השלמת פער] רמת מבחן: רציפות במ"ש של $\frac{\sin x}{x}$ ושלילת רציפות במ"ש של $\sin(x^2)$', '1. הוכח כי $f(x) = \frac{\sin x}{x}$ רציפה במידה שווה ב-$(0, \infty)$.
2. הוכח כי $g(x) = \sin(x^2)$ **אינה** רציפה במידה שווה ב-$[0, \infty)$.', NULL, '["בחלק 1: הרחב את $f$ ברציפות ל-$x=0$ (גבול $1$), והשתמש בגבול $0$ ב-$\\infty$ (קנטור על $[0, M]$ + תכונת זנב קטן מ-$\\varepsilon/2$).","בחלק 2: בחר $x_n = \\sqrt{2\\pi n}$ ו-$y_n = \\sqrt{2\\pi n + \\pi/2}$."]'::jsonb, '1. נגדיר $\tilde{f}(0)=1$ ו-$\tilde{f}(x)=\frac{\sin x}{x}$ ל-$x>0$. אז $\tilde{f}$ רציפה ב-$[0,\infty)$ ומתקיים $\lim_{x\to\infty} \tilde{f}(x) = 0$.
יהי $\varepsilon > 0$. קיים $M > 0$ כך שלכל $x \ge M$, $|\tilde{f}(x)| < \frac{\varepsilon}{2}$, לכן לכל $x,y \ge M$ מתקיים $|\tilde{f}(x)-\tilde{f}(y)| < \varepsilon$.
בקטע הסגור $[0, M+1]$ הפונקציה רציפה במ"ש ממשפט קנטור, ולכן קיים $\delta_1 \in (0, 1)$ מתאים. בחירת $\delta = \min(\delta_1, 1)$ מבטיחה שכל זוג עם $|x-y|<\delta$ נופל במלואו ב-$[0, M+1]$ או ב-$[M,\infty)$, ומכאן רציפות במ"ש.
2. נבחר $x_n = \sqrt{2\pi n}$ ו-$y_n = \sqrt{2\pi n + \frac{\pi}{2}}$. אז $|y_n - x_n| = \frac{\pi/2}{\sqrt{2\pi n + \pi/2} + \sqrt{2\pi n}} \to 0$, אך $|g(y_n) - g(x_n)| = |1 - 0| = 1 \not\to 0$. לכן $g$ אינה רציפה במ"ש.', 'הרחבה ל-$0$ ופיצול $[0,M+1]$ מול $[M,\infty)$ עם קנטור (55%), זוג סדרות תקין עם $y_n-x_n\to 0$ ו-$|g(y_n)-g(x_n)|=1$ (45%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-05-T1-01', 'CALC-05', 'CALC-05-U1', 1, 'math_calc', 'חימום: גזירות בנקודה וגזירה לוגריתמית', '1. חשב את הנגזרת של $f(x) = x^{\sin x}$ עבור $x > 0$.
2. קבע האם $g(x) = x |x|$ גזירה ב-$x = 0$, ואם כן מצא את $g''(0)$.', NULL, '["רשום $x^{\\sin x} = e^{\\sin x \\cdot \\ln x}$ וגזור לפי כלל השרשרת.","בחלק 2 השתמש בהגדרת הנגזרת $\\lim_{h\\to 0}\\frac{g(h)-g(0)}{h}$."]'::jsonb, '1. $f(x) = e^{\sin x \ln x} \implies f''(x) = x^{\sin x}\left(\cos x \ln x + \frac{\sin x}{x}\right)$.
2. $\lim_{h\to 0}\frac{h|h| - 0}{h} = \lim_{h\to 0} |h| = 0$. לכן $g$ גזירה ב-$0$ ו-$g''(0) = 0$.', 'גזירה לוגריתמית נכונה (50%), שימוש בהגדרת הנגזרת וקבלת $g''(0)=0$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-05-T2-01', 'CALC-05', 'CALC-05-U2', 2, 'math_proof', 'הוכחת אי-שוויון באמצעות משפט הערך הממוצע של לגראנז''', 'הוכח באמצעות משפט הערך הממוצע של לגראנז'' כי לכל $x > 0$ מתקיים:
$$\frac{x}{1 + x} < \ln(1 + x) < x$$', NULL, '["הפעל את משפט לגראנז'' על $f(t) = \\ln(1+t)$ בקטע $[0, x]$ ובדוק חסמים על $f''(c) = \\frac{1}{1+c}$ עבור $c \\in (0, x)$."]'::jsonb, 'נגדיר $f(t) = \ln(1+t)$ בקטע $[0, x]$ ($x > 0$). הפונקציה רציפה ב-$[0, x]$ וגזירה ב-$(0, x)$ עם $f''(t) = \frac{1}{1+t}$.
ממשפט לגראנז'' קיימת $c \in (0, x)$ כך ש-:
$$\frac{\ln(1+x) - \ln(1)}{x - 0} = \frac{1}{1 + c}$$
מאחר ש-$0 < c < x$, מתקיים $\frac{1}{1+x} < \frac{1}{1+c} < 1$. הכפלה ב-$x > 0$ נותנת בדיוק $\frac{x}{1+x} < \ln(1+x) < x$.', 'אימות תנאי לגראנז'' על $[0,x]$ (25%), רישום $\frac{\ln(1+x)}{x} = \frac{1}{1+c}$ (40%), חסימת $c \in (0,x)$ וסגירת האי-שוויון (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-05-T3-01', 'CALC-05', 'CALC-05-U3', 3, 'math_calc', 'רמת מבחן: משפט רול (מספר שורשים) וכלל לופיטל תחת אימות תנאים', '1. הוכח כי למשוואה $x^5 + 5x + 1 = 0$ יש **בדיוק פתרון ממשי אחד**.
2. חשב את הגבול $\lim_{x \to 0^+} (\cos x)^{1/x^2}$ (בדוק תנאי לופיטל!).', NULL, '["לקיום פתרון השתמש בערך הביניים; ליחידות הראה $f''(x) > 0$ (או סתירה ממשפט רול).","בחלק 2 עבור ל-$\\exp\\left(\\frac{\\ln(\\cos x)}{x^2}\\right)$ והפעל לופיטל על אי-וודאות $0/0$."]'::jsonb, '1. נגדיר $f(x) = x^5 + 5x + 1$. $f$ רציפה וגזירה בכל $\mathbb{R}$, $f(-1) = -5 < 0$ ו-$f(0) = 1 > 0$, לכן מערך הביניים קיים לפחות שורש אחד.
יחידות: אילו היו שני שורשים $a < b$, ממשפט רול הייתה $c \in (a,b)$ עם $f''(c) = 0$. אך $f''(x) = 5x^4 + 5 \ge 5 > 0$ תמיד — סתירה! לכן יש בדיוק שורש אחד.
2. נחשב את גבול הלוגריתם: $\lim_{x\to 0^+} \frac{\ln(\cos x)}{x^2}$ (צורת $\frac{0}{0}$).
מכלל לופיטל: $\lim_{x\to 0^+} \frac{-\sin x / \cos x}{2x} = \lim_{x\to 0^+} \left(-\frac{\sin x}{x} \cdot \frac{1}{2\cos x}\right) = -\frac{1}{2}$.
מרציפות $e^u$ הגבול הוא $e^{-1/2} = \frac{1}{\sqrt{e}}$.', 'קיום שורש מערך הביניים (25%), יחידות מרול/$f''>0$ (25%), מעבר ל-$\ln$ ולופיטל תקין (35%), תוצאה סופית $e^{-1/2}$ (15%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-06-T1-01', 'CALC-06', 'CALC-06-U1', 1, 'math_calc', 'חימום: פיתוח מקלורן מסדר 3 וחישוב גבול מהיר', 'מצא את פולינום מקלורן מסדר 3 של $f(x) = \ln(1 + 2x)$ (עם שארית פאנו $o(x^3)$), וחשב בעזרתו את $\lim_{x\to 0} \frac{\ln(1+2x) - 2x + 2x^2}{x^3}$.', NULL, '["הצב $u = 2x$ בפיתוח $\\ln(1+u) = u - \\frac{u^2}{2} + \\frac{u^3}{3} + o(u^3)$."]'::jsonb, '$\ln(1+2x) = 2x - \frac{(2x)^2}{2} + \frac{(2x)^3}{3} + o(x^3) = 2x - 2x^2 + \frac{8}{3}x^3 + o(x^3)$.
לכן הגבול הוא $\lim_{x\to 0} \frac{\frac{8}{3}x^3 + o(x^3)}{x^3} = \frac{8}{3}$.', 'פיתוח מדויק $2x - 2x^2 + \frac{8}{3}x^3 + o(x^3)$ (60%), חישוב הגבול $8/3$ (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-06-T2-01', 'CALC-06', 'CALC-06-U3', 2, 'math_calc', '[השלמת פער] חקירת פונקציה מלאה ואסימפטוטה משופעת', 'חקור במלואה את הפונקציה $f(x) = \frac{x^2 + 1}{x - 1}$:
1. תחום הגדרה וכל האסימפטוטות (אנכיות ומשופעות).
2. תחומי עלייה/ירידה ונקודות קיצון מקומיות.
3. קמירות/קעירות ונקודות פיתול.', NULL, '["חלק פולינומים: $f(x) = x + 1 + \\frac{2}{x-1}$ — זה נותן מיד את האסימפטוטה המשופעת וגם מפשט גזירה!"]'::jsonb, 'נכתוב $f(x) = x + 1 + \frac{2}{x - 1}$.
1. **תחום:** $x \ne 1$. **אסימפטוטה אנכית:** $x = 1$ ($\lim_{x\to 1^\pm} f(x) = \pm\infty$). **אסימפטוטה משופעת:** $y = x + 1$ (ב-$\pm\infty$ כי $\frac{2}{x-1}\to 0$).
2. **נגזרת ראשונה:** $f''(x) = 1 - \frac{2}{(x-1)^2} = 0 \implies x = 1 \pm \sqrt{2}$.
- עולה ב-$(-\infty, 1-\sqrt{2})$ וב-$(1+\sqrt{2}, \infty)$, יורדת ב-$(1-\sqrt{2}, 1)$ וב-$(1, 1+\sqrt{2})$.
- מקסימום מקומי ב-$x = 1 - \sqrt{2}$, מינימום מקומי ב-$x = 1 + \sqrt{2}$.
3. **נגזרת שנייה:** $f''''(x) = \frac{4}{(x-1)^3}$ ← קעורה ב-$(-\infty, 1)$, קמורה ב-$(1, \infty)$, אין נקודות פיתול (כי $x=1$ מחוץ לתחום).', 'אסימפטוטות אנכית ומשופעת (35%), נגזרת ראשונה וקיצון (35%), קמירות והסבר שאין פיתול (30%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-06-T3-01', 'CALC-06', 'CALC-06-U2', 3, 'math_proof', 'רמת מבחן: חסימת שגיאה עם שארית לגראנז'' עבור $\sin(0.1)$', '1. רשום את נוסחת טיילור מסדר 3 של $\sin x$ סביב $x_0 = 0$ עם שארית לגראנז'' $R_3(x)$.
2. הוכח כי הקירוב $\sin(0.1) \approx 0.1 - \frac{(0.1)^3}{6}$ מדויק עד כדי שגיאה הקטנה מ-$10^{-7}$.', NULL, '["שים לב שהנגזרת הרביעית ב-$0$ מתאפסת! לכן ניתן להשתמש גם בשארית מסדר 4 (הנגזרת החמישית היא $\\cos c$ שחסומה ע\"י $1$)."]'::jsonb, '1. $P_3(x) = x - \frac{x^3}{6}$. מאחר ש-$f^{(4)}(0)=0$, למעשה $P_4(x)=P_3(x)$ והשארית מסדר 4 היא:
$$R_4(x) = \frac{f^{(5)}(c)}{5!}x^5 = \frac{\cos c}{120}x^5, \quad c \in (0, x)$$
2. עבור $x = 0.1$: $|R_4(0.1)| \le \frac{1}{120}(0.1)^5 = \frac{10^{-5}}{120} = \frac{1}{1.2}\cdot 10^{-7} < 10^{-7}$.', 'פיתוח $x - x^3/6$ וזיהוי $P_4=P_3$ (40%), רישום שארית לגראנז'' $\frac{\cos c}{120}x^5$ (35%), חסימת $|\cos c|\le 1$ ואי-שוויון $< 10^{-7}$ (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-06-T3-02', 'CALC-06', 'CALC-06-U3', 3, 'math_calc', '[השלמת פער] רמת מבחן: חקירה מלאה כולל קמירות ופיתול של $f(x) = x e^{-x^2/2}$', 'ערוך חקירה מלאה לפונקציה $f(x) = x e^{-x^2/2}$:
1. תחום הגדרה, זוגיות ואסימפטוטות ב-$\pm\infty$.
2. תחומי עלייה/ירידה ונקודות קיצון מוחלטות.
3. תחומי קמירות/קעירות וכל נקודות הפיתול.', NULL, '["גזור פעם ראשונה: $f''(x) = (1 - x^2)e^{-x^2/2}$.","גזור פעם שנייה: $f''''(x) = x(x^2 - 3)e^{-x^2/2}$ — שים לב ל-3 נקודות פיתול!"]'::jsonb, '1. תחום: $\mathbb{R}$, פונקציה אי-זוגית. אסימפטוטה אופקית $y = 0$ ב-$\pm\infty$ כי $\lim_{x\to\pm\infty} x e^{-x^2/2} = 0$.
2. $f''(x) = (1 - x^2)e^{-x^2/2} = 0 \iff x = \pm 1$. עולה ב-$(-1, 1)$, יורדת ב-$(-\infty, -1)$ וב-$(1, \infty)$. מינימום מוחלט ב-$(-1, -e^{-1/2})$, מקסימום מוחלט ב-$(1, e^{-1/2})$.
3. $f''''(x) = (-2x - x(1-x^2))e^{-x^2/2} = x(x^2 - 3)e^{-x^2/2} = 0 \iff x \in \{-\sqrt{3}, 0, \sqrt{3}\}$.
בכל 3 הנקודות $f''''$ משנה סימן, ולכן שלוש נקודות פיתול: $x = 0, \pm\sqrt{3}$.', 'אי-זוגיות ואסימפטוטה $y=0$ (25%), נגזרת ראשונה וקיצון $\pm 1$ (35%), נגזרת שנייה ו-3 נקודות פיתול $0, \pm\sqrt{3}$ (40%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-07-T1-01', 'CALC-07', 'CALC-07-U1', 1, 'math_calc', 'חימום: אינטגרציה בחלקים והצבה בסיסית', 'חשב את האינטגרל המסוים $\int_{1}^{e} x \ln x \, dx$.', NULL, '["בחר $u = \\ln x,\\; v'' = x$ לאינטגרציה בחלקים."]'::jsonb, 'אינטגרציה בחלקים עם $u = \ln x,\; v = \frac{x^2}{2}$:
$$\int_1^e x\ln x\,dx = \left[\frac{x^2}{2}\ln x\right]_1^e - \int_1^e \frac{x}{2}\,dx = \frac{e^2}{2} - \left[\frac{x^2}{4}\right]_1^e = \frac{e^2}{2} - \frac{e^2 - 1}{4} = \frac{e^2 + 1}{4}$$', 'בחירת $u=\ln x, v''=x$ ויישום חלקים (55%), הצבת גבולות וקבלת $(e^2+1)/4$ (45%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-07-T2-01', 'CALC-07', 'CALC-07-U2', 2, 'math_calc', 'גזירת אינטגרל עם גבולות משתנים (המשפט היסודי)', 'נתונה $F(x) = \int_{x^2}^{x^3} \frac{\sin(t)}{t}\,dt$ עבור $x > 0$. חשב את $F''(x)$ ואת הגבול $\lim_{x \to 0^+} F''(x)$.', NULL, '["לפי המשפט היסודי וכלל השרשרת: $\\frac{d}{dx}\\int_{a(x)}^{b(x)} g(t)\\,dt = g(b(x))b''(x) - g(a(x))a''(x)$."]'::jsonb, '1. גזירה לפי המשפט היסודי וכלל השרשרת:
$$F''(x) = \frac{\sin(x^3)}{x^3}\cdot 3x^2 - \frac{\sin(x^2)}{x^2}\cdot 2x = \frac{3\sin(x^3)}{x} - \frac{2\sin(x^2)}{x}$$
2. עבור $x \to 0^+$: $\frac{3\sin(x^3)}{x} = 3x^2\frac{\sin(x^3)}{x^3} \to 0$ ו-$\frac{2\sin(x^2)}{x} = 2x\frac{\sin(x^2)}{x^2} \to 0$, ולכן $\lim_{x\to 0^+} F''(x) = 0$.', 'יישום כלל השרשרת בשני הגבולות (70%), חישוב הגבול $0$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-07-T3-01', 'CALC-07', 'CALC-07-U4', 3, 'math_calc', 'רמת מבחן: גבול של סכום רימן ופירוק לשברים חלקיים', '1. חשב את הגבול $\lim_{n\to\infty} \sum_{k=1}^{n} \frac{n}{n^2 + k^2}$ ע"י זיהוי כסכום רימן.
2. חשב את האינטגרל $\int \frac{dx}{x^3 + x}$.', NULL, '["הוצא $n^2$ מהמכנה לקבלת $\\frac{1}{n}\\sum_{k=1}^n \\frac{1}{1+(k/n)^2}$.","בחלק 2 פרק $\\frac{1}{x(x^2+1)} = \\frac{A}{x} + \\frac{Bx+C}{x^2+1}$."]'::jsonb, '1. $\sum_{k=1}^n \frac{n}{n^2+k^2} = \frac{1}{n}\sum_{k=1}^n \frac{1}{1+(k/n)^2} \xrightarrow{n\to\infty} \int_0^1 \frac{dx}{1+x^2} = [\arctan x]_0^1 = \frac{\pi}{4}$.
2. $\frac{1}{x(x^2+1)} = \frac{1}{x} - \frac{x}{x^2+1}$, ולכן:
$$\int \frac{dx}{x^3+x} = \ln|x| - \frac{1}{2}\ln(x^2+1) + C$$', 'זיהוי סכום רימן וחישוב $\pi/4$ (50%), פירוק לשברים חלקיים ואינטגרציה מדויקת $+ C$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-08-T1-01', 'CALC-08', 'CALC-08-U1', 1, 'multiple_choice', 'חימום: התנאי ההכרחי להתכנסות טור מספרי', 'נתון הטור $\sum_{n=1}^{\infty} \frac{n}{2n + 1}$. מה ניתן לקבוע עליו מידית?', '[{"id":"A","label":"מתבדר, כי האיבר הכללי שואף ל-$\\frac{1}{2} \\ne 0$.","is_correct":true},{"id":"B","label":"מתכנס, כי האיבר הכללי חסום.","is_correct":false},{"id":"C","label":"מתכנס בתנאי לפי מבחן המנה.","is_correct":false},{"id":"D","label":"מתכנס כי $\\lim_{n\\to\\infty} a_n$ קיים וסופי.","is_correct":false}]'::jsonb, '["אם טור מתכנס, אז בהכרח $a_n \\to 0$."]'::jsonb, 'התשובה הנכונה היא **A**. $\lim_{n\to\infty} \frac{n}{2n+1} = \frac{1}{2} \ne 0$, ולכן הטור מתבדר מהפרת התנאי ההכרחי.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-08-T2-01', 'CALC-08', 'CALC-08-U2', 2, 'math_proof', 'מבחן ההשוואה הגבולי ומבחן המנה לטורים חיוביים', 'קבע (עם הוכחה מלאה) האם הטורים הבאים מתכנסים או מתבדרים:
1. $\sum_{n=1}^{\infty} \frac{\sqrt{n} + 1}{n^2 + 3n + 5}$
2. $\sum_{n=1}^{\infty} \frac{n!}{n^n}$', NULL, '["בחלק 1 השווה גבולית לטור $p$-הרמוני $\\sum \\frac{1}{n^{3/2}}$.","בחלק 2 הפעל מבחן המנה ושים לב לגבול $\\left(1 + \\frac{1}{n}\\right)^n \\to e$."]'::jsonb, '1. טור חיובי. נשווה גבולית ל-$b_n = \frac{1}{n^{3/2}}$: $\frac{a_n}{b_n} = \frac{n^2 + n^{3/2}}{n^2 + 3n + 5} \to 1 \in (0,\infty)$. מאחר ש-$\sum n^{-3/2}$ מתכנס ($p=3/2>1$), הטור **מתכנס**.
2. לפי מבחן המנה:
$\frac{a_{n+1}}{a_n} = \frac{(n+1)!}{(n+1)^{n+1}} \cdot \frac{n^n}{n!} = \left(\frac{n}{n+1}\right)^n = \frac{1}{(1+1/n)^n} \to \frac{1}{e} < 1$. לכן הטור **מתכנס**.', 'השוואה גבולית ל-$n^{-3/2}$ ונימוק $p=3/2>1$ (50%), חישוב מבחן המנה וקבלת $1/e < 1$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-08-T3-01', 'CALC-08', 'CALC-08-U3', 3, 'math_proof', 'רמת מבחן: התכנסות בהחלט מול התכנסות בתנאי (לייבניץ)', 'קבע האם הטור $\sum_{n=2}^{\infty} \frac{(-1)^n}{n \ln n}$ מתכנס בהחלט, מתכנס בתנאי, או מתבדר. נמק את כל תנאי המבחנים שבהם אתה משתמש.', NULL, '["לבדיקת התכנסות בהחלט השתמש במבחן האינטגרל (או מבחן העיבוי של קושי) על $\\sum \\frac{1}{n\\ln n}$.","לבדיקת התכנסות בתנאי בדוק את 3 תנאי מבחן לייבניץ."]'::jsonb, '1. **התכנסות בהחלט:** נבדוק $\sum_{n=2}^\infty \frac{1}{n\ln n}$. הפונקציה $f(x)=\frac{1}{x\ln x}$ חיובית, רציפה ויורדת ל-$x \ge 2$.
$\int_2^\infty \frac{dx}{x\ln x} = [\ln(\ln x)]_2^\infty = \infty$, ולכן ממבחן האינטגרל טור הערכים המוחלטים **מתבדר** (אין התכנסות בהחלט).
2. **התכנסות בתנאי (לייבניץ):** נסמן $b_n = \frac{1}{n\ln n}$. מתקיים $b_n > 0$, $b_{n+1} < b_n$ (מונוטונית יורדת), ו-$\lim_{n\to\infty} b_n = 0$.
לכן ממבחן לייבניץ הטור מתכנס — ומכאן הוא **מתכנס בתנאי**.', 'שלילת התכנסות בהחלט דרך מבחן האינטגרל/עיבוי (55%), בדיקת 3 תנאי לייבניץ והסקת התכנסות בתנאי (45%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-09-T1-01', 'CALC-09', 'CALC-09-U1', 1, 'math_calc', 'חימום: רדיוס התכנסות של טור חזקות', 'מצא את רדיוס ההתכנסות $R$ של טור החזקות $\sum_{n=0}^{\infty} \frac{2^n}{n!} (x - 1)^n$, וקבע היכן הוא מתכנס.', NULL, '["הפעל מבחן המנה על המקדמים $a_n = 2^n / n!$."]'::jsonb, '$R = \lim_{n\to\infty} \left|\frac{a_n}{a_{n+1}}\right| = \lim_{n\to\infty} \frac{2^n}{n!} \cdot \frac{(n+1)!}{2^{n+1}} = \lim_{n\to\infty} \frac{n+1}{2} = \infty$.
לכן הטור מתכנס בהחלט לכל $x \in \mathbb{R}$ (וסכומו הוא $e^{2(x-1)}$).', 'חישוב יחס מקדמים $\frac{n+1}{2} \to \infty$ (65%), מסקנת התכנסות לכל $x\in\mathbb{R}$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-09-T2-01', 'CALC-09', 'CALC-09-U3', 2, 'math_calc', 'גזירה ואינטגרציה איבר-איבר של טור חזקות לחישוב סכום טור', '1. פתח את $f(x) = \frac{1}{(1-x)^2}$ לטור מקלורן וציין את תחום ההתכנסות.
2. השתמש בכך לחישוב הסכום המדויק של הטור המספרי $\sum_{n=1}^{\infty} \frac{n}{3^n}$.', NULL, '["גזור איבר-איבר את הטור ההנדסי $\\frac{1}{1-x} = \\sum_{n=0}^\\infty x^n$ בתוך $(-1,1)$.","הכפל ב-$x$ והצב $x = \\frac{1}{3}$."]'::jsonb, '1. לכל $|x| < 1$: $\frac{1}{1-x} = \sum_{n=0}^\infty x^n$. גזירה איבר-איבר בתוך תחום ההתכנסות נותנת:
$$\frac{1}{(1-x)^2} = \sum_{n=1}^{\infty} n x^{n-1}, \quad |x| < 1$$
2. נכפול ב-$x$: $\sum_{n=1}^\infty n x^n = \frac{x}{(1-x)^2}$. נציב $x = \frac{1}{3} \in (-1,1)$:
$$\sum_{n=1}^{\infty} \frac{n}{3^n} = \frac{1/3}{(2/3)^2} = \frac{1/3}{4/9} = \frac{3}{4}$$', 'גזירה איבר-איבר של הטור ההנדסי וציון $|x|<1$ (50%), כפל ב-$x$ והצבת $x=1/3$ לקבלת $3/4$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-09-T3-01', 'CALC-09', 'CALC-09-U2', 3, 'math_calc', 'תחום התכנסות מלא של טור חזקות (כולל קצוות)', 'מצא את רדיוס ההתכנסות ואת **תחום ההתכנסות המדויק** (כולל בדיקת שתי נקודות הקצה!) של הטור: $$\sum_{n=1}^{\infty} \frac{(x - 2)^n}{n\cdot 3^n}$$', NULL, '["חשב $R = \\lim_{n\\to\\infty} \\left|\\frac{a_n}{a_{n+1}}\\right|$.","הצב בנפרד $x = 5$ ו-$x = -1$ ובדוק בעזרת הטור ההרמוני ולייבניץ."]'::jsonb, '1. **רדיוס התכנסות:** $\left|\frac{a_n}{a_{n+1}}\right| = \frac{(n+1)3^{n+1}}{n\cdot 3^n} = 3\left(1 + \frac{1}{n}\right) \to 3 \implies R = 3$.
לכן הטור מתכנס בהחלט עבור $|x - 2| < 3 \iff x \in (-1, 5)$.
2. **בדיקת קצוות:**
- ב-$x = 5$: הטור הוא $\sum_{n=1}^{\infty} \frac{1}{n}$ (הרמוני) ← **מתבדר**.
- ב-$x = -1$: הטור הוא $\sum_{n=1}^{\infty} \frac{(-1)^n}{n}$ ← **מתכנס בתנאי** לפי לייבניץ.
**תשובה סופית:** תחום ההתכנסות הוא $[-1, 5)$.', 'רדיוס $R=3$ (35%), בדיקת $x=5$ (30%), בדיקת $x=-1$ ורישום $[-1, 5)$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-10-T1-01', 'CALC-10', 'CALC-10-U1', 1, 'math_calc', 'חימום: חישוב אינטגרל מוכלל מסוג ראשון ושני', 'חשב (או הוכח התבדרות) עבור:
1. $\int_{1}^{\infty} \frac{dx}{x^3}$
2. $\int_{0}^{1} \frac{dx}{\sqrt{x}}$', NULL, '["רשום את האינטגרל המוכלל במפורש כגבול ($\\lim_{M\\to\\infty}$ ו-$\\lim_{\\varepsilon\\to 0^+}$)."]'::jsonb, '1. $\lim_{M\to\infty} \left[-\frac{1}{2x^2}\right]_1^M = \lim_{M\to\infty} \left(\frac{1}{2} - \frac{1}{2M^2}\right) = \frac{1}{2}$ (מתכנס).
2. $\lim_{\varepsilon\to 0^+} [2\sqrt{x}]_\varepsilon^1 = \lim_{\varepsilon\to 0^+} (2 - 2\sqrt{\varepsilon}) = 2$ (מתכנס).', 'כתיבה כגבול וחישוב $1/2$ לסוג ראשון (50%), כתיבה כגבול וחישוב $2$ לסוג שני (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-10-T2-01', 'CALC-10', 'CALC-10-U2', 2, 'math_proof', 'אינטגרל מוכלל מעורב (פיצול לנקודת $0$ ו-$\infty$) עם פרמטר $p$', 'מצא עבור אילו ערכי $p \in \mathbb{R}$ מתכנס האינטגרל המוכלל:
$$\int_{0}^{\infty} \frac{dx}{x^p (1 + x)}$$', NULL, '["פצל לשני אינטגרלים: $\\int_0^1$ (נקודת סינגולריות ב-$0$) ו-$\\int_1^\\infty$ (סוג ראשון).","האינטגרל כולו מתכנס אם ורק אם **שניהם** מתכנסים בו-זמנית!"]'::jsonb, 'נפצל ב-$x=1$: $I = \int_0^1 \frac{dx}{x^p(1+x)} + \int_1^\infty \frac{dx}{x^p(1+x)} = I_1 + I_2$.
- ב-$I_1$ ($x \to 0^+$): $\frac{1}{x^p(1+x)} \sim \frac{1}{x^p}$. ממבחן ההשוואה הגבולי $I_1$ מתכנס $\iff p < 1$.
- ב-$I_2$ ($x \to \infty$): $\frac{1}{x^p(1+x)} \sim \frac{1}{x^{p+1}}$. ממבחן ההשוואה הגבולי $I_2$ מתכנס $\iff p + 1 > 1 \iff p > 0$.
חיתוך שני התנאים: האינטגרל מתכנס אם ורק אם $0 < p < 1$.', 'פיצול תקין ל-$[0,1]$ ו-$[1,\infty)$ (25%), ניתוח $I_1$ וקבלת $p<1$ (35%), ניתוח $I_2$ וקבלת $p>0$ וחיתוך $(0,1)$ (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-CALC-10-T3-01', 'CALC-10', 'CALC-10-U3', 3, 'math_proof', 'רמת מבחן: התכנסות בתנאי של אינטגרל דיריכלה $\int_1^\infty \frac{\sin x}{x} dx$', 'הוכח כי האינטגרל $\int_{1}^{\infty} \frac{\sin x}{x} \, dx$ **מתכנס** (ע"י אינטגרציה בחלקים או דיריכלה), אך **אינו מתכנס בהחלט** (כלומר $\int_1^\infty \frac{|\sin x|}{x} dx = \infty$).', NULL, '["להתכנסות: בצע אינטגרציה בחלקים עם $u = 1/x,\\; v'' = \\sin x$ והראה ש-$\\int_1^\\infty \\frac{\\cos x}{x^2} dx$ מתכנס בהחלט.","לשלילת התכנסות בהחלט: השתמש ב-$|\\sin x| \\ge \\sin^2 x = \\frac{1 - \\cos(2x)}{2}$."]'::jsonb, '1. **התכנסות:** לכל $M > 1$, אינטגרציה בחלקים נותנת:
$\int_1^M \frac{\sin x}{x} dx = \left[-\frac{\cos x}{x}\right]_1^M - \int_1^M \frac{\cos x}{x^2} dx = \cos 1 - \frac{\cos M}{M} - \int_1^M \frac{\cos x}{x^2} dx$.
כש-$M \to \infty$, $\frac{\cos M}{M} \to 0$ ו-$\left|\frac{\cos x}{x^2}\right| \le \frac{1}{x^2}$ אינטגרבילי ב-$[1,\infty)$, ולכן הגבול קיים וסופי.
2. **אי-התכנסות בהחלט:** מאחר ש-$|\sin x| \le 1$, מתקיים $|\sin x| \ge \sin^2 x = \frac{1 - \cos(2x)}{2}$.
לכן $\int_1^M \frac{|\sin x|}{x} dx \ge \frac{1}{2}\int_1^M \frac{dx}{x} - \frac{1}{2}\int_1^M \frac{\cos(2x)}{x} dx$.
האינטגרל השני מתכנס (אותו טיעון חלקים), בעוד $\frac{1}{2}\ln M \to \infty$, לכן $\int_1^\infty \frac{|\sin x|}{x} dx = \infty$.', 'אינטגרציה בחלקים/דיריכלה והסקת התכנסות (50%), אי-שוויון $|\sin x|\ge \sin^2 x = \frac{1-\cos 2x}{2}$ והסקת התבדרות לוגריתמית (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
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
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-01-T1-01', 'PHYS-01', 'PHYS-01-U1', 1, 'multiple_choice', 'חימום: שטח מקבילית ומכפלה מעורבת של וקטורים', 'נתונים שני וקטורים $\vec{A}$ ו-$\vec{B}$ במישור $xy$ שאורכיהם $4$ ו-$5$ והזווית ביניהם $30^\circ$. מהו גודל המכפלה הווקטורית $|\vec{A}\times\vec{B}|$?', '[{"id":"A","label":"$10$, כי $|\\vec{A}\\times\\vec{B}| = AB\\sin 30^\\circ = 20 \\cdot \\frac{1}{2} = 10$.","is_correct":true},{"id":"B","label":"$10\\sqrt{3}$, כי משתמשים ב-$\\cos 30^\\circ$.","is_correct":false},{"id":"C","label":"$20$, כי שניהם במישור $xy$.","is_correct":false},{"id":"D","label":"$0$, כי וקטורים באותו מישור מקבילים.","is_correct":false}]'::jsonb, '["זכור: במכפלה סקלרית $\\cos\\theta$, ובמכפלה וקטורית $\\sin\\theta$."]'::jsonb, 'התשובה הנכונה היא **A**. $|\vec{A}\times\vec{B}| = 4 \cdot 5 \cdot \sin(30^\circ) = 10$ (בכיוון $\pm\hat{z}$).', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-01-T2-01', 'PHYS-01', 'PHYS-01-U2', 2, 'physics_problem', 'פירוק וקטור לרכיב מקביל וניצב ונפח מקבילון', 'נתונים הווקטורים $\vec{a} = (3, 1, 2)$, $\vec{b} = (1, 0, -1)$, $\vec{c} = (0, 2, 1)$.
1. פרק את $\vec{a}$ ל-$\vec{a}_{\parallel} + \vec{a}_{\perp}$ ביחס לכיוון $\vec{b}$.
2. חשב את נפח המקבילון הנפרש ע"י $\vec{a}, \vec{b}, \vec{c}$ באמצעות המכפלה המעורבת $|\vec{a}\cdot(\vec{b}\times\vec{c})|$.', NULL, '["הרכיב המקביל הוא $\\vec{a}_{\\parallel} = \\frac{\\vec{a}\\cdot\\vec{b}}{|\\vec{b}|^2}\\vec{b}$, והניצב הוא $\\vec{a} - \\vec{a}_{\\parallel}$.","בדוק ש-$\\vec{a}_{\\perp} \\cdot \\vec{b} = 0$ כאימות עצמי!"]'::jsonb, '1. $\vec{a}\cdot\vec{b} = 3 - 2 = 1$, $|\vec{b}|^2 = 1 + 1 = 2$. לכן $\vec{a}_{\parallel} = \frac{1}{2}(1, 0, -1) = (0.5, 0, -0.5)$.
$\vec{a}_{\perp} = \vec{a} - \vec{a}_{\parallel} = (2.5, 1, 2.5)$ (אימות: $2.5\cdot 1 + 2.5(-1) = 0$).
2. $\vec{b}\times\vec{c} = (0 - (-2),\; -(1 - 0),\; 2 - 0) = (2, -1, 2)$.
נפח: $V = |\vec{a}\cdot(\vec{b}\times\vec{c})| = |3\cdot 2 + 1(-1) + 2\cdot 2| = |6 - 1 + 4| = 9$.', 'חישוב $\vec{a}_{\parallel}=(0.5,0,-0.5)$ (35%), חישוב $\vec{a}_{\perp}=(2.5,1,2.5)$ (25%), חישוב $\vec{b}\times\vec{c}$ ונפח $V=9$ (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-01-T3-01', 'PHYS-01', 'PHYS-01-U3', 3, 'physics_problem', 'רמת מבחן: וקטורים אמיתיים מול פסבדו-וקטורים (היפוך מרחב $\vec{r} \to -\vec{r}$)', 'תחת שיקוף מרחבי (Parity) $\vec{r} \to -\vec{r}$:
1. קבע והסבר כיצד משתנים הווקטורים: מהירות $\vec{v}$, תאוצה $\vec{a}$, תנע זוויתי $\vec{L} = \vec{r}\times\vec{p}$, ומומנט כוח $\vec{\tau} = \vec{r}\times\vec{F}$.
2. קבע האם הגודל הסקלרי $H = \vec{v}\cdot\vec{\omega}$ (הליקיות) הוא סקלר אמיתי או פסבדו-סקלר, ונמק.', NULL, '["וקטור קוטבי (אמיתי) הופך סימן תחת Parity; מכפלה וקטורית של שני וקטורים אמיתיים אינה הופכת סימן (פסבדו-וקטור).","בדוק מה קורה למכפלה סקלרית בין וקטור אמיתי לפסבדו-וקטור."]'::jsonb, '1. מאחר שהזמן אינו משתנה בשיקוף מרחבי: $\vec{v} = \frac{d\vec{r}}{dt} \to -\vec{v}$ ו-$\vec{a} \to -\vec{a}$ (וקטורים אמיתיים/קוטביים), וכך גם $\vec{p}$ ו-$\vec{F}$.
עבור $\vec{L} = \vec{r}\times\vec{p} \to (-\vec{r})\times(-\vec{p}) = +\vec{L}$ ו-$\vec{\tau} = \vec{r}\times\vec{F} \to +\vec{\tau}$ — שניהם **פסבדו-וקטורים** (וקטורים ציריים).
2. מאחר ש-$\vec{v} \to -\vec{v}$ (וקטור אמיתי) ואילו $\vec{\omega} \to +\vec{\omega}$ (פסבדו-וקטור), מתקיים $H = \vec{v}\cdot\vec{\omega} \to (-\vec{v})\cdot(+\vec{\omega}) = -H$. לכן $H$ הוא **פסבדו-סקלר**.', 'סיווג $\vec{v},\vec{a}$ כווקטורים אמיתיים (25%), הוכחת $\vec{L},\vec{\tau}$ כפסבדו-וקטורים דרך $(-\vec{r})\times(-\vec{p})$ (40%), הוכחת $H$ כפסבדו-סקלר (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-02-T1-01', 'PHYS-02', 'PHYS-02-U1', 1, 'physics_problem', 'חימום: תנועה בליסטית — טווח מקסימלי וגובה שיא', 'פגז נורה מראש הקרקע במהירות $v_0 = 20\text{ m/s}$ בזווית $\theta = 30^\circ$ מעל האופק ($g = 10\text{ m/s}^2$). מצא את זמן השהייה באוויר $T$, גובה השיא $H$ והטווח האופקי $R$.', NULL, '["$v_{0x} = v_0\\cos\\theta,\\; v_{0y} = v_0\\sin\\theta$; $T = \\frac{2v_{0y}}{g}$, $H = \\frac{v_{0y}^2}{2g}$, $R = v_{0x}T$."]'::jsonb, '$v_{0y} = 20\sin 30^\circ = 10\text{ m/s}$, $v_{0x} = 20\cos 30^\circ = 10\sqrt{3}\text{ m/s}$.
- $T = \frac{2\cdot 10}{10} = 2\text{ s}$.
- $H = \frac{10^2}{2\cdot 10} = 5\text{ m}$.
- $R = 10\sqrt{3} \cdot 2 = 20\sqrt{3} \approx 34.64\text{ m}$.', 'רכיבי מהירות (25%), זמן שהייה $T=2\text{ s}$ (25%), גובה $H=5\text{ m}$ (25%), טווח $20\sqrt{3}\text{ m}$ (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-02-T2-01', 'PHYS-02', 'PHYS-02-U2', 2, 'physics_problem', 'קינמטיקה פולרית מלאה של ספירלה אקספוננציאלית', 'חלקיק נע במסלול פולרי הנתון ע"י $r(t) = r_0 e^{\alpha t}$ ו-$\theta(t) = \omega t$ ($r_0, \alpha, \omega > 0$ קבועים).
1. חשב את וקטור המהירות $\vec{v}(t)$ ואת וקטור התאוצה $\vec{a}(t)$ בבסיס $(\hat{r}, \hat{\theta})$.
2. מצא את הזווית בין $\vec{v}$ ל-$\hat{r}$ והראה שהיא קבועה בזמן.', NULL, '["השתמש ב-$\\vec{v} = \\dot{r}\\hat{r} + r\\dot{\\theta}\\hat{\\theta}$ וב-$\\vec{a} = (\\ddot{r} - r\\dot{\\theta}^2)\\hat{r} + (r\\ddot{\\theta} + 2\\dot{r}\\dot{\\theta})\\hat{\\theta}$.","חשב $\\tan\\phi = \\frac{v_\\theta}{v_r}$."]'::jsonb, '1. $\dot{r} = \alpha r,\; \ddot{r} = \alpha^2 r,\; \dot{\theta} = \omega,\; \ddot{\theta} = 0$.
- $\vec{v}(t) = r_0 e^{\alpha t}(\alpha\hat{r} + \omega\hat{\theta})$.
- $\vec{a}(t) = r_0 e^{\alpha t}[(\alpha^2 - \omega^2)\hat{r} + 2\alpha\omega\hat{\theta}]$.
2. $\tan\phi = \frac{v_\theta}{v_r} = \frac{\omega r}{\alpha r} = \frac{\omega}{\alpha} = \text{const}$, לכן הזווית קבועה בזמן.', 'וקטור מהירות פולרי (35%), וקטור תאוצה כולל $-r\omega^2$ ו-$2\alpha\omega r$ (45%), הוכחת זווית קבועה $\tan\phi=\omega/\alpha$ (20%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-02-T3-01', 'PHYS-02', 'PHYS-02-U3', 3, 'physics_problem', 'רמת מבחן: אילוץ קינמטי של חוט על גלגלת נעה (תאוצות יחסיות)', 'שתי מסות $m_1, m_2$ מחוברות בחוט באורך קבוע $L$ דרך גלגלת חסרת מסה שנמשכת כלפי מעלה בתאוצה $a_p$ (יחסית למעבדה). רשום את משוואת האילוץ הגיאומטרי ומצא את הקשר המדויק בין תאוצות המעבדה $a_1, a_2$ לבין $a_p$.', NULL, '["סמן קואורדינטות גובה $y_1, y_2, y_p$ ביחס לקרקע; אורך החוט הוא $(y_p - y_1) + (y_p - y_2) = L$.","גזור פעמיים לפי הזמן!"]'::jsonb, 'מאחר שאורך החוט קבוע (עד כדי חצי היקף הגלגלת הקבוע):
$$(y_p - y_1) + (y_p - y_2) = L \implies 2y_p - y_1 - y_2 = L$$
גזירה ראשונה: $2\dot{y}_p = \dot{y}_1 + \dot{y}_2$.
גזירה שנייה: $2a_p = a_1 + a_2 \implies a_p = \frac{a_1 + a_2}{2}$ (תאוצת הגלגלת היא ממוצע תאוצות שתי המסות).', 'הגדרת קואורדינטות במערכת המעבדה (30%), משוואת אורך חוט $2y_p - y_1 - y_2 = L$ (40%), גזירה פעמיים וקבלת $a_p = (a_1+a_2)/2$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-03-T1-01', 'PHYS-03', 'PHYS-03-U1', 1, 'multiple_choice', 'חימום: החוק השלישי של ניוטון וזוגות פעולה-תגובה', 'ספר מונח במנוחה על שולחן אופקי. מהו כוח התגובה (לפי החוק השלישי של ניוטון) לכוח הכובד $m\vec{g}$ שכדור הארץ מפעיל על הספר?', '[{"id":"A","label":"כוח המשיכה הכבידתי שהספר מפעיל כלפי מעלה על כדור הארץ.","is_correct":true},{"id":"B","label":"הכוח הנורמלי $\\vec{N}$ שהשולחן מפעיל על הספר.","is_correct":false},{"id":"C","label":"כוח החיכוך הסטטי בין הספר לשולחן.","is_correct":false},{"id":"D","label":"הכוח הנורמלי שהספר מפעיל על השולחן.","is_correct":false}]'::jsonb, '["זוג פעולה-תגובה תמיד פועל על **שני גופים שונים** והוא מאותו סוג אינטראקציה פיזיקלית."]'::jsonb, 'התשובה הנכונה היא **A**. $\vec{N}$ ו-$m\vec{g}$ פועלים שניהם על הספר ומתאזנים מהחוק השני ($\vec{a}=0$), אך אינם זוג חוק שלישי.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-03-T2-01', 'PHYS-03', 'PHYS-03-U2', 2, 'physics_problem', 'מישור משופע עם שתי מסות, גלגלת וחיכוך קינטי', 'מסה $m_1$ על מישור משופע בזווית $\theta$ (מקדם חיכוך קינטי $\mu_k$) קשורה בחוט העובר מעל גלגלת אידיאלית למסה תלויה $m_2$. בהנחה ש-$m_2$ יורדת ומאיצה את $m_1$ במעלה המדרון, מצא את התאוצה $a$ ואת מתיחות החוט $T$.', NULL, '["שרטט דג\"ח לכל מסה: על $m_1$ פועל חיכוך $f_k = \\mu_k m_1 g\\cos\\theta$ במורד המדרון (נגד כיוון התנועה!).","חבר את שתי משוואות ניוטון כדי לבטל את $T$."]'::jsonb, 'משוואות תנועה (כיוון חיובי עם התנועה):
- על $m_1$: $N = m_1 g\cos\theta$, $T - m_1 g\sin\theta - \mu_k m_1 g\cos\theta = m_1 a$.
- על $m_2$: $m_2 g - T = m_2 a$.
חיבור נותן: $a = g\frac{m_2 - m_1(\sin\theta + \mu_k\cos\theta)}{m_1 + m_2}$, ומתיחות: $T = m_2(g - a)$.', 'דג"ח וכיוון חיכוך קינטי נכון (35%), שתי משוואות ניוטון (35%), ביטויים סופיים ל-$a$ ו-$T$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-03-T3-01', 'PHYS-03', 'PHYS-03-U3', 3, 'physics_problem', 'רמת מבחן: טריז חופשי להחלקה (Wedge) עם בלוק מחליק ללא חיכוך', 'בלוק במסה $m$ מחליק ללא חיכוך על טריז במסה $M$ וזווית $\theta$, המונח על רצפה חלקה לחלוטין.
1. רשום את משוואות ניוטון והאילוץ הקינמטי בין תאוצת הטריז $A$ לתאוצת הבלוק.
2. מצא את תאוצת הטריז האופקית $A$.', NULL, '["עבור למערכת המאיצה של הטריז (כוח מדומה $mA$ אופקי) או רשום אילוץ $a_{y} = (a_x + A)\\tan\\theta$ (בהתאם לכיוון הצירים).","כוח $N\\sin\\theta$ דוחף את הטריז: $MA = N\\sin\\theta$."]'::jsonb, 'נבחר מערכת ייחוס של הטריז המאיץ ימינה ב-$A$ (כוח מדומה $mA$ שמאלה על הבלוק, היורד שמאלה במדרון):
- ניצב למדרון (אין ניתוק): $N + mA\sin\theta = mg\cos\theta \implies N = mg\cos\theta - mA\sin\theta$.
- על הטריז בציר האופקי (מעבדה): $MA = N\sin\theta$.
הצבת $N$: $MA = (mg\cos\theta - mA\sin\theta)\sin\theta \implies A(M + m\sin^2\theta) = mg\sin\theta\cos\theta$.
לכן: $A = \frac{mg\sin\theta\cos\theta}{M + m\sin^2\theta}$.', 'משוואת הטריז $MA = N\sin\theta$ (30%), משוואה ניצבת למדרון/אילוץ $N = mg\cos\theta - mA\sin\theta$ (40%), פתרון סופי $A$ ובדיקת גבול $M\to\infty$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-04-T1-01', 'PHYS-04', 'PHYS-04-U1', 1, 'physics_problem', 'חימום: משקל מדומה במעלית מאיצה וטרנספורמציית גליליי', 'אדם במסה $m = 70\text{ kg}$ עומד על משקל במעלית המאיצה כלפי מעלה ב-$a = 2\text{ m/s}^2$ ($g = 10\text{ m/s}^2$). מה מורה המשקל (בניוטון), ומה יורה אם המעלית תאיץ כלפי מטה ב-$2\text{ m/s}^2$?', NULL, '["המשקל מודד את הכוח הנורמלי $N$; במערכת המעלית פועל כוח מדומה $-m\\vec{a}$."]'::jsonb, '- בתאוצה מעלה: $N - mg = ma \implies N = m(g+a) = 70\cdot 12 = 840\text{ N}$.
- בתאוצה מטה: $mg - N = ma \implies N = m(g-a) = 70\cdot 8 = 560\text{ N}$.', 'זיהוי קריאת המשקל כ-$N$ ורישום משוואה (40%), תוצאות $840\text{ N}$ ו-$560\text{ N}$ (60%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-04-T2-01', 'PHYS-04', 'PHYS-04-U2', 2, 'physics_problem', 'מערכת מסתובבת (1מ''): חרוז על חישוק מסתובב', 'חישוק אנכי חלק ברדיוס $R$ מסתובב סביב קוטרו האנכי במהירות זוויתית קבועה $\omega$. חרוז שמסתו $m$ מושחל על החישוק (זווית $\theta$ נמדדת מהתחתית).
1. מצא את זווית שיווי המשקל $\theta_0 \in (0, \pi/2)$ בתלות ב-$\omega$, ואת המהירות הזוויתית הקריטית $\omega_c$ שמתחת לה $\theta_0 = 0$ היא היחידה.
2. הסבר מדוע כוח קוריוליס מתאפס בשיווי משקל.', NULL, '["במערכת המסתובבת, רדיוס הסיבוב של החרוז הוא $r_\\perp = R\\sin\\theta$, ולכן $F_{\\text{cf}} = m\\omega^2 R\\sin\\theta$ אופקית החוצה.","הטל כוחות בכיוון משיקי לחישוק: $m\\omega^2 R\\sin\\theta\\cos\\theta = mg\\sin\\theta$."]'::jsonb, '1. במערכת המסתובבת, בשיווי משקל $\vec{v}'' = 0$ ולכן $\vec{F}_{\text{cor}} = -2m\vec{\omega}\times\vec{v}'' = 0$.
שקול כוחות בכיוון המשיק לחישוק: $m\omega^2 (R\sin\theta)\cos\theta - mg\sin\theta = 0$.
- פתרון טריוויאלי: $\sin\theta = 0 \implies \theta = 0$ (או $\pi$).
- פתרון לא טריוויאלי: $\cos\theta_0 = \frac{g}{\omega^2 R}$, שקיים רק כאשר $\omega > \omega_c = \sqrt{\frac{g}{R}}$!
2. כוח קוריוליס פרופורציוני ל-$\vec{v}''$ ולכן במנוחה יחסית לחישוק הוא אפס.', 'רדיוס $R\sin\theta$ וכוח צנטריפוגלי (30%), משוואה משיקית ומציאת $\cos\theta_0$ (40%), $\omega_c = \sqrt{g/R}$ ונימוק קוריוליס (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-04-T3-01', 'PHYS-04', 'PHYS-04-U3', 3, 'physics_problem', 'רמת מבחן (דדו #17): חיכוך סטטי על כביש משופע בסיבוב מעגלי', 'מכונית במסה $m$ נוסעת במהירות $v$ בסיבוב אופקי ברדיוס $R$ על כביש מוטה בזווית $\theta$ (מקדם חיכוך סטטי $\mu_s$, עם $\mu_s \tan\theta < 1$).
מצא את המהירות המקסימלית $v_{\max}$ שבה המכונית אינה מחליקה החוצה במעלה השיפוע.', NULL, '["כאשר המכונית על סף החלקה **החוצה**, החיכוך הסטטי פועל **במורד** השיפוע ומגיע לערכו המרבי $f_s = \\mu_s N$.","התאוצה הצנטריפטלית $v^2/R$ היא **אופקית** (למרכז המעגל, לאורך ציר $x$), לא לאורך המדרון!"]'::jsonb, 'נבחר ציר $x$ אופקי למרכז הסיבוב וציר $y$ אנכי מעלה. בסף החלקה החוצה $f_s = \mu_s N$ במורד השיפוע:
- בציר $y$: $N\cos\theta - \mu_s N\sin\theta = mg \implies N = \frac{mg}{\cos\theta - \mu_s\sin\theta}$.
- בציר $x$: $N\sin\theta + \mu_s N\cos\theta = m\frac{v_{\max}^2}{R}$.
חלוקת המשוואות (ובחלוקה ב-$\cos\theta$) נותנת:
$$v_{\max} = \sqrt{gR\frac{\sin\theta + \mu_s\cos\theta}{\cos\theta - \mu_s\sin\theta}} = \sqrt{gR\frac{\tan\theta + \mu_s}{1 - \mu_s\tan\theta}}$$', 'בחירת ציר צנטריפטלי אופקי וכיוון חיכוך נכון במורד השיפוע (35%), משוואות ציר $x$ ו-$y$ (35%), ביטוי סופי מדויק ל-$v_{\max}$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-05-T1-01', 'PHYS-05', 'PHYS-05-U1', 1, 'multiple_choice', 'חימום: זיהוי כוח משמר באמצעות רוטור ($\nabla \times \vec{F} = \vec{0}$)', 'נתון שדה כוח דו-ממדי $\vec{F}(x, y) = (2xy + y^2)\hat{i} + (x^2 + \alpha xy)\hat{j}$. עבור איזה ערך של $\alpha$ הכוח הוא **משמר**?', '[{"id":"A","label":"$\\alpha = 2$, כי אז $\\frac{\\partial F_x}{\\partial y} = 2x + 2y = \\frac{\\partial F_y}{\\partial x}$.","is_correct":true},{"id":"B","label":"$\\alpha = 1$, כי אז המקדמים שווים.","is_correct":false},{"id":"C","label":"$\\alpha = 0$, כדי ש-$F_y$ לא יהיה תלוי ב-$y$.","is_correct":false},{"id":"D","label":"אף ערך של $\\alpha$ אינו הופך את הכוח למשמר.","is_correct":false}]'::jsonb, '["בדוק את התנאי $\\frac{\\partial F_y}{\\partial x} = \\frac{\\partial F_x}{\\partial y}$."]'::jsonb, 'התשובה הנכונה היא **A**. $\frac{\partial F_x}{\partial y} = 2x + 2y$ ו-$\frac{\partial F_y}{\partial x} = 2x + \alpha y$, לכן $\alpha = 2$ (והפוטנציאל הוא $U(x,y) = -x^2y - xy^2$).', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-05-T2-01', 'PHYS-05', 'PHYS-05-U2', 2, 'physics_problem', 'פוטנציאל חד-ממדי, נקודות שיווי משקל ותנודות קטנות', 'חלקיק במסה $m$ נע בפוטנציאל $U(x) = U_0\left(\frac{x^4}{4a^4} - \frac{x^2}{2a^2}\right)$ ($U_0, a > 0$).
1. מצא את הכוח $F(x) = -\frac{dU}{dx}$ ואת כל נקודות שיווי המשקל, וסווג אותן ליציב / לא יציב.
2. מצא את תדירות התנודות הקטנות $\omega$ סביב נקודת שיווי משקל יציב.', NULL, '["בדוק את סימן הנגזרת השנייה $U''''(x_0)$: חיובי $\\implies$ יציב, שלילי $\\implies$ לא יציב.","סביב מינימום, הקבוע האפקטיבי הוא $k_{\\text{eff}} = U''''(x_0)$ ולכן $\\omega = \\sqrt{U''''(x_0)/m}$."]'::jsonb, '1. $F(x) = -U''(x) = -U_0\left(\frac{x^3}{a^4} - \frac{x}{a^2}\right) = 0 \iff x = 0,\; x = \pm a$.
$U''''(x) = U_0\left(\frac{3x^2}{a^4} - \frac{1}{a^2}\right)$: ב-$x=0$, $U''''(0) = -\frac{U_0}{a^2} < 0$ (לא יציב); ב-$x = \pm a$, $U''''(\pm a) = \frac{2U_0}{a^2} > 0$ (יציב).
2. $k_{\text{eff}} = \frac{2U_0}{a^2} \implies \omega = \sqrt{\frac{2U_0}{ma^2}}$.', 'חישוב כוח ו-3 נקודות שיווי משקל $0, \pm a$ (35%), סיווג יציבות לפי $U''''$ (35%), תדירות $\omega = \sqrt{2U_0/(ma^2)}$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-05-T3-01', 'PHYS-05', 'PHYS-05-U3', 3, 'physics_problem', 'רמת מבחן: גוף מחליק על כיפה חצי-כדורית חלקה — זווית ההתנתקות', 'חלקיק במסה $m$ מתחיל ממנוחה בראש כיפה חצי-כדורית חלקה ברדיוס $R$ ומחליק מטה.
1. השתמש בשימור אנרגיה ובמשוואת הכוח הרדיאלי כדי למצוא את הכוח הנורמלי $N(\theta)$ כפונקציה של הזווית $\theta$ מהאנך.
2. מצא את זווית ההתנתקות $\theta_c$ (כאשר $N=0$) ואת מהירות החלקיק ברגע ההתנתקות.', NULL, '["שימור אנרגיה: $mgR = mgR\\cos\\theta + \\frac{1}{2}mv^2$.","רדיאלית פנימה: $mg\\cos\\theta - N = \\frac{mv^2}{R}$."]'::jsonb, '1. משימור אנרגיה: $\frac{1}{2}mv^2 = mgR(1 - \cos\theta) \implies \frac{mv^2}{R} = 2mg(1 - \cos\theta)$.
מהחוק השני בכיוון הרדיאלי פנימה: $mg\cos\theta - N = \frac{mv^2}{R} \implies N(\theta) = mg(3\cos\theta - 2)$.
2. התנתקות כאשר $N(\theta_c) = 0 \implies \cos\theta_c = \frac{2}{3} \implies \theta_c = \arccos\left(\frac{2}{3}\right) \approx 48.2^\circ$.
מהירות ההתנתקות: $v_c = \sqrt{2gR(1 - 2/3)} = \sqrt{\frac{2}{3}gR}$.', 'משוואת שימור אנרגיה (35%), ביטוי $N(\theta) = mg(3\cos\theta - 2)$ (35%), זווית $\cos\theta_c = 2/3$ ומהירות $\sqrt{2gR/3}$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-06-T1-01', 'PHYS-06', 'PHYS-06-U1', 1, 'physics_problem', 'חימום: התנגשות פלסטית ואלסטית חד-ממדית — אובדן אנרגיה', 'גוף במסה $m$ הנע במהירות $v_0$ מתנגש פלסטית (נדבק) בגוף זהה במסה $m$ הנמצא במנוחה. מצא את המהירות המשותפת $v_f$ ואת אחוז האנרגיה הקינטית שאבד בהתנגשות.', NULL, '["שמור תנע קווי $mv_0 = 2m v_f$, והשווה $E_f = \\frac{1}{2}(2m)v_f^2$ ל-$E_i = \\frac{1}{2}mv_0^2$."]'::jsonb, 'משימור תנע: $mv_0 = 2mv_f \implies v_f = \frac{v_0}{2}$.
אנרגיה התחלתית $E_i = \frac{1}{2}mv_0^2$, סופית $E_f = \frac{1}{2}(2m)(v_0/2)^2 = \frac{1}{4}mv_0^2 = \frac{1}{2}E_i$.
אבדו **50%** מהאנרגיה הקינטית (הומרו לחום/דפורמציה).', 'שימור תנע וקבלת $v_f=v_0/2$ (50%), חישוב אנרגיה ואובדן 50% (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-06-T2-01', 'PHYS-06', 'PHYS-06-U3', 2, 'physics_problem', 'מסה משתנה (1מ''): שרשרת נופלת על משקל', 'שרשרת אחידה במסה $M$ ובאורך $L$ מוחזקת אנכית כך שקצה התחתון נוגע במשטח מאזניים, ומשוחררת ממנוחה ב-$t=0$.
הראה כי ברגע שבו אורך $x$ מהשרשרת כבר נח על המאזניים, הכוח שמורים המאזניים הוא **$3\frac{M}{L}gx$** (פי 3 ממשקל החלק שנח!).', NULL, '["המאזניים מפעילים כוח משני מקורות: (1) משקל החלק שנח $\\lambda x g$, ו-(2) בלימת המסה הפוגעת $\\dot{m}v$ כאשר $\\dot{m} = \\lambda v$ ו-$v^2 = 2gx$."]'::jsonb, 'נסמן $\lambda = \frac{M}{L}$. חלק השרשרת שטרם פגע נופל נפילה חופשית, ולכן ברגע שפוגע חלק שירד מרחק $x$, מהירותו $v = \sqrt{2gx}$.
- קצב הגעת המסה למשטח: $\dot{m} = \lambda v$.
- הכוח הנדרש לעצירת המסה הפוגעת: $F_{\text{impact}} = \dot{m}v = \lambda v^2 = \lambda(2gx) = 2\lambda g x$.
- משקל החלק שכבר נח על המאזניים: $W_{\text{rest}} = \lambda x g$.
סך הקריאה של המאזניים: $N = W_{\text{rest}} + F_{\text{impact}} = \lambda gx + 2\lambda gx = 3\frac{M}{L}gx$.', 'מהירות פגיעה $\sqrt{2gx}$ (25%), חישוב $\dot{m}v = 2\lambda gx$ (45%), סכימה עם משקל נח לקבלת $3\lambda gx$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-06-T3-01', 'PHYS-06', 'PHYS-06-U3', 3, 'physics_problem', 'רמת מבחן: משוואת הטיל של ציאולקובסקי בחלל ריק ובשדה כבידה אחיד', 'טיל שמסתו ההתחלתית $M_0$ פולט גז במהירות קבועה $u$ ביחס לטיל ובקצב קבוע $\alpha = -\frac{dm}{dt} > 0$, וממריא אנכית ממנוחה בשדה כבידה אחיד $g$.
1. פתח את משוואת התנועה $m\frac{dv}{dt} = -mg + u\alpha$ (מערכות מסה משתנה).
2. בצע אינטגרציה למציאת $v(t)$ כפונקציה של המסה הנותרת $m(t) = M_0 - \alpha t$.', NULL, '["חלק את המשוואה ב-$m(t) = M_0 - \\alpha t$ ובצע אינטגרציה מ-$0$ עד $t$.","היזכר כי $\\int_0^t \\frac{\\alpha}{M_0 - \\alpha t''} dt'' = \\ln\\left(\\frac{M_0}{m(t)}\\right)$."]'::jsonb, '1. משימור תנע בפרק זמן $dt$: $dP = (m-dm)(v+dv) + dm(v-u) - mv = -mg\,dt \implies m\,dv - u\,dm_{\text{ej}} = -mg\,dt$, כלומר $m\frac{dv}{dt} = u\alpha - mg$ (כי $\frac{dm}{dt} = -\alpha$).
2. נחלק ב-$m(t)$: $\frac{dv}{dt} = \frac{u\alpha}{M_0 - \alpha t} - g$.
אינטגרציה עם $v(0) = 0$: $v(t) = u\ln\left(\frac{M_0}{M_0 - \alpha t}\right) - gt = u\ln\left(\frac{M_0}{m(t)}\right) - gt$.', 'פיתוח משוואת הטיל עם כבידה $m\dot{v} = u\alpha - mg$ (45%), אינטגרציה מדויקת לקבלת $u\ln(M_0/m) - gt$ (55%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-07-T1-01', 'PHYS-07', 'PHYS-07-U2', 1, 'physics_problem', 'חימום: משפט הצירים המקבילים (שטיינר) למוט אחיד', 'מוט דק ואחיד במסה $M$ ואורך $L$ הוא בעל מומנט התמד $I_{\text{CM}} = \frac{1}{12}ML^2$ סביב מרכזו. חשב בעזרת משפט שטיינר את מומנט ההתמד סביב קצהו, וסביב נקודה במרחק $L/4$ ממרכזו.', NULL, '["משפט שטיינר: $I = I_{\\text{CM}} + Md^2$."]'::jsonb, '- סביב הקצה ($d = L/2$): $I_{\text{end}} = \frac{1}{12}ML^2 + M\left(\frac{L}{2}\right)^2 = \frac{1}{3}ML^2$.
- במרחק $d = L/4$: $I = \frac{1}{12}ML^2 + \frac{1}{16}ML^2 = \frac{7}{48}ML^2$.', 'שימוש במשפט שטיינר (30%), תוצאת הקצה $\frac{1}{3}ML^2$ (35%), תוצאת $L/4$: $\frac{7}{48}ML^2$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-07-T2-01', 'PHYS-07', 'PHYS-07-U3', 2, 'physics_problem', 'גלגול ללא החלקה של גליל מלא במורד מישור משופע (דדו #29)', 'גליל אחיד מלא במסה $M$ ורדיוס $R$ ($I_{\text{CM}} = \frac{1}{2}MR^2$) מתגלגל ללא החלקה במורד מישור משופע בזווית $\theta$.
1. מצא את תאוצת מרכז המסה $a$ ואת כוח החיכוך הסטטי $f_s$.
2. מצא את מקדם החיכוך הסטטי המינימלי $\mu_{s,\min}$ הדרוש כדי למנוע החלקה.', NULL, '["רשום $Mg\\sin\\theta - f_s = Ma$, $f_s R = I_{\\text{CM}}\\alpha$ ואילוץ $a = \\alpha R$.","דרוש $f_s \\le \\mu_s N = \\mu_s Mg\\cos\\theta$."]'::jsonb, '1. מהמומנטים והאילוץ: $f_s R = \frac{1}{2}MR^2\cdot\frac{a}{R} \implies f_s = \frac{1}{2}Ma$.
הצבה במשוואת הכוחות: $Mg\sin\theta = \frac{3}{2}Ma \implies a = \frac{2}{3}g\sin\theta$, ולכן $f_s = \frac{1}{3}Mg\sin\theta$.
2. תנאי אי-החלקה: $f_s \le \mu_s Mg\cos\theta \implies \frac{1}{3}Mg\sin\theta \le \mu_s Mg\cos\theta \implies \mu_{s,\min} = \frac{1}{3}\tan\theta$.', 'משוואות תנועה, מומנטים ואילוץ (40%), קבלת $a=\frac{2}{3}g\sin\theta$ ו-$f_s=\frac{1}{3}Mg\sin\theta$ (35%), מציאת $\mu_{s,\min}=\frac{1}{3}\tan\theta$ (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-07-T3-01', 'PHYS-07', 'PHYS-07-U4', 3, 'physics_problem', 'גוף צפיד (1מ''): יו-יו נופל עם חוט כרוך', 'דסקה אחידה $(M, R, I_{\text{cm}} = \frac{1}{2}MR^2)$ משוחררת ממנוחה כשחוט חסר מסה כרוך סביב היקפה וקשור לתקרה.
1. מצא את תאוצת מרכז המסה $a$ ואת המתיחות בחוט $T$.
2. מצא את מהירות מרכז המסה לאחר ירידה של גובה $h$ גם באמצעות שימור אנרגיה, וודא התאמה.', NULL, '["תנאי אי-החלקה של החוט: $a = \\alpha R$.","רשום משוואת כוחות ($Mg - T = Ma$) ומשוואת מומנטים סביב CM ($TR = I_{\\text{cm}}\\alpha$)."]'::jsonb, '1. משוואת כוחות: $Mg - T = Ma$. משוואת מומנטים סביב CM: $TR = \frac{1}{2}MR^2 \cdot \frac{a}{R} \implies T = \frac{1}{2}Ma$.
הצבה: $Mg = \frac{3}{2}Ma \implies a = \frac{2}{3}g$, $T = \frac{1}{3}Mg$.
2. משימור אנרגיה: $Mgh = \frac{1}{2}Mv^2 + \frac{1}{2}\left(\frac{1}{2}MR^2\right)\left(\frac{v}{R}\right)^2 = \frac{3}{4}Mv^2 \implies v = \sqrt{\frac{4}{3}gh}$.
בדיקה מקינמטיקה: $v^2 = 2ah = 2\left(\frac{2}{3}g\right)h = \frac{4}{3}gh$ ✓.', 'משוואות כוחות ומומנטים + אילוץ (50%), תוצאות $a, T$ (25%), אימות אנרגטי (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-08-T1-01', 'PHYS-08', 'PHYS-08-U1', 1, 'physics_problem', 'חימום: מהירות מסלולית מעגלית ומהירות מילוט מכוכב לכת', 'לוויין מקיף כוכב לכת במסה $M$ במסלול מעגלי ברדיוס $R$. בטא את מהירותו המסלולית $v_{\text{orb}}$ ואת מהירות המילוט $v_{\text{esc}}$ מאותו רדיוס, ומצא את היחס $v_{\text{esc}} / v_{\text{orb}}$.', NULL, '["במעגל $\\frac{mv^2}{R} = \\frac{GMm}{R^2}$; למילוט $E = \\frac{1}{2}mv_{\\text{esc}}^2 - \\frac{GMm}{R} = 0$."]'::jsonb, '- מהירות מעגלית: $v_{\text{orb}} = \sqrt{\frac{GM}{R}}$.
- מהירות מילוט: $v_{\text{esc}} = \sqrt{\frac{2GM}{R}}$.
- היחס: $\frac{v_{\text{esc}}}{v_{\text{orb}}} = \sqrt{2}$.', 'פיתוח $v_{\text{orb}}$ (35%), פיתוח $v_{\text{esc}}$ מ-$E=0$ (35%), יחס $\sqrt{2}$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-08-T2-01', 'PHYS-08', 'PHYS-08-U3', 2, 'physics_problem', 'כבידה וקפלר: מעבר הוהמן (Hohmann Transfer) ממסלול מעגלי לאליפטי', 'לוויין במסה $m$ נע במסלול מעגלי ברדיוס $R$ סביב כוכב לכת $(M)$. בנקודה $P$ מופעל דחף רגעי המגדיל את מהירותו כך שמגיע לאפוגיאה במרחק $3R$.
1. מהו חצי הציר הגדול $a$ של המסלול האליפטי?
2. מצא את מהירות הלוויין $v_P$ מיד לאחר הדחף ואת מהירותו $v_A$ באפוגיאה.', NULL, '["הציר הגדול הוא $2a = r_p + r_a = R + 3R$.","השתמש ב-$E = -\\frac{GMm}{2a} = \\frac{1}{2}mv_P^2 - \\frac{GMm}{R}$ ובשימור $L$: $R v_P = 3R v_A$."]'::jsonb, '1. $2a = R + 3R = 4R \implies a = 2R$.
2. אנרגיית המסלול האליפטי: $E = -\frac{GMm}{2a} = -\frac{GMm}{4R}$.
בנקודה $P$: $\frac{1}{2}mv_P^2 - \frac{GMm}{R} = -\frac{GMm}{4R} \implies \frac{1}{2}v_P^2 = \frac{3GM}{4R} \implies v_P = \sqrt{\frac{3GM}{2R}}$.
משימור תנע זוויתי: $v_A = \frac{R}{3R}v_P = \frac{1}{3}\sqrt{\frac{3GM}{2R}} = \sqrt{\frac{GM}{6R}}$.', 'חישוב $a = 2R$ (20%), אנרגיה ומציאת $v_P$ (50%), שימור $L$ ומציאת $v_A$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-08-T3-01', 'PHYS-08', 'PHYS-08-U2', 3, 'physics_problem', 'רמת מבחן (ליביו): פוטנציאל אפקטיבי $U_{\text{eff}}(r)$, יציבות מסלול מעגלי ותדירות תנודות רדיאליות', 'חלקיק במסה $m$ ותנע זוויתי $L$ נע תחת כוח כבידה מרכזי $U(r) = -\frac{GMm}{r}$.
1. רשום את הפוטנציאל האפקטיבי $U_{\text{eff}}(r)$ ומצא את רדיוס המסלול המעגלי היציב $r_0$.
2. הוכח כי תדירות התנודות הרדיאליות הקטנות $\omega_r$ סביב $r_0$ שווה בדיוק לתדירות הזוויתית המסלולית $\omega_\theta$ (ולכן המסלולים המופרעים סגורים — אליפסות!).', NULL, '["$U_{\\text{eff}}(r) = -\\frac{GMm}{r} + \\frac{L^2}{2mr^2}$.","חשב $U_{\\text{eff}}''''(r_0)$ והשתמש ב-$r_0 = \\frac{L^2}{GMm^2}$ וב-$\\omega_\\theta = \\frac{L}{mr_0^2}$."]'::jsonb, '1. $U_{\text{eff}}(r) = -\frac{GMm}{r} + \frac{L^2}{2mr^2}$. נגזרת ראשונה: $U_{\text{eff}}''(r) = \frac{GMm}{r^2} - \frac{L^2}{mr^3} = 0 \implies r_0 = \frac{L^2}{GMm^2}$.
2. נגזרת שנייה: $U_{\text{eff}}''''(r) = -\frac{2GMm}{r^3} + \frac{3L^2}{mr^4}$.
נציב $GMm = \frac{L^2}{mr_0}$: $U_{\text{eff}}''''(r_0) = \frac{-2L^2 + 3L^2}{mr_0^4} = \frac{L^2}{mr_0^4} > 0$ (מינימום יציב).
לכן $\omega_r = \sqrt{\frac{U_{\text{eff}}''''(r_0)}{m}} = \frac{L}{mr_0^2} = \omega_\theta$!', 'רישום $U_{\text{eff}}(r)$ ומציאת $r_0 = L^2/(GMm^2)$ (40%), חישוב $U_{\text{eff}}''''(r_0) = L^2/(mr_0^4)$ (35%), הוכחת $\omega_r = \omega_\theta$ (25%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-09-T1-01', 'PHYS-09', 'PHYS-09-U1', 1, 'physics_problem', 'חימום: מתנד הרמוני פשוט — תנאי התחלה, אמפליטודה ופאזה', 'מסה $m = 0.5\text{ kg}$ על קפיץ $k = 50\text{ N/m}$ משוחררת ב-$t=0$ ממיקום $x(0) = 0.03\text{ m}$ במהירות $v(0) = 0.4\text{ m/s}$. מצא את $\omega_0$, האמפליטודה $A$ והאנרגיה הכוללת $E$.', NULL, '["$\\omega_0 = \\sqrt{k/m}$, והשתמש ב-$A = \\sqrt{x(0)^2 + (v(0)/\\omega_0)^2}$."]'::jsonb, '$\omega_0 = \sqrt{50/0.5} = 10\text{ rad/s}$.
$A = \sqrt{0.03^2 + (0.4/10)^2} = \sqrt{0.03^2 + 0.04^2} = 0.05\text{ m}$.
$E = \frac{1}{2}kA^2 = \frac{1}{2}\cdot 50 \cdot 0.0025 = 0.0625\text{ J}$.', 'חישוב $\omega_0=10\text{ rad/s}$ (30%), חישוב $A=0.05\text{ m}$ (40%), חישוב אנרגיה $E=0.0625\text{ J}$ (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-09-T2-01', 'PHYS-09', 'PHYS-09-U3', 2, 'physics_problem', '[השלמת פער] מתנד מאולץ מרוסן: תהודה וגורם איכות Q', 'מתנד הרמוני בעל $m = 2\text{ kg}$, $k = 200\text{ N/m}$ ומקדם ריסון $b = 4\text{ N}\cdot\text{s/m}$ מאולץ ע"י כוח חיצוני $F(t) = 40\cos(\omega t)\text{ N}$.
1. חשב את $\omega_0$, $\gamma$ וגורם האיכות $Q$.
2. מצא את אמפליטודת המצב המתמיד ב-$\omega = \omega_0$ ואת ההספק הממוצע המושקע בתהודה.', NULL, '["$\\omega_0 = \\sqrt{k/m}$, $2\\gamma = b/m$, $Q = \\frac{\\omega_0}{2\\gamma}$.","בתהודה $\\omega = \\omega_0$, הפרש הפאזה הוא $\\pi/2$ (המהירות בפאזה עם הכוח!) ו-$A(\\omega_0) = \\frac{F_0/m}{2\\gamma\\omega_0}$."]'::jsonb, '1. $\omega_0 = \sqrt{\frac{200}{2}} = 10\text{ rad/s}$, $\gamma = \frac{b}{2m} = \frac{4}{4} = 1\text{ s}^{-1}$, ו-$Q = \frac{\omega_0}{2\gamma} = 5$.
2. ב-$\omega = \omega_0$: $A(\omega_0) = \frac{F_0/m}{2\gamma\omega_0} = \frac{40/2}{2\cdot 1\cdot 10} = 1\text{ m}$ (פי $Q=5$ מההסטה הסטטית $F_0/k = 0.2\text{ m}$!).
הספק ממוצע בתהודה: $\langle P \rangle = \frac{1}{2} F_0 v_{\max} = \frac{1}{2} F_0 (\omega_0 A) = \frac{1}{2} \cdot 40 \cdot 10 \cdot 1 = 200\text{ W}$.', 'חישוב $\omega_0, \gamma, Q$ (40%), אמפליטודה בתהודה (35%), הספק ממוצע (25%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-09-T3-01', 'PHYS-09', 'PHYS-09-U3', 3, 'physics_problem', '[השלמת פער] רמת מבחן: מתנד מאולץ מרוסן — תדירות תהודת אמפליטודה, פאזה ב-$ω = ω_0$ ורוחב סרט (FWHM)', 'נתון מתנד הרמוני מרוסן ומאולץ המקיים $\ddot{x} + 2\gamma\dot{x} + \omega_0^2 x = \frac{F_0}{m}\cos(\omega t)$ (בריסון חלש $\gamma \ll \omega_0$).
1. בעזרת פאזור מרוכב $x(t) = \text{Re}(Ae^{i(\omega t - \delta)})$, הוכח כי:
$$A(\omega) = \frac{F_0/m}{\sqrt{(\omega_0^2 - \omega^2)^2 + (2\gamma\omega)^2}}, \quad \tan\delta = \frac{2\gamma\omega}{\omega_0^2 - \omega^2}$$
2. מצא במדויק את התדירות $\omega_{\text{res}}$ שבה $A(\omega)$ מקסימלית (ע"י גזירת המכנה), ואת הפרש הפאזה $\delta$ ב-$\omega = \omega_0$.', NULL, '["הצב $z(t) = \\tilde{A} e^{i\\omega t}$ במשוואה המרוכבת $\\ddot{z} + 2\\gamma\\dot{z} + \\omega_0^2 z = \\frac{F_0}{m}e^{i\\omega t}$ ומצא $|\\tilde{A}|$ וארגומנט.","גזור את $g(\\omega^2) = (\\omega_0^2 - \\omega^2)^2 + 4\\gamma^2\\omega^2$ לפי $\\omega^2$ והשווה ל-0."]'::jsonb, '1. הצבת $z(t) = \tilde{A}e^{i\omega t}$ נותנת: $(-\omega^2 + 2i\gamma\omega + \omega_0^2)\tilde{A} = \frac{F_0}{m}$.
לכן $A(\omega) = |\tilde{A}| = \frac{F_0/m}{\sqrt{(\omega_0^2-\omega^2)^2 + 4\gamma^2\omega^2}}$ והפיגור בפאזה מקיים $\tan\delta = \frac{2\gamma\omega}{\omega_0^2 - \omega^2}$.
2. נסמן $u = \omega^2$ ונגזור את המכנה בריבוע: $\frac{d}{du}[(\omega_0^2 - u)^2 + 4\gamma^2 u] = -2(\omega_0^2 - u) + 4\gamma^2 = 0 \implies u = \omega_0^2 - 2\gamma^2$.
לכן תדירות תהודת האמפליטודה היא $\omega_{\text{res}} = \sqrt{\omega_0^2 - 2\gamma^2}$ (מעט נמוכה מ-$\omega_0$!).
ב-$\omega = \omega_0$ המכנה של $\tan\delta$ מתאפס ולכן הפאזה היא $\delta = \frac{\pi}{2}$ (פיגור של $90^\circ$, שיא ההספק).', 'שימוש בפאזור מרוכב ופיתוח $A(\omega), \tan\delta$ (45%), גזירת המכנה ומציאת $\omega_{\text{res}} = \sqrt{\omega_0^2 - 2\gamma^2}$ (35%), זיהוי פאזה $\delta = \pi/2$ בתהודה (20%).', NULL, NULL, NULL, TRUE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-10-T1-01', 'PHYS-10', 'PHYS-10-U2', 1, 'multiple_choice', 'יחסות פרטית: אינווריאנט המרחב-זמן וסיבתיות', 'במערכת $S$, מאורע $A$ מתרחש ב-$(x=0, t=0)$ ומאורע $B$ ב-$(x = 5\text{ ls}, t = 3\text{ s})$ (כאשר $\text{ls}$ היא שניית-אור).
האם קיימת מערכת אינרציאלית $S''$ שבה מאורע $B$ קודם למאורע $A$ ($t''_B < t''_A$)?', '[{"id":"A","label":"כן — המרווח הוא דמוי-מרחב ($(\\Delta s)^2 < 0$), ולכן אין קשר סיבתי וסדר הזמנים תלוי במערכת","is_correct":true},{"id":"B","label":"לא — מאחר ש-$t_B > t_A$ במערכת $S$, סדר הזמנים נשמר בכל מערכת אינרציאלית","is_correct":false},{"id":"C","label":"כן — אך רק במערכת הנעה במהירות גבוהה מ-$c$","is_correct":false},{"id":"D","label":"לא — ניתן להפוך אותם לבו-זמניים אך לא להפוך את הסדר","is_correct":false}]'::jsonb, '["חשב $(\\Delta s)^2 = (c\\Delta t)^2 - (\\Delta x)^2 = 3^2 - 5^2 = -16 < 0$.","הצב בטרנספורמציית לורנץ $t''_B = \\gamma(3 - 5\\beta)$ — עבור $\\beta > 0.6$ מתקבל $t''_B < 0$!"]'::jsonb, 'התשובה הנכונה היא **A**.
$(\Delta s)^2 = (c\Delta t)^2 - (\Delta x)^2 = 9 - 25 = -16 < 0$ (מרווח **דמוי-מרחב** — אפילו אור לא מספיק לעבור מ-$A$ ל-$B$).
עבור כל מערכת הנעה בכיוון $+x$ במהירות $v > \frac{3}{5}c = 0.6c$ מתקבל $t''_B = \gamma(t_B - v x_B/c^2) < 0 = t''_A$.', 'בחירה מדויקת של A (100 נק'').', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-10-T2-01', 'PHYS-10', 'PHYS-10-U3', 2, 'physics_problem', 'דעיכת מיואונים (התארכות זמן והתקצרות אורך) וחיבור מהירויות יחסותי', '1. מיואון בעל זמן חיים במנוחה $\tau_0 = 2.2\,\mu\text{s}$ נע כלפי כדור הארץ במהירות $v = 0.99c$ ($\gamma \approx 7.09$).
חשב את המרחק שהוא עובר במערכת כדור הארץ לפני הדעיכה, ואת עובי האטמוספירה הזהה כפי שהוא נמדד במערכת המיואון.
2. שתי חלליות מתקרבות זו לזו חזיתית במהירויות $0.8c$ ו-$-0.8c$ ביחס לכדור הארץ. מהי מהירותן היחסית?', NULL, '["במעבדה $\\Delta t = \\gamma\\tau_0$, $L = v\\Delta t$; במערכת המיואון האורך מתקצר ל-$L'' = L/\\gamma = v\\tau_0$.","חיבור מהירויות יחסותי: $u'' = \\frac{u_1 + u_2}{1 + u_1 u_2 / c^2}$."]'::jsonb, '1. $\gamma = \frac{1}{\sqrt{1-0.99^2}} \approx 7.09$. במערכת כדור הארץ: $\Delta t = \gamma\tau_0 \approx 15.6\,\mu\text{s}$, והמרחק $L = 0.99c \cdot 15.6\,\mu\text{s} \approx 4633\text{ m}$.
במערכת המיואון, המרחק התקצר בפקטור $\gamma$: $L'' = L/\gamma = 0.99c\tau_0 \approx 653\text{ m}$.
2. מהירות יחסית: $v_{\text{rel}} = \frac{0.8c + 0.8c}{1 + (0.8)(0.8)} = \frac{1.6c}{1.64} = \frac{40}{41}c \approx 0.976c < c$.', 'חישוב $\gamma \approx 7.09$ והתארכות זמן/התקצרות אורך (50%), נוסחת חיבור מהירויות יחסותית וקבלת $\frac{40}{41}c$ (50%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-10-T3-01', 'PHYS-10', 'PHYS-10-U4', 3, 'physics_problem', 'רמת מבחן: אפקט דופלר היחסותי ואי-בו-זמניות בטרנספורמציית לורנץ', '1. מוט באורך מנוחה $L_0$ נע במהירות $v$ בציר $+x$ של מערכת המעבדה $S$. במערכת $S$, שני ברקים פוגעים בו-זמנית ($t_1 = t_2 = 0$) בשני קצותיו ($x_1 = 0,\; x_2 = L_0/\gamma$).
מצא באמצעות טרנספורמציית לורנץ איזה קצה נפגע קודם במערכת המוט $S''$ ומהו הפרש הזמנים $\Delta t'' = t_2'' - t_1''$.
2. מקור אור מתרחק מצופה במהירות $v = 0.6c$. פי כמה משתנה תדירות האור הנקלט ($f_{\text{obs}} / f_0$)?', NULL, '["הצב $t_1=t_2=0$ ב-$t'' = \\gamma(t - vx/c^2)$.","דופלר יחסותי להתרחקות: $f_{\\text{obs}} = f_0 \\sqrt{\\frac{1 - \\beta}{1 + \\beta}}$."]'::jsonb, '1. מטרנספורמציית לורנץ: $t_1'' = 0$ ו-$t_2'' = \gamma\left(0 - \frac{v(L_0/\gamma)}{c^2}\right) = -\frac{vL_0}{c^2} < 0$.
מכיוון ש-$t_2'' < t_1''$, הקצה הקדמי ($x_2$) נפגע **קודם** במערכת המוט, בהפרש $|\Delta t''| = \frac{vL_0}{c^2}$.
2. עבור $\beta = 0.6$: $\frac{f_{\text{obs}}}{f_0} = \sqrt{\frac{1 - 0.6}{1 + 0.6}} = \sqrt{\frac{0.4}{1.6}} = \sqrt{\frac{1}{4}} = \frac{1}{2}$.', 'שימוש נכון בלורנץ וקבלת $\Delta t'' = -vL_0/c^2$ + זיהוי קצה קדמי קודם (60%), אפקט דופלר וקבלת יחס $1/2$ (40%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-11-T1-01', 'PHYS-11', 'PHYS-11-U1', 1, 'physics_problem', 'חימום: אנרגיה קינטית יחסותית, תנע ואינווריאנט $E^2 - (pc)^2 = (mc^2)^2$', 'אלקטרון (אנרגיית מנוחה $mc^2 = 0.511\text{ MeV}$) מואץ עד שהאנרגיה הקינטית שלו שווה בדיוק לאנרגיית המנוחה שלו ($K = mc^2$). מצא את פקטור $\gamma$, את מהירותו $v/c$, ואת התנע שלו $pc$ ביחידות $\text{MeV}$.', NULL, '["$E = \\gamma mc^2 = mc^2 + K = 2mc^2 \\implies \\gamma = 2$.","השתמש ב-$(pc)^2 = E^2 - (mc^2)^2$."]'::jsonb, '$E = mc^2 + K = 2mc^2 \implies \gamma = 2$.
- מהירות: $1 - \beta^2 = \frac{1}{\gamma^2} = \frac{1}{4} \implies \beta = \frac{\sqrt{3}}{2} \approx 0.866$, כלומר $v = \frac{\sqrt{3}}{2}c$.
- תנע: $pc = \sqrt{(2mc^2)^2 - (mc^2)^2} = \sqrt{3}\,mc^2 \approx 0.885\text{ MeV}$.', 'מציאת $\gamma=2$ (30%), מהירות $\frac{\sqrt{3}}{2}c$ (35%), תנע $\sqrt{3}mc^2 \approx 0.885\text{ MeV}$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-11-T2-01', 'PHYS-11', 'PHYS-11-U3', 2, 'physics_problem', 'התפרקות חלקיק במנוחה לשני חלקיקים + פיזור קומפטון', 'חלקיק במסת מנוחה $M$ הנמצא במנוחה מתפרק לשני חלקיקים: פוטון (חסר מסה) וחלקיק במסת מנוחה $m < M$.
מצא בעזרת שימור 4-תנע (או שימור $E$ ו-$\vec{p}$) את אנרגיית הפוטון $E_\gamma$ ואת האנרגיה הכוללת $E_m$ של החלקיק הנותר.', NULL, '["שימור תנע במנוחה: $p_m = p_\\gamma = E_\\gamma / c$.","הצב $E_m = Mc^2 - E_\\gamma$ בזהות $E_m^2 - (p_m c)^2 = m^2 c^4$ (או השתמש ב-$(P_M - P_\\gamma)^2 = m^2c^2$)."]'::jsonb, 'משימור אנרגיה ותנע: $E_m = Mc^2 - E_\gamma$ ו-$p_m c = E_\gamma$.
נציב באינווריאנט החלקיק הנותר: $(Mc^2 - E_\gamma)^2 - E_\gamma^2 = m^2 c^4$.
נפתח סוגריים ($E_\gamma^2$ מצטמצם!): $M^2 c^4 - 2Mc^2 E_\gamma = m^2 c^4 \implies E_\gamma = \frac{M^2 - m^2}{2M}c^2$.
והאנרגיה הכוללת של החלקיק: $E_m = Mc^2 - E_\gamma = \frac{M^2 + m^2}{2M}c^2$.', 'משוואות שימור אנרגיה ותנע (30%), הצבה באינווריאנט וצמצום $E_\gamma^2$ (35%), ביטויים סופיים ל-$E_\gamma$ ו-$E_m$ (35%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;
INSERT INTO public.ee_exercises (id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ('EX-PHYS-11-T3-01', 'PHYS-11', 'PHYS-11-U4', 3, 'physics_problem', 'דינמיקה יחסותית (1מ''): אנרגיית סף ליצירת פאיון ניטרלי (π⁰)', 'פוטון בעל אנרגיה $E_\gamma$ פוגע בפרוטון במנוחה (מסה $M$) ויוצר פאיון ניטרלי (מסה $m$): $$\gamma + p \to p + \pi^0$$
הוכח באמצעות **אינווריאנטיות המסה** כי אנרגיית הסף של הפוטון היא: $$E_{\gamma,\text{th}} = mc^2\left(1 + \frac{m}{2M}\right)$$', NULL, '["לפני ההתנגשות במעבדה: $E_{\\text{tot}} = E_\\gamma + Mc^2$ ו-$P_{\\text{tot}}c = E_\\gamma$ (כי לפוטון $pc = E_\\gamma$).","בסף במערכת CM: $E^*_{\\text{tot}} = (M + m)c^2$ ו-$P^*_{\\text{tot}} = 0$."]'::jsonb, 'נשווה את האינווריאנט $E_{\text{tot}}^2 - (P_{\text{tot}}c)^2$ בין מערכת המעבדה (לפני) ל-CM (אחרי, בסף):
$$(E_\gamma + Mc^2)^2 - E_\gamma^2 = (M + m)^2 c^4$$
נפתח סוגריים ($E_\gamma^2$ מצטמצם!):
$$2 E_\gamma Mc^2 + M^2 c^4 = M^2 c^4 + 2Mm c^4 + m^2 c^4$$
נחלק ב-$2Mc^2$:
$$E_{\gamma,\text{th}} = mc^2 + \frac{m^2 c^2}{2M} = mc^2\left(1 + \frac{m}{2M}\right)$$ מ.ש.ל.', 'רישום $E_{\text{tot}}, P_{\text{tot}}$ במעבדה (35%), רישום אינווריאנט סף ב-CM (35%), פיתוח אלגברי מלא (30%).', NULL, NULL, NULL, FALSE) ON CONFLICT (id) DO UPDATE SET module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;

-- Seed: default ee_user_state
INSERT INTO public.ee_user_state (user_key, last_course_id, last_module_id, last_atomic_unit_id, last_active_tab, video_id, video_timestamp_seconds, draft_answer_md, draft_c_code, learning_mode) VALUES ('default_learner', '00000001', 'BRG-01', 'BRG-01-U1', 'theory', NULL, 0, '', '', 'guided_queue') ON CONFLICT (user_key) DO NOTHING;

COMMIT;
