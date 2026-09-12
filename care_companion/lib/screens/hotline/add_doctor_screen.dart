import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../widgets/app_bar/custom_app_bar.dart';

class AddDoctorScreen extends StatefulWidget {
  final Map<String, String>? existingDoctor;

  const AddDoctorScreen({
    super.key,
    this.existingDoctor,
  });

  @override
  State<AddDoctorScreen> createState() => _AddDoctorScreenState();
}

class _AddDoctorScreenState extends State<AddDoctorScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _specialtyController = TextEditingController();
  final _phoneController = TextEditingController();

  bool _saving = false;

  bool get _isEditing => widget.existingDoctor != null;

  @override
  void initState() {
    super.initState();

    final doctor = widget.existingDoctor;

    if (doctor != null) {
      _nameController.text = doctor['name'] ?? '';
      _specialtyController.text = doctor['specialty'] ?? '';
      _phoneController.text = doctor['phone'] ?? '';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _specialtyController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _saveDoctor() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _saving = true;
    });

    try {
      final prefs = await SharedPreferences.getInstance();

      final doctor = <String, String>{
        'id': widget.existingDoctor?['id'] ??
            DateTime.now().microsecondsSinceEpoch.toString(),
        'name': _nameController.text.trim(),
        'specialty': _specialtyController.text.trim(),
        'phone': _phoneController.text.trim(),
      };

      final existingDoctors =
          prefs.getStringList('doctors') ?? [];

      if (_isEditing) {
        final doctorId = widget.existingDoctor!['id'];

        final updatedDoctors = existingDoctors.map((item) {
          final parts = item.split('|');

          if (parts.isNotEmpty && parts[0] == doctorId) {
            return _encodeDoctor(doctor);
          }

          return item;
        }).toList();

        await prefs.setStringList(
          'doctors',
          updatedDoctors,
        );
      } else {
        existingDoctors.add(_encodeDoctor(doctor));

        await prefs.setStringList(
          'doctors',
          existingDoctors,
        );
      }

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _saving = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to save doctor details.',
          ),
        ),
      );
    }
  }

  String _encodeDoctor(Map<String, String> doctor) {
    return [
      doctor['id'] ?? '',
      doctor['name'] ?? '',
      doctor['specialty'] ?? '',
      doctor['phone'] ?? '',
    ].map(_escape).join('|');
  }

  String _escape(String value) {
    return value
        .replaceAll('\\', '\\\\')
        .replaceAll('|', '\\|');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: _isEditing ? 'Edit Doctor' : 'Add Doctor',
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(
          AppSpacing.screenPadding,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _isEditing
                    ? 'Update Doctor Details'
                    : 'Doctor Details',
                style: AppTextStyles.pageTitle.copyWith(
                  fontSize: 23,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                _isEditing
                    ? 'Update the contact information for this doctor.'
                    : 'Save a doctor’s contact details for quick access.',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              _buildLabel('Doctor Name'),
              const SizedBox(height: AppSpacing.xs),
              TextFormField(
                controller: _nameController,
                textInputAction: TextInputAction.next,
                decoration: _inputDecoration(
                  hintText: 'Enter doctor name',
                  icon: Icons.person_outline,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the doctor name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: AppSpacing.lg),

              _buildLabel('Specialty'),
              const SizedBox(height: AppSpacing.xs),
              TextFormField(
                controller: _specialtyController,
                textInputAction: TextInputAction.next,
                decoration: _inputDecoration(
                  hintText: 'e.g. Medical Oncologist',
                  icon: Icons.medical_services_outlined,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter the specialty';
                  }
                  return null;
                },
              ),

              const SizedBox(height: AppSpacing.lg),

              _buildLabel('Phone Number'),
              const SizedBox(height: AppSpacing.xs),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.done,
                decoration: _inputDecoration(
                  hintText: 'Enter phone number',
                  icon: Icons.phone_outlined,
                ),
                validator: (value) {
                  final phone = value?.trim() ?? '';

                  if (phone.isEmpty) {
                    return 'Please enter a phone number';
                  }

                  final digits = phone.replaceAll(
                    RegExp(r'[^0-9]'),
                    '',
                  );

                  if (digits.length < 10) {
                    return 'Please enter a valid phone number';
                  }

                  return null;
                },
                onFieldSubmitted: (_) => _saveDoctor(),
              ),

              const SizedBox(height: AppSpacing.xl),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(
                  AppSpacing.md,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(
                    alpha: 0.06,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppColors.primary.withValues(
                      alpha: 0.12,
                    ),
                  ),
                ),
                child: Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.lock_outline,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        'Only save contact information you are '
                        'comfortable storing on this device.',
                        style: AppTextStyles.body.copyWith(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppSpacing.xl),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _saving ? null : _saveDoctor,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: _saving
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          _isEditing
                              ? 'Save Changes'
                              : 'Save Doctor',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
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

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: AppTextStyles.body.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hintText,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hintText,
      prefixIcon: Icon(
        icon,
        color: AppColors.primary,
      ),
      filled: true,
      fillColor: AppColors.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: AppColors.border,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: AppColors.border,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 1.5,
        ),
      ),
    );
  }
}