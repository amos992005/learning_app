#!/usr/bin/env python3
"""
Technion EE Prep OS — Curriculum Lock Validator, JSON Emitter & Idempotent SQL Seed Generator.

Validates:
  - 10 courses (Layer 0: 1, Layer 1: 4 = 18.0 cr, Layer 2: 5 = 22.0 cr)
  - 42 modules (BRG-01..03, ALG-01..07, CALC-01..10, CS-01..11, PHYS-01..11)
  - 3-5 atomic units per module
  - Acyclic prerequisite DAG via Kahn's topological sort
  - Starter exercises + GCC compilation & test execution for every C exercise

Outputs:
  - data/curriculum-lock.json (Single Source of Truth)
  - supabase/ee_seed.sql (full idempotent UPSERT seed script)
  - supabase/seed_batches/*.sql (chunked idempotent UPSERT batches for cloud execution)
"""

from __future__ import annotations

import json
import os
import shutil
import subprocess
import sys
import tempfile
from collections import defaultdict, deque
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from scripts.seed_data.courses_and_deps import COURSES, DEPENDENCIES, DRIVE_FOLDERS, PLAYLISTS
from scripts.seed_data import bridge_and_algebra, calculus, cs_c, physics
from scripts.seed_data.starter_exercises import DEFAULT_USER_STATE
from scripts.seed_data.unit_exercises_brg import UNIT_EXERCISES_BRG
from scripts.seed_data.unit_exercises_alg import UNIT_EXERCISES_ALG
from scripts.seed_data.unit_exercises_calc import UNIT_EXERCISES_CALC
from scripts.seed_data.unit_exercises_cs import UNIT_EXERCISES_CS
from scripts.seed_data.unit_exercises_phys import UNIT_EXERCISES_PHYS
from scripts.seed_data.pedagogical_bridge import BRIDGE_REWRITES
from scripts.seed_data.pedagogical_intros import INTRO_AND_VIDEO_REWRITES


def sql_str(val: str | None) -> str:
    if val is None:
        return "NULL"
    escaped = val.replace("'", "''")
    return f"'{escaped}'"


def sql_jsonb(val) -> str:
    if val is None:
        return "NULL"
    raw = json.dumps(val, ensure_ascii=False, separators=(",", ":"))
    escaped = raw.replace("'", "''")
    return f"'{escaped}'::jsonb"


def sql_bool(val: bool) -> str:
    return "TRUE" if val else "FALSE"


def sql_num(val) -> str:
    if val is None:
        return "NULL"
    return str(val)


