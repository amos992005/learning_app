# Technion EE Prep OS — System & Cloud Architecture

> **Version:** Sprint 1 Baseline (`schema_version: 1.0.0`)  
> **Target Curriculum:** Technion Viterbi Faculty of Electrical & Computer Engineering — Semester A Core (`18.0 cr`) + Layer 0 Bridge + Semester B Roadmap (`22.0 cr`)  
> **Primary Cloud Store:** Supabase (`rkazsjjlhfshltfvywyz`, `eu-west-1`, PostgreSQL 17.12)  
> **File & Exam Archive:** Google Drive (`Technion_EE_Prep_Hub`)

---

## 1. Architectural Principles

1. **Single Source of Truth (SSOT):** All curriculum metadata, verified YouTube lecture/recitation mappings, textbook boundaries, prerequisite DAG edges, atomic theory units, worked examples, and starter exercises originate in Python source modules under `scripts/seed_data/` and compile into both `data/curriculum-lock.json` and idempotent SQL scripts (`supabase/ee_seed.sql` + `supabase/seed_batches/*.sql`).
2. **Strict Namespace Isolation & Non-Destructive Coexistence:** The shared Supabase project (`rkazsjjlhfshltfvywyz`) hosts 10 pre-existing tables (`macro_*`, `user_notebooks`). Every object belonging to Technion EE Prep OS — tables, indexes, triggers, helper functions, and RLS policies — is strictly isolated under the `ee_` prefix. Migrations are strictly additive (`CREATE ... IF NOT EXISTS`), and seed scripts are strictly idempotent (`INSERT ... ON CONFLICT DO UPDATE / DO NOTHING`).
3. **Resumable Atomic Learning:** Every course module is decomposed into 3–4 short atomic checkpoints (`ee_atomic_units`, ~40–55 min each) containing Hebrew Markdown + LaTeX theory, a fully worked example, and curated video items. Learner state is checkpointed down to the active course/module/unit/tab, YouTube playback timestamp, and in-progress Markdown/C draft (`ee_user_state`).
4. **DAG-First Cross-Course Sequencing:** Prerequisite edges (`ee_module_dependencies`) encode both intra-course progression and cross-course bridges (notably Layer 0 `BRG-03` unblocking early `PHYS-01..05` before `CALC-05`/`CALC-07` are formally reached).

---

## 2. Three-Layer Curriculum Architecture

| Layer | Purpose | Courses | Credits | Modules | Atomic Units | Starter Exercises |
| :---: | :--- | :--- | :---: | :---: | :---: | :---: |
| **0** | Academic Bridge (pre-semester / on-demand refresher) | `00000001` הגשר האקדמי | 0.0 | 3 (`BRG-01..03`) | 11 | 4 |
| **1** | Active Semester A Core (Technion Viterbi EE) | `01040064` אלגברה 1מ1 (`5.0`)<br>`01040012` חדו"א 1ת' (`5.5`)<br>`02340117` מבוא למדמ"ח ח' C (`4.0`)<br>`01140071` פיזיקה 1מ' (`3.5`) | **18.0** | 39 (`ALG-01..07`, `CALC-01..10`, `CS-01..11`, `PHYS-01..11`) | 127 | 21 |
| **2** | Semester B Roadmap (catalog stubs, `status='roadmap'`) | `00440252` מערכות ספרתיות (`5.0`)<br>`01040013` חדו"א 2ת' (`5.5`)<br>`01040038` אלגברה 2מ' (`2.5`)<br>`01040136` מד"ר מ' (`4.0`)<br>`01140075` פיזיקה 2ממ' (`5.0`) | **22.0** | 0 (reserved for future sprints) | 0 | 0 |
| **Total** | | **10 Courses** | **40.0** | **42 Modules** | **138 Units** | **25 Exercises** |

### Verified Pedagogical Corrections & Gap Fillers Encoded in Data

