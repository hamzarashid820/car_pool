import 'package:flutter/material.dart';
import 'dart:math' as math;

final class AppDimensions {
  const AppDimensions._();

  // =========================
  // FIGMA DESIGN SIZE
  // =========================
  static const double designWidth = 412;
  static const double designHeight = 917;

  // =========================
  // RESPONSIVE HELPERS
  // =========================

  static double w(BuildContext context, double value) {
    final screenWidth = MediaQuery.of(context).size.width;
    return (value / designWidth) * screenWidth;
  }

  static double h(BuildContext context, double value) {
    final screenHeight = MediaQuery.of(context).size.height;
    return (value / designHeight) * screenHeight;
  }

  static double sp(BuildContext context, double value) {
    final size = MediaQuery.of(context).size;

    final widthScale = size.width / designWidth;
    final heightScale = size.height / designHeight;

    return value * math.min(widthScale, heightScale);
  }

  // =========================
  // AppBar
  // =========================
  static const double appBarHeight = 80;

  // =========================
  // Buttons
  // =========================
  static const double buttonHeight = 48;
  static const double buttonMinWidth = 120;

  // =========================
  // TextFields
  // =========================
  static const double textFieldHeight = 64;

  // =========================
  // OTP
  // =========================
  static const double otpFieldSize = 56;

  // =========================
  // Icons
  // =========================
  static const double iconXs = 16;
  static const double iconSm = 20;
  static const double iconMd = 24;
  static const double iconLg = 32;
  static const double iconXl = 40;

  // =========================
  // Avatar
  // =========================
  static const double avatarSm = 32;
  static const double avatarMd = 48;
  static const double avatarLg = 64;
  static const double avatarXl = 96;

  // =========================
  // Border
  // =========================
  static const double borderWidth = 1;
  static const double thickBorderWidth = 2;

  // =========================
  // Divider
  // =========================
  static const double dividerThickness = 1;

  // =========================
  // Loader
  // =========================
  static const double loaderSize = 24;

  // =========================
  // Bottom Navigation
  // =========================
  static const double bottomNavHeight = 1;

  // =========================
  // Drawer
  // =========================
  static const double drawerWidth = 300;

  // =========================
  // Card
  // =========================
  static const double cardElevation = 2;

  // =========================
  // Pill
  // =========================
  static const double pillHeight = 32;
  static const double pillRadius = 16;

  // =========================
  // Chat
  // =========================
  static const double chatBubbleMaxWidth = 260;
}