def validate_and_toposort(courses, modules, deps, exercises):
    # 1. Courses check
    assert len(courses) == 10, f"Expected 10 courses, got {len(courses)}"
    course_ids = {c["id"] for c in courses}
    assert len(course_ids) == 10, "Duplicate course IDs"

    l0 = [c for c in courses if c["layer"] == 0]
    l1 = [c for c in courses if c["layer"] == 1]
    l2 = [c for c in courses if c["layer"] == 2]
    assert len(l0) == 1, f"Expected 1 L0 course, got {len(l0)}"
    assert len(l1) == 4, f"Expected 4 L1 courses, got {len(l1)}"
    assert len(l2) == 5, f"Expected 5 L2 courses, got {len(l2)}"
    assert abs(sum(c["credits"] for c in l1) - 18.0) < 1e-6, "L1 credits must sum to 18.0"
    assert abs(sum(c["credits"] for c in l2) - 22.0) < 1e-6, "L2 credits must sum to 22.0"

    # 2. Modules & units check
    assert len(modules) == 42, f"Expected 42 modules, got {len(modules)}"
    module_ids = set()
    course_order_seen = set()
    unit_ids = set()
    unit_to_module = {}

    for m in modules:
        mid = m["id"]
        assert mid not in module_ids, f"Duplicate module ID: {mid}"
        module_ids.add(mid)
        assert m["course_id"] in course_ids, f"Unknown course_id in {mid}: {m['course_id']}"
        key = (m["course_id"], m["order_index"])
        assert key not in course_order_seen, f"Duplicate (course_id, order_index): {key}"
        course_order_seen.add(key)

        units = m.get("units", [])
        assert 3 <= len(units) <= 5, f"Module {mid} has {len(units)} units (expected 3-5)"
        unit_orders = set()
        for u in units:
            uid = u["id"]
            assert uid not in unit_ids, f"Duplicate atomic unit ID: {uid}"
            unit_ids.add(uid)
            unit_to_module[uid] = mid
            assert u["order_index"] not in unit_orders, f"Duplicate unit order in {mid}"
            unit_orders.add(u["order_index"])
            assert u["theory_md"].strip(), f"Empty theory_md in {uid}"
            assert u["worked_example_md"].strip(), f"Empty worked_example_md in {uid}"
            assert u["checkpoint_type"] in {"core", "bridge", "gap_filler", "enrichment", "review"}

    # 3. DAG check (Kahn's topological sort)
    indeg = {mid: 0 for mid in module_ids}
    adj = defaultdict(list)
    seen_edges = set()
    valid_dep_types = {"hard", "soft", "cross_course_bridge", "synergy"}

    for mod_id, prereq_id, dep_type, _notes in deps:
        assert mod_id in module_ids, f"Unknown module_id in dep: {mod_id}"
        assert prereq_id in module_ids, f"Unknown prereq_id in dep: {prereq_id}"
        assert mod_id != prereq_id, f"Self dependency: {mod_id}"
        assert dep_type in valid_dep_types, f"Invalid dep_type: {dep_type}"
        pair = (mod_id, prereq_id)
        assert pair not in seen_edges, f"Duplicate dependency edge: {pair}"
        seen_edges.add(pair)
        adj[prereq_id].append(mod_id)
        indeg[mod_id] += 1

    # Deterministic priority order using module index in curriculum
    mod_rank = {m["id"]: i for i, m in enumerate(modules)}
    queue = deque(sorted([m for m, d in indeg.items() if d == 0], key=lambda x: mod_rank[x]))
    topo_order = []
    while queue:
        u = queue.popleft()
        topo_order.append(u)
        newly_ready = []
        for v in adj[u]:
            indeg[v] -= 1
            if indeg[v] == 0:
                newly_ready.append(v)
        for v in sorted(newly_ready, key=lambda x: mod_rank[x]):
            queue.append(v)

    assert len(topo_order) == len(modules), (
        f"CYCLE DETECTED in ee_module_dependencies! "
        f"Sorted {len(topo_order)}/{len(modules)}; remaining: {set(module_ids) - set(topo_order)}"
    )

    # 4. Exercises check + 100% 3-Tier PER-UNIT coverage (138 x 3 = 414) + strict C99 GCC compile/run verification
    ex_ids = set()
    gcc_path = shutil.which("gcc")
    c_verified = 0
    c_tests_passed = 0
    mod_tiers = defaultdict(set)
    unit_tiers = defaultdict(list)

    for ex in exercises:
        eid = ex["id"]
        assert eid not in ex_ids, f"Duplicate exercise ID: {eid}"
        ex_ids.add(eid)
        assert ex["module_id"] in module_ids, f"Unknown module_id in {eid}"
        uid = ex.get("atomic_unit_id")
        assert uid, f"Exercise {eid} is missing required atomic_unit_id!"
        assert uid in unit_ids, f"Unknown unit_id in {eid}: {uid}"
        assert unit_to_module[uid] == ex["module_id"], (
            f"Unit {uid} does not belong to {ex['module_id']}"
        )
        assert ex["tier"] in (1, 2, 3), f"Invalid tier in {eid}"
        expected_id = f"EX-{uid}-T{ex['tier']}"
        assert eid == expected_id, f"Non-deterministic exercise ID {eid} (expected {expected_id})"
        mod_tiers[ex["module_id"]].add(ex["tier"])
        unit_tiers[uid].append(ex["tier"])
        assert ex["exercise_type"] in {"math_proof", "math_calc", "physics_problem", "c_code", "multiple_choice"}
        assert ex.get("prompt_md", "").strip(), f"Empty prompt_md in {eid}"
        assert ex.get("official_solution_md", "").strip(), f"Empty official_solution_md in {eid}"
        assert ex.get("grading_rubric", "").strip(), f"Empty grading_rubric in {eid}"
        assert ex.get("hints_json") and len(ex["hints_json"]) >= 1, f"Missing hints_json in {eid}"

        if ex["exercise_type"] == "multiple_choice":
            opts = ex.get("options_json") or []
            assert len(opts) >= 3, f"MC exercise {eid} must have >= 3 options"
            correct_opts = [o for o in opts if o.get("is_correct") is True]
            assert len(correct_opts) == 1, f"MC exercise {eid} must have exactly 1 correct option, got {len(correct_opts)}"

        # Zero Forward-Reference Guard on BRG-01-U1 (propositions & truth tables ONLY)
        if uid == "BRG-01-U1":
            combined = " ".join([
                ex.get("title", ""),
                ex.get("prompt_md", ""),
                ex.get("official_solution_md", ""),
                " ".join(ex.get("hints_json") or []),
            ])
            for forbidden in ("כמת", "\\forall", "\\exists", "אינדוקציה"):
                assert forbidden not in combined, (
                    f"Forward-reference violation in {eid}: found {forbidden!r}"
                )

        if ex["exercise_type"] == "c_code":
            assert ex.get("starter_code") and ex.get("reference_solution") and ex.get("test_cases_json"), (
                f"C exercise {eid} missing starter_code / reference_solution / test_cases_json"
            )
            assert len(ex["test_cases_json"]) >= 3, f"C exercise {eid} must have at least 3 test cases"
            if gcc_path:
                with tempfile.TemporaryDirectory() as td:
                    src = Path(td) / "sol.c"
                    exe = Path(td) / "sol"
                    src.write_text(ex["reference_solution"], encoding="utf-8")
                    comp = subprocess.run(
                        [
                            gcc_path,
                            "-std=c99",
                            "-O2",
                            "-Wall",
                            "-Wextra",
                            "-Werror",
                            "-pedantic-errors",
                            str(src),
                            "-o",
                            str(exe),
                            "-lm",
                        ],
                        capture_output=True,
                        text=True,
                    )
                    assert comp.returncode == 0, f"GCC failed on {eid}:\n{comp.stderr}"
                    for idx, tc in enumerate(ex["test_cases_json"]):
                        run = subprocess.run(
                            [str(exe)],
                            input=tc["input"],
                            capture_output=True,
                            text=True,
                            timeout=5,
                        )
                        assert run.returncode == 0, f"Runtime error on {eid} tc#{idx}: {run.stderr}"
                        assert run.stdout == tc["expected_output"], (
                            f"Mismatch on {eid} tc#{idx}: expected {tc['expected_output']!r}, got {run.stdout!r}"
                        )
                        c_tests_passed += 1
                c_verified += 1

    # Verify 100% EXACT 3-tier coverage on EVERY SINGLE ONE of the 138 atomic units!
    bad_units = []
    for uid in sorted(unit_ids):
        tiers = sorted(unit_tiers[uid])
        if tiers != [1, 2, 3]:
            bad_units.append((uid, tiers))
    assert not bad_units, f"Incomplete/duplicate per-unit 3-tier coverage: {bad_units[:15]}"
    assert len(exercises) == len(unit_ids) * 3, (
        f"Expected exactly {len(unit_ids) * 3} exercises (3 per unit), got {len(exercises)}"
    )

    # Verify 100% Tier 1, 2, 3 coverage across all 42 modules
    missing_coverage = []
    for mid in sorted(module_ids):
        missing = {1, 2, 3} - mod_tiers[mid]
        if missing:
            missing_coverage.append((mid, sorted(missing)))
    assert not missing_coverage, f"Incomplete 3-tier coverage: {missing_coverage}"

    # 5. Default user state check
    assert DEFAULT_USER_STATE["last_course_id"] in course_ids
    assert DEFAULT_USER_STATE["last_module_id"] in module_ids
    assert DEFAULT_USER_STATE["last_atomic_unit_id"] in unit_ids

    return topo_order, len(unit_ids), c_verified, c_tests_passed


