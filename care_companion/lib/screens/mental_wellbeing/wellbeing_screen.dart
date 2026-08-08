import 'package:flutter/material.dart';

import '../settings/settings_screen.dart';
import 'anxiety_relief_screen.dart';
import 'stress_guide_screen.dart';
import 'breathing_screen.dart';
import 'evening_anxiety_screen.dart';
import 'therapist_screen.dart';

class MentalWellbeingScreen extends StatefulWidget {
  const MentalWellbeingScreen({super.key});

  @override
  State<MentalWellbeingScreen> createState() =>
      _MentalWellbeingScreenState();
}

class _MentalWellbeingScreenState
    extends State<MentalWellbeingScreen> {
  String selectedMood = "Good";

  final List<Map<String, dynamic>> moods = [
    {
      "label": "Low",
      "icon": Icons.sentiment_dissatisfied_outlined,
    },
    {
      "label": "Okay",
      "icon": Icons.sentiment_neutral_outlined,
    },
    {
      "label": "Good",
      "icon": Icons.sentiment_satisfied_outlined,
    },
    {
      "label": "Great",
      "icon": Icons.sentiment_very_satisfied_outlined,
    },
    {
      "label": "Tired",
      "icon": Icons.sentiment_dissatisfied_outlined,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF9FA),

      // --------------------------------------------------
      // TOP APP BAR
      // --------------------------------------------------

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
            Navigator.pop(context);
          },
        ),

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

      // --------------------------------------------------
      // BODY
      // --------------------------------------------------

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --------------------------------------------------
            // GREETING
            // --------------------------------------------------

            const Text(
              "Hello, Friend",
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 4),

            const Text(
              "Take a moment for yourself today.",
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF9A6B78),
              ),
            ),

            const SizedBox(height: 28),

            // --------------------------------------------------
            // MOOD CHECK-IN
            // --------------------------------------------------

            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(
                16,
                18,
                16,
                16,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: const Color(0xFFFFEEF2),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.025),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "How are you feeling\ntoday?",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      height: 1.25,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: moods.map((mood) {
                      final String label = mood["label"];
                      final IconData icon = mood["icon"];
                      final bool selected =
                          selectedMood == label;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedMood = label;
                          });
                        },
                        child: Column(
                          children: [
                            AnimatedContainer(
                              duration:
                                  const Duration(milliseconds: 180),
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: selected
                                    ? Border.all(
                                        color:
                                            const Color(0xFFFF7FA8),
                                        width: 1.5,
                                      )
                                    : Border.all(
                                        color:
                                            Colors.transparent,
                                      ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black
                                        .withValues(alpha: 0.025),
                                    blurRadius: 5,
                                  ),
                                ],
                              ),
                              child: Icon(
                                icon,
                                size: 20,
                                color: selected
                                    ? const Color(0xFFFF4F83)
                                    : const Color(0xFFB88C99),
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              label,
                              style: TextStyle(
                                fontSize: 9,
                                color: selected
                                    ? const Color(0xFF8E5266)
                                    : const Color(0xFF6F6065),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 26),

            // --------------------------------------------------
            // BREATHE & RESET
            // --------------------------------------------------

            Container(
              width: double.infinity,
              height: 116,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF00877D),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00877D)
                        .withValues(alpha: 0.20),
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
                      color: Colors.white.withValues(alpha: 0.15),
                    ),
                  ),

                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Breathe & Reset",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      const Text(
                        "A simple 1-minute exercise to calm your\nmind.",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          height: 1.3,
                        ),
                      ),

                      const Spacer(),

                      SizedBox(
                        height: 27,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const BreathingScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor:
                                const Color(0xFF007A70),
                            elevation: 0,
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text(
                            "Start 1-Min Breathing",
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
            ),

            const SizedBox(height: 28),

            // --------------------------------------------------
            // SUPPORT TOPICS
            // --------------------------------------------------

            const Padding(
              padding: EdgeInsets.only(left: 5),
              child: Text(
                "Support Topics",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _SupportTopicCard(
                    icon: Icons.psychology_outlined,
                    iconColor: const Color(0xFFFF8EAA),
                    title: "Anxiety\nRelief",
                    subtitle: "5 Tools",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              const AnxietyReliefScreen(),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: _SupportTopicCard(
                    icon: Icons.self_improvement_outlined,
                    iconColor: const Color(0xFF56DAD1),
                    title: "Stress Guide",
                    subtitle: "3 Exercises",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              const StressGuideScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 26),

            // --------------------------------------------------
            // PROFESSIONAL CARE
            // --------------------------------------------------

            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 5),
                  child: Text(
                    "Professional Care",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                TextButton(
                  onPressed: () {},
                  child: const Text(
                    "See All",
                    style: TextStyle(
                      fontSize: 9,
                      color: Color(0xFFAD4866),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 4),

            // Therapist card
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TherapistScreen(),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.025),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 24,
                      backgroundColor: Color(0xFFE9F0EE),
                      child: Icon(
                        Icons.person,
                        color: Color(0xFF00877D),
                      ),
                    ),

                    const SizedBox(width: 10),

                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Find a Therapist",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          SizedBox(height: 2),

                          Text(
                            "Connect with licensed\nexperts online.",
                            style: TextStyle(
                              fontSize: 10,
                              color: Color(0xFF9A7A83),
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 20,
                      color: Color(0xFF8A6670),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Article
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const EveningAnxietyScreen(),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFEEF3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ARTICLE LABEL
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF8BE19C),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        "ARTICLE",
                        style: TextStyle(
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF277438),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // TITLE
                    const Text(
                      "Managing Evening Anxiety",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    // DESCRIPTION
                    const Text(
                      "Simple routines for a better night's rest.",
                      style: TextStyle(
                        fontSize: 10,
                        color: Color(0xFF9A7A83),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 28),

            // --------------------------------------------------
            // DISCLAIMER
            // --------------------------------------------------

            const Center(
              child: Text(
                "This platform does not provide medical\ndiagnosis.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 9,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF9B707D),
                  height: 1.4,
                ),
              ),
            ),

            const SizedBox(height: 8),

            const Center(
              child: Text(
                "Privacy Policy    Emergency Help",
                style: TextStyle(
                  fontSize: 9,
                  decoration: TextDecoration.underline,
                  color: Color(0xFF9B6575),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // --------------------------------------------------
            // GET HELP BUTTON
            // --------------------------------------------------

            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Connect to emergency/help screen later.
                },
                icon: const Icon(
                  Icons.local_hospital_outlined,
                  size: 15,
                ),
                label: const Text(
                  "Get Help Now",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00877D),
                  foregroundColor: Colors.white,
                  elevation: 4,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 11,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 18),
          ],
        ),
      ),

      // --------------------------------------------------
      // BOTTOM NAVIGATION
      // --------------------------------------------------

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFFFF7FA8),
        unselectedItemColor: const Color(0xFF6E6568),
        selectedFontSize: 9,
        unselectedFontSize: 8,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_outlined),
            label: "Resources",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.psychology_outlined),
            label: "Mental Health",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.headset_mic_outlined),
            label: "Hotline",
          ),
        ],
      ),
    );
  }
}


// ============================================================
// SUPPORT TOPIC CARD
// ============================================================

class _SupportTopicCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SupportTopicCard({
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
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.025),
              blurRadius: 8,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 31,
              height: 31,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.18),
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
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 9,
                color: Color(0xFF9A7A83),
              ),
            ),
          ],
        ),
      ),
    );
  }
}