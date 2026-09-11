import 'package:supabase_flutter/supabase_flutter.dart';

class FirestoreService {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// Save or update user profile data in Supabase profiles table
  Future<void> saveUserProfile({
    required String uid,
    required String name,
    required int age,
    required String bloodGroup,
    required String email,
  }) async {
    await _supabase.from('profiles').upsert({
      'id': uid,
      'name': name,
      'age': age,
      'blood_group': bloodGroup,
      'email': email,
      'updated_at': DateTime.now().toIso8601String(),
    });
  }

  /// Get user profile data
  Future<Map<String, dynamic>?> getUserProfile(String uid) async {
    final data = await _supabase
        .from('profiles')
        .select()
        .eq('id', uid)
        .maybeSingle();

    if (data == null) return null;

    return {
      ...data,
      'bloodGroup': data['blood_group'] ?? data['bloodGroup'],
    };
  }

  /// Save risk assessment result
  Future<void> saveRiskAssessment({
    required String uid,
    required Map<int, String> answers,
    required int score,
  }) async {
    await _supabase.from('risk_assessments').insert({
      'user_id': uid,
      'answers': answers.map(
        (key, value) => MapEntry(key.toString(), value),
      ),
      'score': score,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  /// Save mood check-in
  Future<void> saveMoodCheckIn({
    required String uid,
    required String mood,
  }) async {
    await _supabase.from('journal_entries').insert({
      'user_id': uid,
      'mood': mood,
      'created_at': DateTime.now().toIso8601String(),
    });
  }
}
