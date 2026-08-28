import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../shared/widgets/loaders/app_loader.dart';
import '../../../../shared/widgets/states/empty_state.dart';
import '../../../../shared/widgets/states/error_state.dart';
import '../../models/notification_item.dart';

class NotificationCenterScreen extends StatefulWidget {
  const NotificationCenterScreen({super.key});

  @override
  State<NotificationCenterScreen> createState() =>
      _NotificationCenterScreenState();
}

class _NotificationCenterScreenState extends State<NotificationCenterScreen> {
  List<NotificationItem> _notifications = [];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  void _loadNotifications() {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _notifications = const [
          NotificationItem(
            title: 'Ride Details',
            subtitle:
                'Driver "Saif" is on the way for your booking at 10:15 am.',
          ),
          NotificationItem(
            title: 'Security Alert: Password Changed',
            subtitle: 'Was that you? Secure account',
          ),
          NotificationItem(
            title: 'Support Query ID: #3371',
            subtitle: 'View final response',
          ),
        ];
        _isLoading = false;
        _hasError = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.goNamed(RouteNames.home),
        ),
        title: Text(
          'Notification Center',
          style: AppTextStyles.headingSmall.copyWith(
            fontSize: AppDimensions.sp(context, 18),
          ),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? const AppLoader(message: 'Loading notifications...')
          : _hasError
          ? ErrorState(
              title: 'Oops!',
              message: 'Failed to load notifications. Please try again.',
              onRetry: _loadNotifications,
            )
          : _notifications.isEmpty
          ? const EmptyState(
              title: 'No Notifications',
              message: 'You are all caught up!',
              icon: Icon(Icons.notifications_off_outlined),
            )
          : ListView.separated(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              itemCount: _notifications.length,
              separatorBuilder: (context, index) =>
                  const Divider(color: AppColors.divider, height: 1),
              itemBuilder: (context, index) {
                final NotificationItem item = _notifications[index];
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: AppDimensions.w(context, 16),
                        backgroundColor: AppColors.grey200,
                      ),
                      SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: AppTextStyles.titleLarge.copyWith(
                                fontSize: AppDimensions.sp(context, 16),
                              ),
                            ),
                            SizedBox(height: AppSpacing.xxs),
                            Text(
                              item.subtitle,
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
                );
              },
            ),
    );
  }
}
