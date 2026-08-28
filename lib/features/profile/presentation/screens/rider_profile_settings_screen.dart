import 'package:car_pool/features/profile/providers/rider_profile_provider.dart';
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
import '../../providers/rider_profile_settings_provider.dart';

class RiderProfileSettingsScreen extends ConsumerStatefulWidget {
  const RiderProfileSettingsScreen({super.key});

  @override
  ConsumerState<RiderProfileSettingsScreen> createState() =>
      _RiderProfileSettingsScreenState();
}

class _RiderProfileSettingsScreenState
    extends ConsumerState<RiderProfileSettingsScreen> {
  late final TextEditingController _fullNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _addressController;

  @override
  void initState() {
    super.initState();
    _fullNameController = TextEditingController();
    _phoneController = TextEditingController();
    _addressController = TextEditingController();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    final state = ref.read(riderProfileSettingsProvider);

    if (_fullNameController.text.trim().isEmpty) {
      AppSnackbar.showError(context, 'Please enter your full name.');
      return;
    }
    if (state.dateOfBirth == null) {
      AppSnackbar.showError(context, 'Please select your date of birth.');
      return;
    }
    if (state.selectedGender == null) {
      AppSnackbar.showError(context, 'Please select your gender.');
      return;
    }
    if (_phoneController.text.trim().isEmpty) {
      AppSnackbar.showError(context, 'Please enter your phone number.');
      return;
    }
    if (_addressController.text.trim().isEmpty) {
      AppSnackbar.showError(context, 'Please enter your address.');
      return;
    }

    final success = await ref
        .read(riderProfileSettingsProvider.notifier)
        .saveProfile(
          fullName: _fullNameController.text.trim(),
          phone: _phoneController.text.trim(),
          address: _addressController.text.trim(),
        );

    if (!mounted) return;

    if (success) {
      final user = FirebaseAuth.instance.currentUser;
      final uid = user?.uid ?? '';
      ref.invalidate(riderProfileProvider);

      AppSnackbar.showSuccess(context, 'Profile updated successfully!');
      context.goNamed(RouteNames.home);
    } else {
      AppSnackbar.showError(context, 'Failed to update profile. Try again.');
    }
  }

  void _selectDateOfBirth() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      ref.read(riderProfileSettingsProvider.notifier).setDateOfBirth(picked);
    }
  }

  Widget _buildLabel(String text) {
    return RichText(
      text: TextSpan(
        style: AppTextStyles.bodyMedium.copyWith(
          fontSize: AppDimensions.sp(context, 14),
        ),
        children: [
          TextSpan(text: text),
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
    final state = ref.watch(riderProfileSettingsProvider);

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
                    radius: AppDimensions.w(context, 45),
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
                      _buildLabel('Date of Birth'),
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
                      _buildLabel('Select Gender'),
                      SizedBox(height: AppSpacing.sm),
                      DropdownButtonFormField<String>(
                        value: state.selectedGender,
                        hint: Text(
                          'Select Gender',
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontSize: AppDimensions.sp(context, 14),
                            color: AppColors.hint,
                          ),
                        ),
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontSize: AppDimensions.sp(context, 14),
                        ),
                        icon: Icon(
                          Icons.keyboard_arrow_down,
                          size: AppDimensions.w(context, 20),
                          color: AppColors.iconSecondary,
                        ),
                        decoration: _dropdownDecoration('Select Gender'),
                        items: const [
                          DropdownMenuItem(value: 'Male', child: Text('Male')),
                          DropdownMenuItem(
                            value: 'Female',
                            child: Text('Female'),
                          ),
                          DropdownMenuItem(
                            value: 'Others',
                            child: Text('Others'),
                          ),
                        ],
                        onChanged: (value) {
                          ref
                              .read(riderProfileSettingsProvider.notifier)
                              .setGender(value);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.lg),
            _buildLabel('Enter Phone Number'),
            SizedBox(height: AppSpacing.sm),
            AppTextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              showBorder: false,
              fillColor: AppColors.grey200,
              borderRadius: BorderRadius.circular(AppRadius.sm),
              padding: EdgeInsets.symmetric(
                vertical: AppSpacing.lg,
                horizontal: AppSpacing.md,
              ),
            ),
            SizedBox(height: AppSpacing.lg),
            _buildLabel('Enter Address'),
            SizedBox(height: AppSpacing.sm),
            AppTextField(
              controller: _addressController,
              showBorder: false,
              fillColor: AppColors.grey200,
              borderRadius: BorderRadius.circular(AppRadius.sm),
              padding: EdgeInsets.symmetric(
                vertical: AppSpacing.lg,
                horizontal: AppSpacing.md,
              ),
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
