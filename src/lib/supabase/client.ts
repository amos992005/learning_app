import { createClient, type SupabaseClient } from '@supabase/supabase-js';

/**
 * Public Supabase configuration for Technion EE Prep OS.
 * Strictly accesses ONLY the 8 isolated `ee_*` tables protected by PostgreSQL RLS.
 * Never references or touches any pre-existing non-`ee_*` tables.
 */
export const SUPABASE_URL =
  process.env.NEXT_PUBLIC_SUPABASE_URL || 'https://rkazsjjlhfshltfvywyz.supabase.co';

export const SUPABASE_PUBLISHABLE_KEY =
  process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY ||
  'sb_publishable_wvtuQNNwAp8l66oVvyyMOA_1GuPZmkZ';

export const DEFAULT_USER_KEY = 'default_learner';

let browserClient: SupabaseClient | null = null;

export function getSupabaseClient(): SupabaseClient {
  if (!browserClient) {
    browserClient = createClient(SUPABASE_URL, SUPABASE_PUBLISHABLE_KEY, {
      auth: {
        persistSession: false,
        autoRefreshToken: false,
      },
      global: {
        headers: {
          'x-client-info': 'technion-ee-prep-os/0.2.0',
        },
      },
    });
  }
  return browserClient;
}
