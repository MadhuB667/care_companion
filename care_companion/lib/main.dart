import 'package:flutter/material.dart';
import 'screens/main_navigation_screen.dart';

void main() {
  runApp(const CareCompanionApp());
}

class CareCompanionApp extends StatelessWidget {
  const CareCompanionApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'Care Companion',

      theme: ThemeData(
        primaryColor: const Color(0xFFF4B6C2),
      ),

      home: const MainNavigationScreen(),
    );
  }
}