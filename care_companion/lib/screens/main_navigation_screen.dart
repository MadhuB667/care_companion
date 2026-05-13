import 'package:flutter/material.dart';

import 'welcome_screen.dart';
import 'breast_cancer_screen.dart';
import 'mental_health_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();
}

class _MainNavigationScreenState
    extends State<MainNavigationScreen> {

  int currentIndex = 0;

  final List<Widget> screens = [

    const WelcomeScreen(),
    const BreastCancerScreen(),
    const MentalHealthScreen(),

    const Center(
      child: Text(
        "Emergency Hotline Screen",
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: currentIndex,

        selectedItemColor: const Color(0xFF964261),

        unselectedItemColor: Colors.grey,

        backgroundColor: Colors.white,

        type: BottomNavigationBarType.fixed,

        onTap: (index) {

          setState(() {

            currentIndex = index;
          });
        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: "Resources",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.psychology),
            label: "Mental Health",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.call),
            label: "Hotline",
          ),
        ],
      ),
    );
  }
}