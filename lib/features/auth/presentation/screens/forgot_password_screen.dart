import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/snackbars/app_snackbar.dart';
import '../../../../shared/widgets/text_fields/app_text_field.dart';
import '../../providers/auth_provider.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final TextEditingController _identifierController = TextEditingController();

  final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  bool _isLoading = false;

  @override
  void dispose() {
    _identifierController.dispose();
    super.dispose();
  }

  void _hideKeyboard() {
    FocusScope.of(context).unfocus();
  }

  void _handleBackToLogin() {
    if (_isLoading) return;
    context.pushNamed(RouteNames.loginRider);
  }

  Future<void> _handleResetPassword() async {
    // Prevent duplicate requests while one is already in flight.
    if (_isLoading) return;

    _hideKeyboard();

    final email = _identifierController.text.trim();

    if (email.isEmpty) {
      AppSnackbar.showError(context, 'Please enter your email address.');
      return;
    }
    if (!_emailRegex.hasMatch(email)) {
      AppSnackbar.showError(context, 'Please enter a valid email address.');
      return;
    }

    setState(() => _isLoading = true);

    try {
      await ref.read(authServiceProvider).sendPasswordResetEmail(email: email);

      if (!mounted) return;

      setState(() => _isLoading = false);

      AppSnackbar.showSuccess(
        context,
        'Password reset email sent. Check your inbox.',
      );
    } on SocketException {
      if (!mounted) return;
      setState(() => _isLoading = false);
      AppSnackbar.showError(
        context,
        'Please check your internet connection and try again.',
      );
    } on FirebaseAuthException {
      // Never expose raw Firebase auth error codes/messages (e.g. user
      // not found, invalid email) to the user.
      if (!mounted) return;
      setState(() => _isLoading = false);
      AppSnackbar.showError(
        context,
        'Unable to send reset email. Please check the email address and try again.',
      );
    } on FirebaseException {
      if (!mounted) return;
      setState(() => _isLoading = false);
      AppSnackbar.showError(
        context,
        'Something went wrong. Please try again later.',
      );
    } catch (_) {
      // Catch-all for any unexpected error.
      if (!mounted) return;
      setState(() => _isLoading = false);
      AppSnackbar.showError(
        context,
        'Something went wrong. Please try again later.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.w(context, 24)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Fixed: Logo
            _buildLogo(context),
            // Fixed: Title
            _buildTitle(context),
            SizedBox(height: AppSpacing.xxs),
            _buildSubTitle(context),
            SizedBox(height: AppSpacing.xxxl),
            _buildTextField(context),
            SizedBox(height: AppSpacing.xxl),
            _buildResetButton(context),
            SizedBox(height: AppSpacing.md),
            _buildBackToLoginButton(context),

            //We Skip this because our forgot password screen is a single step process, so we don't need the dots to indicate steps.
            // const Spacer(),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: [
            //     _buildDot(AppColors.textPrimary),
            //     SizedBox(width: AppSpacing.xs),
            //     _buildDot(AppColors.grey300),
            //     SizedBox(width: AppSpacing.xs),
            //     _buildDot(AppColors.grey300),
            //   ],
            // ),
            // SizedBox(height: AppSpacing.md),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: AppDimensions.h(context, 70)),
        Center(
          child: Image.asset(
            AppImages.forgotPasswordIllustration,
            width: AppDimensions.w(context, 30),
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
          "Forgot Password?",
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
          "Don't worry! Enter your email adress below to\nreset your password and secure your dashboard.",
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w400,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: AppSpacing.sm),
        Text(
          "Check your inbox after submitting the email.",
          textAlign: TextAlign.center,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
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
          "Gmail",
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: AppSpacing.md),
        AppTextField(
          controller: _identifierController,
          hintText: "Enter Your Gmail",
          padding: EdgeInsets.symmetric(
            vertical: AppSpacing.lg,
            horizontal: AppSpacing.md,
          ),
          color: AppColors.textPrimary,
          enabled: !_isLoading,
        ),
      ],
    );
  }

  Widget _buildResetButton(BuildContext context) {
    return PrimaryButton(
      text: "Reset Password",
      onPressed: _handleResetPassword,
      isLoading: _isLoading,
      enabled: !_isLoading,
    );
  }

  Widget _buildBackToLoginButton(BuildContext context) {
    return GestureDetector(
      onTap: _isLoading ? null : _handleBackToLogin,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.arrow_back,
              size: AppDimensions.iconSm,
              color: _isLoading ? AppColors.disabled : AppColors.primary,
            ),
            SizedBox(width: AppSpacing.xs),
            Text(
              "Back to log in",
              style: AppTextStyles.bodyMedium.copyWith(
                color: _isLoading ? AppColors.disabled : AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // We skip this because our forgot password screen is a single step process, so we don't need the dots to indicate steps.
  // Widget _buildDot(Color color) {
  //   return Container(
  //     width: AppSpacing.sm,
  //     height: AppSpacing.sm,
  //     decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  //   );
  // }
}
