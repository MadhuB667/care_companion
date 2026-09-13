import 'dart:async';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../services/firestore_service.dart';
import '../settings/settings_screen.dart';

class BreathingScreen extends StatefulWidget {
  const BreathingScreen({super.key});

  @override
  State<BreathingScreen> createState() => _BreathingScreenState();
}

class _BreathingScreenState extends State<BreathingScreen> {
  final FirestoreService _firestoreService = FirestoreService();

  Timer? _timer;
  int _secondsRemaining = 60;
  int _phaseSeconds = 4;
  String _phase = "Breathe In";
  bool _isRunning = false;
  bool _isSaving = false;

  void _startExercise() {
    if (_isRunning) return;

    setState(() {
      _isRunning = true;
      _secondsRemaining = 60;
      _phase = "Breathe In";
      _phaseSeconds = 4;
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
            _isRunning = false;
            _phase = "Complete";
            _phaseSeconds = 0;
          });

          _saveCompletedExercise();
          return;
        }

        setState(() {
          _secondsRemaining--;
          _phaseSeconds--;

          if (_phaseSeconds <= 0) {
            if (_phase == "Breathe In") {
              _phase = "Hold";
              _phaseSeconds = 7;
            } else if (_phase == "Hold") {
              _phase = "Breathe Out";
              _phaseSeconds = 8;
            } else {
              _phase = "Breathe In";
              _phaseSeconds = 4;
            }
          }
        });
      },
    );
  }

  void _stopExercise() {
    _timer?.cancel();

    setState(() {
      _isRunning = false;
      _phase = "Ready";
      _secondsRemaining = 60;
      _phaseSeconds = 4;
    });
  }

  Future<void> _saveCompletedExercise() async {
    if (_isSaving) return;

    final user = Supabase.instance.client.auth.currentUser;

    debugPrint('BREATHING USER: ${user?.id}');

    if (user == null) {
      debugPrint(
        'BREATHING EXERCISE ERROR: No authenticated user found.',
      );

      if (mounted) {
        _showResultMessage(
          title: 'Exercise completed',
          message:
              'The exercise finished, but you are not signed in, '
              'so it could not be saved.',
          isError: true,
        );
      }

      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      await _firestoreService.saveBreathingExercise(
        uid: user.id,
        durationSeconds: 60,
        completed: true,
      );

      debugPrint(
        'BREATHING EXERCISE SAVED SUCCESSFULLY: ${user.id}',
      );

      if (!mounted) return;

      setState(() {
        _isSaving = false;
      });

      _showResultMessage(
        title: 'Well done 💚',
        message:
            'You completed your 1-minute breathing exercise '
            'and it was saved successfully.',
        isError: false,
      );
    } catch (e, stackTrace) {
      debugPrint('BREATHING EXERCISE ERROR: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      setState(() {
        _isSaving = false;
      });

      _showResultMessage(
        title: 'Exercise completed',
        message:
            'The breathing exercise finished, but it could not '
            'be saved to your account.\n\nError: $e',
        isError: true,
      );
    }
  }

  void _showResultMessage({
    required String title,
    required String message,
    required bool isError,
  }) {
    if (!mounted) return;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Done"),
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
      backgroundColor: const Color(0xFFFDF9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 18,
            color: Colors.black87,
          ),
          onPressed: () {
            if (_isRunning) {
              _stopExercise();
            }

            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Breathe & Reset",
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.account_circle_outlined,
              color: Colors.black87,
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
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 15),
              const Text(
                "Take a moment to slow down.",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              const Text(
                "Follow the breathing rhythm and let your mind settle.",
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF9A7A83),
                ),
                textAlign: TextAlign.center,
              ),
              const Spacer(),

              AnimatedContainer(
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeInOut,
                width: _isRunning ? 245 : 200,
                height: _isRunning ? 245 : 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFE8F8F5),
                  border: Border.all(
                    color: const Color(0xFF56CFC7),
                    width: 2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF56CFC7)
                          .withValues(alpha: 0.15),
                      blurRadius: 25,
                      spreadRadius: 8,
                    ),
                  ],
                ),
                child: Center(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 700),
                    width: _isRunning ? 180 : 145,
                    height: _isRunning ? 180 : 145,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF00877D),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.air,
                          color: Colors.white.withValues(alpha: 0.9),
                          size: 32,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _phase,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          _isRunning
                              ? "$_phaseSeconds"
                              : "1 minute",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Text(
                "00:${_secondsRemaining.toString().padLeft(2, '0')}",
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF00877D),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: const Color(0xFFE6F1F0),
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(
                      Color(0xFF56CFC7),
                    ),
                  ),
                ),
              ),

              const Spacer(),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: Color(0xFF00877D),
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _isRunning
                            ? "Follow the rhythm shown in the circle. "
                                "Try to keep your shoulders relaxed."
                            : "Find a comfortable position. "
                                "When you're ready, start the exercise "
                                "and follow the breathing prompts.",
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFF806F75),
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isSaving
                      ? null
                      : (_isRunning
                          ? _stopExercise
                          : _startExercise),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00877D),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: Text(
                    _isSaving
                        ? "Saving..."
                        : (_isRunning
                            ? "Stop Exercise"
                            : "Start 1-Min Breathing"),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                "You can stop at any time if you feel uncomfortable.",
                style: TextStyle(
                  fontSize: 9,
                  color: Color(0xFF9B707D),
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}