import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/text_fields/otp_field.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  String _code = '';

  void _handleContinue() {
    if (_code.length == 4) {
      context.pushNamed(RouteNames.setNewPassword);
    }
  }

  void _handleResend() {
    // Resend OTP logic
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
              _buildCodeField(context),
              SizedBox(height: AppSpacing.xxl),
              _buildContinueButton(context),
              SizedBox(height: AppSpacing.md),
              _buildResendSection(context),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(AppColors.grey300),
                  SizedBox(width: AppSpacing.xs),
                  _buildDot(AppColors.textPrimary),
                  SizedBox(width: AppSpacing.xs),
                  _buildDot(AppColors.grey300),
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
            AppImages.resetPasswordIllustration,
            width: AppDimensions.w(context, 31),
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
          "Password reset",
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
          "We've sent code to your email.",
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w400,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildCodeField(BuildContext context) {
    return OtpField(
      length: 4,
      onChanged: (value) {
        setState(() {
          _code = value;
        });
      },
      onCompleted: (value) {
        setState(() {
          _code = value;
        });
      },
    );
  }

  Widget _buildContinueButton(BuildContext context) {
    return PrimaryButton(text: "Continue", onPressed: _handleContinue);
  }

  Widget _buildResendSection(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Didn't receive the email? ",
          style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary),
        ),
        GestureDetector(
          onTap: _handleResend,
          child: Text(
            "Click to resend",
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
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