| Area | Verification Finding | How Encoded in SSOT |
| :--- | :--- | :--- |
| **Algebra 1m1 Out-of-Scope Cutoff** | Chilag `#36–53`, Malek `#30–33`, and Yekutieli Ch. 8 cover Algebra 2m (`01040038`). | Hard cutoffs locked in `courses_and_deps.py` (`chilag <= 35`, `malek <= 29`); continuation linked to `01040038`. |
| **Algebra 1m1 Gap (`ALG-07`)** | Cayley-Hamilton is taught in Chilag `#34–35` but lacks dedicated recitation/textbook drills in Malek/Yekutieli. | Gap-filler unit `ALG-07-U4` + Tier 3 proof exercise `EX-ALG-07-T3-01` (`is_gap_filler=TRUE`). |
| **Calculus 1t Order & Gaps (`CALC-04`, `CALC-06`)** | Censor & Marmor teach function limits (`#06–13`) before sequences (`#14–21`), and omit standalone recitation drills for Uniform Continuity & full Curve Sketching. | Modules follow Censor-Marmor sequence (`CALC-02` limits -> `CALC-03` sequences); enrichments `#37, #46, #55–56` flagged; gap-filler units `CALC-04-U4` & `CALC-06-U3` + exercises `EX-CALC-04-T2-01` & `EX-CALC-06-T2-01`. |
| **Intro CS C Gap (`CS-11`)** | Bar-Yehuda, Nabwani, and Campus IL stop before `struct`, `typedef`, dynamic linked lists, and `FILE*`. | Dedicated bridge module `CS-11` (`CS-11-U1..U3`, `has_gap_filler=TRUE`) + GCC-verified linked-list exercise `EX-CS-11-T2-01`. |
| **Physics 1m Playlist Reordering & Gap (`PHYS-04`, `PHYS-07`, `PHYS-08`, `PHYS-09`)** | Dado playlist places `#17` (Coriolis continuation) inside variable-mass lectures and `#29–30` (rigid body parallel-axis theorems) inside Special Relativity; Gravitation is covered primarily in Livio `#34–37`; Forced Oscillations & Resonance are absent from both Dado & Livio. | `PHYS-04-U3` pulls Dado `#17`; `PHYS-07-U4` pulls Dado `#29–30`; `PHYS-08` uses Livio `#34–37` as primary source; `PHYS-09-U3` + `EX-PHYS-09-T2-01` fill Forced Oscillations, Phasor Method, Resonance & Quality Factor $Q$. |

---

## 3. Supabase Database Architecture (`rkazsjjlhfshltfvywyz`)

Applied migration: `create_ee_prep_os_tables` (defined in `supabase/ee_schema.sql`).

### 3.1 Entity-Relationship Summary

```text
ee_courses (10)
  └──< ee_modules (42)  [UNIQUE(course_id, order_index)]
         ├──< ee_module_dependencies (71)  [module_id, prerequisite_module_id; acyclic DAG]
         ├──< ee_atomic_units (138)        [UNIQUE(module_id, order_index)]
         │      ├──< ee_exercises (25)     [tier 1|2|3, 5 exercise types]
         │      │      └──< ee_submissions (0)
         │      └──< ee_unit_progress (0)  [UNIQUE(user_key, atomic_unit_id), SM-2 SRS]
         └──< ee_user_state (1)            [PK: user_key = 'default_learner']
```

### 3.2 Table Inventory & Verified Live Row Counts