def build_courses_sql(courses) -> str:
    lines = ["-- Seed: ee_courses (10 courses across Layers 0, 1, 2)"]
    for c in courses:
        lines.append(
            "INSERT INTO public.ee_courses "
            "(id, course_code, title_he, title_en, credits, layer, status, display_order, description_he, resources_meta) VALUES ("
            f"{sql_str(c['id'])}, {sql_str(c['course_code'])}, {sql_str(c['title_he'])}, {sql_str(c['title_en'])}, "
            f"{sql_num(c['credits'])}, {sql_num(c['layer'])}, {sql_str(c['status'])}, {sql_num(c['display_order'])}, "
            f"{sql_str(c['description_he'])}, {sql_jsonb(c['resources_meta'])}"
            ") ON CONFLICT (id) DO UPDATE SET "
            "course_code = EXCLUDED.course_code, title_he = EXCLUDED.title_he, title_en = EXCLUDED.title_en, "
            "credits = EXCLUDED.credits, layer = EXCLUDED.layer, status = EXCLUDED.status, "
            "display_order = EXCLUDED.display_order, description_he = EXCLUDED.description_he, "
            "resources_meta = EXCLUDED.resources_meta;"
        )
    return "\n".join(lines)


def build_modules_sql(modules) -> str:
    lines = ["-- Seed: ee_modules (42 modules)"]
    for m in modules:
        lines.append(
            "INSERT INTO public.ee_modules "
            "(id, course_id, order_index, title_he, title_en, core_topics_he, estimated_hours, recommended_week, "
            "video_mapping_json, book_mapping_json, has_gap_filler, gap_notes, is_optional_enrichment) VALUES ("
            f"{sql_str(m['id'])}, {sql_str(m['course_id'])}, {sql_num(m['order_index'])}, {sql_str(m['title_he'])}, "
            f"{sql_str(m.get('title_en'))}, {sql_str(m['core_topics_he'])}, {sql_num(m['estimated_hours'])}, "
            f"{sql_num(m.get('recommended_week'))}, {sql_jsonb(m['video_mapping_json'])}, "
            f"{sql_jsonb(m['book_mapping_json'])}, {sql_bool(m['has_gap_filler'])}, {sql_str(m.get('gap_notes'))}, "
            f"{sql_bool(m.get('is_optional_enrichment', False))}"
            ") ON CONFLICT (id) DO UPDATE SET "
            "course_id = EXCLUDED.course_id, order_index = EXCLUDED.order_index, title_he = EXCLUDED.title_he, "
            "title_en = EXCLUDED.title_en, core_topics_he = EXCLUDED.core_topics_he, "
            "estimated_hours = EXCLUDED.estimated_hours, recommended_week = EXCLUDED.recommended_week, "
            "video_mapping_json = EXCLUDED.video_mapping_json, book_mapping_json = EXCLUDED.book_mapping_json, "
            "has_gap_filler = EXCLUDED.has_gap_filler, gap_notes = EXCLUDED.gap_notes, "
            "is_optional_enrichment = EXCLUDED.is_optional_enrichment;"
        )
    return "\n".join(lines)


