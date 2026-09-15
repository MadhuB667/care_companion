import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../services/firestore_service.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../settings/privacy_policy_screen.dart';
import '../settings/settings_screen.dart';
import 'anxiety_relief_screen.dart';
import 'breathing_screen.dart';
import 'evening_anxiety_screen.dart';
import 'stress_guide_screen.dart';
import 'therapist_screen.dart';

class MentalWellbeingScreen extends StatefulWidget {
  final VoidCallback? onBackToHome;
  final ValueChanged<int>? onNavigate;

  const MentalWellbeingScreen({
    super.key,
    this.onBackToHome,
    this.onNavigate,
  });

  @override
  State<MentalWellbeingScreen> createState() => _MentalWellbeingScreenState();
}

class _MentalWellbeingScreenState extends State<MentalWellbeingScreen> {
  String? selectedMood;
  bool _isSavingMood = false;

  static const String _selectedMoodKey = 'selected_mood';
  static const String _moodDateKey = 'mood_log_date';

  final List<Map<String, dynamic>> moods = const [
    {
      'label': 'Low',
      'icon': Icons.sentiment_dissatisfied_outlined,
    },
    {
      'label': 'Okay',
      'icon': Icons.sentiment_neutral_outlined,
    },
    {
      'label': 'Good',
      'icon': Icons.sentiment_satisfied_outlined,
    },
    {
      'label': 'Great',
      'icon': Icons.sentiment_very_satisfied_outlined,
    },
    {
      'label': 'Tired',
      'icon': Icons.sentiment_dissatisfied_outlined,
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadMood();
  }

  String _todayKey() {
    final now = DateTime.now();

    return '${now.year}-'
        '${now.month.toString().padLeft(2, '0')}-'
        '${now.day.toString().padLeft(2, '0')}';
  }

  Future<void> _loadMood() async {
    final prefs = await SharedPreferences.getInstance();

    final todayKey = _todayKey();
    final savedDate = prefs.getString(_moodDateKey);

    if (!mounted) return;

    if (savedDate == todayKey) {
      setState(() {
        selectedMood = prefs.getString(_selectedMoodKey);
      });
      return;
    }

    // A new calendar day starts with a fresh mood check-in.
    await prefs.remove(_selectedMoodKey);
    await prefs.setString(_moodDateKey, todayKey);

    if (!mounted) return;

    setState(() {
      selectedMood = null;
    });
  }

  Future<void> _saveMood(String mood) async {
    if (_isSavingMood) return;

    setState(() {
      _isSavingMood = true;
    });

    try {
      final todayKey = _todayKey();

      final prefs = await SharedPreferences.getInstance();

      // Local storage only remembers today's selected mood for the UI.
      // The permanent history is saved separately in Supabase.
      await prefs.setString(_selectedMoodKey, mood);
      await prefs.setString(_moodDateKey, todayKey);

      final user = Supabase.instance.client.auth.currentUser;

      if (user == null) {
        throw Exception('No authenticated user found.');
      }

      // Every check-in creates a new timestamped record.
      await FirestoreService().saveMoodCheckIn(
        uid: user.id,
        mood: mood,
      );

      if (!mounted) return;

      setState(() {
        selectedMood = mood;
        _isSavingMood = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mood check-in saved.'),
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isSavingMood = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not save mood check-in: ${e.toString()}',
          ),
          backgroundColor: AppColors.error,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  void _openScreen(Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => screen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Mental Wellbeing',
        showBackButton: true,
        showProfile: true,
        onBackPressed: () {
          widget.onBackToHome?.call();

          if (widget.onBackToHome == null) {
            Navigator.of(context).pop();
          }
        },
        onProfilePressed: () {
          _openScreen(
            SettingsScreen(
              onNavigate: widget.onNavigate,
            ),
          );
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.xxl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hello, Friend',
              style: AppTextStyles.pageTitle.copyWith(
                fontSize: 23,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Take a moment for yourself today.',
              style: AppTextStyles.body,
            ),
            const SizedBox(height: AppSpacing.xl),

            _MoodCard(
              selectedMood: selectedMood,
              moods: moods,
              isSaving: _isSavingMood,
              onSelected: _saveMood,
            ),

            const SizedBox(height: AppSpacing.xl),

            _BreathingCard(
              onPressed: () {
                _openScreen(
                  const BreathingScreen(),
                );
              },
            ),

            const SizedBox(height: AppSpacing.xl),

            Text(
              'Support Topics',
              style: AppTextStyles.sectionTitle,
            ),
            const SizedBox(height: AppSpacing.md),

            Row(
              children: [
                Expanded(
                  child: _TopicCard(
                    icon: Icons.psychology_outlined,
                    iconColor: AppColors.primary,
                    title: 'Anxiety Relief',
                    subtitle: '5 Tools',
                    onTap: () {
                      _openScreen(
                        const AnxietyReliefScreen(),
                      );
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: _TopicCard(
                    icon: Icons.self_improvement_outlined,
                    iconColor: AppColors.secondary,
                    title: 'Stress Guide',
                    subtitle: '3 Exercises',
                    onTap: () {
                      _openScreen(
                        const StressGuideScreen(),
                      );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.xl),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Professional Care',
                  style: AppTextStyles.sectionTitle,
                ),
                TextButton(
                  onPressed: () {
                    _openScreen(
                      const TherapistScreen(),
                    );
                  },
                  child: Text(
                    'See All',
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            _ProfessionalCard(
              onTap: () {
                _openScreen(
                  const TherapistScreen(),
                );
              },
            ),

            const SizedBox(height: AppSpacing.md),

            _ArticleCard(
              onTap: () {
                _openScreen(
                  const EveningAnxietyScreen(),
                );
              },
            ),

            const SizedBox(height: AppSpacing.xl),

            Center(
              child: Text(
                'This platform does not provide medical\ndiagnosis.',
                textAlign: TextAlign.center,
                style: AppTextStyles.body.copyWith(
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.sm),

            Center(
              child: Wrap(
                alignment: WrapAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      _openScreen(
                        const PrivacyPolicyScreen(),
                      );
                    },
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      'Privacy Policy',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.primary,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.sm,
                    ),
                    child: Text(
                      ' â€¢ ',
                      style: AppTextStyles.body,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      widget.onNavigate?.call(3);
                    },
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      'Emergency Help',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.primary,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: () {
                  widget.onNavigate?.call(3);
                },
                icon: const Icon(
                  Icons.local_hospital_outlined,
                ),
                label: Text(
                  'Get Help Now',
                  style: AppTextStyles.button,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.sm,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MoodCard extends StatelessWidget {
  final String? selectedMood;
  final List<Map<String, dynamic>> moods;
  final ValueChanged<String> onSelected;
  final bool isSaving;

  const _MoodCard({
    required this.selectedMood,
    required this.moods,
    required this.onSelected,
    required this.isSaving,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How are you feeling today?',
            style: AppTextStyles.cardTitle,
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: moods.map((mood) {
              final label = mood['label'] as String;
              final icon = mood['icon'] as IconData;
              final selected = selectedMood == label;

              return GestureDetector(
                onTap: isSaving ? null : () => onSelected(label),
                child: Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(
                        milliseconds: 180,
                      ),
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: selected
                            ? AppColors.primary.withValues(
                                alpha: 0.08,
                              )
                            : Colors.transparent,
                        border: Border.all(
                          color: selected
                              ? AppColors.primary
                              : AppColors.border,
                          width: selected ? 1.5 : 1,
                        ),
                      ),
                      child: isSaving && selected
                          ? const Padding(
                              padding: EdgeInsets.all(14),
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : Icon(
                              icon,
                              size: 20,
                              color: selected
                                  ? AppColors.primary
                                  : AppColors.textSecondary,
                            ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      label,
                      style: AppTextStyles.body.copyWith(
                        color: selected
                            ? AppColors.primary
                            : AppColors.textSecondary,
                        fontWeight:
                            selected ? FontWeight.w600 : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          if (selectedMood != null) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              'You selected: $selectedMood',
              style: AppTextStyles.body.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _BreathingCard extends StatelessWidget {
  final VoidCallback onPressed;

  const _BreathingCard({
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.secondary.withValues(
              alpha: 0.20,
            ),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -5,
            bottom: -15,
            child: Icon(
              Icons.waves_rounded,
              size: 75,
              color: Colors.white.withValues(
                alpha: 0.15,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Breathe & Reset',
                style: AppTextStyles.cardTitle.copyWith(
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'A simple 1-minute exercise to calm your mind.',
                style: AppTextStyles.body.copyWith(
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              ElevatedButton(
                onPressed: onPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: AppColors.secondary,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  'Start 1-Min Breathing',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TopicCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _TopicCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(
          minHeight: 126,
        ),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppConstants.cardRadius),
          border: Border.all(
            color: AppColors.border,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: iconColor.withValues(
                  alpha: 0.15,
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 19,
                color: iconColor,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              title,
              style: AppTextStyles.cardTitle,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              subtitle,
              style: AppTextStyles.body,
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfessionalCard extends StatelessWidget {
  final VoidCallback onTap;

  const _ProfessionalCard({
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppConstants.cardRadius),
          border: Border.all(
            color: AppColors.border,
          ),
        ),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 24,
              backgroundColor: Color(0xFFE9F0EE),
              child: Icon(
                Icons.person,
                color: AppColors.secondary,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Find a Therapist',
                    style: AppTextStyles.cardTitle,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Connect with licensed experts online.',
                    style: AppTextStyles.body,
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  final VoidCallback onTap;

  const _ArticleCard({
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(
            alpha: 0.08,
          ),
          borderRadius: BorderRadius.circular(AppConstants.cardRadius),
          border: Border.all(
            color: AppColors.primary.withValues(
              alpha: 0.08,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(
                  alpha: 0.18,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'ARTICLE',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.success,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Managing Evening Anxiety',
              style: AppTextStyles.cardTitle,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              "Simple routines for a better night's rest.",
              style: AppTextStyles.body,
            ),
          ],
        ),
      ),
    );
  }
}