import 'package:flutter/material.dart';

class MentalWellbeingScreen extends StatelessWidget {
  const MentalWellbeingScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFF7FBFA),

      appBar: AppBar(

        backgroundColor: const Color(0xFF8FD7D2),

        elevation: 0,

        centerTitle: true,

        title: const Text(

          "Mental Wellbeing Support",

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

              "Mental Wellbeing & Emotional Care",

              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xFF006A63),
              ),
            ),

            const SizedBox(height: 10),

            const Text(

              "Support for emotional wellbeing, stress management, crisis care, and daily mental wellness.",

              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 30),

            /// CARD 1 - EMOTIONAL SUPPORT

            Container(

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius: BorderRadius.circular(24),

                boxShadow: [

                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ],
              ),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  const Icon(
                    Icons.favorite,
                    color: Color(0xFF006A63),
                    size: 40,
                  ),

                  const SizedBox(height: 16),

                  const Text(

                    "Emotional Support",

                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(

                    "Access emotional guidance, counseling support, and mental wellness resources.",

                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// CARD 2 - STRESS MANAGEMENT

            Container(

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius: BorderRadius.circular(24),

                boxShadow: [

                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ],
              ),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  const Icon(
                    Icons.spa,
                    color: Color(0xFF006A63),
                    size: 40,
                  ),

                  const SizedBox(height: 16),

                  const Text(

                    "Stress & Anxiety Management",

                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(

                    "Breathing exercises, mindfulness tools, and calming techniques for daily wellness.",

                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// CARD 3 - CRISIS HELP

            Container(

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius: BorderRadius.circular(24),

                boxShadow: [

                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ],
              ),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  const Icon(
                    Icons.call,
                    color: Color(0xFF006A63),
                    size: 40,
                  ),

                  const SizedBox(height: 16),

                  const Text(

                    "Crisis & Emergency Help",

                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(

                    "Quick access to emergency contacts, suicide prevention helplines, and crisis intervention support.",

                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// CARD 4 - DAILY WELLNESS

            Container(

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(

                color: Colors.white,

                borderRadius: BorderRadius.circular(24),

                boxShadow: [

                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ],
              ),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  const Icon(
                    Icons.self_improvement,
                    color: Color(0xFF006A63),
                    size: 40,
                  ),

                  const SizedBox(height: 16),

                  const Text(

                    "Daily Wellness Tools",

                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(

                    "Track moods, maintain journals, practice gratitude, and build healthy mental habits.",

                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black54,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// BUTTON

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: () {},

                style: ElevatedButton.styleFrom(

                  backgroundColor: const Color(0xFF006A63),

                  padding: const EdgeInsets.symmetric(
                    vertical: 18,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                child: const Text(

                  "Explore Mental Wellness",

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