import type {
  CurriculumDataset,
  EEAtomicUnit,
  EECourse,
  EEExercise,
  EEModule,
  EEModuleDependency,
  EEUnitProgress,
  EEUserState,
  EvaluatedModule,
  GuidedQueueEntry,
  ModuleUnlockStatus,
  UnitProgressStatus,
} from '@/types/curriculum';

export interface CourseProgressSummary {
  course: EECourse;
  totalModules: number;
  completedModules: number;
  totalUnits: number;
  completedUnits: number;
  inProgressUnits: number;
  percentComplete: number;
}

export interface GlobalProgressStats {
  totalUnits: number;
  completedUnits: number;
  inProgressUnits: number;
  overallPercent: number;
  totalActiveModules: number;
  completedModules: number;
  tier1Completed: number;
  tier2Completed: number;
  tier3Completed: number;
  totalExercises: number;
  tier1Total: number;
  tier2Total: number;
  tier3Total: number;
  courseSummaries: CourseProgressSummary[];
}

export function getUnitStatus(
  unitId: string,
  progressMap: Record<string, EEUnitProgress>
): UnitProgressStatus {
  return progressMap[unitId]?.status ?? 'not_started';
}

/**
 * Evaluates all 42 modules against `ee_module_dependencies` (71 edges) and `ee_unit_progress`.
 */
export function evaluateModules(
  dataset: CurriculumDataset,
  progressMap: Record<string, EEUnitProgress>
): Map<string, EvaluatedModule> {
  const courseById = new Map<string, EECourse>(dataset.courses.map((c) => [c.id, c]));
  const moduleById = new Map<string, EEModule>(dataset.modules.map((m) => [m.id, m]));

  const unitsByModule = new Map<string, EEAtomicUnit[]>();
  for (const unit of dataset.atomicUnits) {
    const arr = unitsByModule.get(unit.module_id) ?? [];
    arr.push(unit);
    unitsByModule.set(unit.module_id, arr);
  }
  for (const arr of unitsByModule.values()) {
    arr.sort((a, b) => a.order_index - b.order_index);
  }

  const exercisesByModule = new Map<string, EEExercise[]>();
  for (const ex of dataset.exercises) {
    const arr = exercisesByModule.get(ex.module_id) ?? [];
    arr.push(ex);
    exercisesByModule.set(ex.module_id, arr);
  }

  const prereqsByModule = new Map<string, EEModuleDependency[]>();
  const unlocksByModule = new Map<string, EEModule[]>();
  for (const dep of dataset.dependencies) {
    const arr = prereqsByModule.get(dep.module_id) ?? [];
    arr.push(dep);
    prereqsByModule.set(dep.module_id, arr);

    const target = moduleById.get(dep.module_id);
    if (target) {
      const uArr = unlocksByModule.get(dep.prerequisite_module_id) ?? [];
      uArr.push(target);
      unlocksByModule.set(dep.prerequisite_module_id, uArr);
    }
  }

  // First pass: determine module completion boolean
  const moduleCompleted = new Map<string, boolean>();
  for (const mod of dataset.modules) {
    const units = unitsByModule.get(mod.id) ?? [];
    const done =
      units.length > 0 && units.every((u) => getUnitStatus(u.id, progressMap) === 'completed');
    moduleCompleted.set(mod.id, done);
  }

  const result = new Map<string, EvaluatedModule>();

  for (const mod of dataset.modules) {
    const course = courseById.get(mod.course_id);
    if (!course) continue;
    const units = unitsByModule.get(mod.id) ?? [];
    const exercises = exercisesByModule.get(mod.id) ?? [];
    const completedUnitCount = units.filter(
      (u) => getUnitStatus(u.id, progressMap) === 'completed'
    ).length;
    const inProgressUnitCount = units.filter(
      (u) => getUnitStatus(u.id, progressMap) === 'in_progress'
    ).length;
    const totalUnits = units.length;
    const percentComplete = totalUnits > 0 ? Math.round((completedUnitCount / totalUnits) * 100) : 0;

    const deps = prereqsByModule.get(mod.id) ?? [];
    const allPrereqs: EvaluatedModule['allPrereqs'] = [];
    const missingHardPrereqs: EvaluatedModule['missingHardPrereqs'] = [];
    const missingSoftPrereqs: EvaluatedModule['missingSoftPrereqs'] = [];

    for (const dep of deps) {
      const prereqMod = moduleById.get(dep.prerequisite_module_id);
      if (!prereqMod) continue;
      const isCompleted = moduleCompleted.get(prereqMod.id) ?? false;
      allPrereqs.push({ module: prereqMod, dep, isCompleted });
      if (!isCompleted) {
        if (dep.dependency_type === 'hard' || dep.dependency_type === 'cross_course_bridge') {
          missingHardPrereqs.push({ module: prereqMod, dep });
        } else {
          missingSoftPrereqs.push({ module: prereqMod, dep });
        }
      }
    }

    let unlockStatus: ModuleUnlockStatus;
    if (moduleCompleted.get(mod.id)) {
      unlockStatus = 'completed';
    } else if (completedUnitCount > 0 || inProgressUnitCount > 0) {
      unlockStatus = 'in_progress';
    } else if (missingHardPrereqs.length === 0) {
      unlockStatus = 'available';
    } else {
      unlockStatus = 'prereq_recommended';
    }

    result.set(mod.id, {
      module: mod,
      course,
      units,
      exercises,
      completedUnitCount,
      inProgressUnitCount,
      totalUnits,
      percentComplete,
      unlockStatus,
      missingHardPrereqs,
      missingSoftPrereqs,
      allPrereqs,
      unlocksModules: unlocksByModule.get(mod.id) ?? [],
    });
  }

  return result;
}

