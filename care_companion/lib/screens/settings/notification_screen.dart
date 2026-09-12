import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../services/firestore_service.dart';
import '../../widgets/app_bar/custom_app_bar.dart';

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
      _mentalWellbeingReminders =
          prefs.getBool(_mentalKey) ?? false;
      _screeningReminders =
          prefs.getBool(_screeningKey) ?? false;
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
              'Could not save notification preferences: $e',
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
              'Could not save notification preference: $e',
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
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(
        title: 'Notification Preferences',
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
                  const Text(
                    'Stay Updated',
                    style: AppTextStyles.sectionTitle,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Choose whether you would like to receive '
                    'notifications from CareCompanion and select '
                    'the types that are useful to you.',
                    style: AppTextStyles.body,
                  ),
                  const SizedBox(height: 24),

                  _buildNotificationGroup(
                    children: [
                      _buildSwitchTile(
                        icon: Icons.notifications_active_outlined,
                        title: 'CareCompanion Notifications',
                        subtitle:
                            'Allow CareCompanion to send you reminders '
                            'and wellbeing updates.',
                        value: _notificationsEnabled,
                        onChanged: _setNotificationsEnabled,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Choose What You Receive',
                        style: AppTextStyles.cardTitle,
                      ),
                      if (!_notificationsEnabled)
                        const Text(
                          'Disabled',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  _buildNotificationGroup(
                    children: [
                      _buildSwitchTile(
                        icon: Icons.favorite_border_rounded,
                        title: 'Breast Health Reminders',
                        subtitle:
                            'Gentle reminders related to breast health '
                            'awareness and care.',
                        value: _breastHealthReminders,
                        onChanged: _notificationsEnabled
                            ? (value) => _setCategory(
                                  _breastKey,
                                  value,
                                  (v) =>
                                      _breastHealthReminders = v,
                                )
                            : null,
                      ),

                      _buildDivider(),

                      _buildSwitchTile(
                        icon: Icons.self_improvement_rounded,
                        title: 'Mental Wellbeing',
                        subtitle:
                            'Gentle wellbeing, breathing and self-care '
                            'reminders.',
                        value: _mentalWellbeingReminders,
                        onChanged: _notificationsEnabled
                            ? (value) => _setCategory(
                                  _mentalKey,
                                  value,
                                  (v) =>
                                      _mentalWellbeingReminders = v,
                                )
                            : null,
                      ),

                      _buildDivider(),

                      _buildSwitchTile(
                        icon: Icons.calendar_month_outlined,
                        title: 'Screening Reminders',
                        subtitle:
                            'Reminders to keep up with appropriate '
                            'breast health screening.',
                        value: _screeningReminders,
                        onChanged: _notificationsEnabled
                            ? (value) => _setCategory(
                                  _screeningKey,
                                  value,
                                  (v) =>
                                      _screeningReminders = v,
                                )
                            : null,
                      ),

                      _buildDivider(),

                      _buildSwitchTile(
                        icon: Icons.mood_outlined,
                        title: 'Daily Mood Check-in',
                        subtitle:
                            'A gentle reminder to check in with '
                            'how you are feeling.',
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
                        title: 'Self-Care Reminders',
                        subtitle:
                            'Occasional reminders to pause, breathe '
                            'and take care of yourself.',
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

                  const SizedBox(height: 24),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF0F2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFFF4B6C2),
                      ),
                    ),
                    child: const Row(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline_rounded,
                          color: AppColors.primary,
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'You are always in control of your '
                            'notification preferences. You can turn '
                            'notifications off or change individual '
                            'categories at any time. Your device '
                            'settings may also affect notification '
                            'delivery.',
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  if (_isSavingToSupabase)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.only(bottom: 16),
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

                  const SizedBox(height: 24),
                ],
              ),
            ),
    );
  }

  Widget _buildNotificationGroup({
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.border,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: children,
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
                color: const Color(0xFFFDF1F4),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: 22,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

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