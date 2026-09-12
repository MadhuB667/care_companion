//import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';
import '../../services/firestore_service.dart';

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

      final profile =
          await FirestoreService().getUserProfile(user.id);

      if (profile != null && mounted) {
        _nameController.text =
            profile['name']?.toString() ?? '';

        _ageController.text =
            profile['age']?.toString() ?? '';

        _emailController.text =
            profile['email']?.toString() ?? '';

        final bloodGroup =
            profile['bloodGroup']?.toString() ??
                profile['blood_group']?.toString();

        if (_bloodGroups.contains(bloodGroup)) {
          _selectedBloodGroup = bloodGroup;
        }

        final imageUrl =
            profile['profile_picture_url']?.toString() ??
                profile['profilePictureUrl']?.toString() ??
                profile['avatar_url']?.toString();

        if (imageUrl != null && imageUrl.isNotEmpty) {
          _profileImageUrl = imageUrl;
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
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Unable to load your profile: $e',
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

      setState(() {
        _profileImageBytes = bytes;
      });

      await _uploadProfilePhoto(
        bytes,
        image.name,
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Unable to select profile picture: $e',
          ),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  Future<void> _uploadProfilePhoto(
    Uint8List bytes,
    String fileName,
  ) async {
    final user = Supabase.instance.client.auth.currentUser;

    if (user == null) {
      _showMessage(
        'Please log in again to update your profile picture.',
        isError: true,
      );
      return;
    }

    setState(() {
      _isUploadingPhoto = true;
    });

    try {
      final supabase = Supabase.instance.client;

      final extension = _getFileExtension(fileName);

      final storagePath =
          '${user.id}/profile_${DateTime.now().millisecondsSinceEpoch}.$extension';

      await supabase.storage
          .from('profile-images')
          .uploadBinary(
            storagePath,
            bytes,
            fileOptions: FileOptions(
              contentType: _contentType(extension),
              upsert: true,
            ),
          );

      final publicUrl = supabase.storage
          .from('profile-images')
          .getPublicUrl(storagePath);

      await supabase
          .from('profiles')
          .update({
            'profile_picture_url': publicUrl,
          })
          .eq('id', user.id);

      if (!mounted) return;

      setState(() {
        _profileImageUrl = publicUrl;
      });

      _showMessage(
        'Profile picture updated successfully.',
      );
    } catch (e) {
      if (!mounted) return;

      _showMessage(
        'Profile picture selected, but could not be saved online. '
        'Please check the profile-images storage setup.',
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
        permission =
            await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        _showMessage(
          'Location permission was not granted.',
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

      // We only use this to confirm that location access works.
      // We do not store the user's exact coordinates.
      debugPrint(
        'Location permission enabled: '
        '${position.latitude}, ${position.longitude}',
      );

      if (!mounted) return;

      setState(() {
        _locationEnabled = true;
      });

      // Save the location preference immediately.
      await _saveLocationPreference(true);

      if (!mounted) return;

      _showMessage(
        'Location access enabled successfully.',
      );
    } catch (e) {
      if (!mounted) return;

      _showMessage(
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
        'Location access disabled.',
      );
    } catch (_) {
      if (!mounted) return;

      _showMessage(
        'Could not update location preference.',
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
      // The location preference is optional.
      //
      // Do not break the rest of the profile screen if
      // the location_enabled column is not available yet.
      debugPrint(
        'Unable to save location preference: $e',
      );
    }
  }

  Future<void> _showLocationServiceDialog() async {
    await showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Location is turned off'),
          content: const Text(
            'Please turn on location services on your device '
            'or browser and try again.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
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
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Location permission is blocked',
          ),
          content: const Text(
            'Location permission was permanently denied. '
            'Please enable location access from your device '
            'or browser settings.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                await Geolocator.openAppSettings();
              },
              child: const Text('Open Settings'),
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
        const SnackBar(
          content: Text(
            'Please log in again to update your profile.',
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

      // Save location preference as part of the profile as well.
      // Only the enabled/disabled preference is stored.
      await _saveLocationPreference(
        _locationEnabled,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Profile updated successfully.',
          ),
          backgroundColor: AppColors.success,
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to update profile: $e',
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
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: const CustomAppBar(
        title: 'Edit Profile',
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
                    // ---------------------------------------------------------
                    // PROFILE PHOTO
                    // ---------------------------------------------------------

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
                                  color:
                                      AppColors.primary,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 3,
                                  ),
                                ),

                                child:
                                    _isUploadingPhoto
                                        ? const Padding(
                                            padding:
                                                EdgeInsets.all(
                                              9,
                                            ),
                                            child:
                                                CircularProgressIndicator(
                                              color:
                                                  Colors.white,
                                              strokeWidth:
                                                  2,
                                            ),
                                          )
                                        : const Icon(
                                            Icons
                                                .camera_alt_rounded,
                                            color:
                                                Colors.white,
                                            size: 19,
                                          ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Center(
                      child: Text(
                        'Tap the camera icon to add a profile picture',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color:
                              AppColors.textSecondary,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Center(
                      child: Text(
                        'Your Profile',
                        style:
                            AppTextStyles.sectionTitle,
                      ),
                    ),

                    const SizedBox(height: 32),

                    // ---------------------------------------------------------
                    // FULL NAME
                    // ---------------------------------------------------------

                    _buildLabel('FULL NAME'),

                    const SizedBox(height: 8),

                    _buildTextField(
                      controller:
                          _nameController,
                      hint:
                          'Enter your full name',
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty) {
                          return 'Full name is required';
                        }

                        if (value.trim().length < 2) {
                          return 'Name must be at least 2 characters';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // ---------------------------------------------------------
                    // AGE
                    // ---------------------------------------------------------

                    _buildLabel('AGE'),

                    const SizedBox(height: 8),

                    _buildTextField(
                      controller:
                          _ageController,
                      hint: 'Enter your age',
                      keyboardType:
                          TextInputType.number,
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty) {
                          return 'Age is required';
                        }

                        final age =
                            int.tryParse(
                          value.trim(),
                        );

                        if (age == null ||
                            age < 1 ||
                            age > 120) {
                          return 'Enter a valid age';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // ---------------------------------------------------------
                    // BLOOD GROUP
                    // ---------------------------------------------------------

                    _buildLabel(
                      'BLOOD GROUP',
                    ),

                    const SizedBox(height: 8),

                    DropdownButtonFormField<String>(
                      initialValue:
                          _selectedBloodGroup,

                      decoration:
                          _inputDecoration(
                        'Select blood group',
                      ),

                      validator: (value) {
                        if (value == null ||
                            value.isEmpty) {
                          return 'Blood group is required';
                        }

                        return null;
                      },

                      items: _bloodGroups
                          .map(
                            (group) =>
                                DropdownMenuItem<
                                    String>(
                              value: group,
                              child:
                                  Text(group),
                            ),
                          )
                          .toList(),

                      onChanged: (value) {
                        setState(() {
                          _selectedBloodGroup =
                              value;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    // ---------------------------------------------------------
                    // EMAIL
                    // ---------------------------------------------------------

                    _buildLabel(
                      'EMAIL ADDRESS',
                    ),

                    const SizedBox(height: 8),

                    _buildTextField(
                      controller:
                          _emailController,
                      hint:
                          'example@email.com',
                      keyboardType:
                          TextInputType
                              .emailAddress,
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty) {
                          return null;
                        }

                        final emailRegex =
                            RegExp(
                          r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$',
                        );

                        if (!emailRegex.hasMatch(
                          value.trim(),
                        )) {
                          return 'Enter a valid email';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 24),

                    // ---------------------------------------------------------
                    // LOCATION
                    // ---------------------------------------------------------

                    _buildLocationCard(),

                    const SizedBox(height: 24),

                    // ---------------------------------------------------------
                    // PRIVACY INFO
                    // ---------------------------------------------------------

                    Container(
                      width: double.infinity,

                      padding:
                          const EdgeInsets.all(
                        AppSpacing.lg,
                      ),

                      decoration:
                          BoxDecoration(
                        color:
                            const Color(0xFFFFF0F2),
                        borderRadius:
                            BorderRadius.circular(
                          20,
                        ),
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
                            Icons
                                .verified_user_outlined,
                            color:
                                AppColors.primary,
                          ),

                          SizedBox(width: 12),

                          Expanded(
                            child: Text(
                              'Your profile information is stored securely and is used to personalize your CareCompanion experience.',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors
                                    .textSecondary,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 32),

                    // ---------------------------------------------------------
                    // SAVE BUTTON
                    // ---------------------------------------------------------

                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(
                        onPressed: _isSaving
                            ? null
                            : _saveProfile,

                        style:
                            ElevatedButton.styleFrom(
                          backgroundColor:
                              AppColors.primary,
                          foregroundColor:
                              Colors.white,
                          disabledBackgroundColor:
                              AppColors.primary
                                  .withValues(
                            alpha: 0.5,
                          ),
                          padding:
                              const EdgeInsets
                                  .symmetric(
                            vertical: 18,
                          ),
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                              20,
                            ),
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
                                'Save Changes',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight:
                                      FontWeight.w600,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 32),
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

  Widget _buildLocationCard() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),

      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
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
                      ? 'Location Enabled'
                      : 'Enable Location',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight:
                        FontWeight.w600,
                    color:
                        AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  _locationEnabled
                      ? 'Location access is enabled on this device.'
                      : 'Allow location access when you need location-based features.',
                  style: const TextStyle(
                    fontSize: 13,
                    color:
                        AppColors.textSecondary,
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
              child:
                  CircularProgressIndicator(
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

  Widget _buildLabel(String text) {
    return Text(
      text,

      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        letterSpacing: 1,
        color: AppColors.textSecondary,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: _inputDecoration(hint),
    );
  }

  InputDecoration _inputDecoration(
    String hint,
  ) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: AppColors.surface,

      contentPadding:
          const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 17,
      ),

      border: OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),

      enabledBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: AppColors.border,
        ),
      ),

      focusedBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 1.5,
        ),
      ),

      errorBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: AppColors.error,
        ),
      ),

      focusedErrorBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: AppColors.error,
          width: 1.5,
        ),
      ),
    );
  }
}