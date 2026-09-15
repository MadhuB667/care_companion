import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import 'package:care_companion/core/localization/app_localizations.dart';
import '../../services/firestore_service.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/profile/profile_info_card.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  Map<String, dynamic>? _userData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final uid = Supabase.instance.client.auth.currentUser?.id;
    if (uid != null) {
      final profile = await FirestoreService().getUserProfile(uid);
      if (mounted) {
        setState(() {
          _userData = profile;
          _isLoading = false;
        });
      }
    } else {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: l10n.myProfileTitle,
        showBackButton: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _userData == null
              ? Center(
                  child: Text(
                    l10n.noProfileDataFound,
                    style: AppTextStyles.body,
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 50,
                        backgroundColor: AppColors.primary,
                        child: Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 50,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        _userData!['name'] ?? 'User',
                        style: AppTextStyles.sectionTitle.copyWith(
                          fontSize: 22,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      ProfileInfoCard(
                        title: l10n.personalInformationSection,
                        icon: Icons.person_outline,
                        items: [
                          {
                            'label': l10n.ageItemLabel,
                            'value': '${_userData!['age'] ?? '-'}',
                          },
                          {
                            'label': l10n.bloodGroupItemLabel,
                            'value': _userData!['bloodGroup'] ?? '-',
                          },
                          {
                            'label': l10n.emailItemLabel,
                            'value': _userData!['email'] ?? l10n.notProvidedLabel,
                          },
                        ],
                      ),
                    ],
                  ),
                ),
    );
  }
}
