import fs from 'node:fs';
import path from 'node:path';
import type {
  CurriculumDataset,
  DriveFolderInfo,
  EEAtomicUnit,
  EECourse,
  EEExercise,
  EEModule,
  EEModuleDependency,
  EEUserState,
  PlaylistMeta,
} from '@/types/curriculum';

interface RawCurriculumLock {
  google_drive_folders: Record<string, DriveFolderInfo>;
  verified_playlists: Record<string, PlaylistMeta>;
  courses: EECourse[];
  modules: EEModule[];
  module_dependencies: EEModuleDependency[];
  topological_study_order: string[];
  atomic_units: EEAtomicUnit[];
  starter_exercises: EEExercise[];
  default_user_state: EEUserState;
}

let cachedDataset: CurriculumDataset | null = null;

export function loadLocalCurriculumLock(): CurriculumDataset {
  if (cachedDataset) return cachedDataset;

  const lockPath = path.join(process.cwd(), 'data', 'curriculum-lock.json');
  const raw = JSON.parse(fs.readFileSync(lockPath, 'utf-8')) as RawCurriculumLock;

  cachedDataset = {
    courses: raw.courses.map((c) => ({
      ...c,
      credits: Number(c.credits),
    })),
    modules: raw.modules.map((m) => ({
      ...m,
      estimated_hours: Number(m.estimated_hours),
    })),
    dependencies: raw.module_dependencies,
    atomicUnits: raw.atomic_units,
    exercises: raw.starter_exercises.map((e) => ({
      ...e,
      hints_json: e.hints_json ?? [],
      options_json: e.options_json ?? null,
      starter_code: e.starter_code ?? null,
      reference_solution: e.reference_solution ?? null,
      test_cases_json: e.test_cases_json ?? null,
    })),
    googleDriveFolders: raw.google_drive_folders,
    verifiedPlaylists: raw.verified_playlists,
    topologicalOrder: raw.topological_study_order,
    defaultUserState: raw.default_user_state,
  };

  return cachedDataset;
}
