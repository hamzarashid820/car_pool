import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_shadows.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../shared/widgets/cards/app_card.dart';

class RideBookingSection extends StatelessWidget {
  const RideBookingSection({
    super.key,
    this.onBookRide,
    this.onDailyRide,
    this.onMonthlyCommute,
  });

  final VoidCallback? onBookRide;
  final VoidCallback? onDailyRide;
  final VoidCallback? onMonthlyCommute;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildBookRideBanner(),
        SizedBox(height: AppSpacing.xxl),
        Text('Book Your Ride', style: AppTextStyles.titleLarge),
        SizedBox(height: AppSpacing.sm),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _buildDailyRideCard()),
              SizedBox(width: AppSpacing.sm),
              Expanded(child: _buildMonthlyCommuteCard()),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBookRideBanner() {
    return Padding(
      padding: EdgeInsets.only(top: AppSpacing.lg),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          AppCard(
            onTap: onBookRide,
            color: AppColors.primary,
            padding: EdgeInsets.only(
              left: AppSpacing.massive,
              right: AppSpacing.lg,
              top: AppSpacing.md,
              bottom: AppSpacing.md,
            ),
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: Row(
              children: [
                SizedBox(width: AppDimensions.avatarMd - AppSpacing.lg),
                Expanded(
                  child: Text(
                    'Book Your Ride',
                    style: AppTextStyles.titleLarge.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward,
                  color: AppColors.white,
                  size: AppDimensions.iconMd,
                ),
              ],
            ),
          ),
          Positioned(
            left: AppSpacing.sm,
            top: -AppSpacing.lg,
            child: Image.asset(
              AppImages.homeBannerIllustration,
              height: AppDimensions.avatarXl,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyRideCard() {
    return AppCard(
      onTap: onDailyRide,
      boxShadow: AppShadows.available_rides_cardsShadow,
      borderRadius: BorderRadius.circular(AppRadius.md),
      padding: EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.location_on_outlined,
            size: AppDimensions.iconMd,
            color: AppColors.textPrimary,
          ),
          SizedBox(height: AppSpacing.sm),
          Text('Daily Ride', style: AppTextStyles.titleLarge),
          SizedBox(height: AppSpacing.xxs),
          Text(
            '(One Time)',
            style: AppTextStyles.caption.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthlyCommuteCard() {
    return AppCard(
      onTap: onMonthlyCommute,
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(AppRadius.md),
      padding: EdgeInsets.all(AppSpacing.lg),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Monthly Commute',
                style: AppTextStyles.titleLarge.copyWith(
                  color: AppColors.white,
                ),
              ),
              Text(
                '(Primary)',
                style: AppTextStyles.caption.copyWith(color: AppColors.grey300),
              ),
              SizedBox(height: AppSpacing.massive),
            ],
          ),
          Positioned(
            right: -AppSpacing.xs,
            bottom: -AppSpacing.xs,
            child: Image.asset(
              AppImages.bookRideHeaderCar,
              height: AppDimensions.avatarMd,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