/**
 * Computes global & per-course progress statistics for the Dashboard.
 */
export function computeGlobalProgress(
  dataset: CurriculumDataset,
  progressMap: Record<string, EEUnitProgress>,
  evaluatedModules: Map<string, EvaluatedModule>
): GlobalProgressStats {
  const activeCourses = dataset.courses
    .filter((c) => c.status === 'active')
    .sort((a, b) => a.display_order - b.display_order);

  const courseSummaries: CourseProgressSummary[] = activeCourses.map((course) => {
    const mods = Array.from(evaluatedModules.values()).filter(
      (em) => em.course.id === course.id
    );
    const totalModules = mods.length;
    const completedModules = mods.filter((em) => em.unlockStatus === 'completed').length;
    const totalUnits = mods.reduce((acc, em) => acc + em.totalUnits, 0);
    const completedUnits = mods.reduce((acc, em) => acc + em.completedUnitCount, 0);
    const inProgressUnits = mods.reduce((acc, em) => acc + em.inProgressUnitCount, 0);
    const percentComplete = totalUnits > 0 ? Math.round((completedUnits / totalUnits) * 100) : 0;

    return {
      course,
      totalModules,
      completedModules,
      totalUnits,
      completedUnits,
      inProgressUnits,
      percentComplete,
    };
  });

  const totalUnits = dataset.atomicUnits.length;
  const completedUnits = dataset.atomicUnits.filter(
    (u) => getUnitStatus(u.id, progressMap) === 'completed'
  ).length;
  const inProgressUnits = dataset.atomicUnits.filter(
    (u) => getUnitStatus(u.id, progressMap) === 'in_progress'
  ).length;

  const progressValues = Object.values(progressMap);
  const tier1Completed = progressValues.filter((p) => p.tier1_completed).length;
  const tier2Completed = progressValues.filter((p) => p.tier2_completed).length;
  const tier3Completed = progressValues.filter((p) => p.tier3_completed).length;

  return {
    totalUnits,
    completedUnits,
    inProgressUnits,
    overallPercent: totalUnits > 0 ? Math.round((completedUnits / totalUnits) * 100) : 0,
    totalActiveModules: evaluatedModules.size,
    completedModules: Array.from(evaluatedModules.values()).filter(
      (m) => m.unlockStatus === 'completed'
    ).length,
    tier1Completed,
    tier2Completed,
    tier3Completed,
    totalExercises: dataset.exercises.length,
    tier1Total: dataset.exercises.filter((e) => e.tier === 1).length,
    tier2Total: dataset.exercises.filter((e) => e.tier === 2).length,
    tier3Total: dataset.exercises.filter((e) => e.tier === 3).length,
    courseSummaries,
  };
}

