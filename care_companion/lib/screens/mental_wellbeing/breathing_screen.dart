import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../settings/settings_screen.dart';

class BreathingScreen extends StatefulWidget {
  const BreathingScreen({super.key});

  @override
  State<BreathingScreen> createState() => _BreathingScreenState();
}

class _BreathingScreenState extends State<BreathingScreen> {
  static const String _activityHistoryKey =
      'breathing_activity_history';

  Timer? _timer;

  int _secondsRemaining = 60;
  int _phaseSeconds = 4;
  int _elapsedSeconds = 0;

  String _phase = 'Breathe In';
  bool _isRunning = false;

  DateTime? _startedAt;

  void _startExercise() {
    if (_isRunning) return;

    setState(() {
      _isRunning = true;
      _secondsRemaining = 60;
      _phaseSeconds = 4;
      _elapsedSeconds = 0;
      _phase = 'Breathe In';
      _startedAt = DateTime.now();
    });

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }

        if (_secondsRemaining <= 1) {
          timer.cancel();

          setState(() {
            _secondsRemaining = 0;
            _elapsedSeconds = 60;
            _isRunning = false;
            _phase = 'Complete';
          });

          _saveActivity(completed: true);
          _showCompletionMessage();
          return;
        }

        setState(() {
          _secondsRemaining--;
          _elapsedSeconds++;
          _phaseSeconds--;

          if (_phaseSeconds <= 0) {
            if (_phase == 'Breathe In') {
              _phase = 'Hold';
              _phaseSeconds = 7;
            } else if (_phase == 'Hold') {
              _phase = 'Breathe Out';
              _phaseSeconds = 8;
            } else {
              _phase = 'Breathe In';
              _phaseSeconds = 4;
            }
          }
        });
      },
    );
  }

  Future<void> _stopExercise() async {
    final wasRunning = _isRunning;

    _timer?.cancel();

    if (wasRunning && _elapsedSeconds > 0) {
      await _saveActivity(completed: false);
    }

    if (!mounted) return;

    setState(() {
      _isRunning = false;
      _secondsRemaining = 60;
      _phaseSeconds = 4;
      _elapsedSeconds = 0;
      _phase = 'Ready';
      _startedAt = null;
    });
  }

  Future<void> _saveActivity({
    required bool completed,
  }) async {
    final startedAt = _startedAt;

    if (startedAt == null) return;

    try {
      final preferences = await SharedPreferences.getInstance();

      final existingHistory =
          preferences.getStringList(_activityHistoryKey) ?? [];

      final activity = [
        'breathing',
        '1-Minute Breathing',
        startedAt.toIso8601String(),
        DateTime.now().toIso8601String(),
        _elapsedSeconds.toString(),
        completed.toString(),
      ].join('|');

      existingHistory.add(activity);

      await preferences.setStringList(
        _activityHistoryKey,
        existingHistory,
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'The session could not be saved locally.',
          ),
        ),
      );
    }
  }

  void _showCompletionMessage() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Well done'),
          content: const Text(
            'You completed your 1-minute breathing exercise. '
            'Take a moment to notice how you feel.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Done'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = 1 - (_secondsRemaining / 60);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Breathe & Reset',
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
            children: [
              const SizedBox(
                height: AppSpacing.sm,
              ),

              Text(
                'Take a moment to slow down.',
                style: AppTextStyles.sectionTitle,
                textAlign: TextAlign.center,
              ),

              const SizedBox(
                height: AppSpacing.xs,
              ),

              Text(
                'Follow the breathing rhythm and let your mind settle.',
                style: AppTextStyles.body,
                textAlign: TextAlign.center,
              ),

              const SizedBox(
                height: AppSpacing.xxl,
              ),

              AnimatedContainer(
                duration: const Duration(
                  milliseconds: 700,
                ),
                curve: Curves.easeInOut,
                width: _isRunning ? 245 : 200,
                height: _isRunning ? 245 : 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.secondary.withValues(
                    alpha: 0.15,
                  ),
                  border: Border.all(
                    color: AppColors.secondary,
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.secondary.withValues(
                        alpha: 0.15,
                      ),
                      blurRadius: 25,
                      spreadRadius: 8,
                    ),
                  ],
                ),
                child: Center(
                  child: AnimatedContainer(
                    duration: const Duration(
                      milliseconds: 700,
                    ),
                    width: _isRunning ? 180 : 145,
                    height: _isRunning ? 180 : 145,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.gradientEnd,
                    ),
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.air,
                          color: Colors.white.withValues(
                            alpha: 0.9,
                          ),
                        ),

                        const SizedBox(
                          height: AppSpacing.sm,
                        ),

                        Text(
                          _phase,
                          style: AppTextStyles.cardTitle.copyWith(
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(
                          height: AppSpacing.xs,
                        ),

                        Text(
                          _isRunning
                              ? '$_phaseSeconds'
                              : '1 minute',
                          style: AppTextStyles.body.copyWith(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: AppSpacing.xl,
              ),

              Text(
                '00:${_secondsRemaining.toString().padLeft(2, '0')}',
                style: AppTextStyles.sectionTitle.copyWith(
                  color: AppColors.gradientEnd,
                ),
              ),

              const SizedBox(
                height: AppSpacing.sm,
              ),

              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor:
                      AppColors.secondary.withValues(
                    alpha: 0.15,
                  ),
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(
                    AppColors.secondary,
                  ),
                ),
              ),

              const SizedBox(
                height: AppSpacing.xl,
              ),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(
                  AppSpacing.md,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(18),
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
                      color: AppColors.gradientEnd,
                    ),

                    const SizedBox(
                      width: AppSpacing.sm,
                    ),

                    Expanded(
                      child: Text(
                        _isRunning
                            ? 'Follow the rhythm shown in the circle. '
                                'Try to keep your shoulders relaxed.'
                            : 'Find a comfortable position. When you are '
                                'ready, start the exercise and follow the '
                                'breathing prompts.',
                        style: AppTextStyles.body,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(
                height: AppSpacing.lg,
              ),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isRunning
                      ? _stopExercise
                      : _startExercise,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        AppColors.gradientEnd,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                      vertical: AppSpacing.md,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(18),
                    ),
                  ),
                  child: Text(
                    _isRunning
                        ? 'Stop Exercise'
                        : 'Start 1-Min Breathing',
                    style: AppTextStyles.button,
                  ),
                ),
              ),

              const SizedBox(
                height: AppSpacing.sm,
              ),

              Text(
                'You can stop at any time if you feel uncomfortable.',
                style: AppTextStyles.body,
                textAlign: TextAlign.center,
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