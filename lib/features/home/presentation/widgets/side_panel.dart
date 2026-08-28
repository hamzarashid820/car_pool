import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/constants/app_assets.dart';

class SidePanel extends StatelessWidget {
  const SidePanel({
    super.key,
    required this.userName,
    required this.userPhone,
    this.isVerified = false,
    this.profileImage,
    this.onBack,
    this.onHistory,
    this.onHelp,
    this.onPaymentMethod,
    this.onNotifications,
    this.onSettings,
    this.onLogout,
  });

  final String userName;
  final String userPhone;
  final bool isVerified;
  final ImageProvider? profileImage;
  final VoidCallback? onBack;
  final VoidCallback? onHistory;
  final VoidCallback? onHelp;
  final VoidCallback? onPaymentMethod;
  final VoidCallback? onNotifications;
  final VoidCallback? onSettings;
  final VoidCallback? onLogout;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menuItems = [
      {
        'icon': Icons.history,
        'title': 'History',
        'subtitle': 'View your trip history and receipts.',
        'onTap': onHistory,
      },
      {
        'icon': Icons.face_outlined,
        'title': 'Help',
        'subtitle': 'Check status of previous queries.',
        'onTap': onHelp,
      },
      {
        'icon': Icons.credit_card_outlined,
        'title': 'Payment Method',
        'subtitle': 'Manage cards & wallet.',
        'onTap': onPaymentMethod,
      },
      {
        'icon': Icons.notifications_none,
        'title': 'Notifications',
        'subtitle': 'Manage notifications.',
        'onTap': onNotifications,
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: onBack,
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: AppDimensions.w(context, 48),
                          backgroundColor: AppColors.grey200,
                          backgroundImage: profileImage,
                        ),
                        if (isVerified)
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Image.asset(
                              AppImages.verifiedAccount,
                              width: AppDimensions.w(context, 32),
                              height: AppDimensions.w(context, 32),
                            ),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(height: AppSpacing.lg),
                  Text(
                    userName,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.titleLarge.copyWith(
                      fontSize: AppDimensions.sp(context, 16),
                    ),
                  ),
                  SizedBox(height: AppSpacing.xxs),
                  Text(
                    userPhone,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySmall.copyWith(
                      fontSize: AppDimensions.sp(context, 13),
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: AppSpacing.xxl),
                  const Divider(color: AppColors.divider, height: 1),

                  for (int i = 0; i < menuItems.length; i++) ...[
                    _buildMenuItem(
                      icon: menuItems[i]['icon'],
                      title: menuItems[i]['title'],
                      subtitle: menuItems[i]['subtitle'],
                      onTap: menuItems[i]['onTap'],
                      context: context,
                    ),
                    if (i != menuItems.length - 1)
                      const Divider(color: AppColors.divider, height: 1),
                  ],
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.xxl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildFooterItem(
                  Icons.settings_outlined,
                  'Settings',
                  onSettings,
                  context,
                ),
                SizedBox(height: AppSpacing.lg),
                _buildFooterItem(Icons.logout, 'Log out', onLogout, context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback? onTap,
    required BuildContext context,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              size: AppDimensions.w(context, 24),
              color: AppColors.textPrimary,
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.titleLarge.copyWith(
                      fontSize: AppDimensions.sp(context, 16),
                    ),
                  ),
                  SizedBox(height: AppSpacing.xxs),
                  Text(
                    subtitle,
                    style: AppTextStyles.bodySmall.copyWith(
                      fontSize: AppDimensions.sp(context, 13),
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterItem(
    IconData icon,
    String title,
    VoidCallback? onTap,
    BuildContext context,
  ) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(
            icon,
            size: AppDimensions.w(context, 24),
            color: AppColors.textPrimary,
          ),
          SizedBox(width: AppSpacing.md),
          Text(
            title,
            style: AppTextStyles.titleLarge.copyWith(
              fontSize: AppDimensions.sp(context, 16),
            ),
          ),
        ],
      ),
    );
  }
}
