import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../settings/settings_screen.dart';
import 'medication_manager_screen.dart';

class TreatmentSupportScreen extends StatefulWidget {
  final ValueChanged<int>? onNavigate;

  const TreatmentSupportScreen({
    super.key,
    this.onNavigate,
  });

  @override
  State<TreatmentSupportScreen> createState() =>
      _TreatmentSupportScreenState();
}

class _TreatmentSupportScreenState
    extends State<TreatmentSupportScreen> {
  static const String _dailyMoodKey =
      'treatment_daily_mood';

  static const String _dailyMoodDateKey =
      'treatment_daily_mood_date';

  static const String _moodHistoryKey =
      'treatment_mood_history';

  static const String _waterHistoryKey =
      'treatment_water_history';

  static const String _sideEffectHistoryKey =
      'treatment_side_effect_history';

  String? _selectedMood;
  int _waterCount = 0;

  final Set<String> _selectedSideEffects = {};

  final List<_MoodOption> _moods = const [
    _MoodOption(
      name: 'Low',
      icon: Icons.sentiment_dissatisfied_outlined,
    ),
    _MoodOption(
      name: 'Okay',
      icon: Icons.sentiment_neutral_outlined,
    ),
    _MoodOption(
      name: 'Good',
      icon: Icons.sentiment_satisfied_outlined,
    ),
    _MoodOption(
      name: 'Great',
      icon: Icons.sentiment_very_satisfied_outlined,
    ),
    _MoodOption(
      name: 'Tired',
      icon: Icons.bedtime_outlined,
    ),
  ];

  final List<_SideEffectOption> _sideEffects = const [
    _SideEffectOption(
      name: 'Fatigue',
      description:
          'Feeling unusually tired or lacking energy.',
    ),
    _SideEffectOption(
      name: 'Nausea',
      description:
          'Feeling sick or having an urge to vomit.',
    ),
    _SideEffectOption(
      name: 'Mouth changes',
      description:
          'Soreness or other changes in the mouth.',
    ),
    _SideEffectOption(
      name: 'Hair changes',
      description:
          'Hair loss or changes in hair growth.',
    ),
    _SideEffectOption(
      name: 'Skin changes',
      description:
          'Changes in skin or nails during treatment.',
    ),
    _SideEffectOption(
      name: 'Other',
      description:
          'Another symptom you want to discuss.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadTodayData();
  }

  String _todayKey() {
    final now = DateTime.now();

    return '${now.year.toString().padLeft(4, '0')}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';
  }

  Future<void> _loadTodayData() async {
    final preferences =
        await SharedPreferences.getInstance();

    final today = _todayKey();

    final savedMoodDate =
        preferences.getString(
      _dailyMoodDateKey,
    );

    final savedMood =
        preferences.getString(
      _dailyMoodKey,
    );

    final waterHistory =
        preferences.getStringList(
          _waterHistoryKey,
        ) ??
        [];

    final todayWaterCount =
        waterHistory.where(
      (entry) => entry.startsWith('$today|'),
    ).length;

    final sideEffectHistory =
        preferences.getStringList(
          _sideEffectHistoryKey,
        ) ??
        [];

    final todaySideEffects = <String>{};

    for (final entry in sideEffectHistory) {
      if (!entry.startsWith('$today|')) {
        continue;
      }

      final parts = entry.split('|');

      if (parts.length >= 2) {
        todaySideEffects.add(parts[1]);
      }
    }

    if (!mounted) return;

    setState(() {
      _selectedMood =
          savedMoodDate == today ? savedMood : null;

      _waterCount = todayWaterCount;

      _selectedSideEffects
        ..clear()
        ..addAll(todaySideEffects);
    });
  }

  Future<void> _saveMood(String mood) async {
    final preferences =
        await SharedPreferences.getInstance();

    final now = DateTime.now();

    final history =
        preferences.getStringList(
          _moodHistoryKey,
        ) ??
        [];

    history.add(
      [
        now.toIso8601String(),
        mood,
      ].join('|'),
    );

    await preferences.setStringList(
      _moodHistoryKey,
      history,
    );

    await preferences.setString(
      _dailyMoodKey,
      mood,
    );

    await preferences.setString(
      _dailyMoodDateKey,
      _todayKey(),
    );

    if (!mounted) return;

    setState(() {
      _selectedMood = mood;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Today’s wellbeing check-in was saved.',
        ),
      ),
    );
  }

  Future<void> _addWaterEntry() async {
    final preferences =
        await SharedPreferences.getInstance();

    final history =
        preferences.getStringList(
          _waterHistoryKey,
        ) ??
        [];

    history.add(
      [
        _todayKey(),
        DateTime.now().toIso8601String(),
      ].join('|'),
    );

    await preferences.setStringList(
      _waterHistoryKey,
      history,
    );

    if (!mounted) return;

    setState(() {
      _waterCount++;
    });
  }

  Future<void> _removeLatestWaterEntry() async {
    final preferences =
        await SharedPreferences.getInstance();

    final history =
        preferences.getStringList(
          _waterHistoryKey,
        ) ??
        [];

    final today = _todayKey();

    for (
      int index = history.length - 1;
      index >= 0;
      index--
    ) {
      if (history[index].startsWith('$today|')) {
        history.removeAt(index);
        break;
      }
    }

    await preferences.setStringList(
      _waterHistoryKey,
      history,
    );

    if (!mounted) return;

    setState(() {
      if (_waterCount > 0) {
        _waterCount--;
      }
    });
  }

  Future<void> _toggleSideEffect(
    String effect,
  ) async {
    final preferences =
        await SharedPreferences.getInstance();

    final history =
        preferences.getStringList(
          _sideEffectHistoryKey,
        ) ??
        [];

    final today = _todayKey();

    if (_selectedSideEffects.contains(effect)) {
      history.removeWhere(
        (entry) {
          final parts = entry.split('|');

          return parts.length >= 2 &&
              parts[0] == today &&
              parts[1] == effect;
        },
      );

      setState(() {
        _selectedSideEffects.remove(effect);
      });
    } else {
      history.add(
        [
          today,
          effect,
          DateTime.now().toIso8601String(),
        ].join('|'),
      );

      setState(() {
        _selectedSideEffects.add(effect);
      });
    }

    await preferences.setStringList(
      _sideEffectHistoryKey,
      history,
    );
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);

    try {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to open the trusted information page.',
          ),
        ),
      );
    }
  }

  void _openMedicationManager() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const MedicationManagerScreen(),
      ),
    );
  }

  void _showSideEffectNotice() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'About side effects',
          ),
          content: const Text(
            'Side effects can vary depending on the treatment '
            'and the person. Record what you are experiencing '
            'and discuss new, severe, worsening, or persistent '
            'symptoms with your healthcare team.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text(
                'Understood',
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'During Treatment',
        showBackButton: true,
        showProfile: true,
        onProfilePressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SettingsScreen(
                onNavigate: widget.onNavigate,
              ),
            ),
          );
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(
          AppSpacing.screenPadding,
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const _ReminderCard(),

            const SizedBox(
              height: AppSpacing.xl,
            ),

            _SectionHeader(
              title: 'Daily Wellbeing',
              action: 'CHECK IN',
            ),

            const SizedBox(
              height: AppSpacing.sm,
            ),

            _WellbeingCard(
              moods: _moods,
              selectedMood: _selectedMood,
              onMoodSelected: _saveMood,
            ),

            const SizedBox(
              height: AppSpacing.xl,
            ),

            _SectionHeader(
              title: 'Medication',
              action: 'MANAGE',
            ),

            const SizedBox(
              height: AppSpacing.sm,
            ),

            _MedicationCard(
              onManage: _openMedicationManager,
            ),

            const SizedBox(
              height: AppSpacing.xl,
            ),

            _SectionHeader(
              title: 'Nutrition & Hydration',
              action: 'TRACK',
            ),

            const SizedBox(
              height: AppSpacing.sm,
            ),

            _HydrationCard(
              waterCount: _waterCount,
              onAdd: _addWaterEntry,
              onRemove: _removeLatestWaterEntry,
            ),

            const SizedBox(
              height: AppSpacing.lg,
            ),

            const _NutritionCard(),

            const SizedBox(
              height: AppSpacing.xl,
            ),

            _SectionHeader(
              title: 'Daily Care',
              action: 'GUIDANCE',
            ),

            const SizedBox(
              height: AppSpacing.sm,
            ),

            const _CareCard(
              icon: Icons.check_circle_outline,
              title: 'Do',
              points: [
                'Follow the care plan provided by your healthcare team.',
                'Keep appointments and record questions for your next visit.',
                'Tell your care team about new or concerning symptoms.',
              ],
            ),

            const SizedBox(
              height: AppSpacing.md,
            ),

            const _CareCard(
              icon: Icons.cancel_outlined,
              title: 'Avoid',
              points: [
                'Do not stop or change prescribed treatment on your own.',
                'Do not start supplements or special diets without discussing them with your care team.',
                'Do not ignore severe, worsening, or persistent symptoms.',
              ],
            ),

            const SizedBox(
              height: AppSpacing.xl,
            ),

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Side Effects',
                  style: AppTextStyles.sectionTitle,
                ),
                TextButton(
                  onPressed:
                      _showSideEffectNotice,
                  child: const Text('ABOUT'),
                ),
              ],
            ),

            const SizedBox(
              height: AppSpacing.sm,
            ),

            _SideEffectsCard(
              effects: _sideEffects,
              selectedEffects:
                  _selectedSideEffects,
              onToggle: _toggleSideEffect,
            ),

            const SizedBox(
              height: AppSpacing.xl,
            ),

            const _CaregiverCard(),

            const SizedBox(
              height: AppSpacing.xl,
            ),

            Text(
              'Trusted Information',
              style: AppTextStyles.sectionTitle,
            ),

            const SizedBox(
              height: AppSpacing.sm,
            ),

            _ResourceLink(
              title: 'Breast Cancer Treatment',
              subtitle:
                  'National Cancer Institute',
              onTap: () {
                _openUrl(
                  'https://www.cancer.gov/types/breast/treatment',
                );
              },
            ),

            _ResourceLink(
              title:
                  'Cancer Treatment Side Effects',
              subtitle:
                  'National Cancer Institute',
              onTap: () {
                _openUrl(
                  'https://www.cancer.gov/about-cancer/treatment/side-effects',
                );
              },
            ),

            _ResourceLink(
              title:
                  'Nutrition During Cancer Treatment',
              subtitle:
                  'National Cancer Institute',
              onTap: () {
                _openUrl(
                  'https://www.cancer.gov/about-cancer/treatment/side-effects/nutrition',
                );
              },
            ),

            const SizedBox(
              height: AppSpacing.xl,
            ),

            const _SafetyCard(),

            const SizedBox(
              height: AppSpacing.xl,
            ),

            Center(
              child: Text(
                'This platform does not provide medical diagnosis.',
                textAlign: TextAlign.center,
                style: AppTextStyles.body,
              ),
            ),

            const SizedBox(
              height: AppSpacing.lg,
            ),
          ],
        ),
      ),
    );
  }
}

