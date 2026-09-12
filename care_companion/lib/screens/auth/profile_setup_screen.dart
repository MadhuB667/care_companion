import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../services/firestore_service.dart';
import '../../widgets/common/profile_avatar_picker.dart';
import '../home/main_navigation_screen.dart';
import '../settings/notification_screen.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() =>
      _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  final ImagePicker _imagePicker = ImagePicker();

  String? _selectedBloodGroup;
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
    } catch (e) {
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

    final storage = Supabase.instance.client.storage;

    await storage.from('profile-images').uploadBinary(
      filePath,
      bytes,
      fileOptions: FileOptions(
        upsert: true,
        contentType: _contentType(extension),
      ),
    );

    final imageUrl = storage
        .from('profile-images')
        .getPublicUrl(filePath);

    await Supabase.instance.client
        .from('profiles')
        .update({
          'profile_picture_url': imageUrl,
        })
        .eq('id', uid);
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

      if (permission == LocationPermission.denied) {
        permission =
            await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        if (!mounted) return;

        _showLocationMessage(
          'Location permission was not granted.',
          isError: true,
        );
        return;
      }

      if (permission == LocationPermission.deniedForever) {
        if (!mounted) return;

        await _showLocationSettingsDialog();
        return;
      }

      // Confirm that location access actually works.
      // Exact coordinates are NOT stored.
      await Geolocator.getCurrentPosition();

      if (!mounted) return;

      setState(() {
        _locationEnabled = true;
      });

      _showLocationMessage(
        'Location access enabled successfully.',
      );
    } catch (e) {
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
          title: const Text('Location is turned off'),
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
        backgroundColor:
            isError ? AppColors.error : AppColors.success,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // COMPLETE PROFILE SETUP
  // ---------------------------------------------------------------------------

  Future<void> _completeSetup() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final uid =
          Supabase.instance.client.auth.currentUser?.id;

      if (uid != null) {
        await FirestoreService().saveUserProfile(
          uid: uid,
          name: _nameController.text.trim(),
          age: int.tryParse(
                _ageController.text.trim(),
              ) ??
              0,
          bloodGroup: _selectedBloodGroup ?? '',
          email: _emailController.text.trim(),
        );

        // Save only the location preference.
        // Exact coordinates are intentionally not stored.
        try {
          await Supabase.instance.client
              .from('profiles')
              .update({
                'location_enabled': _locationEnabled,
              })
              .eq('id', uid);
        } catch (_) {
          // Optional column may not exist yet.
        }

        // Profile picture is optional.
        if (_selectedProfileImage != null) {
          try {
            await _uploadProfilePhoto(uid);
          } catch (_) {
            if (!mounted) return;

            setState(() => _isSaving = false);

            await _showPhotoUploadError();

            if (!mounted) return;

            setState(() => _isSaving = true);
          }
        }
      }

      if (!mounted) return;

      setState(() => _isSaving = false);

      await _showNotificationChoice();

      if (!mounted) return;
    } catch (e) {
      if (!mounted) return;

      setState(() => _isSaving = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to save profile: ${e.toString()}',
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
          title: const Text('Profile picture not saved'),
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
                  size: 25,
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Text(
                  'Stay Connected',
                  style: TextStyle(
                    fontSize: 20,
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
              fontSize: 14,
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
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
      backgroundColor: const Color(0xFFFFF8F8),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  24,
                  20,
                  24,
                  140,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () =>
                              Navigator.pop(context),
                          icon: const Icon(
                            Icons.arrow_back,
                            color: AppColors.primary,
                          ),
                        ),
                        const Text(
                          'CareCompanion',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      'Profile Setup',
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Let's personalize your care journey.",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // PROFILE PHOTO
                    Center(
                      child: ProfileAvatarPicker(
                        selectedImage:
                            _selectedProfileImage,
                        onTap: _pickProfilePhoto,
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Center(
                      child: Text(
                        'UPLOAD PROFILE PICTURE (OPTIONAL)',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                          color: Colors.black54,
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    // FULL NAME
                    _buildLabel('FULL NAME *'),
                    const SizedBox(height: 10),
                    _buildTextFormField(
                      controller: _nameController,
                      hint: 'Enter your full name',
                      validator: (v) {
                        if (v == null ||
                            v.trim().isEmpty) {
                          return 'Full name is required';
                        }

                        if (v.trim().length < 2) {
                          return 'Name must be at least 2 characters';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 24),

                    // AGE + BLOOD GROUP
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              _buildLabel('AGE *'),
                              const SizedBox(height: 10),
                              _buildTextFormField(
                                controller:
                                    _ageController,
                                hint: 'Years',
                                keyboardType:
                                    TextInputType.number,
                                validator: (v) {
                                  if (v == null ||
                                      v.trim().isEmpty) {
                                    return 'Age is required';
                                  }

                                  final age =
                                      int.tryParse(
                                    v.trim(),
                                  );

                                  if (age == null ||
                                      age < 1 ||
                                      age > 120) {
                                    return 'Enter valid age';
                                  }

                                  return null;
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              _buildLabel(
                                'BLOOD GROUP *',
                              ),
                              const SizedBox(height: 10),
                              _buildBloodGroupDropdown(),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // EMAIL
                    _buildLabel(
                      'EMAIL ADDRESS (OPTIONAL)',
                    ),
                    const SizedBox(height: 10),
                    _buildTextFormField(
                      controller: _emailController,
                      hint: 'example@email.com',
                      keyboardType:
                          TextInputType.emailAddress,
                      validator: (v) {
                        if (v != null &&
                            v.trim().isNotEmpty) {
                          if (!RegExp(
                            r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$',
                          ).hasMatch(
                            v.trim(),
                          )) {
                            return 'Enter a valid email';
                          }
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 40),

                    // LOCATION
                    _buildLocationCard(),

                    const SizedBox(height: 30),

                    // SECURITY INFO
                    Container(
                      padding:
                          const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color:
                            const Color(0xFFFFF0F2),
                        borderRadius:
                            BorderRadius.circular(24),
                        border: Border.all(
                          color:
                              const Color(0xFFF4B6C2),
                        ),
                      ),
                      child: const Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.verified_user,
                            color:
                                AppColors.primary,
                          ),
                          SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [
                                Text(
                                  'Your data is secure',
                                  style: TextStyle(
                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  'We use industry-standard encryption to ensure '
                                  'your personal health data stays private and '
                                  'accessible only to you.',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color:
                                        Colors.black54,
                                    height: 1.5,
                                  ),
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

              // COMPLETE SETUP
              Positioned(
                left: 24,
                right: 24,
                bottom: 24,
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed:
                        _isSaving
                            ? null
                            : _completeSetup,
                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          AppColors.primary,
                      disabledBackgroundColor:
                          const Color(0xFFB98A99),
                      padding:
                          const EdgeInsets.symmetric(
                        vertical: 20,
                      ),
                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(22),
                      ),
                    ),
                    child: _isSaving
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child:
                                CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                        : const Text(
                            'Complete Setup',
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // LOCATION CARD
  // ---------------------------------------------------------------------------

  Widget _buildLocationCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: 0.05,
            ),
            blurRadius: 12,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFFDF1F4),
                  borderRadius:
                      BorderRadius.circular(14),
                ),
                child: Icon(
                  _locationEnabled
                      ? Icons.location_on
                      : Icons.location_off,
                  color: _locationEnabled
                      ? const Color(0xFF006A63)
                      : AppColors.primary,
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Location Permissions',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                    Text(
                      '(OPTIONAL)',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            _locationEnabled
                ? 'Location access is enabled. You can use location-based features such as finding nearby care services.'
                : 'Enable location to help find nearby clinics, emergency centers, and wellness specialists tailored to your area.',
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black54,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed:
                  _locationLoading ||
                          _locationEnabled
                      ? null
                      : _enableLocation,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    const Color(0xFF006A63),
                disabledBackgroundColor:
                    _locationEnabled
                        ? const Color(0xFF006A63)
                            .withValues(alpha: 0.35)
                        : const Color(0xFF006A63)
                            .withValues(alpha: 0.5),
                padding:
                    const EdgeInsets.symmetric(
                  vertical: 18,
                ),
                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(18),
                ),
              ),
              child: _locationLoading
                  ? const SizedBox(
                      height: 23,
                      width: 23,
                      child:
                          CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    )
                  : Text(
                      _locationEnabled
                          ? 'Location Enabled'
                          : 'Enable Location',
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        letterSpacing: 1,
        color: Colors.black54,
      ),
    );
  }

  Widget _buildTextFormField({
    required TextEditingController controller,
    required String hint,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(20),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 1.5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(20),
          borderSide: const BorderSide(
            color: Colors.redAccent,
          ),
        ),
        focusedErrorBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(20),
          borderSide: const BorderSide(
            color: Colors.redAccent,
          ),
        ),
        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
      ),
    );
  }

  Widget _buildBloodGroupDropdown() {
    return DropdownButtonFormField<String>(
      initialValue: _selectedBloodGroup,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        enabledBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
        focusedBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(20),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 1.5,
          ),
        ),
        errorBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(20),
          borderSide: const BorderSide(
            color: Colors.redAccent,
          ),
        ),
        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 4,
        ),
      ),
      hint: const Text('Select'),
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
              child: Text(bg),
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