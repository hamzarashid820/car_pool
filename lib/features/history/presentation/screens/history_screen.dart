import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../../../../shared/widgets/loaders/app_loader.dart';
import '../../../../shared/widgets/states/empty_state.dart';
import '../../../../shared/widgets/states/error_state.dart';
import '../../models/history_item.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key, this.onViewDetails});

  final ValueChanged<HistoryItem>? onViewDetails;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<HistoryItem> _historyItems = [];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  void _loadHistory() {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _historyItems = const [
          HistoryItem(
            dateTime: 'Aug 15, 08:30 AM',
            pickupLocation: 'Taxila Chowk',
            dropoffLocation: 'G6, Islamabad',
            vehicleName: 'Suzuki Alto',
            rating: 4.8,
            fare: '250 PKR',
          ),
          HistoryItem(
            dateTime: 'Aug 15, 08:30 AM',
            pickupLocation: 'Taxila Chowk',
            dropoffLocation: 'G6, Islamabad',
            vehicleName: 'Suzuki Alto',
            rating: 4.8,
            fare: '250 PKR',
          ),
          HistoryItem(
            dateTime: 'Aug 15, 08:30 AM',
            pickupLocation: 'Taxila Chowk',
            dropoffLocation: 'G6, Islamabad',
            vehicleName: 'Suzuki Alto',
            rating: 4.8,
            fare: '250 PKR',
          ),
          HistoryItem(
            dateTime: 'Aug 15, 08:30 AM',
            pickupLocation: 'Taxila Chowk',
            dropoffLocation: 'G6, Islamabad',
            vehicleName: 'Suzuki Alto',
            rating: 4.8,
            fare: '250 PKR',
          ),
          HistoryItem(
            dateTime: 'Aug 15, 08:30 AM',
            pickupLocation: 'Taxila Chowk',
            dropoffLocation: 'G6, Islamabad',
            vehicleName: 'Suzuki Alto',
            rating: 4.8,
            fare: '250 PKR',
          ),
          HistoryItem(
            dateTime: 'Aug 15, 08:30 AM',
            pickupLocation: 'Taxila Chowk',
            dropoffLocation: 'G6, Islamabad',
            vehicleName: 'Suzuki Alto',
            rating: 4.8,
            fare: '250 PKR',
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
          'History',
          style: AppTextStyles.headingSmall.copyWith(
            fontSize: AppDimensions.sp(context, 18),
          ),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? const AppLoader(message: 'Loading history...')
          : _hasError
          ? ErrorState(
              title: 'Oops!',
              message: 'Failed to load history. Please try again.',
              onRetry: _loadHistory,
            )
          : _historyItems.isEmpty
          ? const EmptyState(
              title: 'No History',
              message: 'You don\'t have any ride history yet.',
              icon: Icon(Icons.history_outlined),
            )
          : ListView.separated(
              padding: EdgeInsets.all(AppSpacing.lg),
              itemCount: _historyItems.length,
              separatorBuilder: (context, index) =>
                  SizedBox(height: AppSpacing.lg),
              itemBuilder: (context, index) {
                final HistoryItem item = _historyItems[index];
                return _buildHistoryCard(item, context);
              },
            ),
    );
  }

  Widget _buildHistoryCard(HistoryItem item, BuildContext context) {
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.lg),
      border: Border.all(
        color: AppColors.border,
        width: AppDimensions.borderWidth,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.dateTime,
                    style: AppTextStyles.titleLarge.copyWith(
                      fontSize: AppDimensions.sp(context, 16),
                    ),
                  ),
                  SizedBox(height: AppSpacing.xs),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Container(
                            width: AppDimensions.borderWidth,
                            height: AppSpacing.lg,
                            color: AppColors.border,
                          ),
                        ],
                      ),
                      SizedBox(width: AppSpacing.xs),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.pickupLocation,
                            style: AppTextStyles.bodySmall.copyWith(
                              fontSize: AppDimensions.sp(context, 13),
                              color: AppColors.textPrimary,
                            ),
                          ),
                          SizedBox(height: AppSpacing.md),
                          Text(
                            item.dropoffLocation,
                            style: AppTextStyles.bodySmall.copyWith(
                              fontSize: AppDimensions.sp(context, 13),
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    item.vehicleName,
                    style: AppTextStyles.titleLarge.copyWith(
                      fontSize: AppDimensions.sp(context, 16),
                    ),
                  ),
                  SizedBox(height: AppSpacing.xs),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.star,
                        size: AppDimensions.w(context, 16),
                        color: AppColors.warning,
                      ),
                      SizedBox(width: AppSpacing.xxs),
                      Text(
                        item.rating.toString(),
                        style: AppTextStyles.bodySmall.copyWith(
                          fontSize: AppDimensions.sp(context, 13),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.xs),
                  Text(
                    item.fare,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontSize: AppDimensions.sp(context, 14),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: AppSpacing.sm),
                  GestureDetector(
                    onTap: () => widget.onViewDetails?.call(item),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xxs,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.pillRadius,
                        ),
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
                            'View Details',
                            style: AppTextStyles.caption.copyWith(
                              fontSize: AppDimensions.sp(context, 12),
                              color: AppColors.scaffoldBackground,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