| Table | Role | Key Constraints / Features | Live Rows | RLS |
| :--- | :--- | :--- | :---: | :---: |
| `public.ee_courses` | Course catalog (Layers 0/1/2) | `layer IN (0,1,2)`, `status IN ('active','roadmap','archived')`, `resources_meta JSONB` (Drive IDs, playlists) | **10** | ✅ Enabled |
| `public.ee_modules` | 42 locked syllabus modules | FK -> `ee_courses(id)`, `recommended_week`, `video_mapping_json`, `book_mapping_json`, `has_gap_filler`, `is_optional_enrichment` | **42** | ✅ Enabled |
| `public.ee_module_dependencies` | Prerequisite DAG edges | `dependency_type IN ('hard','soft','cross_course_bridge','synergy')`, `CHECK(module_id <> prerequisite_module_id)`, `UNIQUE(module_id, prerequisite_module_id)` | **71** | ✅ Enabled |
| `public.ee_atomic_units` | Resumable micro-lessons (3–4/module) | FK -> `ee_modules(id)`, `theory_md`, `worked_example_md`, `video_resources_json`, `checkpoint_type IN ('core','bridge','gap_filler','enrichment','review')` | **138** | ✅ Enabled |
| `public.ee_exercises` | 3-tier practice bank | `tier IN (1,2,3)`, `exercise_type IN ('math_proof','math_calc','physics_problem','c_code','multiple_choice')`, `hints_json`, `official_solution_md`, `starter_code`, `reference_solution`, `test_cases_json`, `is_gap_filler` | **25** | ✅ Enabled |
| `public.ee_user_state` | 1-Click Resume Engine | PK `user_key` (`'default_learner'`), tracks `last_course_id`, `last_module_id`, `last_atomic_unit_id`, `last_active_tab`, `video_id`, `video_timestamp_seconds`, `draft_answer_md`, `draft_c_code`, `learning_mode` | **1** | ✅ Enabled |
| `public.ee_unit_progress` | Mastery & Spaced Repetition | `status`, `tier1/2/3_completed`, `mastery_score (0..100)`, SM-2 fields (`srs_ease_factor >= 1.30`, `srs_interval_days`, `next_review_at`) + partial index on `next_review_at` | **0** | ✅ Enabled |
| `public.ee_submissions` | Graded attempt history | Supports Markdown/LaTeX answers and C99 code (`submitted_c_code`, `compile_output`, `test_results_json`, `score`, `is_passed`, `feedback_md`) | **0** | ✅ Enabled |

### 3.3 Triggers & Row Level Security (RLS)

- **Timestamp Maintenance:** Trigger function `public.ee_set_updated_at()` attached via `ee_trg_<table>_updated_at` to `ee_courses`, `ee_modules`, `ee_atomic_units`, `ee_exercises`, `ee_user_state`, and `ee_unit_progress`.
- **Catalog Tables (`ee_courses`, `ee_modules`, `ee_module_dependencies`, `ee_atomic_units`, `ee_exercises`):** Public read (`SELECT`) for `anon` and `authenticated`; writes restricted to `service_role` / migrations.
- **Learner Tables (`ee_user_state`, `ee_unit_progress`, `ee_submissions`):**
  - Authenticated users own rows matching `user_key = auth.uid()::text`.
  - Single-learner workspace (`user_key = 'default_learner'`) is accessible to `anon` and `authenticated` for frictionless personal use in early sprints (can be tightened to `authenticated` only when multi-user auth is enabled).

### 3.4 Coexistence Safety Verification (Pre-Existing Tables Untouched)

All 10 pre-existing tables in `public` were snapshotted before migration and verified unchanged after seeding:
`macro_ai_logs` (75), `macro_app_settings` (1), `macro_daily_targets` (5), `macro_favorites` (19), `macro_login_attempts` (18), `macro_meal_entries` (15), `macro_sessions` (1), `macro_user_foods` (21), `macro_users` (19), `user_notebooks` (1).

---

## 4. Build, Validation & Seeding Pipeline

`scripts/build_curriculum_lock.py` enforces data quality before generating artifacts:

1. **Referential Integrity:** Verifies every module's `course_id`, every dependency's endpoints, every atomic unit's `module_id`, every exercise's `(module_id, atomic_unit_id)`, and `default_user_state` pointers.
2. **DAG Acyclicity & Topological Study Order:** Runs Kahn's algorithm across all 42 modules and 71 dependency edges, asserting `len(topo_order) == 42` (`dag_is_acyclic = true`) and embedding the computed topological order in `data/curriculum-lock.json`.
3. **Live C99 Compilation & Test Harness:** Compiles every `c_code` exercise's `reference_solution` with:
   ```bash
   gcc -std=c99 -Wall -Werror -pedantic-errors
   ```
   and executes every test case in `test_cases_json` against `stdin`/`stdout` (5/5 C exercises verified passing).
