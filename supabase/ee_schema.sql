-- ============================================================================
-- Technion EE Prep OS — Isolated Database Schema (Prefix: ee_)
-- Sprint 1: Single Source of Truth + Learning Engine Core Tables
--
-- SAFETY GUARANTEES:
--   1. Strictly additive: uses CREATE TABLE IF NOT EXISTS / CREATE INDEX IF NOT EXISTS.
--   2. Zero DROP / TRUNCATE / DELETE / ALTER statements on any pre-existing tables.
--   3. Full namespace isolation: all tables, indexes, triggers, functions, and
--      RLS policies use the `ee_` prefix.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Shared trigger helper for updated_at timestamps (isolated under ee_ prefix)
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.ee_set_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$;

-- ============================================================================
-- 1. ee_courses — Academic Bridge (Layer 0), Semester A Core (Layer 1),
--                 and Semester B Roadmap (Layer 2)
-- ============================================================================
CREATE TABLE IF NOT EXISTS public.ee_courses (
  id TEXT PRIMARY KEY,
  course_code TEXT NOT NULL UNIQUE,
  title_he TEXT NOT NULL,
  title_en TEXT NOT NULL,
  credits NUMERIC(3,1) NOT NULL DEFAULT 0.0 CHECK (credits >= 0),
  layer SMALLINT NOT NULL CHECK (layer IN (0, 1, 2)),
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'roadmap', 'archived')),
  display_order INT NOT NULL UNIQUE,
  description_he TEXT,
  resources_meta JSONB NOT NULL DEFAULT '{}'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS ee_idx_courses_layer_order
  ON public.ee_courses (layer, display_order);

-- ============================================================================
-- 2. ee_modules — 42 Locked Modules across Layers 0 & 1
-- ============================================================================
CREATE TABLE IF NOT EXISTS public.ee_modules (
  id TEXT PRIMARY KEY,
  course_id TEXT NOT NULL REFERENCES public.ee_courses(id) ON UPDATE CASCADE,
  order_index INT NOT NULL,
  title_he TEXT NOT NULL,
  title_en TEXT,
  core_topics_he TEXT NOT NULL,
  estimated_hours NUMERIC(4,1) NOT NULL DEFAULT 6.0 CHECK (estimated_hours > 0),
  recommended_week SMALLINT CHECK (recommended_week >= 0 AND recommended_week <= 20),
  video_mapping_json JSONB NOT NULL DEFAULT '{}'::jsonb,
  book_mapping_json JSONB NOT NULL DEFAULT '{}'::jsonb,
  has_gap_filler BOOLEAN NOT NULL DEFAULT FALSE,
  gap_notes TEXT,
  is_optional_enrichment BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (course_id, order_index)
);

CREATE INDEX IF NOT EXISTS ee_idx_modules_course_order
  ON public.ee_modules (course_id, order_index);

CREATE INDEX IF NOT EXISTS ee_idx_modules_recommended_week
  ON public.ee_modules (recommended_week);

-- ============================================================================
-- 3. ee_module_dependencies — Intra-course & Cross-course Prerequisite DAG
-- ============================================================================
CREATE TABLE IF NOT EXISTS public.ee_module_dependencies (
  id BIGSERIAL PRIMARY KEY,
  module_id TEXT NOT NULL REFERENCES public.ee_modules(id) ON UPDATE CASCADE,
  prerequisite_module_id TEXT NOT NULL REFERENCES public.ee_modules(id) ON UPDATE CASCADE,
  dependency_type TEXT NOT NULL DEFAULT 'hard'
    CHECK (dependency_type IN ('hard', 'soft', 'cross_course_bridge', 'synergy')),
  notes_he TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT ee_chk_no_self_dependency CHECK (module_id <> prerequisite_module_id),
  CONSTRAINT ee_uq_module_dependency UNIQUE (module_id, prerequisite_module_id)
);

CREATE INDEX IF NOT EXISTS ee_idx_deps_module
  ON public.ee_module_dependencies (module_id);

CREATE INDEX IF NOT EXISTS ee_idx_deps_prereq
  ON public.ee_module_dependencies (prerequisite_module_id);

