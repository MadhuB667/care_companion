import 'package:flutter/material.dart';
import '../widgets/support_card.dart';

class BreastCancerScreen extends StatelessWidget {
  const BreastCancerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF7F8),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF4B6C2),
        elevation: 0,
        centerTitle: true,

        title: const Text(
          "Breast Cancer Support",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            /// PAGE TITLE
            const Text(
              "Awareness & Care",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xFF964261),
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Early detection, prevention, treatment guidance, survivorship resources, and emotional support for breast cancer patients and caregivers.",
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 30),

            /// CARD 1 - PREVENTION & AWARENESS
            SupportCard(

              icon: Icons.shield,

              iconColor: const Color(0xFF964261),

              title: "Prevention & Awareness",

              description:
                "Educational tools for screening schedules, self-exam techniques, and wellness tips.",
            ),

            const SizedBox(height: 20),

            /// CARD 2 - DURING TREATMENT
            SupportCard(

              icon: Icons.local_hospital,

              iconColor: const Color(0xFF964261),

              title: "During Treatment",

              description:
                  "Guidance for chemotherapy, recovery care, medication reminders, nutrition, and emotional wellness.",
            ),

            const SizedBox(height: 20),

            /// CARD 3 - SURVIVORSHIP
            SupportCard(

              icon: Icons.favorite,

              iconColor: const Color(0xFF964261),

              title: "Survivorship",

              description:
                  "Support for rebuilding confidence, lifestyle recovery, long-term monitoring, and emotional care.",
            ),

            const SizedBox(height: 20),

            /// CARD 4 - MENTAL WELLNESS
            SupportCard(

              icon: Icons.psychology,

              iconColor: const Color(0xFF964261),

              title: "Mental Wellness",

              description:
                  "Emotional support resources, stress management tools, guided breathing exercises, and mental health guidance throughout recovery.",
            ),

            const SizedBox(height: 30),

            /// BUTTON
            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {},

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF964261),

                  padding: const EdgeInsets.symmetric(
                    vertical: 18,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                child: const Text(
                  "Explore Resources",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}