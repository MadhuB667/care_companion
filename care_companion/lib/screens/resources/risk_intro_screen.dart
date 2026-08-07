import 'package:flutter/material.dart';

import '../../widgets/app_bar/custom_app_bar.dart';

class RiskIntroScreen extends StatelessWidget {
  const RiskIntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "Risk Assessment",
        showBackButton: true,
      ),
      body: const Center(
        child: Text(
          "Risk Assessment Intro Screen",
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}