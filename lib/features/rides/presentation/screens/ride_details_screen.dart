import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../../../../core/responsive/responsive_container.dart';
import '../../../../shared/widgets/loaders/app_loader.dart';
import '../../../../shared/widgets/states/error_state.dart';
import '../../providers/ride_details_provider.dart';

class RideDetailsScreen extends ConsumerWidget {
  const RideDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(rideDetailsProvider);
    final notifier = ref.read(rideDetailsProvider.notifier);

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
          'Ride Details',
          style: AppTextStyles.headingSmall.copyWith(
            fontSize: AppDimensions.sp(context, 18),
          ),
        ),
        centerTitle: true,
      ),
      body: state.isLoading
          ? const AppLoader(message: 'Loading ride details...')
          : state.hasError
          ? ErrorState(
              title: 'Oops!',
              message: 'Failed to load ride details. Please try again.',
              onRetry: notifier.retryLoading,
            )
          : SingleChildScrollView(
              padding: EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppCard(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.md,
                    ),
                    border: Border.all(
                      color: AppColors.border,
                      width: AppDimensions.borderWidth,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          state.details?.rideId ?? 'Ride ID #55555',
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontSize: AppDimensions.sp(context, 14),
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: AppSpacing.sm,
                              height: AppSpacing.sm,
                              decoration: const BoxDecoration(
                                color: AppColors.success,
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: AppSpacing.xs),
                            Text(
                              state.details?.status ?? 'In Progress',
                              style: AppTextStyles.bodyMedium.copyWith(
                                fontSize: AppDimensions.sp(context, 14),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: AppSpacing.lg),
                  AppCard(
                    padding: EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: AppDimensions.w(context, 32),
                                  height: AppDimensions.w(context, 32),
                                  decoration: const BoxDecoration(
                                    color: AppColors.textPrimary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.check,
                                    color: AppColors.white,
                                    size: AppDimensions.w(context, 20),
                                  ),
                                ),
                                Container(
                                  width: AppDimensions.borderWidth,
                                  height: AppSpacing.xxl,
                                  color: AppColors.border,
                                ),
                              ],
                            ),
                            SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Ride Booked',
                                    style: AppTextStyles.titleLarge.copyWith(
                                      fontSize: AppDimensions.sp(context, 16),
                                    ),
                                  ),
                                  SizedBox(height: AppSpacing.xxs),
                                  Text(
                                    state.details?.bookingDate ??
                                        'September 04, 2025 - 11:00 AM',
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
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: AppDimensions.w(context, 32),
                                  height: AppDimensions.w(context, 32),
                                  decoration: const BoxDecoration(
                                    color: AppColors.textPrimary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.check,
                                    color: AppColors.white,
                                    size: AppDimensions.w(context, 20),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Host Confirmation',
                                    style: AppTextStyles.titleLarge.copyWith(
                                      fontSize: AppDimensions.sp(context, 16),
                                    ),
                                  ),
                                  SizedBox(height: AppSpacing.xxs),
                                  Text(
                                    state.details?.confirmationDate ??
                                        'September 04, 2025 - 11:00 AM',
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
                      ],
                    ),
                  ),
                  SizedBox(height: AppSpacing.lg),
                  AppCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.all(AppSpacing.lg),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                state.details?.commuteTitle ??
                                    'Active Daily Commute',
                                style: AppTextStyles.titleLarge.copyWith(
                                  fontSize: AppDimensions.sp(context, 16),
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                              SizedBox(height: AppSpacing.sm),
                              RichText(
                                text: TextSpan(
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    fontSize: AppDimensions.sp(context, 14),
                                  ),
                                  children: [
                                    TextSpan(
                                      text: 'From: ',
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        fontSize: AppDimensions.sp(context, 14),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                          state.details?.fromLocation ??
                                          'Taxila Chowk',
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: AppSpacing.xs),
                              RichText(
                                text: TextSpan(
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    fontSize: AppDimensions.sp(context, 14),
                                  ),
                                  children: [
                                    TextSpan(
                                      text: 'To: ',
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        fontSize: AppDimensions.sp(context, 14),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                          state.details?.toLocation ??
                                          'G-6, Islamabad',
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: AppSpacing.xs),
                              RichText(
                                text: TextSpan(
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    fontSize: AppDimensions.sp(context, 14),
                                  ),
                                  children: [
                                    TextSpan(
                                      text: 'Host: ',
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        fontSize: AppDimensions.sp(context, 14),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                          state.details?.isHostVerified ?? true
                                          ? '${state.details?.hostName ?? 'Hussain Khan'} (verified)'
                                          : state.details?.hostName ??
                                                'Hussain Khan',
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(color: AppColors.divider, height: 1),
                        Padding(
                          padding: EdgeInsets.all(AppSpacing.lg),
                          child: Text(
                            'Fair: ${state.details?.fare ?? '280 PKR'}',
                            style: AppTextStyles.headingSmall.copyWith(
                              fontSize: AppDimensions.sp(context, 18),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: AppSpacing.lg),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.md,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Payment Method:',
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontSize: AppDimensions.sp(context, 14),
                          ),
                        ),
                        Text(
                          state.details?.paymentMethod ?? 'CASH',
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontSize: AppDimensions.sp(context, 14),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: AppSpacing.lg),
                  PrimaryButton(
                    text: 'Chat with driver',
                    onPressed: () => context.goNamed(RouteNames.chatWithDriver),
                  ),
                ],
              ),
            ),
    );
  }
}
