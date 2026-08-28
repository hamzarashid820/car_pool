import 'package:flutter/material.dart';
import '../../models/home_data.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_shadows.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../shared/widgets/cards/app_card.dart';

class CurrentRideCard extends StatelessWidget {
  const CurrentRideCard({super.key, this.rideData, this.onSeeDetails});

  final CurrentRideData? rideData;
  final VoidCallback? onSeeDetails;

  @override
  Widget build(BuildContext context) {
    if (rideData == null) {
      return _buildEmptyState();
    }
    return _buildActiveRide(rideData!);
  }

  Widget _buildEmptyState() {
    return AppCard(
      boxShadow: AppShadows.available_rides_cardsShadow,
      padding: EdgeInsets.all(AppSpacing.lg),
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Column(
        children: [
          Image.asset(
            AppImages.currentStatusIllustration,
            height: AppDimensions.avatarXl,
            fit: BoxFit.contain,
          ),
          SizedBox(height: AppSpacing.sm),
          Text(
            'Sorry! You Have No Ride In Booking',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveRide(CurrentRideData ride) {
    return AppCard(
      padding: EdgeInsets.zero,
      boxShadow: AppShadows.available_rides_cardsShadow,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ride.commuteType,
                  style: AppTextStyles.titleLarge.copyWith(
                    decoration: TextDecoration.underline,
                  ),
                ),
                SizedBox(height: AppSpacing.sm),
                RichText(
                  text: TextSpan(
                    style: AppTextStyles.bodyMedium,
                    children: [
                      TextSpan(
                        text: 'From: ',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextSpan(text: ride.fromLocation),
                    ],
                  ),
                ),
                SizedBox(height: AppSpacing.xs),
                RichText(
                  text: TextSpan(
                    style: AppTextStyles.bodyMedium,
                    children: [
                      TextSpan(
                        text: 'To: ',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextSpan(text: ride.toLocation),
                    ],
                  ),
                ),
                SizedBox(height: AppSpacing.xs),
                RichText(
                  text: TextSpan(
                    style: AppTextStyles.bodyMedium,
                    children: [
                      TextSpan(
                        text: 'Host: ',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextSpan(text: ride.hostName),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: AppColors.divider, height: 1),
          Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(ride.fare, style: AppTextStyles.headingSmall),
                GestureDetector(
                  onTap: onSeeDetails,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'See Details',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: AppSpacing.xxs),
                      Icon(Icons.arrow_forward, size: AppDimensions.iconSm),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Note: CurrentRideData model class needs to be moved to a separate file
// or kept in home_screen.dart and imported here
