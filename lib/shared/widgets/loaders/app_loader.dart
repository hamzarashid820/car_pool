import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_dimensions.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';

class AppLoader extends StatelessWidget {
  const AppLoader({
    super.key,
    this.size,
    this.strokeWidth,
    this.color,
    this.message,
    this.center = true,
  });

  final double? size;
  final double? strokeWidth;
  final Color? color;
  final String? message;
  final bool center;

  @override
  Widget build(BuildContext context) {
    final Widget content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size ?? AppDimensions.loaderSize,
          height: size ?? AppDimensions.loaderSize,
          child: CircularProgressIndicator(
            strokeWidth: strokeWidth ?? 2,
            valueColor: AlwaysStoppedAnimation<Color>(
              color ?? AppColors.primary,
            ),
          ),
        ),
        if (message != null) SizedBox(height: AppSpacing.sm),
        if (message != null) Text(message!, style: AppTextStyles.bodySmall),
      ],
    );

    if (center) {
      return Center(child: content);
    }

    return content;
  }
}
