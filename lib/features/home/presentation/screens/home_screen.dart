import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/responsive/responsive_container.dart';
import '../../models/home_data.dart';
import '../widgets/current_ride_card.dart';
import '../widgets/home_header.dart';
import '../widgets/quick_actions_row.dart';
import '../widgets/ride_booking_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.homeData,
    this.onBookRide,
    this.onSeeDetails,
    this.onProfile,
    this.onHostMode,
    this.onHelp,
    this.onLogout,
    this.onDailyRide,
    this.onMonthlyCommute,
    this.onMenu,
  });

  final HomeData homeData;
  final VoidCallback? onBookRide;
  final VoidCallback? onSeeDetails;
  final VoidCallback? onProfile;
  final VoidCallback? onHostMode;
  final VoidCallback? onHelp;
  final VoidCallback? onLogout;
  final VoidCallback? onDailyRide;
  final VoidCallback? onMonthlyCommute;
  final VoidCallback? onMenu;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Column(
        children: [
          // Header
          HomeHeader(
            userName: homeData.userName,
            userPhone: homeData.userPhone,
            onMenu: onMenu,
          ),

          // Scrollable Content
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: AppSpacing.xxl),
                    Text('Book Your Ride', style: AppTextStyles.titleLarge),
                    SizedBox(height: AppSpacing.sm),
                    RideBookingSection(
                      onBookRide: onBookRide,
                      onDailyRide: onDailyRide,
                      onMonthlyCommute: onMonthlyCommute,
                    ),
                    SizedBox(height: AppSpacing.xxl),
                    Text('Current Status', style: AppTextStyles.titleLarge),
                    SizedBox(height: AppSpacing.sm),
                    CurrentRideCard(
                      rideData: homeData.currentRide,
                      onSeeDetails: onSeeDetails,
                    ),
                    SizedBox(height: AppSpacing.xxl),
                  ],
                ),
              ),
            ),
          ),

          // Quick Actions - Fixed at Bottom
          Padding(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: QuickActionsRow(
              onProfile: onProfile,
              onHostMode: onHostMode,
              onHelp: onHelp,
              onLogout: onLogout,
            ),
          ),
        ],
      ),
    );
  }
}