4. **Artifact Emission:** Writes `data/curriculum-lock.json`, full transactional `supabase/ee_seed.sql`, and 7 ordered batch files under `supabase/seed_batches/` for reliable cloud execution within query size limits.

---

## 5. Google Drive Asset Hub (`Technion_EE_Prep_Hub`)

All folder IDs are persisted inside `ee_courses.resources_meta` and `data/curriculum-lock.json`:

| Folder Name | Purpose | Google Drive Folder ID |
| :--- | :--- | :--- |
| `Technion_EE_Prep_Hub` | Hub Root | `12WFvhbqBHVXvvD4b1YWMB1jsfKSJiDy3` |
| `00_Academic_Bridge` | Layer 0 prep notes & refresher sheets | `1-NWijLxYPLixZkGyD9ZgiJJ6ctA6gw-R` |
| `01_Algebra_1M1_01040064` | Yekutieli textbook PDF, HW & recitations | `1CMJKnLDCHsAIBCTpZNwp5RSJ6u2C4nbr` |
| `02_Calculus_1T_01040012` | Calculus 1t lecture notes, summaries & proofs | `1WYCxYZ-gcSk6qBFnc919YgxKV0Iyu6xY` |
| `03_Intro_CS_C_02340117` | C reference, HW specs & sample binaries | `1UJCmZMG7-5iQcoYjfeq2ZwlslRswX6bS` |
| `04_Physics_1M_01140071` | Physics 1m HW packs, derivations & formula sheets | `1PH1jzDlfba8clTmr2eRdcNnug1pzMZ4f` |
| `05_Formula_Sheets_and_Exams` | Official Technion formula sheets & past exams | `1WHvPG5ovuMp_9SIVX6u9kQE-tX_ajtJW` |

---

## 6. Learning Engine & Upcoming Sprint Roadmap

### Sprint 2 — Core Web Application (Next.js App Router, RTL Hebrew UI)
- **Dual Navigation Modes:**
  - `guided_queue`: Follows the DAG topological order + SRS due reviews (`ee_unit_progress.next_review_at <= NOW()`), automatically respecting prerequisites and highlighting Layer 0 bridges before Physics/Math units.
  - `free_explorer`: Interactive Course -> Module -> Atomic Unit explorer + visual prerequisite DAG map.
- **1-Click Resume Bar:** Hydrates from `ee_user_state` (`default_learner`), restoring exact unit, active tab (`theory` / `video` / `worked_example` / `practice` / `c_lab` / `notes`), YouTube timestamp (`video_timestamp_seconds`), and unsaved drafts.
- **Math & Code Rendering:** RTL-safe Markdown + KaTeX (`remark-math` / `rehype-katex`) with LTR equation/code isolation.

### Sprint 3 — Interactive Practice Studio & C99 Lab
- **3-Tier Exercise Flow:** Tier 1 (Warmup / Concept Check) -> Tier 2 (Technion Homework level) -> Tier 3 (Technion Exam level), with progressive hints (`hints_json`), rubric self-check / AI grading, and mastery score updates.
- **Sandboxed C99 Runner:** Compiles and tests student C99 code (`gcc -std=c99 -Wall -Werror`) against public + hidden `test_cases_json`, persisting results to `ee_submissions`.
- **SM-2 Spaced Repetition:** Automatically schedules review intervals in `ee_unit_progress` after unit mastery checkpoints.

### Sprint 4 — Exam Simulator, Drive Integration & Telemetry
- Timed Technion-style exam sessions pulling Tier 3 items + official formula sheet links from `05_Formula_Sheets_and_Exams`.
- Progress dashboard across the 18.0-credit Semester A workload and readiness gate for Layer 2 (Semester B).
