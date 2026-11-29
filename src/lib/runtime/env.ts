/**
 * Runtime environment helpers for Dual-Mode execution:
 * - Local / Preview Node.js server (with `/api/*` routes)
 * - GitHub Pages Static Export (`output: 'export'`, `basePath: '/learning_app'`)
 */

export const IS_STATIC_EXPORT_BUILD =
  process.env.NEXT_PUBLIC_STATIC_EXPORT === 'true';

export const BASE_PATH = process.env.NEXT_PUBLIC_BASE_PATH || '';

export function isStaticRuntime(): boolean {
  if (IS_STATIC_EXPORT_BUILD) return true;
  if (typeof window !== 'undefined') {
    const host = window.location.hostname.toLowerCase();
    if (host.endsWith('.github.io') || host === 'github.io') {
      return true;
    }
  }
  return false;
}

export function withBasePath(relativePath: string): string {
  const clean = relativePath.startsWith('/') ? relativePath : `/${relativePath}`;
  if (!BASE_PATH) return clean;
  if (clean.startsWith(`${BASE_PATH}/`) || clean === BASE_PATH) return clean;
  return `${BASE_PATH}${clean}`;
}
