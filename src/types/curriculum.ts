export type CourseStatus = 'active' | 'roadmap' | 'archived';
export type DependencyType = 'hard' | 'soft' | 'cross_course_bridge' | 'synergy';
export type CheckpointType = 'core' | 'bridge' | 'gap_filler' | 'enrichment' | 'review';
export type ExerciseType =
  | 'math_proof'
  | 'math_calc'
  | 'physics_problem'
  | 'c_code'
  | 'multiple_choice';
export type ActiveTab = 'theory' | 'video' | 'worked_example' | 'practice' | 'c_lab' | 'notes';
export type LearningMode = 'guided_queue' | 'free_explorer';
export type UnitProgressStatus = 'not_started' | 'in_progress' | 'completed';
export type SRSRating = 'hard' | 'medium' | 'easy';

export interface PlaylistMeta {
  instructor: string;
  title: string;
  playlist_id: string;
  url: string;
  total_videos?: number;
  course_cutoff?: number;
  relevant_videos?: number[];
  note?: string;
}

export interface TextbookMeta {
  author: string;
  title: string;
  url: string;
  chapters_in_scope?: string;
  out_of_scope?: string;
}

export interface CourseResourcesMeta {
  google_drive_folder_id?: string;
  google_drive_folder_name?: string;
  google_drive_folder_url?: string;
  hub_root_folder_id?: string;
  formula_sheets_folder_id?: string;
  primary_lectures?: PlaylistMeta[];
  primary_recitations?: PlaylistMeta[];
  complementary_foundation_lectures?: PlaylistMeta[];
  textbooks?: TextbookMeta[];
  interactive_platform?: {
    name: string;
    url: string;
    weeks?: number;
  };
  reference_notes?: string[];
  out_of_scope_boundaries?: Record<string, string>;
  pedagogical_order_note?: string;
  enrichment_lectures?: number[];
  critical_ordering_corrections?: Record<string, string>;
  verified_gaps?: string[];
  semester?: string;
  prerequisites_semester_a?: string[];
  playlist_continuation_note?: string;
}

export interface EECourse {
  id: string;
  course_code: string;
  title_he: string;
  title_en: string;
  credits: number;
  layer: 0 | 1 | 2;
  status: CourseStatus;
  display_order: number;
  description_he: string | null;
  resources_meta: CourseResourcesMeta;
}

export interface EEModule {
  id: string;
  course_id: string;
  order_index: number;
  title_he: string;
  title_en: string | null;
  core_topics_he: string;
  estimated_hours: number;
  recommended_week: number | null;
  video_mapping_json: Record<string, unknown>;
  book_mapping_json: Record<string, unknown>;
  has_gap_filler: boolean;
  gap_notes: string | null;
  is_optional_enrichment: boolean;
}

export interface EEModuleDependency {
  id?: number;
  module_id: string;
  prerequisite_module_id: string;
  dependency_type: DependencyType;
  notes_he: string | null;
}

export interface UnitVideoResource {
  source: string;
  instructor?: string;
  playlist_id?: string;
  playlist_url?: string;
  url?: string;
  items?: Array<number | string>;
  weeks?: number[];
  note?: string;
}

export interface EEAtomicUnit {
  id: string;
  module_id: string;
  order_index: number;
  title: string;
  theory_md: string;
  worked_example_md: string;
  video_resources_json: UnitVideoResource[];
  estimated_minutes: number;
  checkpoint_type: CheckpointType;
}

export interface ExerciseOption {
  id: string;
  label: string;
  is_correct: boolean;
}

export interface ExerciseTestCase {
  input?: string;
  expected_output?: string;
  stdin?: string;
  expected_stdout?: string;
  is_hidden?: boolean;
}

export interface EEExercise {
  id: string;
  module_id: string;
  atomic_unit_id: string | null;
  tier: 1 | 2 | 3;
  exercise_type: ExerciseType;
  title: string;
  prompt_md: string;
  options_json: ExerciseOption[] | null;
  hints_json: string[];
  official_solution_md: string;
  grading_rubric: string | null;
  starter_code?: string | null;
  reference_solution?: string | null;
  test_cases_json?: ExerciseTestCase[] | null;
  is_gap_filler: boolean;
}

