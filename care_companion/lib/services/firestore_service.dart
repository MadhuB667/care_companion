import 'package:supabase_flutter/supabase_flutter.dart';

class FirestoreService {
  final SupabaseClient _supabase = Supabase.instance.client;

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

  Future<void> saveUserPreferences({
    required String uid,
    String? language,
    bool? locationEnabled,
    bool? notificationsEnabled,
    Map<String, bool>? notificationPreferences,
  }) async {
    final updates = <String, dynamic>{
      'updated_at': DateTime.now().toIso8601String(),
    };

    if (language != null) {
      updates['language'] = language;
    }

    if (locationEnabled != null) {
      updates['location_enabled'] = locationEnabled;
    }

    if (notificationsEnabled != null) {
      updates['notifications_enabled'] = notificationsEnabled;
    }

    if (notificationPreferences != null) {
      updates['notification_preferences'] = notificationPreferences;
    }

    await _supabase.from('profiles').update(updates).eq('id', uid);
  }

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

  Future<void> saveRiskAssessment({
    required String uid,
    required Map<int, String> answers,
    required int score,
    String? resultCategory,
    String? recommendation,
  }) async {
    await _supabase.from('risk_assessments').insert({
      'user_id': uid,
      'answers': answers.map(
        (key, value) => MapEntry(key.toString(), value),
      ),
      'score': score,
      'result_category': resultCategory,
      'recommendation': recommendation,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<Map<String, dynamic>?> getLatestRiskAssessment(
    String uid,
  ) async {
    final data = await _supabase
        .from('risk_assessments')
        .select()
        .eq('user_id', uid)
        .order('created_at', ascending: false)
        .limit(1)
        .maybeSingle();

    return data;
  }

  Future<List<Map<String, dynamic>>> getRiskAssessments(
    String uid,
  ) async {
    final data = await _supabase
        .from('risk_assessments')
        .select()
        .eq('user_id', uid)
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(data);
  }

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

  Future<List<Map<String, dynamic>>> getMoodCheckIns(
    String uid,
  ) async {
    final data = await _supabase
        .from('journal_entries')
        .select()
        .eq('user_id', uid)
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(data);
  }

  Future<void> saveBreathingExercise({
    required String uid,
    int durationSeconds = 60,
    bool completed = true,
  }) async {
    await _supabase.from('breathing_exercises').insert({
      'user_id': uid,
      'exercise_type': '1_minute_breathing',
      'duration_seconds': durationSeconds,
      'completed': completed,
    });
  }
}