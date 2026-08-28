import 'dart:io';
import 'package:car_pool/core/constants/app_assets.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/dialogs/app_dialog.dart';
import '../../../../shared/widgets/snackbars/app_snackbar.dart';
import '../../../../shared/widgets/text_fields/app_text_field.dart';
import '../../../../shared/widgets/text_fields/password_field.dart';
import '../../providers/auth_provider.dart';

class LoginHostScreen extends ConsumerStatefulWidget {
  const LoginHostScreen({super.key});

  @override
  ConsumerState<LoginHostScreen> createState() => _LoginHostScreenState();
}

class _LoginHostScreenState extends ConsumerState<LoginHostScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _hideKeyboard() {
    FocusScope.of(context).unfocus();
  }

  Future<void> _handleLogin() async {
    // Prevent duplicate requests while a login is already in flight.
    if (_isLoading) return;

    _hideKeyboard();

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty) {
      AppSnackbar.showError(context, 'Please enter your email address.');
      return;
    }
    if (!_emailRegex.hasMatch(email)) {
      AppSnackbar.showError(context, 'Please enter a valid email address.');
      return;
    }

    if (password.isEmpty) {
      AppSnackbar.showError(context, 'Please enter your password.');
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Step 1: Authentication.
      await ref
          .read(authServiceProvider)
          .signInWithEmailAndPassword(email: email, password: password);

      await ref.read(authServiceProvider).cacheCurrentUser();

      // Step 2: Role verification.
      final role = await ref.read(authServiceProvider).getCurrentUserRole();

      if (role != 'host') {
        await ref.read(authServiceProvider).signOut();

        if (!mounted) return;

        setState(() => _isLoading = false);

        AppSnackbar.showError(
          context,
          'This account cannot be used to access the Host portal.',
        );

        return;
      }

      if (!mounted) return;

      _hideKeyboard();
      _passwordController.clear();
      setState(() => _isLoading = false);

      // Step 3: Show the existing welcome/build-profile dialog.
      await AppDialog.showWelcomeBuildProfile(
        context: context,
        barrierDismissible: true,
      );

      if (!mounted) return;
      // Step 4: Navigate to Home after the dialog closes.
      context.pushNamed(RouteNames.home);
    } on SocketException {
      if (!mounted) return;
      setState(() => _isLoading = false);
      AppSnackbar.showError(
        context,
        'Please check your internet connection and try again.',
      );
    } on FirebaseAuthException {
      // Never expose raw Firebase auth error codes/messages (user not
      // found, wrong password, invalid email, etc.) to the user.
      if (!mounted) return;
      setState(() => _isLoading = false);
      AppSnackbar.showError(context, 'Invalid email or password.');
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

  void _handleForgotPassword() {
    if (_isLoading) return;
    context.pushNamed(RouteNames.forgotPassword);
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
            SizedBox(height: AppSpacing.xxl),
            _buildEmailField(context),
            SizedBox(height: AppSpacing.md),
            _buildPasswordField(context),
            SizedBox(height: AppSpacing.lg),
            _buildLoginButton(context),
            // Fixed: Login Section
            SizedBox(height: AppSpacing.xl),
            _buildSigninSection(context),
            SizedBox(height: AppSpacing.sm),
            _buildForgotPassword(context),
            // Fixed: Spacer
            const Spacer(),
            // Fixed: Footer
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: AppDimensions.h(context, 50)),
        Center(
          child: Image.asset(
            AppImages.carprofileIllustration,
            width: AppDimensions.w(context, 80),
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
          "Login Now",
          textAlign: TextAlign.center,
          style: AppTextStyles.headingLarge.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildEmailField(BuildContext context) {
    return AppTextField(
      controller: _emailController,
      hintText: "Enter Your Email",
      enabled: !_isLoading,
      prefixIcon: Icon(Icons.email, color: AppColors.textPrimary),
    );
  }

  Widget _buildPasswordField(BuildContext context) {
    return PasswordField(
      controller: _passwordController,
      hintText: "Enter Your Password",
      enabled: !_isLoading,
      prefixIcon: Icon(Icons.lock, color: AppColors.textPrimary),
    );
  }

  Widget _buildLoginButton(BuildContext context) {
    return PrimaryButton(
      text: "Login",
      onPressed: _handleLogin,
      isLoading: _isLoading,
      enabled: !_isLoading,
    );
  }

  Widget _buildSigninSection(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account? ",
          style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary),
        ),
        GestureDetector(
          onTap: _isLoading
              ? null
              : () {
                  context.pushNamed(RouteNames.signupHost);
                },
          child: Text(
            "Sign-In",
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.black,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildForgotPassword(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: _isLoading ? null : _handleForgotPassword,
        child: Text(
          "Forgot Password?",
          style: AppTextStyles.bodySmall.copyWith(
            color: _isLoading ? AppColors.disabled : AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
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
