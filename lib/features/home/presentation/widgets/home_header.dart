import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.userName,
    required this.userPhone,
    this.onMenu,
  });

  final String userName;
  final String userPhone;
  final VoidCallback? onMenu;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.huge,
          ),
          color: AppColors.primary,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.w700,
                            fontSize: 20,
                          ),
                          children: [
                            const TextSpan(
                              text: 'C',
                              style: TextStyle(color: AppColors.white),
                            ),
                            TextSpan(
                              text: 'A',
                              style: TextStyle(color: AppColors.yellow),
                            ),
                            const TextSpan(
                              text: 'R POOL',
                              style: TextStyle(color: AppColors.white),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: AppSpacing.xxs),
                      Text(
                        'Daily commute, smarter.',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.grey300,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.menu, color: AppColors.white),
                    onPressed: onMenu,
                  ),
                ],
              ),
              SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  CircleAvatar(
                    radius: AppDimensions.avatarMd / 2,
                    backgroundColor: AppColors.grey200,
                  ),
                  SizedBox(width: AppSpacing.md),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        userName,
                        style: AppTextStyles.titleLarge.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                      SizedBox(height: AppSpacing.xxs),
                      Text(
                        userPhone,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.grey300,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          top: 0,
          child: IgnorePointer(
            child: SizedBox(
              width: 200,
              child: Image.asset(
                'assets/images/home/home_rightside_banner.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
