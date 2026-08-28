import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_dimensions.dart';
import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';

class AppOutlinedButton extends StatelessWidget {
  const AppOutlinedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.enabled = true,
    this.isLoading = false,
    this.prefixIcon,
    this.suffixIcon,
    this.width,
    this.height,
    this.margin,
    this.borderColor,
    this.textColor,
    this.backgroundColor,
    this.borderWidth,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool enabled;
  final bool isLoading;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? margin;
  final Color? borderColor;
  final Color? textColor;
  final Color? backgroundColor;
  final double? borderWidth;

  @override
  Widget build(BuildContext context) {
    final bool isDisabled = !enabled || isLoading;
    final Color resolvedTextColor = textColor ?? AppColors.primary;
    final Color resolvedBorderColor = isDisabled
        ? AppColors.disabled
        : borderColor ?? AppColors.border;

    return Container(
      margin: margin,
      width: width ?? double.infinity,
      height: height ?? AppDimensions.buttonHeight,
      child: OutlinedButton(
        onPressed: isDisabled ? null : onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.transparent,
          foregroundColor: resolvedTextColor,
          disabledForegroundColor: AppColors.disabled,
          side: BorderSide(
            color: resolvedBorderColor,
            width: borderWidth ?? AppDimensions.borderWidth,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
        ),
        child: isLoading
            ? SizedBox(
                width: AppDimensions.loaderSize,
                height: AppDimensions.loaderSize,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(resolvedTextColor),
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (prefixIcon != null) prefixIcon!,
                  if (prefixIcon != null) SizedBox(width: AppSpacing.sm),
                  Text(
                    text,
                    style: AppTextStyles.button.copyWith(
                      color: resolvedTextColor,
                    ),
                  ),
                  if (suffixIcon != null) SizedBox(width: AppSpacing.sm),
                  if (suffixIcon != null) suffixIcon!,
                ],
              ),
      ),
    );
  }
}
