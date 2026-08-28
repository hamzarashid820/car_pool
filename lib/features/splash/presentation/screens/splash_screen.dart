import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/constants/app_assets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 4), () {
      if (!mounted) return;

      final user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        context.goNamed(RouteNames.home);
      } else {
        context.goNamed(RouteNames.signupRoleSelection);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppDimensions.w(context, 32),
          ),
          child: Column(
            children: [
              /// Center section
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        AppImages.splashLogo,
                        width: AppDimensions.w(context, 148),
                        height: AppDimensions.h(context, 78),
                        fit: BoxFit.contain,
                      ),

                      SizedBox(height: AppDimensions.h(context, 10)),

                      Text(
                        'CAR POOL',
                        style: const TextStyle(
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.w700,
                          color: AppColors.white,
                          height: 1,
                        ).copyWith(fontSize: AppDimensions.sp(context, 48)),
                      ),
                    ],
                  ),
                ),
              ),

              /// Bottom text
              Padding(
                padding: EdgeInsets.only(bottom: AppDimensions.h(context, 44)),
                child: Text(
                  'Daily commute, smarter.',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.white,
                    fontSize: AppDimensions.sp(context, 16),
                    height: 1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