class _MoodOption {
  final String name;
  final IconData icon;

  const _MoodOption({
    required this.name,
    required this.icon,
  });
}

class _SideEffectOption {
  final String name;
  final String description;

  const _SideEffectOption({
    required this.name,
    required this.description,
  });
}

class _ReminderCard extends StatelessWidget {
  const _ReminderCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withValues(
            alpha: 0.2,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.favorite_border,
            color: AppColors.primary,
          ),
          const SizedBox(
            width: AppSpacing.sm,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Gentle Reminder',
                  style: AppTextStyles.cardTitle,
                ),
                const SizedBox(
                  height: AppSpacing.xs,
                ),
                Text(
                  'Treatment journeys can be difficult. Be kind to '
                  'yourself and keep your care team informed about '
                  'changes or concerns.',
                  style: AppTextStyles.body,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String action;

  const _SectionHeader({
    required this.title,
    required this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyles.sectionTitle,
        ),
        Text(
          action,
          style: AppTextStyles.body.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _WellbeingCard extends StatelessWidget {
  final List<_MoodOption> moods;
  final String? selectedMood;
  final ValueChanged<String> onMoodSelected;

  const _WellbeingCard({
    required this.moods,
    required this.selectedMood,
    required this.onMoodSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            'How are you feeling today?',
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(
            height: AppSpacing.md,
          ),
          Wrap(
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: moods.map(
              (mood) {
                final selected =
                    selectedMood == mood.name;

                return GestureDetector(
                  onTap: () {
                    onMoodSelected(
                      mood.name,
                    );
                  },
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal:
                          AppSpacing.sm,
                      vertical:
                          AppSpacing.sm,
                    ),
                    decoration:
                        BoxDecoration(
                      color: selected
                          ? AppColors.primary
                              .withValues(
                              alpha: 0.1,
                            )
                          : AppColors.surface,
                      borderRadius:
                          BorderRadius.circular(
                        14,
                      ),
                      border: Border.all(
                        color: selected
                            ? AppColors.primary
                            : AppColors.border,
                      ),
                    ),
                    child: Row(
                      mainAxisSize:
                          MainAxisSize.min,
                      children: [
                        Icon(
                          mood.icon,
                          color: selected
                              ? AppColors.primary
                              : AppColors.textSecondary,
                        ),
                        const SizedBox(
                          width: AppSpacing.xs,
                        ),
                        Text(
                          mood.name,
                          style:
                              AppTextStyles.body.copyWith(
                            color: selected
                                ? AppColors.primary
                                : AppColors.textSecondary,
                            fontWeight: selected
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ).toList(),
          ),
          if (selectedMood != null) ...[
            const SizedBox(
              height: AppSpacing.md,
            ),
            Text(
              'Today: $selectedMood',
              style:
                  AppTextStyles.body.copyWith(
                color: AppColors.primary,
                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MedicationCard extends StatelessWidget {
  final VoidCallback onManage;

  const _MedicationCard({
    required this.onManage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.medication_outlined,
                color: AppColors.primary,
              ),
              const SizedBox(
                width: AppSpacing.sm,
              ),
              Expanded(
                child: Text(
                  'Keep your medication schedule in one place.',
                  style: AppTextStyles.body,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: AppSpacing.md,
          ),
          Text(
            'Add medicines prescribed by your healthcare team, '
            'including the dose, unit, time, and optional notes.',
            style: AppTextStyles.body,
          ),
          const SizedBox(
            height: AppSpacing.md,
          ),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onManage,
              icon: const Icon(
                Icons.add,
              ),
              label: const Text(
                'Manage My Medicines',
              ),
            ),
          ),
          const SizedBox(
            height: AppSpacing.xs,
          ),
          Text(
            'CareCompanion does not prescribe or recommend medication.',
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }
}

class _HydrationCard extends StatelessWidget {
  final int waterCount;
  final VoidCallback onAdd;
  final VoidCallback onRemove;

  const _HydrationCard({
    required this.waterCount,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            'Hydration check',
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(
            height: AppSpacing.xs,
          ),
          Text(
            'Record drinks for your own tracking. Your fluid needs '
            'may vary, especially if your healthcare team has given '
            'you fluid restrictions.',
            style: AppTextStyles.body,
          ),
          const SizedBox(
            height: AppSpacing.md,
          ),
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: List.generate(
                    waterCount,
                    (index) => const Icon(
                      Icons.water_drop,
                      color: AppColors.secondary,
                    ),
                  ),
                ),
              ),
              IconButton(
                onPressed: waterCount > 0
                    ? onRemove
                    : null,
                icon: const Icon(
                  Icons.remove_circle_outline,
                ),
              ),
              IconButton(
                onPressed: onAdd,
                icon: const Icon(
                  Icons.add_circle_outline,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          Text(
            '$waterCount drink entries today',
            style: AppTextStyles.body.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _NutritionCard extends StatelessWidget {
  const _NutritionCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            'Nutrition support',
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(
            height: AppSpacing.xs,
          ),
          Text(
            'Cancer treatment can affect appetite, taste, weight, '
            'and your ability to eat enough. A registered dietitian '
            'can help create an individualized nutrition plan.',
            style: AppTextStyles.body,
          ),
        ],
      ),
    );
  }
}

class _CareCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<String> points;

  const _CareCard({
    required this.icon,
    required this.title,
    required this.points,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: AppColors.primary,
              ),
              const SizedBox(
                width: AppSpacing.sm,
              ),
              Text(
                title,
                style: AppTextStyles.cardTitle,
              ),
            ],
          ),
          const SizedBox(
            height: AppSpacing.md,
          ),
          ...points.map(
            (point) => Padding(
              padding:
                  const EdgeInsets.only(
                bottom: AppSpacing.xs,
              ),
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    '•',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(
                    width: AppSpacing.sm,
                  ),
                  Expanded(
                    child: Text(
                      point,
                      style:
                          AppTextStyles.body,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SideEffectsCard extends StatelessWidget {
  final List<_SideEffectOption> effects;
  final Set<String> selectedEffects;
  final ValueChanged<String> onToggle;

  const _SideEffectsCard({
    required this.effects,
    required this.selectedEffects,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'What are you experiencing?',
              style: AppTextStyles.cardTitle,
            ),
          ),
          const SizedBox(
            height: AppSpacing.md,
          ),
          ...effects.map(
            (effect) {
              final selected =
                  selectedEffects.contains(
                effect.name,
              );

              return GestureDetector(
                onTap: () {
                  onToggle(
                    effect.name,
                  );
                },
                child: Container(
                  margin:
                      const EdgeInsets.only(
                    bottom: AppSpacing.xs,
                  ),
                  padding:
                      const EdgeInsets.all(
                    AppSpacing.sm,
                  ),
                  decoration:
                      BoxDecoration(
                    color: selected
                        ? AppColors.primary
                            .withValues(
                            alpha: 0.06,
                          )
                        : AppColors.background,
                    borderRadius:
                        BorderRadius.circular(
                      14,
                    ),
                    border: Border.all(
                      color: selected
                          ? AppColors.primary
                          : Colors.transparent,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Icon(
                        selected
                            ? Icons.check_circle
                            : Icons
                                .radio_button_unchecked,
                        color: selected
                            ? AppColors.primary
                            : AppColors.textSecondary,
                      ),
                      const SizedBox(
                        width: AppSpacing.sm,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              effect.name,
                              style:
                                  AppTextStyles.cardTitle,
                            ),
                            const SizedBox(
                              height:
                                  AppSpacing.xs,
                            ),
                            Text(
                              effect.description,
                              style:
                                  AppTextStyles.body,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CaregiverCard extends StatelessWidget {
  const _CaregiverCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(
          alpha: 0.06,
        ),
        borderRadius:
            BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.people_outline,
            color: AppColors.primary,
          ),
          const SizedBox(
            height: AppSpacing.sm,
          ),
          Text(
            "Caregiver's Corner",
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(
            height: AppSpacing.xs,
          ),
          Text(
            'Caregivers may help with appointments, meals, daily '
            'tasks, emotional support, and coordinating care. '
            'Their wellbeing matters too.',
            style: AppTextStyles.body,
          ),
          const SizedBox(
            height: AppSpacing.md,
          ),
          OutlinedButton(
            onPressed: () {
              launchUrl(
                Uri.parse(
                  'https://www.cancer.gov/about-cancer/coping/caregiver-support',
                ),
                mode:
                    LaunchMode.externalApplication,
              );
            },
            child: const Text(
              'Trusted Caregiver Support',
            ),
          ),
        ],
      ),
    );
  }
}

class _ResourceLink extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ResourceLink({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius:
            BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: ListTile(
        onTap: onTap,
        leading: const Icon(
          Icons.open_in_new,
          color: AppColors.primary,
        ),
        title: Text(
          title,
          style: AppTextStyles.cardTitle,
        ),
        subtitle: Text(
          subtitle,
          style: AppTextStyles.body,
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
        ),
      ),
    );
  }
}

class _SafetyCard extends StatelessWidget {
  const _SafetyCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(
          alpha: 0.06,
        ),
        borderRadius:
            BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withValues(
            alpha: 0.12,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.health_and_safety_outlined,
            color: AppColors.primary,
          ),
          const SizedBox(
            width: AppSpacing.sm,
          ),
          Expanded(
            child: Text(
              'CareCompanion is an educational support tool. It does '
              'not prescribe treatment or medication. Do not start, '
              'stop, or change treatment based on information in this '
              'app. Contact your healthcare team about treatment '
              'decisions or concerning symptoms.',
              style: AppTextStyles.body,
            ),
          ),
        ],
      ),
    );
  }
}

BoxDecoration _cardDecoration() {
  return BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(
      color: AppColors.border,
    ),
  );
}