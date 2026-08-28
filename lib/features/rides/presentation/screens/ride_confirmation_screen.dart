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
import '../../../../shared/widgets/loaders/app_loader.dart';
import '../../../../shared/widgets/states/error_state.dart';
import '../../providers/ride_confirmation_provider.dart';

class RideConfirmationScreen extends ConsumerWidget {
  final String bookingId;

  const RideConfirmationScreen({super.key, required this.bookingId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(rideConfirmationProvider(bookingId));
    final notifier = ref.read(rideConfirmationProvider(bookingId).notifier);

    return SafeArea(
      child: Scaffold(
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
                            state.details?.bookingId ?? 'Ride ID',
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
                                      '${state.details?.driverName ?? ''} - ${state.details?.fromLocation ?? ''} to ${state.details?.toLocation ?? ''}',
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
                              Container(
                                width: AppDimensions.w(context, 32),
                                height: AppDimensions.w(context, 32),
                                decoration: const BoxDecoration(
                                  color: AppColors.error,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.circle,
                                  color: AppColors.white,
                                  size: AppDimensions.w(context, 16),
                                ),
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
                                      state.details?.hostStatus == 'confirmed'
                                          ? 'Confirmed'
                                          : 'Pending...',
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
                      onPressed: () =>
                          context.goNamed(RouteNames.chatWithDriver),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
