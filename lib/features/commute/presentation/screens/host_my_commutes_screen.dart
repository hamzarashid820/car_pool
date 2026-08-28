import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../../../../core/responsive/responsive_container.dart';
import '../../../../shared/widgets/loaders/app_loader.dart';
import '../../../../shared/widgets/snackbars/app_snackbar.dart';
import '../../../../shared/widgets/states/error_state.dart';

class HostMyCommutesScreen extends StatefulWidget {
  const HostMyCommutesScreen({super.key});

  @override
  State<HostMyCommutesScreen> createState() => _HostMyCommutesScreenState();
}

class _HostMyCommutesScreenState extends State<HostMyCommutesScreen> {
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadRequests();
  }

  void _loadRequests() {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _isLoading = false;
        _hasError = false;
      });
    });
  }

  void _handleAcceptRequest() {
    AppSnackbar.showSuccess(context, 'Ride request accepted successfully!');
  }

  void _handleDeclineRequest() {
    AppSnackbar.showWarning(context, 'Request declined.');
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
          'My Commutes',
          style: AppTextStyles.headingSmall.copyWith(
            fontSize: AppDimensions.sp(context, 18),
          ),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? const AppLoader(message: 'Loading commutes...')
          : _hasError
          ? ErrorState(
              title: 'Oops!',
              message: 'Failed to load commutes. Please try again.',
              onRetry: _loadRequests,
            )
          : SingleChildScrollView(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Active Requests',
                    style: AppTextStyles.titleLarge.copyWith(
                      fontSize: AppDimensions.sp(context, 16),
                    ),
                  ),
                  SizedBox(height: AppSpacing.lg),
                  _buildRequestCard(context),
                ],
              ),
            ),
    );
  }

  Widget _buildRequestCard(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'New Daily Request',
            style: AppTextStyles.titleLarge.copyWith(
              fontSize: AppDimensions.sp(context, 16),
            ),
          ),
          SizedBox(height: AppSpacing.lg),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: AppDimensions.w(context, 24),
                backgroundColor: AppColors.grey200,
              ),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Customer Name',
                      style: AppTextStyles.titleLarge.copyWith(
                        fontSize: AppDimensions.sp(context, 16),
                      ),
                    ),
                    SizedBox(height: AppSpacing.xxs),
                    Text(
                      '+92 300 000 00',
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontSize: AppDimensions.sp(context, 14),
                      ),
                    ),
                    SizedBox(height: AppSpacing.xs),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xxs,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.success.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(AppRadius.pill),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check_circle,
                            size: AppDimensions.w(context, 16),
                            color: AppColors.success,
                          ),
                          SizedBox(width: AppSpacing.xxs),
                          Text(
                            'ID Verified',
                            style: AppTextStyles.caption.copyWith(
                              fontSize: AppDimensions.sp(context, 12),
                              color: AppColors.success,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.lg),
          const Divider(color: AppColors.divider, height: 1),
          SizedBox(height: AppSpacing.lg),
          Text(
            'Route:',
            style: AppTextStyles.titleLarge.copyWith(
              fontSize: AppDimensions.sp(context, 16),
            ),
          ),
          SizedBox(height: AppSpacing.xs),
          Text(
            'Aslam Market, Wah Cantt (08:00 AM)',
            style: AppTextStyles.bodyMedium.copyWith(
              fontSize: AppDimensions.sp(context, 14),
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            '- PWD Islamabad (05:30 PM)',
            style: AppTextStyles.bodyMedium.copyWith(
              fontSize: AppDimensions.sp(context, 14),
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: AppSpacing.lg),
          Text(
            'App Insights:',
            style: AppTextStyles.titleLarge.copyWith(
              fontSize: AppDimensions.sp(context, 16),
            ),
          ),
          SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(child: _buildInsightBox('95%', 'Time Match', context)),
              SizedBox(width: AppSpacing.sm),
              Expanded(child: _buildInsightBox('0', 'Stops', context)),
            ],
          ),
          SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: _handleAcceptRequest,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Text(
                      'Accept Request',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontSize: AppDimensions.sp(context, 14),
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: GestureDetector(
                  onTap: _handleDeclineRequest,
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Text(
                      'Decline',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontSize: AppDimensions.sp(context, 14),
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInsightBox(String value, String label, BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: AppTextStyles.headingSmall.copyWith(
              fontSize: AppDimensions.sp(context, 18),
              color: AppColors.white,
            ),
          ),
          SizedBox(height: AppSpacing.xxs),
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              fontSize: AppDimensions.sp(context, 13),
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
