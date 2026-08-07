import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(
        title: "Edit Profile",
        showBackButton: true,
      ),
      body: Center(
        child: Text(
          "Edit Profile\nComing Soon",
          textAlign: TextAlign.center,
          style: AppTextStyles.sectionTitle,
        ),
      ),
    );
  }
}