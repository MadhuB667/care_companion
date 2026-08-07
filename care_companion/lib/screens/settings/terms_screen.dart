import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(
        title: "Terms of Service",
        showBackButton: true,
      ),
      body: Center(
        child: Text(
          "Terms of Service\nComing Soon",
          textAlign: TextAlign.center,
          style: AppTextStyles.sectionTitle,
        ),
      ),
    );
  }
}