/**
 * Builds the DAG-enforced interleaved Guided Queue across all remaining atomic units.
 *
 * Strategy:
 * 1. Strictly enforces all `hard` and `cross_course_bridge` prerequisites from the 71-edge DAG.
 * 2. Phase 1 prioritizes Layer 0 Academic Bridge (`BRG-01..03`) so Physics/Math bridges unlock smoothly.
 * 3. Phase 2 interleaves Layer 1 Semester A courses (`01040064`, `01040012`, `02340117`, `01140071`)
 *    round-robin by recommended week while ensuring every scheduled module's hard/bridge prereqs
 *    have already been completed or scheduled earlier in the queue.
 */
export function buildGuidedQueue(
  dataset: CurriculumDataset,
  progressMap: Record<string, EEUnitProgress>,
  userState: EEUserState,
  evaluatedModules: Map<string, EvaluatedModule>
): GuidedQueueEntry[] {
  const topoRank = new Map<string, number>(
    dataset.topologicalOrder.map((modId, idx) => [modId, idx])
  );

  // Track which modules are completed (real progress OR simulated earlier in queue)
  const satisfiedModules = new Set<string>();
  const remainingModules = new Set<string>();

  for (const [modId, em] of evaluatedModules.entries()) {
    if (em.unlockStatus === 'completed') {
      satisfiedModules.add(modId);
    } else if (em.units.length > 0) {
      remainingModules.add(modId);
    }
  }

  // Build strict hard + cross_course_bridge prereq lookup
  const strictPrereqs = new Map<string, string[]>();
  for (const dep of dataset.dependencies) {
    if (dep.dependency_type === 'hard' || dep.dependency_type === 'cross_course_bridge') {
      const list = strictPrereqs.get(dep.module_id) ?? [];
      list.push(dep.prerequisite_module_id);
      strictPrereqs.set(dep.module_id, list);
    }
  }

  const courseRotation = ['01040064', '01040012', '02340117', '01140071'];
  let rotationCursor = 0;

  const orderedModuleIds: string[] = [];

  // Simulate unlocking all remaining modules in strict DAG-valid, course-interleaved order
  let safety = remainingModules.size + 5;
  while (remainingModules.size > 0 && safety-- > 0) {
    const eligible: EvaluatedModule[] = [];
    for (const modId of remainingModules) {
      const reqs = strictPrereqs.get(modId) ?? [];
      const unlocked = reqs.every((r) => satisfiedModules.has(r));
      if (unlocked) {
        const em = evaluatedModules.get(modId);
        if (em) eligible.push(em);
      }
    }

    if (eligible.length === 0) {
      // Fallback: pick earliest topological remaining module if ever stalled
      const fallbackId = Array.from(remainingModules).sort(
        (a, b) => (topoRank.get(a) ?? 999) - (topoRank.get(b) ?? 999)
      )[0];
      if (!fallbackId) break;
      orderedModuleIds.push(fallbackId);
      remainingModules.delete(fallbackId);
      satisfiedModules.add(fallbackId);
      continue;
    }

    // 1) Always prioritize Layer 0 Bridge (`00000001`) before Semester A
    const bridgeEligible = eligible
      .filter((em) => em.course.layer === 0)
      .sort((a, b) => a.module.order_index - b.module.order_index);

    if (bridgeEligible.length > 0) {
      const pick = bridgeEligible[0];
      orderedModuleIds.push(pick.module.id);
      remainingModules.delete(pick.module.id);
      satisfiedModules.add(pick.module.id);
      continue;
    }

    // 2) For Layer 1: prefer modules currently in progress, then interleave by course & recommended_week
    const minWeek = Math.min(
      ...eligible.map((em) => em.module.recommended_week ?? 99)
    );
    // Eligible window within +1 week of earliest available week for smooth interleaving
    const windowEligible = eligible.filter(
      (em) => (em.module.recommended_week ?? 99) <= minWeek + 1
    );

    let chosen: EvaluatedModule | null = null;
    for (let step = 0; step < courseRotation.length; step++) {
      const targetCourseId = courseRotation[(rotationCursor + step) % courseRotation.length];
      const candidates = windowEligible
        .filter((em) => em.course.id === targetCourseId)
        .sort((a, b) => {
          // In-progress first, then recommended week, then module order
          if (a.unlockStatus === 'in_progress' && b.unlockStatus !== 'in_progress') return -1;
          if (b.unlockStatus === 'in_progress' && a.unlockStatus !== 'in_progress') return 1;
          const wa = a.module.recommended_week ?? 99;
          const wb = b.module.recommended_week ?? 99;
          if (wa !== wb) return wa - wb;
          return a.module.order_index - b.module.order_index;
        });

      if (candidates.length > 0) {
        chosen = candidates[0];
        rotationCursor = (rotationCursor + step + 1) % courseRotation.length;
        break;
      }
    }

    if (!chosen) {
      chosen = eligible.sort(
        (a, b) =>
          (a.module.recommended_week ?? 99) - (b.module.recommended_week ?? 99) ||
          (topoRank.get(a.module.id) ?? 999) - (topoRank.get(b.module.id) ?? 999)
      )[0];
    }

    orderedModuleIds.push(chosen.module.id);
    remainingModules.delete(chosen.module.id);
    satisfiedModules.add(chosen.module.id);
  }

  // Expand ordered modules into atomic units with interleaving:
  // Take remaining units of each module; for Layer 0 emit sequentially,
  // and for Layer 1 group modules into week waves and interleave 1 unit per active course per turn!
  const entries: GuidedQueueEntry[] = [];
  const bridgeModIds = orderedModuleIds.filter((id) => evaluatedModules.get(id)?.course.layer === 0);
  const semAModIds = orderedModuleIds.filter((id) => evaluatedModules.get(id)?.course.layer !== 0);

  const pushModuleUnits = (modId: string) => {
    const em = evaluatedModules.get(modId);
    if (!em) return;
    for (const unit of em.units) {
      const status = getUnitStatus(unit.id, progressMap);
      if (status === 'completed') continue;
      entries.push(buildQueueEntry(entries.length + 1, unit, em, status, userState));
    }
  };

  // Emit Layer 0 Bridge sequentially (BRG-01 -> BRG-02 -> BRG-03)
  for (const modId of bridgeModIds) {
    pushModuleUnits(modId);
  }

  // For Semester A, group consecutive blocks of up to 4 different courses (respecting DAG order)
  // and interleave their atomic units round-robin while never breaking a module's prerequisites!
  const emittedInQueue = new Set<string>(
    Array.from(evaluatedModules.values())
      .filter((em) => em.unlockStatus === 'completed')
      .map((em) => em.module.id)
  );
  for (const id of bridgeModIds) emittedInQueue.add(id);

  // Batch up to 4 modules from semAModIds whose hard/bridge prereqs are ALREADY in emittedInQueue
  const pendingSemA = [...semAModIds];
  while (pendingSemA.length > 0) {
    const batch: string[] = [];
    const seenCourses = new Set<string>();

    for (let i = 0; i < pendingSemA.length && batch.length < 4; ) {
      const modId = pendingSemA[i];
      const em = evaluatedModules.get(modId);
      const reqs = strictPrereqs.get(modId) ?? [];
      const prereqsSatisfied = reqs.every((r) => emittedInQueue.has(r));

      if (em && prereqsSatisfied && !seenCourses.has(em.course.id)) {
        batch.push(modId);
        seenCourses.add(em.course.id);
        pendingSemA.splice(i, 1);
      } else {
        i++;
      }
    }

    if (batch.length === 0) {
      const fallback = pendingSemA.shift();
      if (fallback) batch.push(fallback);
    }

    // Round-robin interleave units across modules in this DAG-safe wave
    const unitQueues = batch.map((modId) => {
      const em = evaluatedModules.get(modId)!;
      return {
        em,
        units: em.units.filter((u) => getUnitStatus(u.id, progressMap) !== 'completed'),
      };
    });

    let added = true;
    while (added) {
      added = false;
      for (const q of unitQueues) {
        const nextUnit = q.units.shift();
        if (nextUnit) {
          const status = getUnitStatus(nextUnit.id, progressMap);
          entries.push(buildQueueEntry(entries.length + 1, nextUnit, q.em, status, userState));
          added = true;
        }
      }
    }

    for (const modId of batch) {
      emittedInQueue.add(modId);
    }
  }

  return entries;
}