def build_deps_sql(deps) -> str:
    lines = [f"-- Seed: ee_module_dependencies ({len(deps)} directed prerequisite edges)"]
    for mod_id, prereq_id, dep_type, notes in deps:
        lines.append(
            "INSERT INTO public.ee_module_dependencies "
            "(module_id, prerequisite_module_id, dependency_type, notes_he) VALUES ("
            f"{sql_str(mod_id)}, {sql_str(prereq_id)}, {sql_str(dep_type)}, {sql_str(notes)}"
            ") ON CONFLICT (module_id, prerequisite_module_id) DO UPDATE SET "
            "dependency_type = EXCLUDED.dependency_type, notes_he = EXCLUDED.notes_he;"
        )
    return "\n".join(lines)


def build_units_sql(modules, label: str) -> str:
    lines = [f"-- Seed: ee_atomic_units ({label})"]
    for m in modules:
        for u in m["units"]:
            lines.append(
                "INSERT INTO public.ee_atomic_units "
                "(id, module_id, order_index, title, theory_md, worked_example_md, video_resources_json, estimated_minutes, checkpoint_type) VALUES ("
                f"{sql_str(u['id'])}, {sql_str(m['id'])}, {sql_num(u['order_index'])}, {sql_str(u['title'])}, "
                f"{sql_str(u['theory_md'])}, {sql_str(u['worked_example_md'])}, {sql_jsonb(u['video_resources_json'])}, "
                f"{sql_num(u['estimated_minutes'])}, {sql_str(u['checkpoint_type'])}"
                ") ON CONFLICT (id) DO UPDATE SET "
                "module_id = EXCLUDED.module_id, order_index = EXCLUDED.order_index, title = EXCLUDED.title, "
                "theory_md = EXCLUDED.theory_md, worked_example_md = EXCLUDED.worked_example_md, "
                "video_resources_json = EXCLUDED.video_resources_json, estimated_minutes = EXCLUDED.estimated_minutes, "
                "checkpoint_type = EXCLUDED.checkpoint_type;"
            )
    return "\n".join(lines)


