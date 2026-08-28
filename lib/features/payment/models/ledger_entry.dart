import 'package:flutter/material.dart';

class LedgerEntry {
  const LedgerEntry({
    required this.title,
    required this.lines,
    required this.status,
    required this.statusColor,
  });

  final String title;
  final List<String> lines;
  final String? status;
  final Color? statusColor;
}
