import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_shadows.dart';
import '../../../../shared/widgets/cards/app_card.dart';
import '../../../../shared/widgets/loaders/app_loader.dart';
import '../../../../shared/widgets/states/error_state.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/buttons/secondary_button.dart';
import '../../models/available_ride.dart';
import '../../providers/available_rides_provider.dart';

class AvailableRidesScreen extends ConsumerStatefulWidget {
  const AvailableRidesScreen({super.key});

  @override
  ConsumerState<AvailableRidesScreen> createState() =>
      _AvailableRidesScreenState();
}

class _AvailableRidesScreenState extends ConsumerState<AvailableRidesScreen> {
  String _selectedFilter = 'Price: Low → High';
  bool _isRefreshing = false;
  String _userRole = '';
  bool _isCheckingRole = true;

  List<AvailableRide> _sortRides(List<AvailableRide> rides) {
    final sortedRides = List<AvailableRide>.from(rides);
    if (_selectedFilter == 'Price: Low → High') {
      sortedRides.sort((a, b) {
        final aFare =
            int.tryParse(a.farePerSeat.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
        final bFare =
            int.tryParse(b.farePerSeat.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
        return aFare.compareTo(bFare);
      });
    } else if (_selectedFilter == 'Price: High → Low') {
      sortedRides.sort((a, b) {
        final aFare =
            int.tryParse(a.farePerSeat.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
        final bFare =
            int.tryParse(b.farePerSeat.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
        return bFare.compareTo(aFare);
      });
    } else if (_selectedFilter == 'Latest First') {
      sortedRides.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } else if (_selectedFilter == 'Earliest First') {
      sortedRides.sort((a, b) => a.createdAt.compareTo(b.createdAt));
    }
    return sortedRides;
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Sort by',
                    style: AppTextStyles.titleLarge.copyWith(
                      fontSize: AppDimensions.sp(context, 18),
                    ),
                  ),
                  IconButton(
                    onPressed: _isRefreshing
                        ? null
                        : () {
                            _refreshRides();
                            Navigator.pop(context);
                          },
                    icon: Icon(
                      Icons.refresh,
                      color: _isRefreshing
                          ? AppColors.textSecondary
                          : AppColors.primary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppSpacing.md),
              _buildFilterOption('Price: Low → High'),
              _buildFilterOption('Price: High → Low'),
              _buildFilterOption('Latest First'),
              _buildFilterOption('Earliest First'),
              SizedBox(height: AppSpacing.md),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterOption(String filter) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilter = filter;
        });
        Navigator.pop(context);
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: [
            Radio<String>(
              value: filter,
              groupValue: _selectedFilter,
              onChanged: (value) {
                setState(() {
                  _selectedFilter = value!;
                });
                Navigator.pop(context);
              },
            ),
            SizedBox(width: AppSpacing.sm),
            Text(
              filter,
              style: AppTextStyles.bodyMedium.copyWith(
                fontSize: AppDimensions.sp(context, 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _refreshRides() async {
    if (_isRefreshing) return;

    setState(() {
      _isRefreshing = true;
    });

    await Future.delayed(const Duration(milliseconds: 500));
    ref.refresh(availableRidesStreamProvider);

    setState(() {
      _isRefreshing = false;
    });
  }

  Future<void> _checkUserRole() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      setState(() {
        _isCheckingRole = false;
      });
      return;
    }

    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      final role = doc.data()?['role'] as String? ?? 'rider';
      setState(() {
        _userRole = role;
        _isCheckingRole = false;
      });
    } catch (e) {
      setState(() {
        _isCheckingRole = false;
      });
    }
  }

  void _showBookingOptions(AvailableRide ride) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Book Ride',
                    style: AppTextStyles.titleLarge.copyWith(
                      fontSize: AppDimensions.sp(context, 18),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: PrimaryButton(
                      text: 'Daily',
                      onPressed: () {
                        Navigator.pop(context);
                        context.pushNamed(
                          RouteNames.bookDailyRide,
                          extra: ride,
                        );
                      },
                    ),
                  ),
                  SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: PrimaryButton(
                      text: 'Monthly',
                      onPressed: () {
                        Navigator.pop(context);
                        context.pushNamed(
                          RouteNames.bookMonthlyRide,
                          extra: ride,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _checkUserRole();
  }

  @override
  Widget build(BuildContext context) {
    final ridesAsync = ref.watch(availableRidesStreamProvider);

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            boxShadow: AppShadows.appbarShadow,
          ),
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            foregroundColor: AppColors.textPrimary,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.pop(),
            ),
            title: Text(
              'Available Rides',
              style: AppTextStyles.headingSmall.copyWith(
                fontSize: AppDimensions.sp(context, 18),
              ),
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: () {
                  context.pushNamed(RouteNames.searchRide);
                },
              ),
              IconButton(
                icon: const Icon(Icons.filter_list),
                onPressed: _showFilterDialog,
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ridesAsync.when(
              data: (rides) {
                final sortedRides = _sortRides(rides);
                if (sortedRides.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.no_transfer,
                          size: AppDimensions.iconXl,
                          color: AppColors.textSecondary,
                        ),
                        SizedBox(height: AppSpacing.lg),
                        Text(
                          'No available rides found.',
                          style: AppTextStyles.headingSmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        SizedBox(height: AppSpacing.sm),
                        Text(
                          'Check back later or post a new ride.',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return ListView.separated(
                  padding: EdgeInsets.all(AppSpacing.lg),
                  itemCount: sortedRides.length,
                  separatorBuilder: (context, index) =>
                      SizedBox(height: AppSpacing.lg),
                  itemBuilder: (context, index) =>
                      _buildRideCard(sortedRides[index], context),
                );
              },
              loading: () =>
                  const AppLoader(message: 'Loading available rides...'),
              error: (error, stackTrace) => ErrorState(
                title: 'Oops!',
                message: 'Failed to load rides. Please try again.',
                onRetry: _refreshRides,
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: _isCheckingRole
          ? null
          : _userRole == 'host'
          ? FloatingActionButton(
              onPressed: () {
                context.pushNamed(RouteNames.hostPostRide);
              },
              backgroundColor: AppColors.primary,
              child: const Icon(Icons.add, color: AppColors.white),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildRideCard(AvailableRide ride, BuildContext context) {
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.lg),
      boxShadow: AppShadows.available_rides_cardsShadow,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: AppDimensions.w(context, 24),
                backgroundColor: AppColors.grey200,
                child: Text(
                  ride.driverName.isNotEmpty
                      ? ride.driverName[0].toUpperCase()
                      : 'U',
                  style: AppTextStyles.headingLarge.copyWith(
                    fontSize: AppDimensions.sp(context, 20),
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ride.driverName,
                      style: AppTextStyles.titleLarge.copyWith(
                        fontSize: AppDimensions.sp(context, 16),
                      ),
                    ),
                    SizedBox(height: AppSpacing.xxs),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          size: AppDimensions.w(context, 16),
                          color: AppColors.warning,
                        ),
                        SizedBox(width: AppSpacing.xxs),
                        Text(
                          ride.rating.toString(),
                          style: AppTextStyles.bodySmall.copyWith(
                            fontSize: AppDimensions.sp(context, 13),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    ride.vehicleName,
                    style: AppTextStyles.titleLarge.copyWith(
                      fontSize: AppDimensions.sp(context, 16),
                    ),
                  ),
                  SizedBox(height: AppSpacing.xxs),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xxs,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.textPrimary,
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
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: AppSpacing.lg),
          const Divider(color: AppColors.divider, height: 1),
          SizedBox(height: AppSpacing.lg),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '${ride.seatsLeft} Seats Left',
              style: AppTextStyles.titleLarge.copyWith(
                fontSize: AppDimensions.sp(context, 16),
              ),
            ),
          ),
          SizedBox(height: AppSpacing.sm),
          _buildDetailRow('From', ride.fromLocation, context),
          SizedBox(height: AppSpacing.xs),
          _buildDetailRow('To', ride.toLocation, context),
          SizedBox(height: AppSpacing.xs),
          _buildDetailRow(
            'Fare Per Seat',
            ride.farePerSeat,
            context,
            valueBold: true,
          ),
          SizedBox(height: AppSpacing.xs),
          _buildDetailRow(
            'Departure Time',
            ride.departureTime,
            context,
            valueBold: true,
          ),
          SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  'Chat',
                  () => context.pushNamed(RouteNames.chatWithDriver),
                  context,
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _buildActionButton(
                  'Book Ride',
                  () => _showBookingOptions(ride),
                  context,
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _buildActionButton(
                  'Visit Profile',
                  () => context.pushNamed(RouteNames.hostProfile),
                  context,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(
    String label,
    String value,
    BuildContext context, {
    bool valueBold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            fontSize: AppDimensions.sp(context, 14),
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(
            fontSize: AppDimensions.sp(context, 14),
            fontWeight: valueBold ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton(
    String label,
    VoidCallback onTap,
    BuildContext context,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          color: AppColors.textPrimary,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: AppTextStyles.bodySmall.copyWith(
            fontSize: AppDimensions.sp(context, 13),
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}
