import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/cards/doctor_card.dart';
import '../../widgets/cards/emergency_card.dart';
import '../../widgets/sections/support_section.dart';
import '../settings/settings_screen.dart';

class HotlineScreen extends StatelessWidget {
  final ValueChanged<int>? onNavigate;

  const HotlineScreen({
    super.key,
    this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // ============================================================
      // APP BAR
      // ============================================================

      appBar: CustomAppBar(
        title: "Emergency & Support",
        showProfile: true,
        onProfilePressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SettingsScreen(
                onNavigate: onNavigate,
              ),
            ),
          );
        },
      ),

      // ============================================================
      // BODY
      // ============================================================

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(
          AppSpacing.screenPadding,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ========================================================
            // EMERGENCY
            // ========================================================

            const EmergencyCard(),

            const SizedBox(
              height: AppSpacing.sectionSpacing,
            ),

            // ========================================================
            // DOCTOR SUPPORT
            // ========================================================

            const DoctorCard(),

            const SizedBox(
              height: AppSpacing.sectionSpacing,
            ),

            // ========================================================
            // MENTAL HEALTH HOTLINES
            // ========================================================

            SupportSection(
              title: "Mental Health Hotlines",
              icon: Icons.psychology_rounded,
              items: const [
                SupportItem(
                  title: "Vandrevala Foundation",
                  subtitle: "1860-266-2345",
                  actionText: "Call",
                  actionIcon: Icons.call_rounded,
                ),
                SupportItem(
                  title: "Kiran Helpline",
                  subtitle: "1800-599-0019",
                  actionText: "Call",
                  actionIcon: Icons.call_rounded,
                ),
                SupportItem(
                  title: "iCall (TISS)",
                  subtitle: "022-25521111",
                  actionText: "Call",
                  actionIcon: Icons.call_rounded,
                ),
              ],
            ),

            const SizedBox(
              height: AppSpacing.sectionSpacing,
            ),

            // ========================================================
            // BLOOD DONATION
            // ========================================================

            SupportSection(
              title: "Blood Donation Centres",
              icon: Icons.bloodtype_rounded,
              items: const [
                SupportItem(
                  title: "Indian Red Cross Society",
                  subtitle: "1800-266-2345",
                  actionText: "Call",
                  actionIcon: Icons.call_rounded,
                ),
                SupportItem(
                  title: "Friends2Support",
                  subtitle: "Find Nearby Donors",
                  actionText: "Visit",
                  actionIcon: Icons.language_rounded,
                ),
                SupportItem(
                  title: "Rotary Blood Bank",
                  subtitle: "011-42277777",
                  actionText: "Call",
                  actionIcon: Icons.call_rounded,
                ),
              ],
            ),

            const SizedBox(
              height: AppSpacing.sectionSpacing,
            ),

            // ========================================================
            // CANCER TREATMENT HOSPITALS
            // ========================================================

            SupportSection(
              title: "Cancer Treatment Hospitals",
              icon: Icons.local_hospital_rounded,
              items: const [
                SupportItem(
                  title: "Tata Memorial Hospital",
                  subtitle: "Mumbai",
                  actionText: "Navigate",
                  actionIcon: Icons.location_on_rounded,
                ),
                SupportItem(
                  title: "AIIMS Oncology",
                  subtitle: "New Delhi",
                  actionText: "Navigate",
                  actionIcon: Icons.location_on_rounded,
                ),
                SupportItem(
                  title: "HCG Cancer Centre",
                  subtitle: "Bengaluru",
                  actionText: "Navigate",
                  actionIcon: Icons.location_on_rounded,
                ),
                SupportItem(
                  title: "Kidwai Memorial Institute",
                  subtitle: "Bengaluru",
                  actionText: "Navigate",
                  actionIcon: Icons.location_on_rounded,
                ),
              ],
            ),

            const SizedBox(
              height: AppSpacing.sectionSpacing,
            ),

            // ========================================================
            // DISCLAIMER
            // ========================================================

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(
                AppSpacing.lg,
              ),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppConstants.cardRadius),
                border: Border.all(
                  color: AppColors.border,
                ),
              ),
              child: const Text(
                "This platform does not provide medical diagnosis "
                "or emergency medical services.\n\n"
                "Always contact your nearest emergency service "
                "during a medical emergency.",
                textAlign: TextAlign.center,
                style: AppTextStyles.body,
              ),
            ),

            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }
}