import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import 'package:care_companion/core/localization/app_localizations.dart';
import '../../services/firestore_service.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/cards/support_card.dart';
import '../../widgets/settings/settings_group.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool _notificationsEnabled = false;
  bool _breastHealthReminders = false;
  bool _mentalWellbeingReminders = false;
  bool _screeningReminders = false;
  bool _moodCheckIns = false;
  bool _selfCareReminders = false;
  bool _isLoading = true;
  bool _isSavingToSupabase = false;

  static const String _allKey = 'notifications_all';
  static const String _breastKey = 'notifications_breast_health';
  static const String _mentalKey = 'notifications_mental_wellbeing';
  static const String _screeningKey = 'notifications_screening';
  static const String _moodKey = 'notifications_mood_checkins';
  static const String _selfCareKey = 'notifications_self_care';

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();

    if (!mounted) return;

    setState(() {
      _notificationsEnabled = prefs.getBool(_allKey) ?? false;
      _breastHealthReminders = prefs.getBool(_breastKey) ?? false;
      _mentalWellbeingReminders = prefs.getBool(_mentalKey) ?? false;
      _screeningReminders = prefs.getBool(_screeningKey) ?? false;
      _moodCheckIns = prefs.getBool(_moodKey) ?? false;
      _selfCareReminders = prefs.getBool(_selfCareKey) ?? false;
      _isLoading = false;
    });
  }

  Future<void> _savePreference(
    String key,
    bool value,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }

  Map<String, bool> _getNotificationPreferences() {
    return {
      'breast_health': _breastHealthReminders,
      'mental_wellbeing': _mentalWellbeingReminders,
      'screening': _screeningReminders,
      'mood_checkins': _moodCheckIns,
      'self_care': _selfCareReminders,
    };
  }

  Future<void> _saveToSupabase() async {
    final uid = Supabase.instance.client.auth.currentUser?.id;

    if (uid == null) return;

    await FirestoreService().saveUserPreferences(
      uid: uid,
      notificationsEnabled: _notificationsEnabled,
      notificationPreferences: _getNotificationPreferences(),
    );
  }

  Future<void> _setNotificationsEnabled(bool value) async {
    setState(() {
      _notificationsEnabled = value;

      if (!value) {
        _breastHealthReminders = false;
        _mentalWellbeingReminders = false;
        _screeningReminders = false;
        _moodCheckIns = false;
        _selfCareReminders = false;
      }
    });

    setState(() {
      _isSavingToSupabase = true;
    });

    try {
      await _savePreference(_allKey, value);

      if (!value) {
        await Future.wait([
          _savePreference(_breastKey, false),
          _savePreference(_mentalKey, false),
          _savePreference(_screeningKey, false),
          _savePreference(_moodKey, false),
          _savePreference(_selfCareKey, false),
        ]);
      }

      await _saveToSupabase();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${AppLocalizations.of(context).couldNotSaveNotificationPreferences}: $e',
            ),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSavingToSupabase = false;
        });
      }
    }
  }

  Future<void> _setCategory(
    String key,
    bool value,
    void Function(bool) updateState,
  ) async {
    if (!_notificationsEnabled) return;

    setState(() {
      updateState(value);
      _isSavingToSupabase = true;
    });

    try {
      await _savePreference(key, value);
      await _saveToSupabase();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${AppLocalizations.of(context).couldNotSaveNotificationPreference}: $e',
            ),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSavingToSupabase = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: l10n.notificationPreferencesTitle,
        showBackButton: true,
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.stayUpdatedTitle,
                    style: AppTextStyles.sectionTitle,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    l10n.stayUpdatedDesc,
                    style: AppTextStyles.body,
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  SettingsGroup(
                    children: [
                      _buildSwitchTile(
                        icon: Icons.notifications_active_outlined,
                        title: l10n.careCompanionNotifications,
                        subtitle: l10n.careCompanionNotificationsDesc,
                        value: _notificationsEnabled,
                        onChanged: _setNotificationsEnabled,
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.chooseWhatYouReceive,
                        style: AppTextStyles.cardTitle,
                      ),
                      if (!_notificationsEnabled)
                        Text(
                          l10n.disabledLabel,
                          style: AppTextStyles.body.copyWith(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.sm),

                  SettingsGroup(
                    children: [
                      _buildSwitchTile(
                        icon: Icons.favorite_border_rounded,
                        title: l10n.breastHealthReminders,
                        subtitle: l10n.breastHealthRemindersDesc,
                        value: _breastHealthReminders,
                        onChanged: _notificationsEnabled
                            ? (value) => _setCategory(
                                  _breastKey,
                                  value,
                                  (v) => _breastHealthReminders = v,
                                )
                            : null,
                      ),

                      _buildDivider(),

                      _buildSwitchTile(
                        icon: Icons.self_improvement_rounded,
                        title: l10n.mentalWellbeingTitle,
                        subtitle: l10n.mentalWellbeingRemindersDesc,
                        value: _mentalWellbeingReminders,
                        onChanged: _notificationsEnabled
                            ? (value) => _setCategory(
                                  _mentalKey,
                                  value,
                                  (v) => _mentalWellbeingReminders = v,
                                )
                            : null,
                      ),

                      _buildDivider(),

                      _buildSwitchTile(
                        icon: Icons.calendar_month_outlined,
                        title: l10n.screeningReminders,
                        subtitle: l10n.screeningRemindersDesc,
                        value: _screeningReminders,
                        onChanged: _notificationsEnabled
                            ? (value) => _setCategory(
                                  _screeningKey,
                                  value,
                                  (v) => _screeningReminders = v,
                                )
                            : null,
                      ),

                      _buildDivider(),

                      _buildSwitchTile(
                        icon: Icons.mood_outlined,
                        title: l10n.dailyMoodCheckIn,
                        subtitle: l10n.dailyMoodCheckInDesc,
                        value: _moodCheckIns,
                        onChanged: _notificationsEnabled
                            ? (value) => _setCategory(
                                  _moodKey,
                                  value,
                                  (v) => _moodCheckIns = v,
                                )
                            : null,
                      ),

                      _buildDivider(),

                      _buildSwitchTile(
                        icon: Icons.spa_outlined,
                        title: l10n.selfCareRemindersTitle,
                        subtitle: l10n.selfCareRemindersDesc,
                        value: _selfCareReminders,
                        onChanged: _notificationsEnabled
                            ? (value) => _setCategory(
                                  _selfCareKey,
                                  value,
                                  (v) => _selfCareReminders = v,
                                )
                            : null,
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  SupportCard(
                    icon: Icons.info_outline_rounded,
                    iconColor: AppColors.primary,
                    title: l10n.notificationControlHeader,
                    description: l10n.notificationControlDescDetail,
                  ),

                  const SizedBox(height: AppSpacing.xl),

                  if (_isSavingToSupabase)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.only(bottom: AppSpacing.md),
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),

                  const SizedBox(height: AppSpacing.xl),
                ],
              ),
            ),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool>? onChanged,
  }) {
    final enabled = onChanged != null;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 150),
      opacity: enabled ? 1 : 0.5,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: 22,
              ),
            ),

            const SizedBox(width: AppSpacing.sm),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    subtitle,
                    style: AppTextStyles.body,
                  ),
                ],
              ),
            ),

            const SizedBox(width: AppSpacing.xs),

            Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      color: AppColors.border,
      indent: 16,
      endIndent: 16,
    );
  }
}