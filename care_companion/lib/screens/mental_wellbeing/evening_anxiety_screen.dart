import 'package:flutter/material.dart';

import '../settings/settings_screen.dart';

class EveningAnxietyScreen extends StatelessWidget {
  const EveningAnxietyScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
            Navigator.pop(context);
          },
        ),

        title: const Text(
          "Wellbeing Article",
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

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 35),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --------------------------------------------------
            // ARTICLE TAG
            // --------------------------------------------------

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 9,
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

            const SizedBox(height: 12),

            // --------------------------------------------------
            // TITLE
            // --------------------------------------------------

            const Text(
              "Managing Evening Anxiety",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Simple routines for a calmer evening and a better night's rest.",
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFF9A7A83),
                height: 1.45,
              ),
            ),

            const SizedBox(height: 18),

            // --------------------------------------------------
            // ARTICLE INFO
            // --------------------------------------------------

            Row(
              children: [
                const Icon(
                  Icons.access_time_outlined,
                  size: 15,
                  color: Color(0xFF9A7A83),
                ),

                const SizedBox(width: 5),

                const Text(
                  "5 min read",
                  style: TextStyle(
                    fontSize: 9,
                    color: Color(0xFF9A7A83),
                  ),
                ),

                const SizedBox(width: 15),

                const Icon(
                  Icons.favorite_outline,
                  size: 15,
                  color: Color(0xFFFF7FA8),
                ),

                const SizedBox(width: 5),

                const Text(
                  "Mental wellbeing",
                  style: TextStyle(
                    fontSize: 9,
                    color: Color(0xFF9A7A83),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // --------------------------------------------------
            // INTRO CARD
            // --------------------------------------------------

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEEF3),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Text(
                "Evenings can sometimes feel harder when the day becomes "
                "quiet and worries have more room to surface. A gentle "
                "routine can help your mind transition from a busy day "
                "toward rest.",
                style: TextStyle(
                  fontSize: 11,
                  color: Color(0xFF705C63),
                  height: 1.55,
                ),
              ),
            ),

            const SizedBox(height: 28),

            // --------------------------------------------------
            // SECTION 1
            // --------------------------------------------------

            const Text(
              "1. Create a gentle transition",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 9),

            const Text(
              "Give yourself some time between finishing your day's "
              "responsibilities and going to bed. Lower the lights, "
              "put away work-related tasks, and choose something "
              "calming to focus on.",
              style: TextStyle(
                fontSize: 11,
                color: Color(0xFF806F75),
                height: 1.6,
              ),
            ),

            const SizedBox(height: 22),

            // --------------------------------------------------
            // SECTION 2
            // --------------------------------------------------

            const Text(
              "2. Try a breathing exercise",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 9),

            const Text(
              "Slow, comfortable breathing can help you shift your "
              "attention away from racing thoughts. Try the one-minute "
              "breathing exercise available in CareCompanion.",
              style: TextStyle(
                fontSize: 11,
                color: Color(0xFF806F75),
                height: 1.6,
              ),
            ),

            const SizedBox(height: 15),

            // Breathing tip
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.air,
                    color: Color(0xFF00877D),
                    size: 22,
                  ),

                  SizedBox(width: 10),

                  Expanded(
                    child: Text(
                      "Focus on making each breath slow and comfortable. "
                      "There is no need to force your breathing.",
                      style: TextStyle(
                        fontSize: 10,
                        color: Color(0xFF806F75),
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // --------------------------------------------------
            // SECTION 3
            // --------------------------------------------------

            const Text(
              "3. Write down your worries",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 9),

            const Text(
              "If your thoughts keep circling, write them down. You can "
              "also write one small action you can take tomorrow. "
              "This can help separate tonight's rest from tomorrow's tasks.",
              style: TextStyle(
                fontSize: 11,
                color: Color(0xFF806F75),
                height: 1.6,
              ),
            ),

            const SizedBox(height: 22),

            // --------------------------------------------------
            // SECTION 4
            // --------------------------------------------------

            const Text(
              "4. Keep your routine simple",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 9),

            const Text(
              "You don't need a perfect nighttime routine. Pick a few "
              "things that feel calming and realistic for you, and try "
              "to keep them consistent.",
              style: TextStyle(
                fontSize: 11,
                color: Color(0xFF806F75),
                height: 1.6,
              ),
            ),

            const SizedBox(height: 24),

            // --------------------------------------------------
            // EVENING CHECKLIST
            // --------------------------------------------------

            const Text(
              "A simple evening checklist",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 10),

            _ChecklistItem(
              icon: Icons.light_mode_outlined,
              text: "Dim bright lights",
            ),

            _ChecklistItem(
              icon: Icons.phone_android_outlined,
              text: "Take a break from screens",
            ),

            _ChecklistItem(
              icon: Icons.air,
              text: "Take a few slow breaths",
            ),

            _ChecklistItem(
              icon: Icons.edit_note_outlined,
              text: "Write down tomorrow's priorities",
            ),

            _ChecklistItem(
              icon: Icons.bedtime_outlined,
              text: "Give yourself time to wind down",
            ),

            const SizedBox(height: 28),

            // --------------------------------------------------
            // SUPPORT NOTE
            // --------------------------------------------------

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE7F7F5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.favorite_outline,
                    color: Color(0xFF00877D),
                    size: 21,
                  ),

                  SizedBox(width: 10),

                  Expanded(
                    child: Text(
                      "If anxiety is persistent, severe, or interfering "
                      "with your daily life, consider speaking with a "
                      "qualified mental health professional.",
                      style: TextStyle(
                        fontSize: 10,
                        color: Color(0xFF5D7773),
                        height: 1.5,
                      ),
                    ),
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

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}


// ============================================================
// CHECKLIST ITEM
// ============================================================

class _ChecklistItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ChecklistItem({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 19,
              color: const Color(0xFFFF8EAA),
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

            const Icon(
              Icons.check_circle_outline,
              size: 17,
              color: Color(0xFFB8A4AA),
            ),
          ],
        ),
      ),
    );
  }
}