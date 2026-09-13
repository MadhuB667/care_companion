import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../services/firestore_service.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../settings/settings_screen.dart';
import '../settings/privacy_policy_screen.dart';
import 'anxiety_relief_screen.dart';
import 'stress_guide_screen.dart';
import 'breathing_screen.dart';
import 'evening_anxiety_screen.dart';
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
  State<MentalWellbeingScreen> createState() =>
      _MentalWellbeingScreenState();
}

class _MentalWellbeingScreenState extends State<MentalWellbeingScreen> {
  String? selectedMood;
  bool _isSavingMood = false;

  final List<Map<String, dynamic>> moods = [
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

  Future<void> _loadMood() async {
    final prefs = await SharedPreferences.getInstance();
    final savedMood = prefs.getString('selected_mood');

    if (!mounted) return;

    setState(() {
      selectedMood = savedMood;
    });
  }

  Future<void> _saveMood(String mood) async {
    if (_isSavingMood) return;

    setState(() {
      _isSavingMood = true;
    });

    try {
      // Keep the latest mood locally for quick display.
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('selected_mood', mood);

      // Save the mood check-in to Supabase.
      final user = Supabase.instance.client.auth.currentUser;

      if (user == null) {
        throw Exception('No authenticated user found.');
      }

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
              style: AppTextStyles.body.copyWith(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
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
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const BreathingScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: AppSpacing.xl),

            Text(
              'Support Topics',
              style: AppTextStyles.sectionTitle.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            Row(
              children: [
                Expanded(
                  child: _TopicCard(
                    icon: Icons.psychology_outlined,
                    iconColor: AppColors.primary,
                    title: 'Anxiety\nRelief',
                    subtitle: '5 Tools',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AnxietyReliefScreen(),
                        ),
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
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const StressGuideScreen(),
                        ),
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
                  style: AppTextStyles.sectionTitle.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TherapistScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'See All',
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),

            _ProfessionalCard(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TherapistScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: AppSpacing.md),

            _ArticleCard(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const EveningAnxietyScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: AppSpacing.xl),

            Center(
              child: Text(
                'This platform does not provide medical\ndiagnosis.',
                textAlign: TextAlign.center,
                style: AppTextStyles.body.copyWith(
                  fontSize: 9,
                  fontStyle: FontStyle.italic,
                  color: AppColors.textSecondary,
                  height: 1.4,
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
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PrivacyPolicyScreen(),
                        ),
                      );
                    },
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize:
                          MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'Privacy Policy',
                      style: TextStyle(
                        fontSize: 9,
                        decoration: TextDecoration.underline,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 6,
                    ),
                    child: Text(
                      ' • ',
                      style: TextStyle(
                        fontSize: 9,
                        color: AppColors.textSecondary,
                      ),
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
                      tapTargetSize:
                          MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'Emergency Help',
                      style: TextStyle(
                        fontSize: 9,
                        decoration: TextDecoration.underline,
                        color: AppColors.primary,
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
                  size: 18,
                ),
                label: const Text('Get Help Now'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 12,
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
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'How are you feeling\ntoday?',
            style: AppTextStyles.cardTitle.copyWith(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              height: 1.25,
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: moods.map((mood) {
              final label = mood['label'] as String;
              final icon = mood['icon'] as IconData;
              final selected = selectedMood == label;

              return GestureDetector(
                onTap: isSaving
                    ? null
                    : () => onSelected(label),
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
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.normal,
                        color: selected
                            ? AppColors.primary
                            : AppColors.textSecondary,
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
                fontSize: 12,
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
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.secondary,
        borderRadius: BorderRadius.circular(22),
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
              const Text(
                'Breathe & Reset',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'A simple 1-minute exercise to calm your\nmind.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 32,
                child: ElevatedButton(
                  onPressed: onPressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.secondary,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    'Start 1-Min Breathing',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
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
        height: 126,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.border,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 31,
              height: 31,
              decoration: BoxDecoration(
                color: iconColor.withValues(
                  alpha: 0.15,
                ),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 17,
                color: iconColor,
              ),
            ),
            const Spacer(),
            Text(
              title,
              style: AppTextStyles.cardTitle.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              subtitle,
              style: AppTextStyles.body.copyWith(
                fontSize: 9,
                color: AppColors.textSecondary,
              ),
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
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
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
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Find a Therapist',
                    style: AppTextStyles.cardTitle.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Connect with licensed\nexperts online.',
                    style: AppTextStyles.body.copyWith(
                      fontSize: 10,
                      color: AppColors.textSecondary,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 20,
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
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(
            alpha: 0.08,
          ),
          borderRadius: BorderRadius.circular(20),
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
                horizontal: 8,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: AppColors.success.withValues(
                  alpha: 0.18,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'ARTICLE',
                style: TextStyle(
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                  color: AppColors.success,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Managing Evening Anxiety',
              style: AppTextStyles.cardTitle.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              "Simple routines for a better night's rest.",
              style: AppTextStyles.body.copyWith(
                fontSize: 10,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}