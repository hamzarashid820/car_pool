import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_dimensions.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';
import '../buttons/primary_button.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    required this.message,
    this.icon,
    this.buttonText,
    this.onPressed,
    this.iconSize,
  });

  final String title;
  final String message;
  final Widget? icon;
  final String? buttonText;
  final VoidCallback? onPressed;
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
              child: icon ?? const Icon(Icons.inbox_outlined),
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
            if (buttonText != null && onPressed != null)
              SizedBox(height: AppSpacing.xxl),
            if (buttonText != null && onPressed != null)
              PrimaryButton(text: buttonText!, onPressed: onPressed),
          ],
        ),
      ),
    );
  }
}
