import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../settings/settings_screen.dart';

class SoothingSoundsScreen extends StatefulWidget {
  const SoothingSoundsScreen({super.key});

  @override
  State<SoothingSoundsScreen> createState() =>
      _SoothingSoundsScreenState();
}

class _SoothingSoundsScreenState
    extends State<SoothingSoundsScreen> {
  static const String _activityHistoryKey =
      'soothing_sound_activity_history';

  String? _selectedSound;
  DateTime? _startedAt;
  bool _isPlaying = false;

  final List<_SoothingSound> _sounds = const [
    _SoothingSound(
      name: 'Gentle Rain',
      description: 'A soft rainfall sound for a quiet moment.',
      icon: Icons.water_drop_outlined,
    ),
    _SoothingSound(
      name: 'Ocean',
      description: 'Slow, calming waves and ocean ambience.',
      icon: Icons.waves_outlined,
    ),
    _SoothingSound(
      name: 'Nature',
      description: 'A peaceful nature-inspired atmosphere.',
      icon: Icons.park_outlined,
    ),
    _SoothingSound(
      name: '432 Hz Relaxation',
      description: 'A gentle ambient option for relaxation.',
      icon: Icons.graphic_eq_rounded,
    ),
    _SoothingSound(
      name: 'Soft Ambient',
      description: 'A quiet background atmosphere.',
      icon: Icons.cloud_outlined,
    ),
  ];

  Future<void> _selectSound(_SoothingSound sound) async {
    if (_selectedSound == sound.name && _isPlaying) {
      await _stopSound();
      return;
    }

    if (_isPlaying) {
      await _saveActivity(completed: false);
    }

    setState(() {
      _selectedSound = sound.name;
      _startedAt = DateTime.now();
      _isPlaying = true;
    });
  }

  Future<void> _stopSound() async {
    if (!_isPlaying) return;

    await _saveActivity(completed: true);

    if (!mounted) return;

    setState(() {
      _isPlaying = false;
      _startedAt = null;
    });
  }

  Future<void> _saveActivity({
    required bool completed,
  }) async {
    final soundName = _selectedSound;
    final startedAt = _startedAt;

    if (soundName == null || startedAt == null) return;

    final durationSeconds =
        DateTime.now().difference(startedAt).inSeconds;

    try {
      final preferences =
          await SharedPreferences.getInstance();

      final history = preferences.getStringList(
            _activityHistoryKey,
          ) ??
          [];

      final activity = [
        'soothing_sound',
        soundName,
        startedAt.toIso8601String(),
        DateTime.now().toIso8601String(),
        durationSeconds.toString(),
        completed.toString(),
      ].join('|');

      history.add(activity);

      await preferences.setStringList(
        _activityHistoryKey,
        history,
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'The activity could not be saved locally.',
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    if (_isPlaying) {
      _saveActivity(completed: false);
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Soothing Sounds',
        showBackButton: true,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.account_circle_outlined,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const SettingsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(
            AppSpacing.screenPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: AppSpacing.sm,
              ),

              Text(
                'Take a quiet moment.',
                style: AppTextStyles.sectionTitle,
              ),

              const SizedBox(
                height: AppSpacing.xs,
              ),

              Text(
                'Choose a soothing sound to accompany a moment of rest.',
                style: AppTextStyles.body,
              ),

              const SizedBox(
                height: AppSpacing.xl,
              ),

              if (_isPlaying && _selectedSound != null)
                _NowPlayingCard(
                  soundName: _selectedSound!,
                  onStop: _stopSound,
                ),

              if (_isPlaying)
                const SizedBox(
                  height: AppSpacing.lg,
                ),

              Text(
                'Choose a sound',
                style: AppTextStyles.cardTitle,
              ),

              const SizedBox(
                height: AppSpacing.sm,
              ),

              ..._sounds.map(
                (sound) => Padding(
                  padding: const EdgeInsets.only(
                    bottom: AppSpacing.sm,
                  ),
                  child: _SoundCard(
                    sound: sound,
                    isSelected:
                        _selectedSound == sound.name &&
                            _isPlaying,
                    onTap: () => _selectSound(sound),
                  ),
                ),
              ),

              const SizedBox(
                height: AppSpacing.lg,
              ),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(
                  AppSpacing.md,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.border,
                  ),
                ),
                child: Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: AppColors.primary,
                    ),
                    const SizedBox(
                      width: AppSpacing.sm,
                    ),
                    Expanded(
                      child: Text(
                        'These sounds are provided as relaxation '
                        'options. Choose what feels comfortable for you '
                        'and stop at any time if you feel uncomfortable.',
                        style: AppTextStyles.body,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(
                height: AppSpacing.md,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SoothingSound {
  final String name;
  final String description;
  final IconData icon;

  const _SoothingSound({
    required this.name,
    required this.description,
    required this.icon,
  });
}

class _SoundCard extends StatelessWidget {
  final _SoothingSound sound;
  final bool isSelected;
  final VoidCallback onTap;

  const _SoundCard({
    required this.sound,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(
            AppSpacing.md,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected
                  ? AppColors.secondary
                  : AppColors.border,
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.secondary.withValues(
                    alpha: 0.12,
                  ),
                ),
                child: Icon(
                  sound.icon,
                  color: AppColors.gradientEnd,
                ),
              ),

              const SizedBox(
                width: AppSpacing.md,
              ),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      sound.name,
                      style: AppTextStyles.cardTitle,
                    ),
                    const SizedBox(
                      height: AppSpacing.xs,
                    ),
                    Text(
                      sound.description,
                      style: AppTextStyles.body,
                    ),
                  ],
                ),
              ),

              const SizedBox(
                width: AppSpacing.sm,
              ),

              Icon(
                isSelected
                    ? Icons.pause_circle_outline
                    : Icons.play_circle_outline,
                color: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NowPlayingCard extends StatelessWidget {
  final String soundName;
  final VoidCallback onStop;

  const _NowPlayingCard({
    required this.soundName,
    required this.onStop,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.md,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.gradientStart,
            AppColors.gradientEnd,
          ],
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.graphic_eq_rounded,
            color: Colors.white,
          ),

          const SizedBox(
            width: AppSpacing.md,
          ),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Selected',
                  style: AppTextStyles.body.copyWith(
                    color: Colors.white70,
                  ),
                ),
                Text(
                  soundName,
                  style: AppTextStyles.cardTitle.copyWith(
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: onStop,
            icon: const Icon(
              Icons.stop_circle_outlined,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}