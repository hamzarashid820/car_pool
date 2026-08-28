import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_shadows.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../shared/widgets/cards/app_card.dart';

class SignupRoleSelectionScreen extends StatelessWidget {
  const SignupRoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              width: double.infinity,
              height: MediaQuery.of(context).size.height * 0.4,
              child: ClipRect(
                child: Image.asset(
                  AppImages.rolesSelectionIllustration,
                  fit: BoxFit.fill,
                  alignment: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.w(context, 28),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: AppDimensions.h(context, 153)),
                    Text(
                      'Choose your role to\nget started',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.headingMedium,
                    ),
                    SizedBox(height: AppDimensions.h(context, 42)),
                    AppCard(
                      color: AppColors.primary,
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.xl,
                      ),
                      borderRadius: BorderRadius.circular(AppRadius.xl),
                      boxShadow: AppShadows.role_selection_cardsShadows,
                      onTap: () => context.goNamed(RouteNames.signupHost),
                      child: Column(
                        children: [
                          Text(
                            'Host',
                            style: AppTextStyles.headingLarge.copyWith(
                              color: AppColors.onPrimary,
                            ),
                          ),
                          SizedBox(height: AppSpacing.xxs),
                          Text(
                            'Offering a ride',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.onPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: AppDimensions.h(context, 16)),
                    AppCard(
                      color: AppColors.surface,
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.xl,
                      ),
                      borderRadius: BorderRadius.circular(AppRadius.xl),
                      boxShadow: AppShadows.role_selection_cardsShadows,
                      onTap: () => context.goNamed(RouteNames.signupRider),
                      child: Column(
                        children: [
                          Text(
                            'Rider',
                            style: AppTextStyles.headingLarge.copyWith(
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: AppSpacing.xxs),
                          Text(
                            'Finding a ride',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.textPrimary,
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
        ],
      ),
    );
  }
}
