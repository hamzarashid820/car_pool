import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/responsive/responsive_container.dart';
import '../../../../shared/widgets/app_bar/common_app_bar.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../../models/settings_item.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    this.onProfile,
    this.onNotifications,
    this.onPaymentMethod,
    this.onChangePassword,
    this.onPrivacyPolicy,
    this.onTermsConditions,
    this.onHelp,
    this.onAbout,
    this.onLogout,
  });

  final VoidCallback? onProfile;
  final VoidCallback? onNotifications;
  final VoidCallback? onPaymentMethod;
  final VoidCallback? onChangePassword;
  final VoidCallback? onPrivacyPolicy;
  final VoidCallback? onTermsConditions;
  final VoidCallback? onHelp;
  final VoidCallback? onAbout;
  final VoidCallback? onLogout;

  @override
  Widget build(BuildContext context) {
    final List<SettingsItem> items = [
      SettingsItem(
        icon: Icons.person_outline,
        title: 'Profile',
        onTap: onProfile,
      ),
      SettingsItem(
        icon: Icons.notifications_none,
        title: 'Notifications',
        onTap: onNotifications,
      ),
      SettingsItem(
        icon: Icons.credit_card_outlined,
        title: 'Payment Method',
        onTap: onPaymentMethod,
      ),
      SettingsItem(
        icon: Icons.lock_outline,
        title: 'Change Password',
        onTap: onChangePassword,
      ),
      SettingsItem(
        icon: Icons.privacy_tip_outlined,
        title: 'Privacy Policy',
        onTap: onPrivacyPolicy,
      ),
      SettingsItem(
        icon: Icons.description_outlined,
        title: 'Terms & Conditions',
        onTap: onTermsConditions,
      ),
      SettingsItem(
        icon: Icons.support_agent_outlined,
        title: 'Help',
        onTap: onHelp,
      ),
      SettingsItem(icon: Icons.info_outline, title: 'About', onTap: onAbout),
      SettingsItem(
        icon: Icons.logout,
        title: 'Logout',
        onTap: onLogout,
        isDestructive: true,
      ),
    ];

    return SafeArea(
      child: Scaffold(
        appBar: const CommonAppBar(title: 'Settings'),
        backgroundColor: AppColors.surface,
        body: SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final SettingsItem item in items) ...[
                AppCard(
                  onTap: item.onTap,
                  border: Border.all(
                    color: AppColors.border,
                    width: AppDimensions.borderWidth,
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.md,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        item.icon,
                        size: AppDimensions.iconMd,
                        color: item.isDestructive
                            ? AppColors.error
                            : AppColors.textPrimary,
                      ),
                      SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          item.title,
                          style: AppTextStyles.titleLarge.copyWith(
                            color: item.isDestructive
                                ? AppColors.error
                                : AppColors.textPrimary,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        size: AppDimensions.iconMd,
                        color: AppColors.iconSecondary,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppSpacing.md),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
