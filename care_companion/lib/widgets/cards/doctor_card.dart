import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';
import '../../screens/hotline/add_doctor_screen.dart';

class DoctorCard extends StatefulWidget {
  const DoctorCard({
    super.key,
  });

  @override
  State<DoctorCard> createState() => _DoctorCardState();
}

class _DoctorCardState extends State<DoctorCard> {
  List<Map<String, String>> _doctors = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadDoctors();
  }

  Future<void> _loadDoctors() async {
    final prefs = await SharedPreferences.getInstance();

    final savedDoctors =
        prefs.getStringList('doctors') ?? [];

    final doctors = <Map<String, String>>[];

    for (final item in savedDoctors) {
      final doctor = _decodeDoctor(item);

      if (doctor != null) {
        doctors.add(doctor);
      }
    }

    // Migrate the previous single-doctor format if it exists.
    if (doctors.isEmpty) {
      final oldName = prefs.getString('doctor_name');
      final oldSpecialty =
          prefs.getString('doctor_specialty');
      final oldPhone = prefs.getString('doctor_phone');

      if (oldName != null && oldName.trim().isNotEmpty) {
        final migratedDoctor = <String, String>{
          'id': DateTime.now()
              .microsecondsSinceEpoch
              .toString(),
          'name': oldName,
          'specialty': oldSpecialty ?? '',
          'phone': oldPhone ?? '',
        };

        doctors.add(migratedDoctor);

        await prefs.setStringList(
          'doctors',
          [_encodeDoctor(migratedDoctor)],
        );
      }
    }

    if (!mounted) return;

    setState(() {
      _doctors = doctors;
      _loading = false;
    });
  }

  Map<String, String>? _decodeDoctor(String value) {
    final parts = _splitEscaped(value);

    if (parts.length < 4) {
      return null;
    }

    return {
      'id': parts[0],
      'name': parts[1],
      'specialty': parts[2],
      'phone': parts[3],
    };
  }

  List<String> _splitEscaped(String value) {
    final result = <String>[];
    final current = StringBuffer();
    bool escaped = false;

    for (final character in value.split('')) {
      if (escaped) {
        current.write(character);
        escaped = false;
      } else if (character == '\\') {
        escaped = true;
      } else if (character == '|') {
        result.add(current.toString());
        current.clear();
      } else {
        current.write(character);
      }
    }

    result.add(current.toString());

    return result;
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

  Future<void> _addDoctor() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => const AddDoctorScreen(),
      ),
    );

    if (result == true) {
      await _loadDoctors();
    }
  }

  Future<void> _editDoctor(
    Map<String, String> doctor,
  ) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => AddDoctorScreen(
          existingDoctor: doctor,
        ),
      ),
    );

    if (result == true) {
      await _loadDoctors();
    }
  }

  Future<void> _deleteDoctor(
    Map<String, String> doctor,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Remove Doctor?'),
          content: Text(
            'Remove ${doctor['name']} from your saved doctors?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text(
                'Remove',
                style: TextStyle(
                  color: AppColors.error,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }

    final prefs = await SharedPreferences.getInstance();

    final updatedDoctors = _doctors
        .where(
          (item) => item['id'] != doctor['id'],
        )
        .map(_encodeDoctor)
        .toList();

    await prefs.setStringList(
      'doctors',
      updatedDoctors,
    );

    if (!mounted) return;

    setState(() {
      _doctors = _doctors
          .where(
            (item) => item['id'] != doctor['id'],
          )
          .toList();
    });
  }

  Future<void> _callDoctor(
    Map<String, String> doctor,
  ) async {
    final phone = doctor['phone']?.trim() ?? '';

    if (phone.isEmpty) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No phone number has been added for this doctor.',
          ),
        ),
      );

      return;
    }

    final phoneNumber = phone.replaceAll(
      RegExp(r'[^0-9+]'),
      '',
    );

    final uri = Uri.parse('tel:$phoneNumber');

    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri);
      } else {
        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Unable to open the phone dialer.',
            ),
          ),
        );
      }
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to make the call.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withValues(
            alpha: 0.15,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: 0.05,
            ),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: _loading
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.primary,
                ),
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.people_outline_rounded,
                      color: AppColors.primary,
                    ),
                    const SizedBox(
                      width: AppSpacing.sm,
                    ),
                    const Expanded(
                      child: Text(
                        'My Doctors',
                        style: AppTextStyles.cardTitle,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Add doctor',
                      onPressed: _addDoctor,
                      icon: const Icon(
                        Icons.add_circle_outline_rounded,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                  height: AppSpacing.md,
                ),

                if (_doctors.isEmpty)
                  _emptyState()
                else
                  Column(
                    children: [
                      for (int index = 0;
                          index < _doctors.length;
                          index++) ...[
                        _doctorItem(
                          _doctors[index],
                        ),
                        if (index <
                            _doctors.length - 1)
                          const Divider(
                            height: 28,
                            color: AppColors.border,
                          ),
                      ],
                    ],
                  ),
              ],
            ),
    );
  }

  Widget _emptyState() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'No doctors added yet.',
          style: AppTextStyles.body,
        ),

        const SizedBox(
          height: AppSpacing.lg,
        ),

        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: _addDoctor,
            icon: const Icon(Icons.add),
            label: const Text('Add Doctor'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(
                color: AppColors.primary,
              ),
              padding: const EdgeInsets.symmetric(
                vertical: 12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _doctorItem(
    Map<String, String> doctor,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CircleAvatar(
          radius: 24,
          backgroundColor: Color(0xFFE9F0EE),
          child: Icon(
            Icons.person,
            color: AppColors.secondary,
          ),
        ),

        const SizedBox(
          width: AppSpacing.sm,
        ),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                doctor['name'] ?? '',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),

              if ((doctor['specialty'] ?? '')
                  .trim()
                  .isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(
                    top: 2,
                  ),
                  child: Text(
                    doctor['specialty'] ?? '',
                    style: AppTextStyles.body.copyWith(
                      fontSize: 13,
                    ),
                  ),
                ),

              if ((doctor['phone'] ?? '')
                  .trim()
                  .isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(
                    top: 2,
                  ),
                  child: Text(
                    doctor['phone'] ?? '',
                    style: AppTextStyles.body.copyWith(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),

              const SizedBox(
                height: AppSpacing.sm,
              ),

              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _callDoctor(
                      doctor,
                    ),
                    icon: const Icon(
                      Icons.call,
                      size: 16,
                    ),
                    label: const Text('Call'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor:
                          AppColors.primary,
                      side: const BorderSide(
                        color: AppColors.primary,
                      ),
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize:
                          MaterialTapTargetSize
                              .shrinkWrap,
                    ),
                  ),

                  const SizedBox(
                    width: AppSpacing.xs,
                  ),

                  IconButton(
                    tooltip: 'Edit',
                    onPressed: () => _editDoctor(
                      doctor,
                    ),
                    icon: const Icon(
                      Icons.edit_outlined,
                      size: 19,
                    ),
                    color: AppColors.primary,
                  ),

                  IconButton(
                    tooltip: 'Remove',
                    onPressed: () => _deleteDoctor(
                      doctor,
                    ),
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      size: 19,
                    ),
                    color: AppColors.error,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}