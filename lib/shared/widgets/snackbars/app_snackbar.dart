import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';

import '../../../app/theme/app_radius.dart';

final class AppSnackbar {
  const AppSnackbar._();

  static void showSuccess(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 2),
  }) {
    _show(
      context: context,
      message: message,
      duration: duration,
      type: AnimatedSnackBarType.success,
    );
  }

  static void showError(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 2),
  }) {
    _show(
      context: context,
      message: message,
      duration: duration,
      type: AnimatedSnackBarType.error,
    );
  }

  static void showWarning(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 2),
  }) {
    _show(
      context: context,
      message: message,
      duration: duration,
      type: AnimatedSnackBarType.warning,
    );
  }

  static void showInfo(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 2),
  }) {
    _show(
      context: context,
      message: message,
      duration: duration,
      type: AnimatedSnackBarType.info,
    );
  }

  static void _show({
    required BuildContext context,
    required String message,
    required Duration duration,
    required AnimatedSnackBarType type,
  }) {
    // Remove any snackbar currently on screen before showing the new one,
    // mirroring the old `messenger.hideCurrentSnackBar()` behavior.
    AnimatedSnackBar.removeAll();

    AnimatedSnackBar.material(
      message,
      type: type,
      duration: duration,
      borderRadius: BorderRadius.circular(AppRadius.md),
      mobileSnackBarPosition: MobileSnackBarPosition.top,
      desktopSnackBarPosition: DesktopSnackBarPosition.topRight,
    ).show(context);
  }
}
