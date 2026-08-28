import 'package:flutter/material.dart';

class SettingsItem {
  const SettingsItem({
    required this.icon,
    required this.title,
    this.onTap,
    this.isDestructive = false,
  });

  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final bool isDestructive;
}
