import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/responsive/responsive_container.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/snackbars/app_snackbar.dart';
import '../../../../shared/widgets/text_fields/app_text_field.dart';
import '../../providers/host_profile_settings_provider.dart';

class HostProfileSettingsScreen extends ConsumerStatefulWidget {
  const HostProfileSettingsScreen({super.key});

  @override
  ConsumerState<HostProfileSettingsScreen> createState() =>
      _HostProfileSettingsScreenState();
}

class _HostProfileSettingsScreenState
    extends ConsumerState<HostProfileSettingsScreen> {
  late final TextEditingController _fullNameController;
  late final TextEditingController _organizationController;
  late final TextEditingController _vehicleController;
  late final TextEditingController _routeController;

  @override
  void initState() {
    super.initState();
    _fullNameController = TextEditingController();
    _organizationController = TextEditingController();
    _vehicleController = TextEditingController();
    _routeController = TextEditingController();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _organizationController.dispose();
    _vehicleController.dispose();
    _routeController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    final state = ref.read(hostProfileProvider);

    if (_fullNameController.text.trim().isEmpty) {
      AppSnackbar.showError(context, 'Please enter your full name.');
      return;
    }
    if (state.dateOfBirth == null) {
      AppSnackbar.showError(context, 'Please select your date of birth.');
      return;
    }
    if (_vehicleController.text.trim().isEmpty) {
      AppSnackbar.showError(context, 'Please enter vehicle details.');
      return;
    }
    if (_routeController.text.trim().isEmpty) {
      AppSnackbar.showError(context, 'Please enter your route.');
      return;
    }

    final success = await ref
        .read(hostProfileProvider.notifier)
        .saveProfile(
          fullName: _fullNameController.text.trim(),
          organization: _organizationController.text.trim(),
          vehicle: _vehicleController.text.trim(),
          route: _routeController.text.trim(),
          context: context,
        );

    if (!mounted) return;

    if (success) {
      final user = FirebaseAuth.instance.currentUser;
      final uid = user?.uid ?? '';
      ref.invalidate(hostProfileProvider);

      AppSnackbar.showSuccess(context, 'Profile updated successfully!');
      context.goNamed(RouteNames.home);
    } else {
      AppSnackbar.showError(context, 'Failed to update profile. Try again.');
    }
  }

  void _selectDateOfBirth() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 25)),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      ref.read(hostProfileProvider.notifier).setDateOfBirth(picked);
    }
  }

  void _selectStartTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 7, minute: 0),
    );
    if (picked != null) {
      ref.read(hostProfileProvider.notifier).setStartTime(picked);
    }
  }

  void _selectEndTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 19, minute: 0),
    );
    if (picked != null) {
      ref.read(hostProfileProvider.notifier).setEndTime(picked);
    }
  }

  Widget _buildLabel(String text, {bool required = true, String? suffix}) {
    return RichText(
      text: TextSpan(
        style: AppTextStyles.bodyMedium.copyWith(
          fontSize: AppDimensions.sp(context, 14),
        ),
        children: [
          TextSpan(text: text),
          if (suffix != null)
            TextSpan(
              text: ' $suffix',
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: AppDimensions.sp(context, 13),
                color: AppColors.textSecondary,
              ),
            ),
          if (required)
            TextSpan(
              text: ' *',
              style: AppTextStyles.bodyMedium.copyWith(
                fontSize: AppDimensions.sp(context, 14),
                color: AppColors.error,
              ),
            ),
        ],
      ),
    );
  }

  InputDecoration _dropdownDecoration(String hint) {
    return InputDecoration(
      filled: true,
      fillColor: AppColors.grey200,
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(hostProfileProvider);

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.goNamed(RouteNames.home),
        ),
        title: Text(
          'Profile Settings',
          style: AppTextStyles.headingSmall.copyWith(
            fontSize: AppDimensions.sp(context, 18),
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.xxl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Choose Profile Picture',
              style: AppTextStyles.bodyMedium.copyWith(
                fontSize: AppDimensions.sp(context, 14),
              ),
            ),
            SizedBox(height: AppSpacing.lg),
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CircleAvatar(
                    radius: AppDimensions.w(context, 48),
                    backgroundColor: AppColors.grey200,
                  ),
                  Icon(
                    Icons.add,
                    size: AppDimensions.w(context, 24),
                    color: AppColors.iconSecondary,
                  ),
                ],
              ),
            ),
            SizedBox(height: AppSpacing.xxl),

            _buildLabel('Enter Full Name'),
            SizedBox(height: AppSpacing.sm),
            AppTextField(
              controller: _fullNameController,
              showBorder: false,
              fillColor: AppColors.grey200,
              borderRadius: BorderRadius.circular(AppRadius.sm),
              padding: EdgeInsets.symmetric(
                vertical: AppSpacing.lg,
                horizontal: AppSpacing.md,
              ),
            ),
            SizedBox(height: AppSpacing.lg),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Enter Age'),
                      SizedBox(height: AppSpacing.sm),
                      GestureDetector(
                        onTap: _selectDateOfBirth,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacing.md,
                            vertical: AppSpacing.sm,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.grey200,
                            borderRadius: BorderRadius.circular(AppRadius.sm),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                state.ageDisplay,
                                style: AppTextStyles.bodyMedium.copyWith(
                                  fontSize: AppDimensions.sp(context, 14),
                                  color: state.dateOfBirth == null
                                      ? AppColors.hint
                                      : AppColors.textPrimary,
                                ),
                              ),
                              Icon(
                                Icons.calendar_today_outlined,
                                size: AppDimensions.w(context, 20),
                                color: AppColors.iconSecondary,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Enter Education', required: false),
                      SizedBox(height: AppSpacing.sm),
                      DropdownButtonFormField<String>(
                        value: state.selectedEducation,
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontSize: AppDimensions.sp(context, 14),
                        ),
                        icon: Icon(
                          Icons.keyboard_arrow_down,
                          size: AppDimensions.w(context, 20),
                          color: AppColors.iconSecondary,
                        ),
                        decoration: _dropdownDecoration('Enter Education'),
                        items: const [
                          DropdownMenuItem(
                            value: 'Matric',
                            child: Text('Matric'),
                          ),
                          DropdownMenuItem(
                            value: 'Intermediate',
                            child: Text('Intermediate'),
                          ),
                          DropdownMenuItem(
                            value: 'Bachelors',
                            child: Text('Bachelors'),
                          ),
                          DropdownMenuItem(
                            value: 'Masters',
                            child: Text('Masters'),
                          ),
                        ],
                        onChanged: (value) {
                          ref
                              .read(hostProfileProvider.notifier)
                              .setEducation(value);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.lg),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel(
                        'Enter Profession',
                        required: false,
                        suffix: '(if any)',
                      ),
                      SizedBox(height: AppSpacing.sm),
                      DropdownButtonFormField<String>(
                        value: state.selectedProfession,
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontSize: AppDimensions.sp(context, 14),
                        ),
                        icon: Icon(
                          Icons.keyboard_arrow_down,
                          size: AppDimensions.w(context, 20),
                          color: AppColors.iconSecondary,
                        ),
                        decoration: _dropdownDecoration('Enter Profession'),
                        items: const [
                          DropdownMenuItem(
                            value: 'Engineer',
                            child: Text('Engineer'),
                          ),
                          DropdownMenuItem(
                            value: 'Doctor',
                            child: Text('Doctor'),
                          ),
                          DropdownMenuItem(
                            value: 'Teacher',
                            child: Text('Teacher'),
                          ),
                          DropdownMenuItem(
                            value: 'Other',
                            child: Text('Other'),
                          ),
                        ],
                        onChanged: (value) {
                          ref
                              .read(hostProfileProvider.notifier)
                              .setProfession(value);
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Enter Organization', required: false),
                      SizedBox(height: AppSpacing.sm),
                      AppTextField(
                        controller: _organizationController,
                        showBorder: false,
                        fillColor: AppColors.grey200,
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                        padding: EdgeInsets.symmetric(
                          vertical: AppSpacing.lg,
                          horizontal: AppSpacing.md,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.lg),

            _buildLabel('Enter Vehicle Number & Model'),
            SizedBox(height: AppSpacing.sm),
            AppTextField(
              controller: _vehicleController,
              showBorder: false,
              fillColor: AppColors.grey200,
              borderRadius: BorderRadius.circular(AppRadius.sm),
              padding: EdgeInsets.symmetric(
                vertical: AppSpacing.lg,
                horizontal: AppSpacing.md,
              ),
            ),
            SizedBox(height: AppSpacing.lg),

            _buildLabel('Enter Route'),
            SizedBox(height: AppSpacing.sm),
            AppTextField(
              controller: _routeController,
              showBorder: false,
              fillColor: AppColors.grey200,
              borderRadius: BorderRadius.circular(AppRadius.sm),
              padding: EdgeInsets.symmetric(
                vertical: AppSpacing.lg,
                horizontal: AppSpacing.md,
              ),
            ),
            SizedBox(height: AppSpacing.lg),

            _buildLabel('Timing'),
            SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: _selectStartTime,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.grey200,
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            state.startTime.format(context),
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontSize: AppDimensions.sp(context, 14),
                            ),
                          ),
                          Icon(
                            Icons.access_time,
                            size: AppDimensions.w(context, 20),
                            color: AppColors.iconSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                  child: Text(
                    '—',
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontSize: AppDimensions.sp(context, 14),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: _selectEndTime,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.grey200,
                        borderRadius: BorderRadius.circular(AppRadius.sm),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            state.endTime.format(context),
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontSize: AppDimensions.sp(context, 14),
                            ),
                          ),
                          Icon(
                            Icons.access_time,
                            size: AppDimensions.w(context, 20),
                            color: AppColors.iconSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.xxl),

            PrimaryButton(
              text: 'Save',
              isLoading: state.isLoading,
              onPressed: _handleSave,
            ),
          ],
        ),
      ),
    );
  }
}
