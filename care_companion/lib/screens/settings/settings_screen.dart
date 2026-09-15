import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import 'package:care_companion/core/localization/app_localizations.dart';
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
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: l10n.settingsTitle,
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Account Settings
            SectionHeader(
              title: l10n.accountSettingsSection,
            ),

            SettingsGroup(
              children: [
                SettingsTile(
                  icon: Icons.person_outline_rounded,
                  title: l10n.editProfileTitle,
                  onTap: () => _navigate(
                    context,
                    const EditProfileScreen(),
                  ),
                ),
                SettingsTile(
                  icon: Icons.language_rounded,
                  title: l10n.languageTitle,
                  trailingText: _selectedLanguage,
                  showDivider: false,
                  onTap: () => _openLanguageScreen(context),
                ),
              ],
            ),

            /// My Health
            SectionHeader(
              title: l10n.myHealthSection,
            ),

            SettingsGroup(
              children: [
                SettingsTile(
                  icon: Icons.assignment_outlined,
                  title: l10n.assessmentHistoryTitle,
                  onTap: () => _navigate(
                    context,
                    const HealthHistoryScreen(
                      type: HealthHistoryType.assessments,
                    ),
                  ),
                ),
                SettingsTile(
                  icon: Icons.mood_outlined,
                  title: l10n.moodHistoryTitle,
                  onTap: () => _navigate(
                    context,
                    const HealthHistoryScreen(
                      type: HealthHistoryType.mood,
                    ),
                  ),
                ),
                SettingsTile(
                  icon: Icons.medical_information_outlined,
                  title: l10n.symptomHistoryTitle,
                  onTap: () => _navigate(
                    context,
                    const HealthHistoryScreen(
                      type: HealthHistoryType.symptoms,
                    ),
                  ),
                ),
                SettingsTile(
                  icon: Icons.water_drop_outlined,
                  title: l10n.waterIntakeTitle,
                  onTap: () => _navigate(
                    context,
                    const HealthHistoryScreen(
                      type: HealthHistoryType.water,
                    ),
                  ),
                ),
                SettingsTile(
                  icon: Icons.medication_outlined,
                  title: l10n.medicationHistoryTitle,
                  onTap: () => _navigate(
                    context,
                    const HealthHistoryScreen(
                      type: HealthHistoryType.medications,
                    ),
                  ),
                ),
                SettingsTile(
                  icon: Icons.self_improvement_outlined,
                  title: l10n.wellbeingHistoryTitle,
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
            SectionHeader(
              title: l10n.appPreferencesSection,
            ),

            SettingsGroup(
              children: [
                SettingsTile(
                  icon: Icons.notifications_none_rounded,
                  title: l10n.notificationPreferencesTitle,
                  showDivider: false,
                  onTap: () => _navigate(
                    context,
                    const NotificationScreen(),
                  ),
                ),
              ],
            ),

            /// Privacy
            SectionHeader(
              title: l10n.privacyAndSecuritySection,
            ),

            SettingsGroup(
              children: [
                SettingsTile(
                  icon: Icons.privacy_tip_outlined,
                  title: l10n.privacyPolicyTitle,
                  trailingIcon: Icons.open_in_new_rounded,
                  onTap: () => _navigate(
                    context,
                    const PrivacyPolicyScreen(),
                  ),
                ),
                SettingsTile(
                  icon: Icons.description_outlined,
                  title: l10n.termsOfServiceTitle,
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
            SectionHeader(
              title: l10n.supportSection,
            ),

            SettingsGroup(
              children: [
                SettingsTile(
                  icon: Icons.help_outline_rounded,
                  title: l10n.helpCenterTitle,
                  onTap: () => _navigate(
                    context,
                    const HelpCenterScreen(),
                  ),
                ),
                SettingsTile(
                  icon: Icons.call_outlined,
                  title: l10n.contactUsTitle,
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
              text: l10n.logoutTitle,
              icon: Icons.logout_rounded,
              onPressed: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(l10n.confirmLogoutTitle),
                    content: Text(l10n.confirmLogoutMessage),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            Navigator.pop(ctx, false),
                        child: Text(l10n.cancelButton),
                      ),
                      TextButton(
                        onPressed: () =>
                            Navigator.pop(ctx, true),
                        child: Text(
                          l10n.logoutTitle,
                          style: const TextStyle(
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

            Center(
              child: Text(
                l10n.appVersionLabel('1.0.0'),
                style: const TextStyle(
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