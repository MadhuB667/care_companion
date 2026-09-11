import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() =>
      _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool _allNotifications = true;
  bool _breastHealthReminders = true;
  bool _mentalWellbeingReminders = true;
  bool _screeningReminders = true;

  bool _isLoading = true;

  static const String _allKey = 'notifications_all';
  static const String _breastKey = 'notifications_breast_health';
  static const String _mentalKey = 'notifications_mental_wellbeing';
  static const String _screeningKey = 'notifications_screening';

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();

    if (!mounted) return;

    setState(() {
      _allNotifications =
          prefs.getBool(_allKey) ?? true;
      _breastHealthReminders =
          prefs.getBool(_breastKey) ?? true;
      _mentalWellbeingReminders =
          prefs.getBool(_mentalKey) ?? true;
      _screeningReminders =
          prefs.getBool(_screeningKey) ?? true;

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

  Future<void> _setAllNotifications(bool value) async {
    setState(() {
      _allNotifications = value;
      _breastHealthReminders = value;
      _mentalWellbeingReminders = value;
      _screeningReminders = value;
    });

    await Future.wait([
      _savePreference(_allKey, value),
      _savePreference(_breastKey, value),
      _savePreference(_mentalKey, value),
      _savePreference(_screeningKey, value),
    ]);
  }

  Future<void> _setBreastHealth(bool value) async {
    setState(() {
      _breastHealthReminders = value;

      if (!value) {
        _allNotifications = false;
      }
    });

    await _savePreference(_breastKey, value);

    if (!value) {
      await _savePreference(_allKey, false);
    }
  }

  Future<void> _setMentalWellbeing(bool value) async {
    setState(() {
      _mentalWellbeingReminders = value;

      if (!value) {
        _allNotifications = false;
      }
    });

    await _savePreference(_mentalKey, value);

    if (!value) {
      await _savePreference(_allKey, false);
    }
  }

  Future<void> _setScreening(bool value) async {
    setState(() {
      _screeningReminders = value;

      if (!value) {
        _allNotifications = false;
      }
    });

    await _savePreference(_screeningKey, value);

    if (!value) {
      await _savePreference(_allKey, false);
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
              padding: const EdgeInsets.all(
                AppSpacing.lg,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Stay Updated',
                    style: AppTextStyles.sectionTitle,
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Choose the reminders and wellbeing updates you would like to receive from CareCompanion.',
                    style: AppTextStyles.body,
                  ),

                  const SizedBox(height: 24),

                  _buildNotificationGroup(
                    children: [
                      _buildSwitchTile(
                        icon: Icons.notifications_active_outlined,
                        title: 'All Notifications',
                        subtitle:
                            'Turn all CareCompanion notifications on or off.',
                        value: _allNotifications,
                        onChanged: _setAllNotifications,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'Reminder Categories',
                    style: AppTextStyles.cardTitle,
                  ),

                  const SizedBox(height: 12),

                  _buildNotificationGroup(
                    children: [
                      _buildSwitchTile(
                        icon: Icons.favorite_border_rounded,
                        title: 'Breast Health Reminders',
                        subtitle:
                            'Receive reminders related to breast health awareness and care.',
                        value: _breastHealthReminders &&
                            _allNotifications,
                        onChanged: _allNotifications
                            ? _setBreastHealth
                            : null,
                      ),

                      _buildDivider(),

                      _buildSwitchTile(
                        icon: Icons.self_improvement_rounded,
                        title: 'Mental Wellbeing',
                        subtitle:
                            'Receive gentle wellbeing and self-care reminders.',
                        value: _mentalWellbeingReminders &&
                            _allNotifications,
                        onChanged: _allNotifications
                            ? _setMentalWellbeing
                            : null,
                      ),

                      _buildDivider(),

                      _buildSwitchTile(
                        icon: Icons.calendar_month_outlined,
                        title: 'Screening Reminders',
                        subtitle:
                            'Receive reminders about keeping up with appropriate screening.',
                        value: _screeningReminders &&
                            _allNotifications,
                        onChanged: _allNotifications
                            ? _setScreening
                            : null,
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(
                      AppSpacing.lg,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF0F2),
                      borderRadius:
                          BorderRadius.circular(20),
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
                            'You can change these preferences at any time. Notification delivery also depends on your device notification settings.',
                            style: TextStyle(
                              fontSize: 13,
                              color:
                                  AppColors.textSecondary,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),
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
    return Padding(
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
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      color: AppColors.border,
      indent: 16,
      endIndent: 16,
    );
  }
}