def build_exercises_sql(exercises, label: str = "exercises") -> str:
    lines = [f"-- Seed: ee_exercises ({len(exercises)} {label})"]
    for ex in exercises:
        lines.append(
            "INSERT INTO public.ee_exercises "
            "(id, module_id, atomic_unit_id, tier, exercise_type, title, prompt_md, options_json, hints_json, "
            "official_solution_md, grading_rubric, starter_code, reference_solution, test_cases_json, is_gap_filler) VALUES ("
            f"{sql_str(ex['id'])}, {sql_str(ex['module_id'])}, {sql_str(ex.get('atomic_unit_id'))}, "
            f"{sql_num(ex['tier'])}, {sql_str(ex['exercise_type'])}, {sql_str(ex['title'])}, "
            f"{sql_str(ex['prompt_md'])}, {sql_jsonb(ex.get('options_json'))}, {sql_jsonb(ex['hints_json'])}, "
            f"{sql_str(ex['official_solution_md'])}, {sql_str(ex.get('grading_rubric'))}, "
            f"{sql_str(ex.get('starter_code'))}, {sql_str(ex.get('reference_solution'))}, "
            f"{sql_jsonb(ex.get('test_cases_json'))}, {sql_bool(ex.get('is_gap_filler', False))}"
            ") ON CONFLICT (id) DO UPDATE SET "
            "module_id = EXCLUDED.module_id, atomic_unit_id = EXCLUDED.atomic_unit_id, tier = EXCLUDED.tier, "
            "exercise_type = EXCLUDED.exercise_type, title = EXCLUDED.title, prompt_md = EXCLUDED.prompt_md, "
            "options_json = EXCLUDED.options_json, hints_json = EXCLUDED.hints_json, "
            "official_solution_md = EXCLUDED.official_solution_md, grading_rubric = EXCLUDED.grading_rubric, "
            "starter_code = EXCLUDED.starter_code, reference_solution = EXCLUDED.reference_solution, "
            "test_cases_json = EXCLUDED.test_cases_json, is_gap_filler = EXCLUDED.is_gap_filler;"
        )
    return "\n".join(lines)


def build_user_state_sql(user_state) -> str:
    return (
        "-- Seed: default ee_user_state\n"
        "INSERT INTO public.ee_user_state "
        "(user_key, last_course_id, last_module_id, last_atomic_unit_id, last_active_tab, "
        "video_id, video_timestamp_seconds, draft_answer_md, draft_c_code, learning_mode) VALUES ("
        f"{sql_str(user_state['user_key'])}, {sql_str(user_state['last_course_id'])}, "
        f"{sql_str(user_state['last_module_id'])}, {sql_str(user_state['last_atomic_unit_id'])}, "
        f"{sql_str(user_state['last_active_tab'])}, {sql_str(user_state['video_id'])}, "
        f"{sql_num(user_state['video_timestamp_seconds'])}, {sql_str(user_state['draft_answer_md'])}, "
        f"{sql_str(user_state['draft_c_code'])}, {sql_str(user_state['learning_mode'])}"
        ") ON CONFLICT (user_key) DO NOTHING;"
    )


