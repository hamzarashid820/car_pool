import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import 'app_text_field.dart';

class SearchField extends StatelessWidget {
  const SearchField({
    super.key,
    required this.controller,
    this.hintText,
    this.onChanged,
    this.onClear,
    this.onTap,
    this.enabled = true,
    this.autofocus = false,
    this.focusNode,
    this.margin,
  });

  final TextEditingController controller;
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final VoidCallback? onTap;
  final bool enabled;
  final bool autofocus;
  final FocusNode? focusNode;
  final EdgeInsetsGeometry? margin;

  void _handleClear() {
    controller.clear();
    onChanged?.call('');
    onClear?.call();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, child) {
        return AppTextField(
          controller: controller,
          hintText: hintText,
          enabled: enabled,
          autofocus: autofocus,
          focusNode: focusNode,
          margin: margin,
          onChanged: onChanged,
          onTap: onTap,
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.search,
          prefixIcon: const Icon(Icons.search, color: AppColors.iconSecondary),
          suffixIcon: value.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close, color: AppColors.iconSecondary),
                  onPressed: _handleClear,
                )
              : null,
        );
      },
    );
  }
}
