import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  SupabaseClient get supabase => _supabase;

  // Demo OTP â€” no SMS provider or payment required.
  // The demo OTP is: 123456.
  Future<void> sendOtp({
    required String phoneNumber,
    required Function(String phoneNumber) codeSent,
    required Function(String message) verificationFailed,
  }) async {
    try {
      // Demo mode: no SMS is actually sent.
      await Future<void>.delayed(
        const Duration(milliseconds: 300),
      );

      codeSent(phoneNumber);
    } catch (e) {
      verificationFailed(e.toString());
    }
  }

  Future<AuthResponse> verifyOtp({
    required String phoneNumber,
    required String smsCode,
  }) async {
    if (smsCode != '123456') {
      throw const AuthException(
        'Invalid demo OTP. Use 123456.',
      );
    }

    // Create a real Supabase anonymous session so that
    // questionnaire data can be associated with auth.uid().
    final response = await _supabase.auth.signInAnonymously();

    return response;
  }
}