function buildQueueEntry(
  rank: number,
  unit: EEAtomicUnit,
  em: EvaluatedModule,
  status: UnitProgressStatus,
  userState: EEUserState
): GuidedQueueEntry {
  const unlocksNames = em.unlocksModules.slice(0, 2).map((m) => m.id);
  let reasonHe = '';

  if (em.course.layer === 0) {
    reasonHe =
      unlocksNames.length > 0
        ? `שכבת גשר (Layer 0) · פותח את ${unlocksNames.join(', ')}`
        : 'שכבת גשר אקדמי — הכנה לפני סמסטר א׳';
  } else if (unit.checkpoint_type === 'gap_filler') {
    reasonHe = 'השלמת פער סילבוס טכניוני קריטי';
  } else if (status === 'in_progress') {
    reasonHe = 'בתהליך לימוד פעיל';
  } else if (em.module.recommended_week) {
    reasonHe = `שבוע מומלץ ${em.module.recommended_week} · שילוב בין-קורסי מותאם DAG`;
  } else {
    reasonHe = 'זמין לפי סדר קדם מאומת (DAG)';
  }

  return {
    rank,
    unit,
    module: em.module,
    course: em.course,
    status,
    reasonHe,
    unlocksCount: em.unlocksModules.length,
    isGapFiller: unit.checkpoint_type === 'gap_filler',
    isCurrentResume: userState.last_atomic_unit_id === unit.id,
  };
}

