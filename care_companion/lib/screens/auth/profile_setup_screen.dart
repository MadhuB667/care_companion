import '../../main.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../services/firestore_service.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
import '../../widgets/common/custom_text_field.dart';
import '../../widgets/common/profile_avatar_picker.dart';
import '../home/main_navigation_screen.dart';
import '../settings/notification_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() =>
      _ProfileSetupScreenState();
}

class _ProfileSetupScreenState
    extends State<ProfileSetupScreen> {
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final ImagePicker _imagePicker = ImagePicker();

  String? _selectedBloodGroup;
  String? _selectedLanguageCode;
  XFile? _selectedProfileImage;

  bool _isSaving = false;
  bool _locationEnabled = false;
  bool _locationLoading = false;

  static const List<String> _bloodGroups = [
    'A+',
    'A-',
    'B+',
    'B-',
    'O+',
    'O-',
    'AB+',
    'AB-',
  ];

  static const List<_LanguageOption> _languages = [
    _LanguageOption(
      code: 'en',
      name: 'English',
    ),
    _LanguageOption(
      code: 'hi',
      name: 'हिन्दी',
    ),
    _LanguageOption(
      code: 'te',
      name: 'తెలుగు',
    ),
    _LanguageOption(
      code: 'ta',
      name: 'தமிழ்',
    ),
    _LanguageOption(
      code: 'kn',
      name: 'ಕನ್ನಡ',
    ),
    _LanguageOption(
      code: 'ml',
      name: 'മലയാളം',
    ),
    _LanguageOption(
      code: 'bn',
      name: 'বাংলা',
    ),
    _LanguageOption(
      code: 'mr',
      name: 'मराठी',
    ),
    _LanguageOption(
      code: 'gu',
      name: 'ગુજરાતી',
    ),
    _LanguageOption(
      code: 'pa',
      name: 'ਪੰਜਾਬੀ',
    ),
    _LanguageOption(
      code: 'ur',
      name: 'اردو',
    ),
    _LanguageOption(
      code: 'es',
      name: 'Español',
    ),
    _LanguageOption(
      code: 'fr',
      name: 'Français',
    ),
    _LanguageOption(
      code: 'de',
      name: 'Deutsch',
    ),
    _LanguageOption(
      code: 'pt',
      name: 'Português',
    ),
    _LanguageOption(
      code: 'it',
      name: 'Italiano',
    ),
    _LanguageOption(
      code: 'zh',
      name: '中文',
    ),
    _LanguageOption(
      code: 'ja',
      name: '日本語',
    ),
    _LanguageOption(
      code: 'ko',
      name: '한국어',
    ),
    _LanguageOption(
      code: 'ar',
      name: 'العربية',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadSavedLanguage();
  }

  Future<void> _loadSavedLanguage() async {
    final preferences =
        await SharedPreferences.getInstance();

    final savedLanguage =
        preferences.getString('selected_language');

    if (!mounted) return;

    setState(() {
      _selectedLanguageCode =
          savedLanguage ?? 'en';
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // PROFILE PHOTO
  // ---------------------------------------------------------------------------

  Future<void> _pickProfilePhoto() async {
    try {
      final image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1200,
        maxHeight: 1200,
      );

      if (image == null || !mounted) return;

      setState(() {
        _selectedProfileImage = image;
      });
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to select the profile picture. Please try again.',
          ),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  Future<void> _uploadProfilePhoto(String uid) async {
    final image = _selectedProfileImage;

    if (image == null) return;

    final bytes = await image.readAsBytes();

    final extension = image.name.contains('.')
        ? image.name.split('.').last.toLowerCase()
        : 'jpg';

    final filePath =
        '$uid/profile_${DateTime.now().millisecondsSinceEpoch}.$extension';

    final storage =
        Supabase.instance.client.storage;

    await storage.from('profile_images').uploadBinary(
      filePath,
      bytes,
      fileOptions: FileOptions(
        upsert: true,
        contentType: _contentType(extension),
      ),
    );

    await Supabase.instance.client
        .from('profiles')
        .update({
      'profile_image_path': filePath,
    }).eq('id', uid);
  }

  String _contentType(String extension) {
    switch (extension) {
      case 'png':
        return 'image/png';
      case 'webp':
        return 'image/webp';
      case 'gif':
        return 'image/gif';
      default:
        return 'image/jpeg';
    }
  }

  // ---------------------------------------------------------------------------
  // LANGUAGE
  // ---------------------------------------------------------------------------

  Future<void> _selectLanguage() async {
    final selected =
        await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(26),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.75,
            minChildSize: 0.45,
            maxChildSize: 0.9,
            builder: (
              context,
              scrollController,
            ) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(
                      AppSpacing.lg,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Choose your preferred language',
                            style:
                                AppTextStyles.sectionTitle,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.pop(
                              sheetContext,
                            );
                          },
                          icon: const Icon(
                            Icons.close,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                    ),
                    child: Align(
                      alignment:
                          Alignment.centerLeft,
                      child: Text(
                        'You can change this later in Settings.',
                        style: AppTextStyles.body,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Expanded(
                    child: ListView.separated(
                      controller:
                          scrollController,
                      padding:
                          const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.xs,
                        AppSpacing.lg,
                        AppSpacing.lg,
                      ),
                      itemCount: _languages.length,
                      separatorBuilder: (
                        context,
                        index,
                      ) =>
                          const SizedBox(height: AppSpacing.xs),
                      itemBuilder: (
                        context,
                        index,
                      ) {
                        final language =
                            _languages[index];

                        final isSelected =
                            _selectedLanguageCode ==
                                language.code;

                        return Material(
                          color: isSelected
                              ? AppColors.primary
                                  .withValues(
                                  alpha: 0.08,
                                )
                              : AppColors.surface,
                          borderRadius:
                              BorderRadius.circular(16),
                          child: InkWell(
                            borderRadius:
                                BorderRadius.circular(16),
                            onTap: () {
                              Navigator.pop(
                                sheetContext,
                                language.code,
                              );
                            },
                            child: Container(
                              padding:
                                  const EdgeInsets
                                      .symmetric(
                                horizontal: AppSpacing.md,
                                vertical: AppSpacing.sm,
                              ),
                              decoration:
                                  BoxDecoration(
                                borderRadius:
                                    BorderRadius.circular(
                                  16,
                                ),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.primary
                                      : AppColors.border,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      language.name,
                                      style:
                                          AppTextStyles
                                              .body
                                              .copyWith(
                                        color: AppColors
                                            .textPrimary,
                                        fontWeight:
                                            isSelected
                                                ? FontWeight
                                                    .w600
                                                : FontWeight
                                                    .normal,
                                      ),
                                    ),
                                  ),
                                  if (isSelected)
                                    const Icon(
                                      Icons
                                          .check_circle,
                                      color: AppColors
                                          .primary,
                                    ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
    );

    if (selected == null || !mounted) {
      return;
    }

    setState(() {
      _selectedLanguageCode = selected;
    });

    await _saveLanguagePreference(selected);
  }

  Future<void> _saveLanguagePreference(
    String languageCode,
  ) async {
    final preferences =
        await SharedPreferences.getInstance();

    await preferences.setString(
      'selected_language',
      languageCode,
    );

    appLocale.value = Locale(languageCode);

    try {
      final user =
          Supabase.instance.client.auth.currentUser;

      if (user != null) {
        await Supabase.instance.client
            .from('profiles')
            .update({
          'language': languageCode,
        }).eq('id', user.id);
      }
    } catch (_) {
      // Local preference remains saved even if
      // the profile update cannot be completed.
    }
  }

  String get _selectedLanguageName {
    final code =
        _selectedLanguageCode ?? 'en';

    for (final language in _languages) {
      if (language.code == code) {
        return language.name;
      }
    }

    return 'English';
  }

  // ---------------------------------------------------------------------------
  // LOCATION
  // ---------------------------------------------------------------------------

  Future<void> _enableLocation() async {
    if (_locationLoading) return;

    setState(() {
      _locationLoading = true;
    });

    try {
      final serviceEnabled =
          await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        if (!mounted) return;
        await _showLocationServiceDialog();
        return;
      }

      LocationPermission permission =
          await Geolocator.checkPermission();

      if (permission ==
          LocationPermission.denied) {
        permission =
            await Geolocator.requestPermission();
      }

      if (permission ==
          LocationPermission.denied) {
        if (!mounted) return;

        _showLocationMessage(
          'Location permission was not granted.',
          isError: true,
        );

        return;
      }

      if (permission ==
          LocationPermission.deniedForever) {
        if (!mounted) return;

        await _showLocationSettingsDialog();
        return;
      }

      await Geolocator.getCurrentPosition();

      if (!mounted) return;

      setState(() {
        _locationEnabled = true;
      });

      _showLocationMessage(
        'Location access enabled successfully.',
      );
    } catch (_) {
      if (!mounted) return;

      _showLocationMessage(
        'Unable to enable location. Please try again.',
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _locationLoading = false;
        });
      }
    }
  }

  Future<void> _showLocationServiceDialog() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Location is turned off',
          ),
          content: const Text(
            'Please turn on location services on your device '
            'or browser and try again.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(dialogContext);
                await Geolocator.openLocationSettings();
              },
              child: const Text('Open Settings'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showLocationSettingsDialog() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Location permission is blocked',
          ),
          content: const Text(
            'Location permission was previously denied. '
            'Please enable location access from your device '
            'or browser settings.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(dialogContext);
                await Geolocator.openAppSettings();
              },
              child: const Text('Open Settings'),
            ),
          ],
        );
      },
    );
  }

  void _showLocationMessage(
    String message, {
    bool isError = false,
  }) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError
            ? AppColors.error
            : AppColors.success,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // COMPLETE PROFILE SETUP
  // ---------------------------------------------------------------------------

  Future<void> _completeSetup() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedLanguageCode == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please choose your preferred language.',
          ),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final user =
          Supabase.instance.client.auth.currentUser;

      if (user == null) {
        throw Exception(
          'No authenticated user found. Please return to login and try again.',
        );
      }

      final uid = user.id;
      final firestoreService =
          FirestoreService();

      await firestoreService.saveUserProfile(
        uid: uid,
        name: _nameController.text.trim(),
        age: int.tryParse(
              _ageController.text.trim(),
            ) ??
            0,
        bloodGroup:
            _selectedBloodGroup ?? '',
        email:
            _emailController.text.trim(),
      );

      // Save preferred language locally.
      final preferences =
          await SharedPreferences.getInstance();

      await preferences.setString(
        'selected_language',
        _selectedLanguageCode!,
      );

      // Update the active app language immediately.
      appLocale.value = Locale(
        _selectedLanguageCode!,
      );

      // Save the language to the user's profile.
      await Supabase.instance.client
          .from('profiles')
          .update({
        'language': _selectedLanguageCode!,
      }).eq('id', uid);

      // Save only the location preference.
      // Exact coordinates are intentionally not stored.
      await firestoreService.saveUserPreferences(
        uid: uid,
        locationEnabled: _locationEnabled,
      );

      // Profile picture is optional.
      if (_selectedProfileImage != null) {
        try {
          await _uploadProfilePhoto(uid);
        } catch (_) {
          if (!mounted) return;

          setState(() {
            _isSaving = false;
          });

          await _showPhotoUploadError();

          if (!mounted) return;

          setState(() {
            _isSaving = true;
          });
        }
      }

      if (!mounted) return;

      setState(() {
        _isSaving = false;
      });

      await _showNotificationChoice();

      if (!mounted) return;
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isSaving = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to save profile: '
            '${e.toString().replaceFirst('Exception: ', '')}',
          ),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  Future<void> _showPhotoUploadError() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Profile picture not saved',
          ),
          content: const Text(
            'Your profile was saved successfully, but the '
            'profile picture could not be uploaded. You can '
            'add it later from Edit Profile.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Continue'),
            ),
          ],
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // NOTIFICATION CHOICE
  // ---------------------------------------------------------------------------

  Future<void> _showNotificationChoice() async {
    final choice = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
          ),
          titlePadding: const EdgeInsets.fromLTRB(
            24,
            24,
            24,
            8,
          ),
          contentPadding: const EdgeInsets.fromLTRB(
            24,
            8,
            24,
            8,
          ),
          actionsPadding: const EdgeInsets.fromLTRB(
            20,
            8,
            20,
            18,
          ),
          title: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(
                    alpha: 0.10,
                  ),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.notifications_outlined,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Text(
                  'Stay Connected',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          content: const Text(
            'Would you like to receive reminders and wellbeing '
            'updates from CareCompanion?\n\n'
            'You can choose exactly which types of notifications '
            'you want to receive. You can also change your '
            'preferences anytime in Settings.',
            style: TextStyle(
              color: AppColors.textSecondary,
              height: 1.55,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              child: const Text(
                'Maybe Later',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(18),
                ),
              ),
              child: const Text(
                'Choose Notifications',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    if (choice == true) {
      await _openNotificationPreferences();
    } else {
      _goToHome();
    }
  }

  Future<void> _openNotificationPreferences() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const NotificationScreen(),
      ),
    );

    if (!mounted) return;

    _goToHome();
  }

  void _goToHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const MainNavigationScreen(),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // BUILD
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'CareCompanion',
        showBackButton: true,
        onBackPressed: () => Navigator.pop(context),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding,
                  AppSpacing.sm,
                  AppSpacing.screenPadding,
                  100,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Profile Setup',
                      style: AppTextStyles.pageTitle,
                    ),

                    const SizedBox(height: AppSpacing.xs),

                    Text(
                      "Let's personalize your care journey.",
                      style: AppTextStyles.body,
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    // PROFILE PHOTO
                    Center(
                      child: ProfileAvatarPicker(
                        selectedImage: _selectedProfileImage,
                        onTap: _pickProfilePhoto,
                      ),
                    ),

                    const SizedBox(height: AppSpacing.sm),

                    Center(
                      child: Text(
                        'UPLOAD PROFILE PICTURE (OPTIONAL)',
                        style: AppTextStyles.body.copyWith(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                          fontSize: 11,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    // FULL NAME
                    CustomTextField(
                      controller: _nameController,
                      labelText: 'FULL NAME *',
                      hintText: 'Enter your full name',
                      prefixIcon: Icons.person_outline,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Full name is required';
                        }
                        if (v.trim().length < 2) {
                          return 'Name must be at least 2 characters';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: AppSpacing.md),

                    // AGE + BLOOD GROUP
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: _ageController,
                            labelText: 'AGE *',
                            hintText: 'Years',
                            prefixIcon: Icons.cake_outlined,
                            keyboardType: TextInputType.number,
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) {
                                return 'Age is required';
                              }
                              final age = int.tryParse(v.trim());
                              if (age == null || age < 1 || age > 120) {
                                return 'Enter valid age';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _buildBloodGroupDropdown(),
                        ),
                      ],
                    ),

                    const SizedBox(height: AppSpacing.md),

                    // EMAIL
                    CustomTextField(
                      controller: _emailController,
                      labelText: 'EMAIL ADDRESS (OPTIONAL)',
                      hintText: 'example@email.com',
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.done,
                      validator: (v) {
                        if (v != null && v.trim().isNotEmpty) {
                          if (!RegExp(
                            r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$',
                          ).hasMatch(v.trim())) {
                            return 'Enter a valid email';
                          }
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: AppSpacing.md),

                    // LANGUAGE
                    _buildLanguageSelector(),

                    const SizedBox(height: AppSpacing.xl),

                    // LOCATION
                    _buildLocationCard(),

                    const SizedBox(height: AppSpacing.lg),

                    // SECURITY INFO
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.06),
                        borderRadius:
                            BorderRadius.circular(AppConstants.cardRadius),
                        border: Border.all(
                          color: AppColors.border,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.verified_user_outlined,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Your data is secure',
                                  style: AppTextStyles.cardTitle.copyWith(
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.xs),
                                Text(
                                  'We use industry-standard encryption to ensure '
                                  'your personal health data stays private and '
                                  'accessible only to you.',
                                  style: AppTextStyles.body,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // COMPLETE SETUP BUTTON
              Positioned(
                left: AppSpacing.screenPadding,
                right: AppSpacing.screenPadding,
                bottom: AppSpacing.screenPadding,
                child: _isSaving
                    ? Container(
                        height: AppConstants.buttonHeight,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(
                            AppConstants.buttonRadius,
                          ),
                        ),
                        child: const Center(
                          child: SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          ),
                        ),
                      )
                    : PrimaryGradientButton(
                        text: 'Complete Setup',
                        onPressed: _completeSetup,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // LANGUAGE SELECTOR
  // ---------------------------------------------------------------------------

  Widget _buildLanguageSelector() {
    return InkWell(
      onTap: _selectLanguage,
      borderRadius: BorderRadius.circular(AppConstants.inputRadius),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppConstants.inputRadius),
          border: Border.all(
            color: _selectedLanguageCode == null
                ? AppColors.border
                : AppColors.primary,
            width: _selectedLanguageCode == null ? 1 : 1.5,
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.language_outlined,
              color: AppColors.primary,
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _selectedLanguageName,
                    style: AppTextStyles.body.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'You can change this later in Settings.',
                    style: AppTextStyles.body,
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_down,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // LOCATION CARD
  // ---------------------------------------------------------------------------

  Widget _buildLocationCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: (_locationEnabled
                          ? AppColors.secondary
                          : AppColors.primary)
                      .withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  _locationEnabled
                      ? Icons.location_on
                      : Icons.location_off,
                  color: _locationEnabled
                      ? AppColors.secondary
                      : AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Location Permissions',
                      style: AppTextStyles.cardTitle.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      '(OPTIONAL)',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.md),

          Text(
            _locationEnabled
                ? 'Location access is enabled. You can use location-based features such as finding nearby care services.'
                : 'Enable location to help find nearby clinics, emergency centers, and wellness specialists tailored to your area.',
            style: AppTextStyles.body,
          ),

          const SizedBox(height: AppSpacing.md),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: _locationLoading || _locationEnabled
                  ? null
                  : _enableLocation,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                padding: const EdgeInsets.symmetric(
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(AppConstants.buttonRadius),
                ),
              ),
              child: _locationLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      _locationEnabled
                          ? 'Location Enabled'
                          : 'Enable Location',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBloodGroupDropdown() {
    return DropdownButtonFormField<String>(
      initialValue: _selectedBloodGroup,
      decoration: InputDecoration(
        labelText: 'BLOOD GROUP *',
        hintText: 'Select',
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.inputRadius),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.inputRadius),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.inputRadius),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.inputRadius),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppConstants.inputRadius),
          borderSide: const BorderSide(
            color: AppColors.error,
            width: 2,
          ),
        ),
      ),
      hint: Text(
        'Select',
        style: AppTextStyles.body,
      ),
      validator: (v) {
        if (v == null || v.isEmpty) {
          return 'Required';
        }
        return null;
      },
      items: _bloodGroups
          .map(
            (bg) => DropdownMenuItem(
              value: bg,
              child: Text(
                bg,
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          )
          .toList(),
      onChanged: (value) {
        setState(() {
          _selectedBloodGroup = value;
        });
      },
    );
  }
}

class _LanguageOption {
  final String code;
  final String name;

  const _LanguageOption({
    required this.code,
    required this.name,
  });
}