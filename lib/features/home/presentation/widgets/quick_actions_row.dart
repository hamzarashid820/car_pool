import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

class QuickActionsRow extends StatelessWidget {
  const QuickActionsRow({
    super.key,
    this.onProfile,
    this.onHostMode,
    this.onHelp,
    this.onLogout,
  });

  final VoidCallback? onProfile;
  final VoidCallback? onHostMode;
  final VoidCallback? onHelp;
  final VoidCallback? onLogout;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildQuickAction(Icons.person_outline, 'Profile', onProfile),
        _buildQuickAction(Icons.local_taxi_outlined, 'Host Mode', onHostMode),
        _buildQuickAction(Icons.support_agent_outlined, 'Help', onHelp),
        _buildQuickAction(
          Icons.logout,
          'Logout',
          onLogout,
          isDestructive: true,
        ),
      ],
    );
  }

  Widget _buildQuickAction(
    IconData icon,
    String label,
    VoidCallback? onTap, {
    bool isDestructive = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: AppDimensions.avatarSm,
            height: AppDimensions.avatarSm,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isDestructive ? AppColors.error : AppColors.border,
                width: AppDimensions.borderWidth,
              ),
              color: isDestructive ? AppColors.error : AppColors.surface,
            ),
            child: Icon(
              icon,
              color: isDestructive ? AppColors.white : AppColors.textPrimary,
              size: AppDimensions.iconMd,
            ),
          ),
          SizedBox(height: AppSpacing.xs),
          Text(label, style: AppTextStyles.caption),
        ],
      ),
    );
  }
}
