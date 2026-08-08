import 'package:flutter/material.dart';

import '../settings/settings_screen.dart';

class StressGuideScreen extends StatelessWidget {
  const StressGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF9FA),

      // --------------------------------------------------
      // APP BAR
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
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --------------------------------------------------
            // TITLE
            // --------------------------------------------------

            const Text(
              "Stress Guide",
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF00877D),
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Simple techniques to help you understand, manage, "
              "and reduce everyday stress.",
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF9A7A83),
                height: 1.4,
              ),
            ),

            const SizedBox(height: 24),

            // --------------------------------------------------
            // QUICK RESET
            // --------------------------------------------------

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF00877D),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.self_improvement_outlined,
                      color: Colors.white,
                      size: 27,
                    ),
                  ),

                  const SizedBox(width: 14),

                  const Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Need a quick reset?",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          "Take one minute to slow down and focus on your breathing.",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 26),

            // --------------------------------------------------
            // UNDERSTAND STRESS
            // --------------------------------------------------

            const Text(
              "Understand Your Stress",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "What is stress?",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 6),

                  Text(
                    "Stress is your body's natural response to challenging "
                    "situations. Small amounts can help you respond to "
                    "challenges, but ongoing stress can affect your "
                    "physical and emotional wellbeing.",
                    style: TextStyle(
                      fontSize: 10,
                      color: Color(0xFF806F75),
                      height: 1.5,
                    ),
                  ),

                  SizedBox(height: 14),

                  Text(
                    "Common signs",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 8),

                  _StressSign(
                    icon: Icons.bedtime_outlined,
                    text: "Difficulty sleeping",
                  ),

                  _StressSign(
                    icon: Icons.psychology_outlined,
                    text: "Racing or worrying thoughts",
                  ),

                  _StressSign(
                    icon: Icons.battery_alert_outlined,
                    text: "Feeling tired or overwhelmed",
                  ),

                  _StressSign(
                    icon: Icons.mood_bad_outlined,
                    text: "Irritability or changes in mood",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 26),

            // --------------------------------------------------
            // THREE TECHNIQUES
            // --------------------------------------------------

            const Text(
              "3 Simple Techniques",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 10),

            _TechniqueCard(
              number: "01",
              icon: Icons.air,
              title: "Slow Breathing",
              description:
                  "Take slow, comfortable breaths and focus your attention "
                  "on the movement of your breathing.",
              buttonText: "Try It",
              onPressed: () {},
            ),

            const SizedBox(height: 10),

            _TechniqueCard(
              number: "02",
              icon: Icons.directions_walk_outlined,
              title: "Take a Short Break",
              description:
                  "Step away from what is causing stress and give yourself "
                  "a few quiet minutes to reset.",
              buttonText: "Read More",
              onPressed: () {},
            ),

            const SizedBox(height: 10),

            _TechniqueCard(
              number: "03",
              icon: Icons.edit_note_outlined,
              title: "Write It Down",
              description:
                  "Writing down your thoughts can help you identify what "
                  "is worrying you and organize your next steps.",
              buttonText: "Journal",
              onPressed: () {},
            ),

            const SizedBox(height: 26),

            // --------------------------------------------------
            // DAILY HABITS
            // --------------------------------------------------

            const Text(
              "Healthy Stress Habits",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEEF3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [
                  _HabitRow(
                    icon: Icons.nightlight_outlined,
                    title: "Prioritize sleep",
                    description:
                        "Keep a consistent sleep routine.",
                  ),

                  SizedBox(height: 12),

                  _HabitRow(
                    icon: Icons.directions_run_outlined,
                    title: "Stay active",
                    description:
                        "Gentle movement can support wellbeing.",
                  ),

                  SizedBox(height: 12),

                  _HabitRow(
                    icon: Icons.people_outline,
                    title: "Stay connected",
                    description:
                        "Talk to someone you trust when things feel difficult.",
                  ),

                  SizedBox(height: 12),

                  _HabitRow(
                    icon: Icons.water_drop_outlined,
                    title: "Look after yourself",
                    description:
                        "Eat regularly, hydrate, and make time to rest.",
                  ),
                ],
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

            const SizedBox(height: 20),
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
// STRESS SIGN
// ============================================================

class _StressSign extends StatelessWidget {
  final IconData icon;
  final String text;

  const _StressSign({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(
            icon,
            size: 19,
            color: const Color(0xFFFF8EAA),
          ),

          const SizedBox(width: 9),

          Text(
            text,
            style: const TextStyle(
              fontSize: 10,
              color: Color(0xFF665A5F),
            ),
          ),
        ],
      ),
    );
  }
}


// ============================================================
// TECHNIQUE CARD
// ============================================================

class _TechniqueCard extends StatelessWidget {
  final String number;
  final IconData icon;
  final String title;
  final String description;
  final String buttonText;
  final VoidCallback onPressed;

  const _TechniqueCard({
    required this.number,
    required this.icon,
    required this.title,
    required this.description,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              color: Color(0xFFE7F7F5),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Icon(
                icon,
                size: 21,
                color: Color(0xFF00877D),
              ),
            ),
          ),

          const SizedBox(width: 11),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      number,
                      style: const TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFF8EAA),
                      ),
                    ),

                    const SizedBox(width: 6),

                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 5),

                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 9,
                    color: Color(0xFF8D7A81),
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 7),

                GestureDetector(
                  onTap: onPressed,
                  child: Text(
                    buttonText,
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFAD4866),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


// ============================================================
// HABIT ROW
// ============================================================

class _HabitRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _HabitRow({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 18,
            color: const Color(0xFF00877D),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                description,
                style: const TextStyle(
                  fontSize: 9,
                  color: Color(0xFF8D7A81),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}