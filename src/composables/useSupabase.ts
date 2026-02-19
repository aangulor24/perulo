import { supabase } from '@/lib/supabase'

/**
 * Composable for accessing the Supabase client.
 * Centralizes access so we can add error handling, logging, etc. in one place.
 */
export function useSupabase() {
  return { supabase }
}