-- ============================================================================
-- 4. ee_atomic_units — Short, Resumable Learning Checkpoints (3-5 per Module)
-- ============================================================================
CREATE TABLE IF NOT EXISTS public.ee_atomic_units (
  id TEXT PRIMARY KEY,
  module_id TEXT NOT NULL REFERENCES public.ee_modules(id) ON UPDATE CASCADE,
  order_index INT NOT NULL,
  title TEXT NOT NULL,
  theory_md TEXT NOT NULL,
  worked_example_md TEXT NOT NULL,
  video_resources_json JSONB NOT NULL DEFAULT '[]'::jsonb,
  estimated_minutes INT NOT NULL DEFAULT 45 CHECK (estimated_minutes > 0),
  checkpoint_type TEXT NOT NULL DEFAULT 'core'
    CHECK (checkpoint_type IN ('core', 'bridge', 'gap_filler', 'enrichment', 'review')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (module_id, order_index)
);

CREATE INDEX IF NOT EXISTS ee_idx_atomic_units_module_order
  ON public.ee_atomic_units (module_id, order_index);

-- ============================================================================
-- 5. ee_exercises — 3-Tier Practice Bank (Warmup, Technion HW, Technion Exam)
-- ============================================================================
CREATE TABLE IF NOT EXISTS public.ee_exercises (
  id TEXT PRIMARY KEY,
  module_id TEXT NOT NULL REFERENCES public.ee_modules(id) ON UPDATE CASCADE,
  atomic_unit_id TEXT REFERENCES public.ee_atomic_units(id) ON UPDATE CASCADE,
  tier SMALLINT NOT NULL CHECK (tier IN (1, 2, 3)),
  exercise_type TEXT NOT NULL
    CHECK (exercise_type IN ('math_proof', 'math_calc', 'physics_problem', 'c_code', 'multiple_choice')),
  title TEXT NOT NULL,
  prompt_md TEXT NOT NULL,
  options_json JSONB,
  hints_json JSONB NOT NULL DEFAULT '[]'::jsonb,
  official_solution_md TEXT NOT NULL,
  grading_rubric TEXT,
  starter_code TEXT,
  reference_solution TEXT,
  test_cases_json JSONB,
  is_gap_filler BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS ee_idx_exercises_module_tier
  ON public.ee_exercises (module_id, tier);

CREATE INDEX IF NOT EXISTS ee_idx_exercises_unit
  ON public.ee_exercises (atomic_unit_id);

CREATE INDEX IF NOT EXISTS ee_idx_exercises_type
  ON public.ee_exercises (exercise_type);

-- ============================================================================
-- 6. ee_user_state — 1-Click Resume Engine ("Stop & Resume Exactly Here")
-- ============================================================================
CREATE TABLE IF NOT EXISTS public.ee_user_state (
  user_key TEXT PRIMARY KEY DEFAULT 'default_learner',
  last_course_id TEXT REFERENCES public.ee_courses(id) ON UPDATE CASCADE,
  last_module_id TEXT REFERENCES public.ee_modules(id) ON UPDATE CASCADE,
  last_atomic_unit_id TEXT REFERENCES public.ee_atomic_units(id) ON UPDATE CASCADE,
  last_active_tab TEXT NOT NULL DEFAULT 'theory'
    CHECK (last_active_tab IN ('theory', 'video', 'worked_example', 'practice', 'c_lab', 'notes')),
  video_id TEXT,
  video_timestamp_seconds INT NOT NULL DEFAULT 0 CHECK (video_timestamp_seconds >= 0),
  draft_answer_md TEXT NOT NULL DEFAULT '',
  draft_c_code TEXT NOT NULL DEFAULT '',
  learning_mode TEXT NOT NULL DEFAULT 'guided_queue'
    CHECK (learning_mode IN ('guided_queue', 'free_explorer')),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ============================================================================
-- 7. ee_unit_progress — Mastery & Spaced Repetition (SRS) per Atomic Unit
-- ============================================================================
CREATE TABLE IF NOT EXISTS public.ee_unit_progress (
  id BIGSERIAL PRIMARY KEY,
  user_key TEXT NOT NULL DEFAULT 'default_learner',
  module_id TEXT NOT NULL REFERENCES public.ee_modules(id) ON UPDATE CASCADE,
  atomic_unit_id TEXT NOT NULL REFERENCES public.ee_atomic_units(id) ON UPDATE CASCADE,
  status TEXT NOT NULL DEFAULT 'not_started'
    CHECK (status IN ('not_started', 'in_progress', 'completed')),
  tier1_completed BOOLEAN NOT NULL DEFAULT FALSE,
  tier2_completed BOOLEAN NOT NULL DEFAULT FALSE,
  tier3_completed BOOLEAN NOT NULL DEFAULT FALSE,
  mastery_score NUMERIC(5,2) NOT NULL DEFAULT 0.00
    CHECK (mastery_score >= 0 AND mastery_score <= 100),
  srs_ease_factor NUMERIC(4,2) NOT NULL DEFAULT 2.50 CHECK (srs_ease_factor >= 1.30),
  srs_interval_days INT NOT NULL DEFAULT 0 CHECK (srs_interval_days >= 0),
  next_review_at TIMESTAMPTZ,
  last_studied_at TIMESTAMPTZ,
  notes_md TEXT NOT NULL DEFAULT '',
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  CONSTRAINT ee_uq_user_unit_progress UNIQUE (user_key, atomic_unit_id)
);

CREATE INDEX IF NOT EXISTS ee_idx_unit_progress_user_module
  ON public.ee_unit_progress (user_key, module_id);

CREATE INDEX IF NOT EXISTS ee_idx_unit_progress_srs_due
  ON public.ee_unit_progress (user_key, next_review_at)
  WHERE next_review_at IS NOT NULL;

-- ============================================================================
-- 8. ee_submissions — Answer, Proof, Physics & C Code Submission History
-- ============================================================================
CREATE TABLE IF NOT EXISTS public.ee_submissions (
  id BIGSERIAL PRIMARY KEY,
  user_key TEXT NOT NULL DEFAULT 'default_learner',
  exercise_id TEXT NOT NULL REFERENCES public.ee_exercises(id) ON UPDATE CASCADE,
  module_id TEXT NOT NULL REFERENCES public.ee_modules(id) ON UPDATE CASCADE,
  atomic_unit_id TEXT REFERENCES public.ee_atomic_units(id) ON UPDATE CASCADE,
  submission_type TEXT NOT NULL
    CHECK (submission_type IN ('math_proof', 'math_calc', 'physics_problem', 'c_code', 'multiple_choice')),
  answer_md TEXT,
  submitted_c_code TEXT,
  compile_output TEXT,
  test_results_json JSONB,
  score NUMERIC(5,2) CHECK (score >= 0 AND score <= 100),
  is_passed BOOLEAN NOT NULL DEFAULT FALSE,
  feedback_md TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS ee_idx_submissions_user_exercise
  ON public.ee_submissions (user_key, exercise_id, created_at DESC);

CREATE INDEX IF NOT EXISTS ee_idx_submissions_user_module
  ON public.ee_submissions (user_key, module_id, created_at DESC);

-- ============================================================================
-- Triggers: automatic updated_at maintenance on ee_* tables only
-- ============================================================================
DO $$
DECLARE
  tbl TEXT;
  trg_name TEXT;
BEGIN
  FOREACH tbl IN ARRAY ARRAY[
    'ee_courses',
    'ee_modules',
    'ee_atomic_units',
    'ee_exercises',
    'ee_user_state',
    'ee_unit_progress'
  ]
  LOOP
    trg_name := 'ee_trg_' || tbl || '_updated_at';
    IF NOT EXISTS (
      SELECT 1 FROM pg_trigger WHERE tgname = trg_name
    ) THEN
      EXECUTE format(
        'CREATE TRIGGER %I BEFORE UPDATE ON public.%I FOR EACH ROW EXECUTE FUNCTION public.ee_set_updated_at();',
        trg_name, tbl
      );
    END IF;
  END LOOP;
END;
$$;

-- ============================================================================
-- Row Level Security (RLS) — Enabled ONLY on ee_* tables
-- ============================================================================
ALTER TABLE public.ee_courses ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ee_modules ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ee_module_dependencies ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ee_atomic_units ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ee_exercises ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ee_user_state ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ee_unit_progress ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ee_submissions ENABLE ROW LEVEL SECURITY;

-- Catalog tables: read-only for anon & authenticated (writes via service_role / migrations)
DO $$
DECLARE
  cat_tbl TEXT;
  pol_name TEXT;
BEGIN
  FOREACH cat_tbl IN ARRAY ARRAY[
    'ee_courses',
    'ee_modules',
    'ee_module_dependencies',
    'ee_atomic_units',
    'ee_exercises'
  ]
  LOOP
    pol_name := 'ee_pol_' || cat_tbl || '_public_read';
    IF NOT EXISTS (
      SELECT 1 FROM pg_policies
      WHERE schemaname = 'public' AND tablename = cat_tbl AND policyname = pol_name
    ) THEN
      EXECUTE format(
        'CREATE POLICY %I ON public.%I FOR SELECT TO anon, authenticated USING (true);',
        pol_name, cat_tbl
      );
    END IF;
  END LOOP;
END;
$$;

-- Learner tables: authenticated user owns their auth.uid()::text rows;
-- default_learner workspace is accessible in single-learner mode (can be restricted later).
DO $$
DECLARE
  usr_tbl TEXT;
  pol_auth TEXT;
  pol_default TEXT;
BEGIN
  FOREACH usr_tbl IN ARRAY ARRAY[
    'ee_user_state',
    'ee_unit_progress',
    'ee_submissions'
  ]
  LOOP
    pol_auth := 'ee_pol_' || usr_tbl || '_auth_owner';
    IF NOT EXISTS (
      SELECT 1 FROM pg_policies
      WHERE schemaname = 'public' AND tablename = usr_tbl AND policyname = pol_auth
    ) THEN
      EXECUTE format(
        'CREATE POLICY %I ON public.%I FOR ALL TO authenticated USING (user_key = auth.uid()::text) WITH CHECK (user_key = auth.uid()::text);',
        pol_auth, usr_tbl
      );
    END IF;

    pol_default := 'ee_pol_' || usr_tbl || '_default_learner';
    IF NOT EXISTS (
      SELECT 1 FROM pg_policies
      WHERE schemaname = 'public' AND tablename = usr_tbl AND policyname = pol_default
    ) THEN
      EXECUTE format(
        'CREATE POLICY %I ON public.%I FOR ALL TO anon, authenticated USING (user_key = ''default_learner'') WITH CHECK (user_key = ''default_learner'');',
        pol_default, usr_tbl
      );
    END IF;
  END LOOP;
END;
$$;
