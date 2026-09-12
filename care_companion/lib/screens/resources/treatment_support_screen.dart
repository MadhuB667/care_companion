import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../settings/settings_screen.dart';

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
  String? _selectedMood;
  int _waterCount = 0;
  final Set<String> _completedMedicines = {};
  final Set<String> _selectedSideEffects = {};

  final List<Map<String, String>> _medicines = [
    {
      'name': 'Medication reminder',
      'detail': 'Follow the schedule provided by your care team.',
      'time': 'As prescribed',
    },
    {
      'name': 'Treatment-related medicine',
      'detail': 'Use only according to your prescription.',
      'time': 'As prescribed',
    },
  ];

  final List<Map<String, String>> _sideEffects = [
    {
      'name': 'Fatigue',
      'description': 'Feeling unusually tired or lacking energy.',
    },
    {
      'name': 'Nausea',
      'description': 'Feeling sick or having an urge to vomit.',
    },
    {
      'name': 'Mouth changes',
      'description': 'Soreness or other changes in the mouth.',
    },
    {
      'name': 'Hair changes',
      'description': 'Hair loss or changes in hair growth.',
    },
    {
      'name': 'Skin changes',
      'description': 'Changes in skin or nails during treatment.',
    },
    {
      'name': 'Other',
      'description': 'Another symptom you want to discuss.',
    },
  ];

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

  void _showMedicationNotice() {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Medication tracking'),
          content: const Text(
            'This feature is for recording whether you followed '
            'a schedule given by your healthcare team. '
            'CareCompanion does not provide medication doses or '
            'instructions and does not replace your prescription.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Got it'),
            ),
          ],
        );
      },
    );
  }

  void _showSideEffectNotice() {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('About side effects'),
          content: const Text(
            'Side effects can vary depending on the treatment '
            'and the person. Record what you are experiencing '
            'and discuss new, severe, worsening, or persistent '
            'symptoms with your healthcare team.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Understood'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF9FA),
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
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --------------------------------------------------
            // GENTLE REMINDER
            // --------------------------------------------------

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.25),
                ),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.favorite_border,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Gentle Reminder',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Treatment journeys can be difficult. '
                          'Be kind to yourself and keep your care team '
                          'informed about changes or concerns.',
                          style: TextStyle(
                            fontSize: 11,
                            height: 1.45,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // --------------------------------------------------
            // DAILY WELLBEING
            // --------------------------------------------------

            _sectionHeader(
              title: 'Daily Wellbeing',
              trailing: 'CHECK IN',
            ),

            const SizedBox(height: AppSpacing.sm),

            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: _cardDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'How are you feeling today?',
                    style: AppTextStyles.cardTitle,
                  ),
                  const SizedBox(height: 14),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _moodButton('Low', Icons.sentiment_dissatisfied),
                      _moodButton('Okay', Icons.sentiment_neutral),
                      _moodButton('Good', Icons.sentiment_satisfied),
                      _moodButton('Great', Icons.sentiment_very_satisfied),
                      _moodButton('Tired', Icons.bedtime_outlined),
                    ],
                  ),

                  if (_selectedMood != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      'Today: $_selectedMood',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // --------------------------------------------------
            // MEDICATION SCHEDULE
            // --------------------------------------------------

            _sectionHeader(
              title: 'Medication Schedule',
              trailing: 'TRACK',
            ),

            const SizedBox(height: AppSpacing.sm),

            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: _cardDecoration(),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.medication_outlined,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Track medicines according to the schedule '
                          'given by your healthcare team.',
                          style: TextStyle(
                            fontSize: 11,
                            height: 1.4,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: _showMedicationNotice,
                        icon: const Icon(
                          Icons.info_outline,
                          size: 19,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  ..._medicines.map(_medicationTile),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // --------------------------------------------------
            // NUTRITION & HYDRATION
            // --------------------------------------------------

            _sectionHeader(
              title: 'Nutrition & Hydration',
              trailing: 'TRACK',
            ),

            const SizedBox(height: AppSpacing.sm),

            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: _cardDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hydration check',
                    style: AppTextStyles.cardTitle,
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Record drinks for your own tracking. '
                    'Your fluid needs may vary, especially if your '
                    'healthcare team has given you fluid restrictions.',
                    style: AppTextStyles.body,
                  ),
                  const SizedBox(height: 14),

                  Row(
                    children: [
                      ...List.generate(
                        _waterCount,
                        (index) => const Padding(
                          padding: EdgeInsets.only(right: 6),
                          child: Icon(
                            Icons.water_drop,
                            color: Color(0xFF55CFC7),
                            size: 25,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            _waterCount++;
                          });
                        },
                        icon: const Icon(
                          Icons.add_circle_outline,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  OutlinedButton.icon(
                    onPressed: _waterCount == 0
                        ? null
                        : () {
                            setState(() {
                              _waterCount = 0;
                            });
                          },
                    icon: const Icon(Icons.refresh, size: 16),
                    label: const Text('Reset today'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: _cardDecoration(),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nutrition support',
                    style: AppTextStyles.cardTitle,
                  ),
                  SizedBox(height: 7),
                  Text(
                    'Cancer treatment can affect appetite, taste, '
                    'weight, and your ability to eat enough. A registered '
                    'dietitian can help create an individualized nutrition plan.',
                    style: AppTextStyles.body,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // --------------------------------------------------
            // DAILY CARE
            // --------------------------------------------------

            _sectionHeader(
              title: 'Daily Care',
              trailing: 'GUIDANCE',
            ),

            const SizedBox(height: AppSpacing.sm),

            _careTile(
              icon: Icons.check_circle_outline,
              title: 'Do',
              points: [
                'Follow the care plan provided by your healthcare team.',
                'Keep appointments and record questions for your next visit.',
                'Tell your care team about new or concerning symptoms.',
              ],
            ),

            const SizedBox(height: AppSpacing.md),

            _careTile(
              icon: Icons.cancel_outlined,
              title: 'Avoid',
              points: [
                'Do not stop or change prescribed treatment on your own.',
                'Do not start supplements or special diets without discussing them with your care team.',
                'Do not ignore severe, worsening, or persistent symptoms.',
              ],
            ),

            const SizedBox(height: AppSpacing.xl),

            // --------------------------------------------------
            // SIDE EFFECTS
            // --------------------------------------------------

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Side Effects',
                  style: AppTextStyles.sectionTitle,
                ),
                TextButton(
                  onPressed: _showSideEffectNotice,
                  child: const Text('ABOUT'),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.sm),

            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: _cardDecoration(),
              child: Column(
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'What are you experiencing?',
                      style: AppTextStyles.cardTitle,
                    ),
                  ),

                  const SizedBox(height: 12),

                  ..._sideEffects.map(_sideEffectTile),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // --------------------------------------------------
            // CAREGIVER'S CORNER
            // --------------------------------------------------

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF0F2),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.people_outline,
                    color: AppColors.primary,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Caregiver's Corner",
                    style: AppTextStyles.cardTitle,
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Caregivers may help with appointments, meals, '
                    'daily tasks, emotional support, and coordinating care. '
                    'Their wellbeing matters too.',
                    style: AppTextStyles.body,
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () {
                      _openUrl(
                        'https://www.cancer.gov/about-cancer/coping/caregiver-support',
                      );
                    },
                    child: const Text('Trusted Caregiver Support'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // --------------------------------------------------
            // TRUSTED INFORMATION
            // --------------------------------------------------

            const Text(
              'Trusted Information',
              style: AppTextStyles.sectionTitle,
            ),

            const SizedBox(height: AppSpacing.sm),

            _resourceLink(
              title: 'Breast Cancer Treatment',
              subtitle: 'National Cancer Institute',
              url: 'https://www.cancer.gov/types/breast/treatment',
            ),

            _resourceLink(
              title: 'Cancer Treatment Side Effects',
              subtitle: 'National Cancer Institute',
              url: 'https://www.cancer.gov/about-cancer/treatment/side-effects',
            ),

            _resourceLink(
              title: 'Nutrition During Cancer Treatment',
              subtitle: 'National Cancer Institute',
              url: 'https://www.cancer.gov/about-cancer/treatment/side-effects/nutrition',
            ),

            const SizedBox(height: AppSpacing.xl),

            // --------------------------------------------------
            // SAFETY NOTICE
            // --------------------------------------------------

            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF0F2),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.15),
                ),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.health_and_safety_outlined,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'CareCompanion is an educational support tool. '
                      'It does not prescribe treatment or medication. '
                      'Do not start, stop, or change treatment based on '
                      'information in this app. Contact your healthcare '
                      'team about treatment decisions or concerning symptoms.',
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.5,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            const Center(
              child: Text(
                'This platform does not provide medical diagnosis.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 9,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF9B707D),
                ),
              ),
            ),

            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }

  Widget _moodButton(String mood, IconData icon) {
    final selected = _selectedMood == mood;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedMood = mood;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary.withValues(alpha: 0.10)
              : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected
                ? AppColors.primary
                : AppColors.border,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 17,
              color: selected
                  ? AppColors.primary
                  : AppColors.textSecondary,
            ),
            const SizedBox(width: 5),
            Text(
              mood,
              style: TextStyle(
                fontSize: 10,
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
  }

  Widget _medicationTile(Map<String, String> medicine) {
    final name = medicine['name']!;
    final completed = _completedMedicines.contains(name);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF9FA),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(
            Icons.medication_outlined,
            color: AppColors.primary,
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  medicine['detail']!,
                  style: const TextStyle(
                    fontSize: 9,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                medicine['time']!,
                style: const TextStyle(
                  fontSize: 9,
                  color: AppColors.primary,
                ),
              ),
              Checkbox(
                value: completed,
                onChanged: (_) {
                  setState(() {
                    if (completed) {
                      _completedMedicines.remove(name);
                    } else {
                      _completedMedicines.add(name);
                    }
                  });
                },
                activeColor: AppColors.primary,
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sideEffectTile(Map<String, String> effect) {
    final name = effect['name']!;
    final selected = _selectedSideEffects.contains(name);

    return GestureDetector(
      onTap: () {
        setState(() {
          if (selected) {
            _selectedSideEffects.remove(name);
          } else {
            _selectedSideEffects.add(name);
          }
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFFFF0F2)
              : const Color(0xFFFDF9FA),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: selected
                ? AppColors.primary
                : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected
                  ? Icons.check_circle
                  : Icons.radio_button_unchecked,
              size: 19,
              color: selected
                  ? AppColors.primary
                  : AppColors.textSecondary,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    effect['description']!,
                    style: const TextStyle(
                      fontSize: 9,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _careTile({
    required IconData icon,
    required String title,
    required List<String> points,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: AppColors.primary,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: AppTextStyles.cardTitle,
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...points.map(
            (point) => Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '• ',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      point,
                      style: const TextStyle(
                        fontSize: 11,
                        height: 1.4,
                        color: AppColors.textSecondary,
                      ),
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

  Widget _resourceLink({
    required String title,
    required String subtitle,
    required String url,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 2,
        ),
        leading: const Icon(
          Icons.open_in_new,
          color: AppColors.primary,
          size: 19,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            fontSize: 9,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 13,
        ),
        onTap: () => _openUrl(url),
      ),
    );
  }

  Widget _sectionHeader({
    required String title,
    required String trailing,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyles.sectionTitle,
        ),
        Text(
          trailing,
          style: const TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.035),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ],
    );
  }
}