def main() -> None:
    all_modules = (
        bridge_and_algebra.MODULES
        + calculus.MODULES
        + cs_c.MODULES
        + physics.MODULES
    )

    # Apply beginner-friendly pedagogical rewrites & verified Technion video mappings
    all_rewrites = {**BRIDGE_REWRITES, **INTRO_AND_VIDEO_REWRITES}
    for m in all_modules:
        for u in m["units"]:
            patch = all_rewrites.get(u["id"])
            if patch:
                for field in ("title", "theory_md", "worked_example_md", "video_resources_json"):
                    if field in patch and patch[field] is not None:
                        u[field] = patch[field]

    mod_rank = {m["id"]: i for i, m in enumerate(all_modules)}
    unit_rank = {
        u["id"]: idx
        for idx, u in enumerate(u for m in all_modules for u in m["units"])
    }

    all_exercises = sorted(
        UNIT_EXERCISES_BRG
        + UNIT_EXERCISES_ALG
        + UNIT_EXERCISES_CALC
        + UNIT_EXERCISES_CS
        + UNIT_EXERCISES_PHYS,
        key=lambda ex: (
            mod_rank.get(ex["module_id"], 999),
            unit_rank.get(ex.get("atomic_unit_id", ""), 9999),
            ex["tier"],
            ex["id"],
        ),
    )

    topo_order, total_units, c_verified, c_tests_passed = validate_and_toposort(
        COURSES, all_modules, DEPENDENCIES, all_exercises
    )

    # Verify 100% video coverage across all 138 atomic units
    units_without_video = [
        u["id"]
        for m in all_modules
        for u in m["units"]
        if not [v for v in (u.get("video_resources_json") or []) if v.get("source") != "campus_il"]
    ]
    assert not units_without_video, f"Units still missing YouTube video: {units_without_video}"

    # Emit Single Source of Truth JSON
    data_dir = ROOT / "data"
    data_dir.mkdir(parents=True, exist_ok=True)

    lock_payload = {
        "schema_version": "1.6.0",
        "project": "Technion EE Prep OS",
        "generated_at_utc": datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "supabase_project_ref": "rkazsjjlhfshltfvywyz",
        "summary": {
            "courses_total": len(COURSES),
            "courses_by_layer": {"layer_0_bridge": 1, "layer_1_sem_a": 4, "layer_2_sem_b_roadmap": 5},
            "semester_a_credits": 18.0,
            "semester_b_roadmap_credits": 22.0,
            "modules_total": len(all_modules),
            "dependencies_total": len(DEPENDENCIES),
            "atomic_units_total": total_units,
            "starter_exercises_total": len(all_exercises),
            "exercises_total": len(all_exercises),
            "exercises_per_unit": 3,
            "unit_exercise_coverage_pct": 100,
            "c_code_exercises_total": c_verified,
            "c_code_test_cases_total": c_tests_passed,
            "tier_coverage_pct": 100,
            "gap_filler_modules": [m["id"] for m in all_modules if m["has_gap_filler"]],
            "dag_is_acyclic": True,
        },
        "google_drive_folders": DRIVE_FOLDERS,
        "verified_playlists": PLAYLISTS,
        "courses": COURSES,
        "modules": [
            {k: v for k, v in m.items() if k != "units"}
            for m in all_modules
        ],
        "module_dependencies": [
            {
                "module_id": mod_id,
                "prerequisite_module_id": prereq_id,
                "dependency_type": dep_type,
                "notes_he": notes,
            }
            for mod_id, prereq_id, dep_type, notes in DEPENDENCIES
        ],
        "topological_study_order": topo_order,
        "atomic_units": [
            {"module_id": m["id"], **u}
            for m in all_modules
            for u in m["units"]
        ],
        "starter_exercises": all_exercises,
        "default_user_state": DEFAULT_USER_STATE,
    }

    lock_path = data_dir / "curriculum-lock.json"
    lock_path.write_text(json.dumps(lock_payload, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    # Emit idempotent SQL files
    batches_dir = ROOT / "supabase" / "seed_batches"
    batches_dir.mkdir(parents=True, exist_ok=True)

    header = (
        "-- ============================================================================\n"
        "-- Technion EE Prep OS — Idempotent Curriculum Seed (ee_* tables ONLY)\n"
        "-- Strictly UPSERT (ON CONFLICT DO UPDATE / DO NOTHING). Zero destructive SQL.\n"
        "-- ============================================================================\n"
    )

    ex_brg_alg = [e for e in all_exercises if e["module_id"].startswith(("BRG-", "ALG-"))]
    ex_calc = [e for e in all_exercises if e["module_id"].startswith("CALC-")]
    ex_cs = [e for e in all_exercises if e["module_id"].startswith("CS-")]
    ex_phys = [e for e in all_exercises if e["module_id"].startswith("PHYS-")]

    b1 = header + "\n" + build_courses_sql(COURSES) + "\n\n" + build_modules_sql(all_modules) + "\n"
    b2 = header + "\n" + build_deps_sql(DEPENDENCIES) + "\n"
    b3 = header + "\n" + build_units_sql(bridge_and_algebra.MODULES, "BRG-01..03 & ALG-01..07") + "\n"
    b4 = header + "\n" + build_units_sql(calculus.MODULES, "CALC-01..10") + "\n"
    b5 = header + "\n" + build_units_sql(cs_c.MODULES, "CS-01..11") + "\n"
    b6 = header + "\n" + build_units_sql(physics.MODULES, "PHYS-01..11") + "\n"
    b7a = header + "\n" + build_exercises_sql(ex_brg_alg, "BRG-01..03 & ALG-01..07") + "\n"
    b7b = header + "\n" + build_exercises_sql(ex_calc, "CALC-01..10") + "\n"
    b7c = header + "\n" + build_exercises_sql(ex_cs, "CS-01..11") + "\n"
    b7d = header + "\n" + build_exercises_sql(ex_phys, "PHYS-01..11") + "\n\n" + build_user_state_sql(DEFAULT_USER_STATE) + "\n"

    batch_files = [
        ("01_courses_and_modules.sql", b1),
        ("02_dependencies.sql", b2),
        ("03_units_brg_alg.sql", b3),
        ("04_units_calc.sql", b4),
        ("05_units_cs.sql", b5),
        ("06_units_phys.sql", b6),
        ("07_exercises_and_state.sql", header + "\n" + build_exercises_sql(all_exercises, "ALL 42 modules") + "\n\n" + build_user_state_sql(DEFAULT_USER_STATE) + "\n"),
        ("07a_exercises_brg_alg.sql", b7a),
        ("07b_exercises_calc.sql", b7b),
        ("07c_exercises_cs.sql", b7c),
        ("07d_exercises_phys_and_state.sql", b7d),
    ]
    for fname, content in batch_files:
        (batches_dir / fname).write_text(content, encoding="utf-8")

    full_seed_sql = (
        header
        + "\nBEGIN;\n\n"
        + build_courses_sql(COURSES) + "\n\n"
        + build_modules_sql(all_modules) + "\n\n"
        + build_deps_sql(DEPENDENCIES) + "\n\n"
        + build_units_sql(all_modules, f"All {total_units} Atomic Units") + "\n\n"
        + build_exercises_sql(all_exercises, f"All {len(all_exercises)} Exercises") + "\n\n"
        + build_user_state_sql(DEFAULT_USER_STATE) + "\n\n"
        + "COMMIT;\n"
    )
    (ROOT / "supabase" / "ee_seed.sql").write_text(full_seed_sql, encoding="utf-8")

    print("✅ Curriculum Lock validation PASSED (100% 3-Tier Coverage Across All 42 Modules)!")
    print(f"   Courses:        {len(COURSES)} (L0=1, L1=4 [18.0 cr], L2=5 [22.0 cr])")
    print(f"   Modules:        {len(all_modules)}")
    print(f"   Dependencies:   {len(DEPENDENCIES)} (DAG strictly acyclic! Topo length={len(topo_order)})")
    print(f"   Atomic Units:   {total_units}")
    print(f"   Exercises:      {len(all_exercises)} (BRG+ALG={len(ex_brg_alg)}, CALC={len(ex_calc)}, CS={len(ex_cs)}, PHYS={len(ex_phys)})")
    print(f"   C99 Verified:   {c_verified} C exercises compiled (-std=c99 -O2 -Wall -Wextra -Werror -pedantic-errors -lm), {c_tests_passed} test cases 100% PASSED!")
    print(f"   Gap-filler mods:{lock_payload['summary']['gap_filler_modules']}")
    print(f"   Emitted:        {lock_path.relative_to(ROOT)}, supabase/ee_seed.sql, and chunked batches in supabase/seed_batches/")


if __name__ == "__main__":
    main()
