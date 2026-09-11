import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  GoTrueClient get auth => _supabase.auth;

  User? get currentUser => _supabase.auth.currentUser;

  Future<void> sendOtp({
    required String phoneNumber,
    required Function(String verificationId) codeSent,
    required Function(dynamic) verificationFailed,
  }) async {
    try {
      await _supabase.auth.signInWithOtp(
        phone: phoneNumber,
      );
      codeSent(phoneNumber);
    } catch (e) {
      verificationFailed(e);
    }
  }

  Future<AuthResponse> verifyOtp({
    required String verificationId,
    required String smsCode,
  }) async {
    return await _supabase.auth.verifyOTP(
      phone: verificationId,
      token: smsCode,
      type: OtpType.sms,
    );
  }

  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }
}