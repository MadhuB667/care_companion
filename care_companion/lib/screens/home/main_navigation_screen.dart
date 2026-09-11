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

  void _navigateToTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  late final List<Widget> _screens = [
    // ============================================================
    // HOME
    // ============================================================

    WelcomeScreen(
      onNavigate: _navigateToTab,
    ),

    // ============================================================
    // RESOURCES
    // ============================================================

    BreastCancerScreen(
      onBackToHome: () {
        _navigateToTab(0);
      },
      onNavigate: _navigateToTab,
    ),

    // ============================================================
    // MENTAL WELLBEING
    // ============================================================

    MentalWellbeingScreen(
      onBackToHome: () {
        _navigateToTab(0);
      },
      onNavigate: _navigateToTab,
    ),

    // ============================================================
    // HOTLINE
    // ============================================================

    HotlineScreen(
      onNavigate: _navigateToTab,
    ),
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
        onTap: _navigateToTab,
      ),
    );
  }
}