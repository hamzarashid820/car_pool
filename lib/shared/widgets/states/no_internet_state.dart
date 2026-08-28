import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_dimensions.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../buttons/primary_button.dart';

class NoInternetState extends StatelessWidget {
  const NoInternetState({
    super.key,
    required this.onRetry,
    this.title = 'No Internet Connection',
    this.message = 'Please check your internet connection and try again.',
    this.icon,
    this.retryButtonText = 'Try Again',
    this.iconSize,
  });

  final VoidCallback onRetry;
  final String title;
  final String message;
  final Widget? icon;
  final String retryButtonText;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppSpacing.xxl),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconTheme(
              data: IconThemeData(
                size: iconSize ?? AppDimensions.iconXl,
                color: AppColors.iconSecondary,
              ),
              child: icon ?? const Icon(Icons.wifi_off),
            ),
            SizedBox(height: AppSpacing.xxl),
            Text(
              title,
              style: AppTextStyles.headingSmall,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSpacing.sm),
            Text(
              message,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSpacing.xxl),
            PrimaryButton(text: retryButtonText, onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
