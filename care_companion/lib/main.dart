import 'package:flutter/material.dart';

import 'screens/auth/login_screen.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const CareCompanionApp());
}

class CareCompanionApp extends StatelessWidget {
  const CareCompanionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CareCompanion',
      theme: AppTheme.lightTheme,

      home: const LoginScreen(),
    );
  }
}