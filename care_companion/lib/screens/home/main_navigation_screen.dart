import 'package:flutter/material.dart';

import '../../widgets/navigation/bottom_navigation.dart';
import '../resources/breast_cancer_screen.dart';
import '../hotline/hotline_screen.dart';
import '../auth/welcome_screen.dart';
import '../mental_wellbeing/wellbeing_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({
    super.key,
  });

  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();
}

class _MainNavigationScreenState
    extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  late final List<Widget> _screens = [
    WelcomeScreen(
      onNavigate: (index) {
        setState(() {
          _currentIndex = index;
        });
      },
    ),

    BreastCancerScreen(
      onBackToHome: () {
        setState(() {
          _currentIndex = 0;
        });
      },
    ),

    MentalWellbeingScreen(
      onBackToHome: () {
        setState(() {
          _currentIndex = 0;
        });
      },
    ),

    const HotlineScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),

      bottomNavigationBar: CareCompanionBottomNavigation(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}