export interface EEUserState {
  user_key: string;
  last_course_id: string | null;
  last_module_id: string | null;
  last_atomic_unit_id: string | null;
  last_active_tab: ActiveTab;
  video_id: string | null;
  video_timestamp_seconds: number;
  draft_answer_md: string;
  draft_c_code: string;
  learning_mode: LearningMode;
  updated_at?: string;
}

export interface EEUnitProgress {
  id?: number;
  user_key: string;
  module_id: string;
  atomic_unit_id: string;
  status: UnitProgressStatus;
  tier1_completed: boolean;
  tier2_completed: boolean;
  tier3_completed: boolean;
  mastery_score: number;
  srs_ease_factor: number;
  srs_interval_days: number;
  next_review_at: string | null;
  last_studied_at: string | null;
  notes_md?: string;
  updated_at?: string;
}

export interface CRunnerTestResult {
  index: number;
  passed: boolean;
  stdin: string;
  expected_stdout: string;
  actual_stdout: string;
  stderr: string;
  exitCode: number | null;
  timedOut: boolean;
  executionTimeMs: number;
  isHidden: boolean;
}

export interface CRunnerResponse {
  mode: 'run_custom' | 'run_tests';
  compileSuccess: boolean;
  compilerOutput: string;
  compileTimeMs: number;
  stdout?: string;
  stderr?: string;
  exitCode?: number | null;
  timedOut?: boolean;
  executionTimeMs?: number;
  testResults?: CRunnerTestResult[];
  passedCount?: number;
  totalCount?: number;
  score?: number;
  passed?: boolean;
}

export interface RubricBreakdownItem {
  criterion: string;
  weight: number;
  earned: number;
  status: 'met' | 'partial' | 'missing';
  evidence: string;
}

export interface GradeSubmissionResponse {
  score: number;
  passed: boolean;
  engineMode: 'rubric_academic_engine' | 'llm_hybrid';
  strengths: string[];
  improvements: string[];
  rubricBreakdown: RubricBreakdownItem[];
  feedbackMd: string;
}

export interface EESubmission {
  id?: number;
  user_key: string;
  exercise_id: string;
  module_id: string;
  atomic_unit_id: string | null;
  submission_type: ExerciseType;
  answer_md: string | null;
  submitted_c_code: string | null;
  compile_output: string | null;
  test_results_json: unknown;
  score: number;
  is_passed: boolean;
  feedback_md: string | null;
  created_at: string;
}

export interface SRSDueItem {
  unit: EEAtomicUnit;
  module: EEModule;
  course: EECourse;
  progress: EEUnitProgress;
  reason: 'due_review' | 'low_mastery';
  overdueDays: number;
}

export interface DriveFolderInfo {
  name: string;
  id: string;
  url: string;
}

export interface CurriculumDataset {
  courses: EECourse[];
  modules: EEModule[];
  dependencies: EEModuleDependency[];
  atomicUnits: EEAtomicUnit[];
  exercises: EEExercise[];
  googleDriveFolders: Record<string, DriveFolderInfo>;
  verifiedPlaylists: Record<string, PlaylistMeta>;
  topologicalOrder: string[];
  defaultUserState: EEUserState;
}

export type SyncSource = 'supabase' | 'local_fallback';
export type SaveIndicatorState = 'idle' | 'saving' | 'saved_cloud' | 'saved_local' | 'error';

export type ModuleUnlockStatus = 'completed' | 'in_progress' | 'available' | 'prereq_recommended';

export interface EvaluatedModule {
  module: EEModule;
  course: EECourse;
  units: EEAtomicUnit[];
  exercises: EEExercise[];
  completedUnitCount: number;
  inProgressUnitCount: number;
  totalUnits: number;
  percentComplete: number;
  unlockStatus: ModuleUnlockStatus;
  missingHardPrereqs: Array<{ module: EEModule; dep: EEModuleDependency }>;
  missingSoftPrereqs: Array<{ module: EEModule; dep: EEModuleDependency }>;
  allPrereqs: Array<{ module: EEModule; dep: EEModuleDependency; isCompleted: boolean }>;
  unlocksModules: EEModule[];
}

export interface GuidedQueueEntry {
  rank: number;
  unit: EEAtomicUnit;
  module: EEModule;
  course: EECourse;
  status: UnitProgressStatus;
  reasonHe: string;
  unlocksCount: number;
  isGapFiller: boolean;
  isCurrentResume: boolean;
}
