#!/usr/bin/env node
/**
 * Dual-Mode Static Export Builder for GitHub Pages (`npm run build:pages`).
 *
 * Next.js 15 App Router does not allow `force-dynamic` / `POST` route handlers under
 * `src/app/api/` during `output: 'export'`. This script safely stashes `src/app/api`
 * only for the duration of the static export build, ALWAYS restores it in `finally`,
 * emits `out/.nojekyll`, and verifies every exported route (including all 138 atomic units).
 */
import fs from 'node:fs';
import path from 'node:path';
import { execSync } from 'node:child_process';

const rootDir = process.cwd();
const apiDir = path.join(rootDir, 'src', 'app', 'api');
const stashDir = path.join(rootDir, '.api-export-stash');
const nextDir = path.join(rootDir, '.next');
const outDir = path.join(rootDir, 'out');
const lockPath = path.join(rootDir, 'data', 'curriculum-lock.json');

let stashed = false;

function restoreApiDir() {
  if (stashed && fs.existsSync(stashDir)) {
    fs.renameSync(stashDir, apiDir);
    stashed = false;
  }
}

process.on('SIGINT', () => {
  restoreApiDir();
  process.exit(130);
});
process.on('SIGTERM', () => {
  restoreApiDir();
  process.exit(143);
});

try {
  // Recover cleanly if a prior interrupted run left a stash behind
  if (!fs.existsSync(apiDir) && fs.existsSync(stashDir)) {
    fs.renameSync(stashDir, apiDir);
  }

  // Clean previous build caches so server manifests never collide with static export
  fs.rmSync(nextDir, { recursive: true, force: true });
  fs.rmSync(outDir, { recursive: true, force: true });

  if (fs.existsSync(apiDir)) {
    fs.rmSync(stashDir, { recursive: true, force: true });
    fs.renameSync(apiDir, stashDir);
    stashed = true;
  }

  console.log('[build:pages] Running Next.js static export (GITHUB_PAGES=true)...');
  execSync('npx next build', {
    cwd: rootDir,
    stdio: 'inherit',
    env: {
      ...process.env,
      GITHUB_PAGES: 'true',
      NEXT_PUBLIC_STATIC_EXPORT: 'true',
      NEXT_PUBLIC_BASE_PATH: '/learning_app',
    },
  });

  // Ensure .nojekyll exists at out/.nojekyll so GitHub Pages serves `_next/` cleanly
  const nojekyllPath = path.join(outDir, '.nojekyll');
  fs.writeFileSync(nojekyllPath, '', 'utf-8');

  // Verify exported files
  const lock = JSON.parse(fs.readFileSync(lockPath, 'utf-8'));
  const units = lock.atomic_units || [];

  const requiredFiles = [
    path.join(outDir, 'index.html'),
    path.join(outDir, 'exam-simulator', 'index.html'),
    nojekyllPath,
  ];
  for (const f of requiredFiles) {
    if (!fs.existsSync(f)) {
      throw new Error(`Missing required exported artifact: ${path.relative(rootDir, f)}`);
    }
  }

  let exportedUnits = 0;
  for (const u of units) {
    const unitHtml = path.join(outDir, 'workspace', u.id, 'index.html');
    if (!fs.existsSync(unitHtml)) {
      throw new Error(`Missing exported atomic unit page: workspace/${u.id}/index.html`);
    }
    exportedUnits += 1;
  }

  console.log(
    `[build:pages] SUCCESS! Verified out/index.html, out/exam-simulator/index.html, out/.nojekyll, and ${exportedUnits}/${units.length} atomic unit pages.`
  );
} finally {
  restoreApiDir();
}
