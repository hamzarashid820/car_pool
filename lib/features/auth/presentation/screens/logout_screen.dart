import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../shared/widgets/buttons/outlined_button.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../providers/logout_provider.dart';

class LogoutScreen extends ConsumerWidget {
  const LogoutScreen({super.key, this.onCancel, this.onLogout});

  final VoidCallback? onCancel;
  final VoidCallback? onLogout;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.w(context, 24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),
              SizedBox(height: AppSpacing.xxl),
              _buildTitle(context),
              SizedBox(height: AppSpacing.xs),
              _buildSubtitle(context),
              SizedBox(height: AppSpacing.xxxl),
              _buildLogoutButton(context, ref),
              SizedBox(height: AppSpacing.md),
              _buildCancelButton(context),
              const Spacer(),
              _buildFooter(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Text(
      "Log Out?",
      textAlign: TextAlign.center,
      style: AppTextStyles.headingLarge.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildSubtitle(BuildContext context) {
    return Text(
      "Are you sure you want to log out\nof your account?",
      textAlign: TextAlign.center,
      style: AppTextStyles.bodyMedium.copyWith(
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context, WidgetRef ref) {
    return PrimaryButton(
      text: "Log Out",
      onPressed: () async {
        print('LOGOUT BUTTON PRESSED');

        await ref.read(logoutProvider).logout();

        print('LOGOUT COMPLETED');

        if (context.mounted) {
          context.goNamed(RouteNames.signupRoleSelection);
        }
      },
    );
  }

  Widget _buildCancelButton(BuildContext context) {
    return AppOutlinedButton(
      text: "Cancel",
      onPressed: () {
        if (onCancel != null) {
          onCancel!();
        } else {
          context.pop();
        }
      },
      backgroundColor: AppColors.white,
      textColor: AppColors.textPrimary,
      borderColor: AppColors.grey.withOpacity(0.3),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Text(
        "Daily commute, smarter.",
        textAlign: TextAlign.center,
        style: AppTextStyles.bodySmall.copyWith(
          color: AppColors.grey,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
