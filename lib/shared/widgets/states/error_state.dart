import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_dimensions.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../buttons/primary_button.dart';

class ErrorState extends StatelessWidget {
  const ErrorState({
    super.key,
    required this.title,
    required this.message,
    this.icon,
    this.retryButtonText = 'Retry',
    this.onRetry,
    this.iconSize,
  });

  final String title;
  final String message;
  final Widget? icon;
  final String retryButtonText;
  final VoidCallback? onRetry;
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
                color: AppColors.error,
              ),
              child: icon ?? const Icon(Icons.error_outline),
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
            if (onRetry != null) SizedBox(height: AppSpacing.xxl),
            if (onRetry != null)
              PrimaryButton(text: retryButtonText, onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
