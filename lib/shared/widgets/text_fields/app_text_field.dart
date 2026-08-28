import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/app_text_styles.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    this.labelText,
    this.hintText,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType = TextInputType.text,
    this.textInputAction,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.focusNode,
    this.onChanged,
    this.onTap,
    this.validator,
    this.onEditingComplete,
    this.onSubmitted,
    this.margin,
    this.padding,
    this.showBorder = true,
    this.color,
    this.borderRadius,
    this.fillColor,
  });

  final TextEditingController controller;
  final String? labelText;
  final String? hintText;
  final String? helperText;
  final String? errorText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final bool autofocus;
  final int maxLines;
  final int? minLines;
  final int? maxLength;
  final EdgeInsetsGeometry? padding;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final FormFieldValidator<String>? validator;
  final VoidCallback? onEditingComplete;
  final ValueChanged<String>? onSubmitted;
  final EdgeInsetsGeometry? margin;
  final bool showBorder;
  final Color? color;
  final BorderRadius? borderRadius;
  final Color? fillColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      child: TextFormField(
        controller: controller,
        focusNode: focusNode,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        obscureText: obscureText,
        enabled: enabled,
        readOnly: readOnly,
        autofocus: autofocus,
        maxLines: obscureText ? 1 : maxLines,
        minLines: minLines,
        maxLength: maxLength,
        onChanged: onChanged,
        onTap: onTap,
        validator: validator,
        onEditingComplete: onEditingComplete,
        onFieldSubmitted: onSubmitted,
        style: AppTextStyles.bodyMedium.copyWith(
          color: color ?? AppColors.textPrimary,
        ),
        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,
          helperText: helperText,
          errorText: errorText,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          contentPadding:
              padding ??
              const EdgeInsets.symmetric(
                vertical: AppSpacing.lg,
                horizontal: AppSpacing.md,
              ),
          filled: true,
          fillColor: fillColor ?? Colors.transparent,
          border: showBorder
              ? OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.border),
                )
              : OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(4),
                  borderSide: BorderSide.none,
                ),
          enabledBorder: showBorder
              ? OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.border),
                )
              : OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(4),
                  borderSide: BorderSide.none,
                ),
          focusedBorder: showBorder
              ? OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: AppColors.primary,
                    width: 2,
                  ),
                )
              : OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(4),
                  borderSide: BorderSide.none,
                ),
          errorBorder: showBorder
              ? OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.error),
                )
              : OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(4),
                  borderSide: BorderSide.none,
                ),
          focusedErrorBorder: showBorder
              ? OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8),
                  borderSide: const BorderSide(
                    color: AppColors.error,
                    width: 2,
                  ),
                )
              : OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(4),
                  borderSide: BorderSide.none,
                ),
          disabledBorder: showBorder
              ? OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(8),
                  borderSide: const BorderSide(color: AppColors.disabled),
                )
              : OutlineInputBorder(
                  borderRadius: borderRadius ?? BorderRadius.circular(4),
                  borderSide: BorderSide.none,
                ),
        ),
      ),
    );
  }
}