/**
 * Finds the next logical atomic unit after completing `currentUnitId`:
 * 1) Next incomplete unit inside the same module, OR
 * 2) Top incomplete unit in the Guided Queue (when in guided_queue mode), OR
 * 3) First unit of the next module in the same course.
 */
export function getNextRecommendedUnit(
  currentUnitId: string,
  dataset: CurriculumDataset,
  progressMap: Record<string, EEUnitProgress>,
  userState: EEUserState
): EEAtomicUnit | null {
  const currentUnit = dataset.atomicUnits.find((u) => u.id === currentUnitId);
  if (!currentUnit) return dataset.atomicUnits[0] ?? null;

  // 1) Next unit in same module
  const sameModuleUnits = dataset.atomicUnits
    .filter((u) => u.module_id === currentUnit.module_id)
    .sort((a, b) => a.order_index - b.order_index);
  const nextInModule = sameModuleUnits.find(
    (u) =>
      u.order_index > currentUnit.order_index &&
      getUnitStatus(u.id, progressMap) !== 'completed'
  );
  if (nextInModule) return nextInModule;

  // 2) Guided Queue next item
  const evaluated = evaluateModules(dataset, progressMap);
  const queue = buildGuidedQueue(dataset, progressMap, userState, evaluated);
  const nextInQueue = queue.find((item) => item.unit.id !== currentUnitId);
  if (nextInQueue) return nextInQueue.unit;

  return null;
}
