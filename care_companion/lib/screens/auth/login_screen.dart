import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../services/auth_service.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
import '../../widgets/common/custom_text_field.dart';
import '../home/main_navigation_screen.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthService _authService = AuthService();
  final TextEditingController _phoneController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _sendOtp() async {
    final phone = _phoneController.text.trim();

    if (phone.length != 10 ||
        !RegExp(r'^[6-9]\d{9}$').hasMatch(phone)) {
      _showError(
        'Please enter a valid 10-digit Indian mobile number.',
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final phoneNumber = '+91$phone';

    await _authService.sendOtp(
      phoneNumber: phoneNumber,
      codeSent: (phone) {
        if (!mounted) return;

        setState(() {
          _isLoading = false;
        });

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => OtpScreen(
              phoneNumber: phone,
            ),
          ),
        );
      },
      verificationFailed: (message) {
        if (!mounted) return;

        setState(() {
          _isLoading = false;
        });

        _showError(message);
      },
    );
  }

  Future<void> _skipLoginForDemo() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final supabase = Supabase.instance.client;

      // If a session already exists, keep using it.
      if (supabase.auth.currentSession == null) {
        await supabase.auth.signInAnonymously();
      }

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const MainNavigationScreen(),
        ),
      );
    } on AuthException catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      _showError(
        'Unable to start demo mode: ${e.message}',
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      _showError(
        'Unable to start demo mode. Please try again.',
      );
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: AppSpacing.xl),

              // LOGO / ICON
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.favorite_rounded,
                  color: AppColors.primary,
                  size: 50,
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              // TITLE & SUBTITLE
              const Text(
                'Welcome to CareCompanion',
                textAlign: TextAlign.center,
                style: AppTextStyles.pageTitle,
              ),

              const SizedBox(height: AppSpacing.sm),

              const Text(
                'Your trusted companion for breast health awareness, '
                'guidance and support.',
                textAlign: TextAlign.center,
                style: AppTextStyles.body,
              ),

              const SizedBox(height: AppSpacing.xxl),

              // PHONE INPUT
              CustomTextField(
                controller: _phoneController,
                labelText: 'Mobile Number',
                hintText: 'Enter 10-digit mobile number',
                prefixIcon: Icons.phone_android_rounded,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                textInputAction: TextInputAction.done,
                enabled: !_isLoading,
              ),

              const SizedBox(height: AppSpacing.xl),

              // SEND OTP BUTTON
              _isLoading
                  ? const SizedBox(
                      height: 50,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  : PrimaryGradientButton(
                      text: 'Send OTP',
                      onPressed: _sendOtp,
                    ),

              const SizedBox(height: AppSpacing.xl),

              // PRIVACY / SECURITY MESSAGE
              const Text(
                'By continuing, you agree to use CareCompanion '
                'for health awareness and support.',
                textAlign: TextAlign.center,
                style: AppTextStyles.body,
              ),

              const SizedBox(height: AppSpacing.sm),

              const Text(
                'Your information is handled securely.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              // DEVELOPMENT DEMO LOGIN
              OutlinedButton(
                onPressed: _isLoading ? null : _skipLoginForDemo,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.sm,
                  ),
                  side: const BorderSide(
                    color: AppColors.border,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.primary,
                          ),
                        ),
                      )
                    : const Text(
                        'Skip Login (Demo)',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),

              const SizedBox(height: AppSpacing.xs),

              const Text(
                'Demo mode — available during development',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: AppSpacing.md),
            ],
          ),
        ),
      ),
    );
  }
}