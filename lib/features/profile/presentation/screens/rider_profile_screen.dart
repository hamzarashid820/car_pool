import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/responsive_container.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/loaders/app_loader.dart';
import '../../../../shared/widgets/states/error_state.dart';
import '../../models/rider_profile.dart';
import '../../providers/rider_profile_provider.dart';

class RiderProfileScreen extends ConsumerWidget {
  final String riderId;

  const RiderProfileScreen({super.key, this.riderId = ''});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = FirebaseAuth.instance.currentUser;
    final uid = riderId.isNotEmpty ? riderId : (user?.uid ?? '');

    final profileAsync = ref.watch(riderProfileProvider(uid));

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
          'Rider Profile',
          style: AppTextStyles.headingSmall.copyWith(
            fontSize: AppDimensions.sp(context, 18),
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: AppSpacing.lg),
            child: Image.asset(
              AppImages.verifiedAccount,
              width: AppDimensions.w(context, 24),
              height: AppDimensions.w(context, 24),
            ),
          ),
        ],
      ),
      body: profileAsync.when(
        loading: () => const AppLoader(message: 'Loading profile...'),
        error: (error, stackTrace) => ErrorState(
          title: 'Oops!',
          message: 'Failed to load profile. Please try again.',
          onRetry: () => ref.invalidate(riderProfileProvider(uid)),
        ),
        data: (profile) {
          if (profile == null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.person_off,
                    size: AppDimensions.iconXl,
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(height: AppSpacing.lg),
                  Text(
                    'Profile not found',
                    style: AppTextStyles.headingSmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Text(
                    'Please complete your profile settings.',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: AppSpacing.lg),
                  PrimaryButton(
                    text: 'Update Profile',
                    onPressed: () =>
                        context.goNamed(RouteNames.riderProfileSettings),
                  ),
                ],
              ),
            );
          }
          return _buildProfileBody(context, profile);
        },
      ),
    );
  }

  Widget _buildProfileBody(BuildContext context, RiderProfile profile) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xxl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Stack(
              children: [
                CircleAvatar(
                  radius: AppDimensions.w(context, 48),
                  backgroundColor: AppColors.grey200,
                  child: Text(
                    profile.name.isNotEmpty
                        ? profile.name[0].toUpperCase()
                        : '?',
                    style: AppTextStyles.headingLarge.copyWith(
                      fontSize: AppDimensions.sp(context, 32),
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Image.asset(
                    AppImages.verifiedAccount,
                    width: AppDimensions.w(context, 32),
                    height: AppDimensions.w(context, 32),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.lg),
          Text(
            profile.name.isNotEmpty ? profile.name : 'Rider',
            textAlign: TextAlign.center,
            style: AppTextStyles.headingSmall.copyWith(
              fontSize: AppDimensions.sp(context, 18),
            ),
          ),
          SizedBox(height: AppSpacing.xxs),
          Text(
            'Rider',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium.copyWith(
              fontSize: AppDimensions.sp(context, 14),
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: AppSpacing.xxl),
          _buildInfoRow(
            'Name:',
            profile.name.isNotEmpty ? profile.name : 'N/A',
            context,
          ),
          SizedBox(height: AppSpacing.lg),
          _buildInfoRow(
            'Phone Number:',
            profile.phone.isNotEmpty ? profile.phone : 'N/A',
            context,
          ),
          SizedBox(height: AppSpacing.lg),
          _buildInfoRow(
            'Age:',
            profile.age.isNotEmpty ? profile.age : 'N/A',
            context,
          ),
          SizedBox(height: AppSpacing.lg),
          _buildInfoRow(
            'Gender:',
            profile.gender.isNotEmpty ? profile.gender : 'N/A',
            context,
          ),
          SizedBox(height: AppSpacing.lg),
          _buildInfoRow(
            'Address:',
            profile.address.isNotEmpty ? profile.address : 'N/A',
            context,
          ),
          SizedBox(height: AppSpacing.xxl),
          PrimaryButton(
            text: 'Update profile',
            onPressed: () => context.goNamed(RouteNames.riderProfileSettings),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            fontSize: AppDimensions.sp(context, 14),
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(
            fontSize: AppDimensions.sp(context, 14),
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
