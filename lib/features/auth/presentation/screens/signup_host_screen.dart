import 'dart:io';
import 'package:car_pool/shared/widgets/buttons/primary_button.dart';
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
import '../../../../shared/widgets/buttons/outlined_button.dart';
import '../../../../shared/widgets/dialogs/app_dialog.dart';
import '../../../../shared/widgets/snackbars/app_snackbar.dart';
import '../../../../shared/widgets/text_fields/app_text_field.dart';
import '../../../../shared/widgets/text_fields/password_field.dart';
import '../../providers/auth_provider.dart';

const int _kMinPasswordLength = 8;

class SignupHostScreen extends ConsumerStatefulWidget {
  const SignupHostScreen({super.key});

  @override
  ConsumerState<SignupHostScreen> createState() => _SignupHostScreenState();
}

class _SignupHostScreenState extends ConsumerState<SignupHostScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  //final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  //For now, we are not using the phone number validation, so commenting it out to avoid confusion.
  // PhoneNumber _phoneNumber = PhoneNumber(isoCode: 'PK', dialCode: '+92');
  // bool _isPhoneValid = false;

  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    //_phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _clearControllers() {
    _nameController.clear();
    _emailController.clear();
    _passwordController.clear();
    _confirmPasswordController.clear();
  }

  void _hideKeyboard() {
    FocusScope.of(context).unfocus();
  }

  String? _validate({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
  }) {
    if (name.isEmpty) {
      return 'Please enter your username.';
    }
    if (email.isEmpty) {
      return 'Please enter your email address.';
    }
    if (!_emailRegex.hasMatch(email)) {
      return 'Please enter a valid email address.';
    }
    if (password.isEmpty) {
      return 'Please enter a password.';
    }
    if (confirmPassword.isEmpty) {
      return 'Please confirm your password.';
    }
    if (password.length < _kMinPasswordLength) {
      return 'Password must be at least $_kMinPasswordLength characters long.';
    }
    if (password != confirmPassword) {
      return 'Passwords do not match.';
    }
    return null;
  }

  Future<void> _handleSignUp() async {
    // Prevent duplicate submissions while a request is already in flight.
    if (_isLoading) return;

    _hideKeyboard();

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    final validationError = _validate(
      name: name,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
    );

    if (validationError != null) {
      AppSnackbar.showError(context, validationError);
      return;
    }

    setState(() => _isLoading = true);

    try {
      await ref
          .read(authServiceProvider)
          .createUserWithEmailAndPassword(
            email: email,
            password: password,
            name: name,
            role: 'host',
          );

      if (!mounted) return;

      _clearControllers();
      setState(() => _isLoading = false);

      await AppDialog.show(
        context: context,
        title: 'Success',
        message:
            'Your account has been created successfully. You can now Login.',
        buttonText: 'OK',
        barrierDismissible: false,
        onPressed: () {
          if (!mounted) return;
          context.goNamed(RouteNames.loginHost);
        },
      );
    } on SocketException {
      if (!mounted) return;
      setState(() => _isLoading = false);
      AppSnackbar.showError(
        context,
        'No internet connection. Please check your network and try again.',
      );
    } on FirebaseAuthException {
      // Never expose raw Firebase auth error codes/messages to the user.
      if (!mounted) return;
      setState(() => _isLoading = false);
      AppSnackbar.showError(
        context,
        'We couldn\'t create your account. Please check your details and try again.',
      );
    } on FirebaseException {
      if (!mounted) return;
      setState(() => _isLoading = false);
      AppSnackbar.showError(context, 'Something went wrong. Please try again.');
    } catch (_) {
      // Catch-all for any unexpected error.
      if (!mounted) return;
      setState(() => _isLoading = false);
      AppSnackbar.showError(context, 'Something went wrong. Please try again.');
    }
  }

  Future<void> _handleGoogleSignIn() async {
    if (_isLoading) return;

    _hideKeyboard();

    setState(() => _isLoading = true);

    try {
      final credential = await ref.read(authServiceProvider).signInWithGoogle();

      final user = credential.user;

      if (user == null) {
        if (!mounted) return;
        setState(() => _isLoading = false);
        return;
      }

      await ref
          .read(authServiceProvider)
          .createUserProfile(
            uid: user.uid,
            email: user.email ?? '',
            name: user.displayName ?? '',
            role: 'host',
          );

      if (!mounted) return;

      setState(() => _isLoading = false);
      context.pushNamed(RouteNames.home);
    } on SocketException {
      if (!mounted) return;
      setState(() => _isLoading = false);
      AppSnackbar.showError(
        context,
        'No internet connection. Please check your network and try again.',
      );
    } on FirebaseAuthException {
      if (!mounted) return;
      setState(() => _isLoading = false);
      AppSnackbar.showError(
        context,
        'Google sign-in failed. Please try again.',
      );
    } on FirebaseException {
      if (!mounted) return;
      setState(() => _isLoading = false);
      AppSnackbar.showError(context, 'Something went wrong. Please try again.');
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      AppSnackbar.showError(context, 'Something went wrong. Please try again.');
    }
  }
  //For now, we are not using the phone number validation, so commenting it out to avoid confusion.
  // void _handleSignUp() {
  //   if (!_isPhoneValid || (_phoneNumber.phoneNumber ?? '').trim().isEmpty) {
  //     // TODO: surface a validation message to the user.
  //     return;
  //   }
  //   // _phoneNumber.phoneNumber is the full E.164 number, e.g. +923001234567
  //   context.pushNamed(RouteNames.signupNumberVerification);
  // }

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
            // Fixed: Phone Field
            SizedBox(height: AppSpacing.xs),
            _buildNameField(context),
            SizedBox(height: AppSpacing.xs),
            _buildEmailField(context),
            SizedBox(height: AppSpacing.xs),
            _buildPasswordField(context),
            SizedBox(height: AppSpacing.xs),
            _buildconfirmPasswordField(context),
            //_buildPhoneField(context),
            // Fixed: SizedBox
            SizedBox(height: AppSpacing.md),
            // Fixed: Sign-up Button
            _buildSignupButton(context),
            // Fixed: SizedBox
            SizedBox(height: AppSpacing.md),
            // Fixed: Divider
            _buildDivider(context),
            // Fixed: SizedBox
            SizedBox(height: AppSpacing.sm),
            // Fixed: Google Button
            _buildGoogleButton(context),
            // Fixed: SizedBox
            SizedBox(height: AppSpacing.sm),
            // Fixed: Login Section
            _buildLoginSection(context),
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
        SizedBox(height: AppDimensions.h(context, 80)),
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
          "Let's Get Started!",
          textAlign: TextAlign.center,
          style: AppTextStyles.headingLarge.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildNameField(BuildContext context) {
    return AppTextField(
      controller: _nameController,
      hintText: "Enter Username",
      enabled: !_isLoading,
      prefixIcon: Icon(Icons.person, color: AppColors.textPrimary),
    );
  }

  Widget _buildEmailField(BuildContext context) {
    return AppTextField(
      controller: _emailController,
      hintText: "Enter Email",
      enabled: !_isLoading,
      prefixIcon: Icon(Icons.email, color: AppColors.textPrimary),
    );
  }

  Widget _buildPasswordField(BuildContext context) {
    return PasswordField(
      controller: _passwordController,
      hintText: "Enter Password",
      color: AppColors.textPrimary,
      enabled: !_isLoading,
    );
  }

  Widget _buildconfirmPasswordField(BuildContext context) {
    return PasswordField(
      controller: _confirmPasswordController,
      hintText: "Confirm Password",
      color: AppColors.textPrimary,
      enabled: !_isLoading,
    );
  }

  // Widget _buildPhoneField(BuildContext context) {
  //   return Container(
  //     decoration: BoxDecoration(
  //       borderRadius: BorderRadius.circular(AppRadius.md),
  //       border: Border.all(color: AppColors.grey600, width: 1),
  //     ),
  //     child: InternationalPhoneNumberInput(
  //       onInputChanged: (PhoneNumber number) {
  //         _phoneNumber = number;
  //       },
  //       onInputValidated: (bool isValid) {
  //         _isPhoneValid = isValid;
  //       },
  //       selectorConfig: SelectorConfig(
  //         selectorType: PhoneInputSelectorType.DIALOG,
  //         showFlags: true,
  //         useEmoji: false,
  //         setSelectorButtonAsPrefixIcon: true,
  //         leadingPadding: 12,
  //         trailingSpace: false,
  //       ),
  //       ignoreBlank: false,
  //       autoValidateMode: AutovalidateMode.onUserInteraction,
  //       selectorTextStyle: AppTextStyles.bodyMedium.copyWith(
  //         color: AppColors.textPrimary,
  //         fontWeight: FontWeight.w500,
  //       ),
  //       textStyle: AppTextStyles.bodyMedium,
  //       initialValue: _phoneNumber,
  //       textFieldController: _phoneController,
  //       formatInput: true,
  //       keyboardType: const TextInputType.numberWithOptions(
  //         signed: true,
  //         decimal: true,
  //       ),
  //       inputDecoration: InputDecoration(
  //         hintText: 'Enter Phone Number',
  //         hintStyle: AppTextStyles.bodyMedium.copyWith(
  //           color: AppColors.textPrimary,
  //         ),
  //         isDense: true,
  //         contentPadding: EdgeInsets.symmetric(
  //           vertical: AppDimensions.h(context, 18),
  //           horizontal: AppSpacing.md,
  //         ),
  //         filled: true,
  //         fillColor: Colors.white,
  //         border: OutlineInputBorder(
  //           borderRadius: BorderRadius.circular(AppRadius.md),
  //           borderSide: BorderSide.none,
  //         ),
  //         enabledBorder: OutlineInputBorder(
  //           borderRadius: BorderRadius.circular(AppRadius.md),
  //           borderSide: BorderSide.none,
  //         ),
  //         focusedBorder: OutlineInputBorder(
  //           borderRadius: BorderRadius.circular(AppRadius.md),
  //           borderSide: BorderSide.none,
  //         ),
  //         errorBorder: OutlineInputBorder(
  //           borderRadius: BorderRadius.circular(AppRadius.md),
  //           borderSide: const BorderSide(color: Colors.red, width: 1),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildSignupButton(BuildContext context) {
    return PrimaryButton(
      text: "Sign-up",
      onPressed: _handleSignUp,
      isLoading: _isLoading,
      enabled: !_isLoading,
    );
  }

  Widget _buildDivider(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider(thickness: 1, color: AppColors.divider)),
        SizedBox(width: 12),
        Text(
          "Or continue with",
          style: TextStyle(
            fontSize: 13,
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(width: 12),
        Expanded(child: Divider(thickness: 1, color: AppColors.divider)),
      ],
    );
  }

  Widget _buildGoogleButton(BuildContext context) {
    return AppOutlinedButton(
      text: "Google",
      onPressed: _handleGoogleSignIn,
      isLoading: _isLoading,
      enabled: !_isLoading,
      prefixIcon: Image.asset(
        AppImages.googlelogoIllustration,
        width: 24,
        height: 24,
      ),
      backgroundColor: AppColors.white,
      textColor: AppColors.black,
      borderColor: AppColors.grey.withOpacity(0.3),
    );
  }

  Widget _buildLoginSection(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Already have an account? ",
          style: AppTextStyles.bodySmall.copyWith(color: AppColors.textPrimary),
        ),
        GestureDetector(
          onTap: _isLoading
              ? null
              : () {
                  context.pushNamed(RouteNames.loginHost);
                },
          child: Text(
            "Log In",
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.black,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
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
