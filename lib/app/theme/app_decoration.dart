import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_radius.dart';

class AppDecoration {
  const AppDecoration._();

  // Buttons
  static final BoxDecoration primaryButton = BoxDecoration(
    color: AppColors.primary,
    borderRadius: BorderRadius.circular(AppRadius.md),
  );

  static final BoxDecoration secondaryButton = BoxDecoration(
    color: AppColors.secondary,
    borderRadius: BorderRadius.circular(AppRadius.md),
  );

  static final BoxDecoration outlinedButton = BoxDecoration(
    color: AppColors.transparent,
    borderRadius: BorderRadius.circular(AppRadius.md),
    border: Border.all(color: AppColors.border, width: 1),
  );

  // TextFields
  static final BoxDecoration textField = BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(AppRadius.md),
    border: Border.all(color: AppColors.border, width: 1),
  );

  static final BoxDecoration focusedTextField = BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(AppRadius.md),
    border: Border.all(color: AppColors.primary, width: 2),
  );

  static final BoxDecoration disabledTextField = BoxDecoration(
    color: AppColors.grey100,
    borderRadius: BorderRadius.circular(AppRadius.md),
    border: Border.all(color: AppColors.disabled, width: 1),
  );

  // Cards
  static final BoxDecoration card = BoxDecoration(
    color: AppColors.card,
    borderRadius: BorderRadius.circular(AppRadius.xl),
  );

  static final BoxDecoration outlinedCard = BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(AppRadius.xl),
    border: Border.all(color: AppColors.border, width: 1),
  );

  // Dialogs
  static final BoxDecoration dialog = BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(AppRadius.xl),
  );

  // Bottom Sheet
  static final BoxDecoration bottomSheet = BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
  );

  // Profile Avatar Border
  static final BoxDecoration profileAvatarBorder = BoxDecoration(
    shape: BoxShape.circle,
    border: Border.all(color: AppColors.primary, width: 2),
  );

  // Image Container
  static final BoxDecoration imageContainer = BoxDecoration(
    color: AppColors.grey200,
    borderRadius: BorderRadius.circular(AppRadius.md),
  );
}
