import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import 'package:care_companion/core/localization/app_localizations.dart';
import '../../services/firestore_service.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../widgets/buttons/primary_gradient_button.dart';
import '../../widgets/common/custom_text_field.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _emailController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();

  String? _selectedBloodGroup;

  bool _isLoading = true;
  bool _isSaving = false;
  bool _isUploadingPhoto = false;
  bool _locationEnabled = false;
  bool _locationLoading = false;

  Uint8List? _profileImageBytes;
  String? _profileImageUrl;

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
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    try {
      final user = Supabase.instance.client.auth.currentUser;

      if (user == null) {
        if (mounted) {
          setState(() => _isLoading = false);
        }
        return;
      }

      final profile = await FirestoreService().getUserProfile(user.id);

      if (profile != null && mounted) {
        _nameController.text = profile['name']?.toString() ?? '';
        _ageController.text = profile['age']?.toString() ?? '';
        _emailController.text = profile['email']?.toString() ?? '';

        final bloodGroup =
            profile['bloodGroup']?.toString() ??
            profile['blood_group']?.toString();

        if (_bloodGroups.contains(bloodGroup)) {
          _selectedBloodGroup = bloodGroup;
        }

        final imagePath =
            profile['profile_image_path']?.toString();

        if (imagePath != null && imagePath.isNotEmpty) {
          try {
            final signedUrl = await Supabase.instance.client.storage
                .from('profile_images')
                .createSignedUrl(
                  imagePath,
                  60 * 60,
                );

            if (mounted) {
              setState(() {
                _profileImageUrl = signedUrl;
              });
            }
          } catch (e) {
            debugPrint('Unable to load profile image: $e');
          }
        }

        final locationValue =
            profile['location_enabled'] ??
            profile['locationEnabled'];

        if (locationValue is bool) {
          _locationEnabled = locationValue;
        }
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.failedToUpdateProfile(e.toString()),
            ),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  // ---------------------------------------------------------------------------
  // PROFILE PHOTO
  // ---------------------------------------------------------------------------

  Future<void> _pickProfilePhoto() async {
    if (_isUploadingPhoto) return;

    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 800,
        maxHeight: 800,
      );

      if (image == null) return;

      final bytes = await image.readAsBytes();

      if (!mounted) return;

      // Show the selected image immediately.
      setState(() {
        _profileImageBytes = bytes;
      });

      // Upload it in the background.
      await _uploadProfilePhoto(
        bytes,
        image.name,
      );
    } catch (e, stackTrace) {
      debugPrint('PROFILE PHOTO ERROR: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      _showMessage(
        AppLocalizations.of(context).unableToSelectProfilePicture,
        isError: true,
      );
    }
  }

  Future<void> _uploadProfilePhoto(
    Uint8List bytes,
    String fileName,
  ) async {
    final user = Supabase.instance.client.auth.currentUser;

    if (user == null) {
      if (mounted) {
        _showMessage(
          AppLocalizations.of(context).pleaseLogInAgainToUpdateProfilePicture,
          isError: true,
        );
      }
      return;
    }

    if (!mounted) return;

    setState(() {
      _isUploadingPhoto = true;
    });

    try {
      final supabase = Supabase.instance.client;

      final extension = _getFileExtension(fileName);

      final storagePath =
          '${user.id}/profile_${DateTime.now().millisecondsSinceEpoch}.$extension';

      // Upload to the correct private bucket.
      await supabase.storage
          .from('profile_images')
          .uploadBinary(
            storagePath,
            bytes,
            fileOptions: FileOptions(
              contentType: _contentType(extension),
              upsert: true,
            ),
          );

      debugPrint(
        'PROFILE IMAGE UPLOAD SUCCESS: $storagePath',
      );

      // Save only the storage path in the profiles table.
      await supabase
          .from('profiles')
          .update({
            'profile_image_path': storagePath,
          })
          .eq('id', user.id);

      debugPrint(
        'PROFILE IMAGE PATH SAVED SUCCESSFULLY: $storagePath',
      );

    } catch (e, stackTrace) {
      debugPrint('PROFILE IMAGE ERROR: $e');
      debugPrintStack(stackTrace: stackTrace);

      if (!mounted) return;

      _showMessage(
        AppLocalizations.of(context).profilePictureCouldNotBeSaved,
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isUploadingPhoto = false;
        });
      }
    }
  }

  String _getFileExtension(String fileName) {
    final parts = fileName.split('.');

    if (parts.length > 1) {
      return parts.last.toLowerCase();
    }

    return 'jpg';
  }

  String _contentType(String extension) {
    switch (extension) {
      case 'png':
        return 'image/png';
      case 'webp':
        return 'image/webp';
      case 'gif':
        return 'image/gif';
      case 'jpg':
      case 'jpeg':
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
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        if (!mounted) return;
        _showMessage(
          AppLocalizations.of(context).locationPermissionNotGranted,
          isError: true,
        );
        return;
      }

      if (permission == LocationPermission.deniedForever) {
        await _showLocationSettingsDialog();
        return;
      }

      final position =
          await Geolocator.getCurrentPosition();

      debugPrint(
        'Location permission enabled: '
        '${position.latitude}, ${position.longitude}',
      );

      if (!mounted) return;

      setState(() {
        _locationEnabled = true;
      });

      await _saveLocationPreference(true);

      if (!mounted) return;

      _showMessage(
        AppLocalizations.of(context).locationAccessEnabledSuccess,
      );
    } catch (e) {
      if (!mounted) return;

      _showMessage(
        AppLocalizations.of(context).unableToEnableLocation,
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

  Future<void> _disableLocation() async {
    if (_locationLoading) return;

    setState(() {
      _locationLoading = true;
      _locationEnabled = false;
    });

    try {
      await _saveLocationPreference(false);

      if (!mounted) return;

      _showMessage(
        AppLocalizations.of(context).locationAccessDisabledTitle,
      );
    } catch (_) {
      if (!mounted) return;

      _showMessage(
        AppLocalizations.of(context).couldNotSaveNotificationPreference,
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

  Future<void> _saveLocationPreference(
    bool enabled,
  ) async {
    final user =
        Supabase.instance.client.auth.currentUser;

    if (user == null) {
      return;
    }

    try {
      await Supabase.instance.client
          .from('profiles')
          .update({
            'location_enabled': enabled,
          })
          .eq('id', user.id);
    } catch (e) {
      debugPrint(
        'Unable to save location preference: $e',
      );
    }
  }

  Future<void> _showLocationServiceDialog() async {
    final l10n = AppLocalizations.of(context);
    await showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.locationAccessDisabledTitle),
          content: Text(l10n.locationAccessDisabledMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancelButton),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                await Geolocator.openLocationSettings();
              },
              child: Text(l10n.settingsTitle),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showLocationSettingsDialog() async {
    final l10n = AppLocalizations.of(context);
    await showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.locationAccessDisabledTitle),
          content: Text(l10n.locationAccessDisabledMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.cancelButton),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                await Geolocator.openAppSettings();
              },
              child: Text(l10n.settingsTitle),
            ),
          ],
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // SAVE PROFILE
  // ---------------------------------------------------------------------------

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final user =
        Supabase.instance.client.auth.currentUser;

    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context).pleaseLogInAgainToUpdateProfile,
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
      await FirestoreService().saveUserProfile(
        uid: user.id,
        name: _nameController.text.trim(),
        age: int.parse(
          _ageController.text.trim(),
        ),
        bloodGroup: _selectedBloodGroup!,
        email: _emailController.text.trim(),
      );

      await _saveLocationPreference(
        _locationEnabled,
      );

      if (!mounted) return;

      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.profileUpdatedSuccess,
          ),
          backgroundColor: AppColors.success,
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.failedToUpdateProfile(e.toString()),
          ),
          backgroundColor: AppColors.error,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  void _showMessage(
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
  // UI
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: l10n.editProfileTitle,
        showBackButton: true,
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            )
          : Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(
                  AppSpacing.lg,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.border,
                                width: 2,
                              ),
                            ),
                            child: ClipOval(
                              child: _buildProfileImage(),
                            ),
                          ),
                          Positioned(
                            right: -2,
                            bottom: -2,
                            child: GestureDetector(
                              onTap: _isUploadingPhoto
                                  ? null
                                  : _pickProfilePhoto,
                              child: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 3,
                                  ),
                                ),
                                child: _isUploadingPhoto
                                    ? const Padding(
                                        padding:
                                            EdgeInsets.all(9),
                                        child:
                                            CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Icon(
                                        Icons
                                            .camera_alt_rounded,
                                        color: Colors.white,
                                        size: 19,
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Center(
                      child: Text(
                        l10n.tapCameraToAddPhotoHint,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Center(
                      child: Text(
                        l10n.yourProfileSection,
                        style: AppTextStyles.sectionTitle,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),

                    CustomTextField(
                      controller: _nameController,
                      labelText: l10n.fullNameLabel,
                      hintText: l10n.enterFullNameHint,
                      prefixIcon: Icons.person_outline,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty) {
                          return l10n.fullNameRequiredError;
                        }

                        if (value.trim().length < 2) {
                          return l10n.nameTooShortError;
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    CustomTextField(
                      controller: _ageController,
                      labelText: l10n.ageLabel,
                      hintText: l10n.enterAgeHint,
                      prefixIcon: Icons.cake_outlined,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty) {
                          return l10n.ageRequiredError;
                        }

                        final age =
                            int.tryParse(value.trim());

                        if (age == null ||
                            age < 1 ||
                            age > 120) {
                          return l10n.pleaseEnterValidAge;
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    DropdownButtonFormField<String>(
                      initialValue: _selectedBloodGroup,
                      decoration: InputDecoration(
                        labelText: l10n.bloodGroupLabel,
                        hintText: l10n.selectBloodGroupHint,
                        prefixIcon: const Icon(
                          Icons.water_drop_outlined,
                          color: AppColors.primary,
                        ),
                        filled: true,
                        fillColor: AppColors.surface,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                          vertical: AppSpacing.md + 2,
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
                          borderSide: const BorderSide(color: AppColors.primary, width: 2),
                        ),
                      ),
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty) {
                          return l10n.bloodGroupRequiredError;
                        }

                        return null;
                      },
                      items: _bloodGroups
                          .map(
                            (group) => DropdownMenuItem<String>(
                              value: group,
                              child: Text(group),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedBloodGroup = value;
                        });
                      },
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    CustomTextField(
                      controller: _emailController,
                      labelText: l10n.emailAddressLabel,
                      hintText: l10n.emailAddressHint,
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.done,
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty) {
                          return null;
                        }

                        final emailRegex = RegExp(
                          r'^[\w\-.]+@([\w-]+\.)+[\w-]{2,4}$',
                        );

                        if (!emailRegex.hasMatch(
                          value.trim(),
                        )) {
                          return l10n.pleaseEnterValidEmail;
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: AppSpacing.xl),
                    _buildLocationCard(l10n),
                    const SizedBox(height: AppSpacing.xl),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(
                        AppSpacing.lg,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(AppConstants.cardRadius),
                        border: Border.all(
                          color: AppColors.border,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.verified_user_outlined,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              l10n.profileSecuredNotice,
                              style: AppTextStyles.body,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    _isSaving
                        ? const SizedBox(
                            height: 50,
                            child: Center(
                              child: CircularProgressIndicator(
                                color: AppColors.primary,
                              ),
                            ),
                          )
                        : PrimaryGradientButton(
                            text: l10n.saveChangesButton,
                            onPressed: _saveProfile,
                          ),

                    const SizedBox(height: AppSpacing.xl),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildProfileImage() {
    if (_profileImageBytes != null) {
      return Image.memory(
        _profileImageBytes!,
        fit: BoxFit.cover,
        width: 120,
        height: 120,
      );
    }

    if (_profileImageUrl != null &&
        _profileImageUrl!.isNotEmpty) {
      return Image.network(
        _profileImageUrl!,
        fit: BoxFit.cover,
        width: 120,
        height: 120,
        errorBuilder:
            (context, error, stackTrace) {
          return const Icon(
            Icons.person_rounded,
            size: 60,
            color: AppColors.primary,
          );
        },
      );
    }

    return const Icon(
      Icons.person_rounded,
      size: 60,
      color: AppColors.primary,
    );
  }

  Widget _buildLocationCard(AppLocalizations l10n) {
    return Container(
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
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.center,
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: _locationEnabled
                  ? const Color(0xFFEAF8F6)
                  : const Color(0xFFFDF1F4),
              borderRadius:
                  BorderRadius.circular(14),
            ),
            child: Icon(
              _locationEnabled
                  ? Icons.location_on_rounded
                  : Icons.location_off_rounded,
              color: _locationEnabled
                  ? AppColors.secondary
                  : AppColors.primary,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  _locationEnabled
                      ? l10n.locationEnabledTitle
                      : l10n.enableLocationTitle,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _locationEnabled
                      ? l10n.locationEnabledDesc
                      : l10n.allowLocationDesc,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (_locationLoading)
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: AppColors.primary,
              ),
            )
          else
            Switch(
              value: _locationEnabled,
              activeThumbColor:
                  AppColors.primary,
              onChanged: (value) {
                if (value) {
                  _enableLocation();
                } else {
                  _disableLocation();
                }
              },
            ),
        ],
      ),
    );
  }
}