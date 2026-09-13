import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../auth/login_screen.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
import '../../widgets/settings/section_header.dart';
import '../../widgets/settings/settings_group.dart';
import '../../widgets/settings/settings_tile.dart';

import 'contact_us_screen.dart';
import 'edit_profile_screen.dart';
import 'health_history_screen.dart';
import 'help_center_screen.dart';
import 'language_screen.dart';
import 'notification_screen.dart';
import 'privacy_policy_screen.dart';
import 'terms_screen.dart';

class SettingsScreen extends StatefulWidget {
  final ValueChanged<int>? onNavigate;

  const SettingsScreen({
    super.key,
    this.onNavigate,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const String _languageKey = 'selected_language';

  String _selectedLanguage = 'English (US)';

  @override
  void initState() {
    super.initState();
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();

    if (!mounted) return;

    setState(() {
      _selectedLanguage =
          prefs.getString(_languageKey) ?? 'English (US)';
    });
  }

  Future<void> _openLanguageScreen(BuildContext context) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const LanguageScreen(),
      ),
    );

    await _loadLanguage();
  }

  void _navigate(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => screen,
      ),
    );
  }

  void _goToHotline(BuildContext context) {
    widget.onNavigate?.call(3);

    Navigator.of(context).pop();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(
        title: "Settings",
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Account Settings
            const SectionHeader(
              title: "Account Settings",
            ),

            SettingsGroup(
              children: [
                SettingsTile(
                  icon: Icons.person_outline_rounded,
                  title: "Edit Profile",
                  onTap: () => _navigate(
                    context,
                    const EditProfileScreen(),
                  ),
                ),
                SettingsTile(
                  icon: Icons.language_rounded,
                  title: "Language",
                  trailingText: _selectedLanguage,
                  showDivider: false,
                  onTap: () => _openLanguageScreen(context),
                ),
              ],
            ),

            /// My Health
            const SectionHeader(
              title: "My Health",
            ),

            SettingsGroup(
              children: [
                SettingsTile(
                  icon: Icons.assignment_outlined,
                  title: "Assessment History",
                  onTap: () => _navigate(
                    context,
                    const HealthHistoryScreen(
                      type: HealthHistoryType.assessments,
                    ),
                  ),
                ),
                SettingsTile(
                  icon: Icons.mood_outlined,
                  title: "Mood History",
                  onTap: () => _navigate(
                    context,
                    const HealthHistoryScreen(
                      type: HealthHistoryType.mood,
                    ),
                  ),
                ),
                SettingsTile(
                  icon: Icons.medical_information_outlined,
                  title: "Symptom History",
                  onTap: () => _navigate(
                    context,
                    const HealthHistoryScreen(
                      type: HealthHistoryType.symptoms,
                    ),
                  ),
                ),
                SettingsTile(
                  icon: Icons.water_drop_outlined,
                  title: "Water Intake",
                  onTap: () => _navigate(
                    context,
                    const HealthHistoryScreen(
                      type: HealthHistoryType.water,
                    ),
                  ),
                ),
                SettingsTile(
                  icon: Icons.medication_outlined,
                  title: "Medication History",
                  onTap: () => _navigate(
                    context,
                    const HealthHistoryScreen(
                      type: HealthHistoryType.medications,
                    ),
                  ),
                ),
                SettingsTile(
                  icon: Icons.self_improvement_outlined,
                  title: "Wellbeing History",
                  showDivider: false,
                  onTap: () => _navigate(
                    context,
                    const HealthHistoryScreen(
                      type: HealthHistoryType.wellbeing,
                    ),
                  ),
                ),
              ],
            ),

            /// App Preferences
            const SectionHeader(
              title: "App Preferences",
            ),

            SettingsGroup(
              children: [
                SettingsTile(
                  icon: Icons.notifications_none_rounded,
                  title: "Notification Preferences",
                  showDivider: false,
                  onTap: () => _navigate(
                    context,
                    const NotificationScreen(),
                  ),
                ),
              ],
            ),

            /// Privacy
            const SectionHeader(
              title: "Privacy & Security",
            ),

            SettingsGroup(
              children: [
                SettingsTile(
                  icon: Icons.privacy_tip_outlined,
                  title: "Privacy Policy",
                  trailingIcon: Icons.open_in_new_rounded,
                  onTap: () => _navigate(
                    context,
                    const PrivacyPolicyScreen(),
                  ),
                ),
                SettingsTile(
                  icon: Icons.description_outlined,
                  title: "Terms of Service",
                  trailingIcon: Icons.open_in_new_rounded,
                  showDivider: false,
                  onTap: () => _navigate(
                    context,
                    const TermsScreen(),
                  ),
                ),
              ],
            ),

            /// Support
            const SectionHeader(
              title: "Support",
            ),

            SettingsGroup(
              children: [
                SettingsTile(
                  icon: Icons.help_outline_rounded,
                  title: "Help Center",
                  onTap: () => _navigate(
                    context,
                    const HelpCenterScreen(),
                  ),
                ),
                SettingsTile(
                  icon: Icons.call_outlined,
                  title: "Contact Us",
                  showDivider: false,
                  onTap: () => _navigate(
                    context,
                    ContactUsScreen(
                      onGoToHotline: () =>
                          _goToHotline(context),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.xxl),

            /// Logout
            PrimaryGradientButton(
              text: "Logout",
              icon: Icons.logout_rounded,
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Confirm Logout'),
                    content: const Text(
                      'Are you sure you want to log out?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            Navigator.pop(ctx, false),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () =>
                            Navigator.pop(ctx, true),
                        child: const Text(
                          'Logout',
                          style: TextStyle(
                            color: Colors.redAccent,
                          ),
                        ),
                      ),
                    ],
                  ),
                );

                if (confirm == true) {
                  await Supabase.instance.client.auth.signOut();

                  if (context.mounted) {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (_) => const LoginScreen(),
                      ),
                      (route) => false,
                    );
                  }
                }
              },
            ),

            const SizedBox(height: AppSpacing.lg),

            const Center(
              child: Text(
                "Version 1.0.0",
                style: TextStyle(
                  color: AppColors.textSecondary,
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }
}