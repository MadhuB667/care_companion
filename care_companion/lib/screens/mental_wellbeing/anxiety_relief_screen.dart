import 'package:flutter/material.dart';

import '../settings/settings_screen.dart';

class AnxietyReliefScreen extends StatelessWidget {
  const AnxietyReliefScreen({super.key});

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
            // PAGE TITLE
            // --------------------------------------------------

            const Text(
              "Anxiety Relief",
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF00877D),
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "Simple tools to help you calm your mind and manage anxious moments.",
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF9A7A83),
                height: 1.4,
              ),
            ),

            const SizedBox(height: 22),

            // --------------------------------------------------
            // BREATHE & RESET
            // --------------------------------------------------

            const Text(
              "Breathe & Reset",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: const Color(0xFFFFE8EF),
                ),
              ),
              child: Column(
                children: [
                  // Breathing circle
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFFF8EAA),
                        width: 2,
                      ),
                    ),
                    child: Container(
                      margin: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFFFFB0C4)
                                .withValues(alpha: 0.65),
                            const Color(0xFF7BD8D0)
                                .withValues(alpha: 0.65),
                          ],
                        ),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.air,
                          size: 30,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  const Text(
                    "4-7-8 Technique",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    "Find a comfortable position and follow the rhythm to calm your nervous system.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10,
                      color: Color(0xFF9A7A83),
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 12),

                  ElevatedButton(
                    onPressed: () {
                      // Breathing session will be connected later.
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFF8EAA),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 11,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                    ),
                    child: const Text(
                      "Start Session",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 26),

            // --------------------------------------------------
            // GROUNDING TECHNIQUE
            // --------------------------------------------------

            const Text(
              "Grounding Technique",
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "5-4-3-2-1 Method",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    "Anchor yourself in the present using your five senses.",
                    style: TextStyle(
                      fontSize: 10,
                      color: Color(0xFF9A7A83),
                    ),
                  ),

                  const SizedBox(height: 14),

                  _GroundingRow(
                    number: "5",
                    text: "Things you can see",
                  ),

                  _GroundingRow(
                    number: "4",
                    text: "Things you can touch",
                  ),

                  _GroundingRow(
                    number: "3",
                    text: "Things you can hear",
                  ),

                  _GroundingRow(
                    number: "2",
                    text: "Things you can smell",
                  ),

                  _GroundingRow(
                    number: "1",
                    text: "Thing you can taste",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 26),

            // --------------------------------------------------
            // JOURNALING PROMPTS
            // --------------------------------------------------

            const Text(
              "Journaling Prompts",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 10),

            _JournalCard(
              icon: Icons.edit_note_outlined,
              text: "What is one thing making me feel safe right now?",
            ),

            const SizedBox(height: 9),

            _JournalCard(
              icon: Icons.favorite_outline,
              text: "What would I tell a friend who felt this way?",
            ),

            const SizedBox(height: 26),

            // --------------------------------------------------
            // SOOTHING SOUNDS
            // --------------------------------------------------

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Soothing Sounds",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                TextButton(
                  onPressed: () {},
                  child: const Text(
                    "View All",
                    style: TextStyle(
                      fontSize: 9,
                      color: Color(0xFFAD4866),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 4),

            _SoundCard(
              icon: Icons.water_drop_outlined,
              title: "Ocean Waves",
              subtitle: "12:00 • Nature Therapy",
            ),

            const SizedBox(height: 9),

            _SoundCard(
              icon: Icons.forest_outlined,
              title: "Forest Rain",
              subtitle: "25:30 • Deep Sleep",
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
// GROUNDING ROW
// ============================================================

class _GroundingRow extends StatelessWidget {
  final String number;
  final String text;

  const _GroundingRow({
    required this.number,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 27,
            height: 27,
            decoration: const BoxDecoration(
              color: Color(0xFFE6FAF7),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF00877D),
                ),
              ),
            ),
          ),

          const SizedBox(width: 10),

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
// JOURNAL CARD
// ============================================================

class _JournalCard extends StatelessWidget {
  final IconData icon;
  final String text;

  const _JournalCard({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.edit_note_outlined,
            color: Color(0xFF56CFC7),
            size: 23,
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 10,
                color: Color(0xFF665A5F),
              ),
            ),
          ),

          TextButton(
            onPressed: () {},
            child: const Text(
              "Write",
              style: TextStyle(
                fontSize: 9,
                color: Color(0xFFAD4866),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


// ============================================================
// SOUND CARD
// ============================================================

class _SoundCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _SoundCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: const Color(0xFFE7F7F5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF00877D),
              size: 22,
            ),
          ),

          const SizedBox(width: 11),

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

                const SizedBox(height: 3),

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

          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: Color(0xFFFFEAF0),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.play_arrow_rounded,
              color: Color(0xFFAD4866),
              size: 18,
            ),
          ),
        ],
      ),
    );
  }
}