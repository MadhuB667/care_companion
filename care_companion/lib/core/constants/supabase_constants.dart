class SupabaseConstants {
  // Supabase Project URL
  static const String url = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://gemwltkocaxeqlbecjpo.supabase.co',
  );

  // Supabase Publishable API Key
  static const String anonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: 'sb_publishable_cxnVQ9LqU-9LfPS_2eqjaQ_WyLeae9X',
  );
}