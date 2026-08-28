import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/text_fields/app_text_field.dart';
import '../../../../shared/widgets/text_fields/password_field.dart';

class SetNewPasswordScreen extends StatefulWidget {
  const SetNewPasswordScreen({super.key});

  @override
  State<SetNewPasswordScreen> createState() => _SetNewPasswordScreenState();
}

class _SetNewPasswordScreenState extends State<SetNewPasswordScreen> {
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleContinue() {
    String password = _passwordController.text.trim();
    if (password.length >= 8) {
      context.pushNamed(RouteNames.loginRider);
    }
  }

  void _handleBackToLogin() {
    context.pushNamed(RouteNames.loginRider);
  }

  @override
  Widget build(BuildContext context) {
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
              _buildLogo(context),
              _buildTitle(context),
              SizedBox(height: AppSpacing.xxs),
              _buildSubTitle(context),
              SizedBox(height: AppSpacing.xxxl),
              _buildTextField(context),
              SizedBox(height: AppSpacing.lg),
              _buildPasswordField(context),
              SizedBox(height: AppSpacing.xxl),
              _buildResetPasswordButton(context),
              SizedBox(height: AppSpacing.md),
              _buildBackToLoginButton(context),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(AppColors.grey300),
                  SizedBox(width: AppSpacing.xs),
                  _buildDot(AppColors.grey300),
                  SizedBox(width: AppSpacing.xs),
                  _buildDot(AppColors.textPrimary),
                ],
              ),
              SizedBox(height: AppSpacing.md),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: AppDimensions.h(context, 80)),
        Center(
          child: Image.asset(
            AppImages.setnewPasswordIllustration,
            width: AppDimensions.w(context, 28),
          ),
        ),
      ],
    );
  }

  Widget _buildTitle(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: AppDimensions.h(context, 24)),
        Text(
          "Set new password",
          textAlign: TextAlign.center,
          style: AppTextStyles.headingLarge.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildSubTitle(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: AppDimensions.h(context, 20)),
        Text(
          "Must be at least 8 characters.",
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w400,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Gmail / Phone Number",
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: AppSpacing.xs),
        AppTextField(
          controller: _identifierController,
          hintText: "Enter Your Gmail or Phone Number",
          padding: EdgeInsets.symmetric(
            vertical: AppSpacing.lg,
            horizontal: AppSpacing.md,
          ),
          color: AppColors.textPrimary,
        ),
      ],
    );
  }

  Widget _buildPasswordField(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Password",
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: AppSpacing.xs),
        PasswordField(
          controller: _passwordController,
          hintText: "Enter Your Password",
          color: AppColors.textPrimary,
        ),
      ],
    );
  }

  Widget _buildResetPasswordButton(BuildContext context) {
    return PrimaryButton(text: "Reset password", onPressed: _handleContinue);
  }

  Widget _buildBackToLoginButton(BuildContext context) {
    return GestureDetector(
      onTap: _handleBackToLogin,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.arrow_back,
              size: AppDimensions.iconSm,
              color: AppColors.primary,
            ),
            SizedBox(width: AppSpacing.xs),
            Text(
              "Back to log in",
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDot(Color color) {
    return Container(
      width: AppSpacing.sm,
      height: AppSpacing.sm,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
