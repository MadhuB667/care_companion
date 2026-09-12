import 'package:supabase_flutter/supabase_flutter.dart';

class FirestoreService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Save or update user profile.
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

  // Get user profile.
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

  // Save questionnaire response.
  Future<void> saveQuestionnaireResponse({
    required String uid,
    required Map<String, dynamic> answers,
  }) async {
    await _supabase.from('questionnaire_responses').insert({
      'user_id': uid,
      'answers': answers,
      'completed_at': DateTime.now().toIso8601String(),
    });
  }

  // Get the user's latest questionnaire response.
  Future<Map<String, dynamic>?> getLatestQuestionnaireResponse(
    String uid,
  ) async {
    final data = await _supabase
        .from('questionnaire_responses')
        .select()
        .eq('user_id', uid)
        .order('completed_at', ascending: false)
        .limit(1)
        .maybeSingle();

    return data;
  }

  // Get all questionnaire responses for a user.
  Future<List<Map<String, dynamic>>> getQuestionnaireResponses(
    String uid,
  ) async {
    final data = await _supabase
        .from('questionnaire_responses')
        .select()
        .eq('user_id', uid)
        .order('completed_at', ascending: false);

    return List<Map<String, dynamic>>.from(data);
  }

  // Save risk assessment result.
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

  // Save mood check-in.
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