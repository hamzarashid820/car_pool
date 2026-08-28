import 'package:car_pool/features/booking/providers/monthly_ride_form_provider.dart';
import 'package:car_pool/features/rides/models/available_ride.dart';
import 'package:car_pool/features/rides/providers/available_rides_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/snackbars/app_snackbar.dart';
import '../../../../core/responsive/responsive_container.dart';

class BookMonthlyRideScreen extends ConsumerStatefulWidget {
  final AvailableRide? ride;

  const BookMonthlyRideScreen({super.key, this.ride});

  @override
  ConsumerState<BookMonthlyRideScreen> createState() =>
      _BookMonthlyRideScreenState();
}

class _BookMonthlyRideScreenState extends ConsumerState<BookMonthlyRideScreen> {
  final TextEditingController _messageController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.ride != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final notifier = ref.read(monthlyRideFormProvider.notifier);
        notifier.setRideId(widget.ride!.id);
        notifier.setHostId(widget.ride!.hostId);
        notifier.setIsBookingMode(true);
      });
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _handleBooking() async {
    if (widget.ride == null) {
      AppSnackbar.showError(context, 'Ride data not found.');
      return;
    }

    final state = ref.read(monthlyRideFormProvider);

    if (state.dateFrom == 'Select Date') {
      AppSnackbar.showError(context, 'Please select date from.');
      return;
    }
    if (state.dateTo == 'Select Date') {
      AppSnackbar.showError(context, 'Please select date to.');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final user = FirebaseAuth.instance.currentUser;
      final riderId = user?.uid ?? '';

      if (riderId.isEmpty) {
        AppSnackbar.showError(context, 'Please login first.');
        setState(() {
          _isLoading = false;
        });
        return;
      }

      final repository = ref.read(rideRepositoryProvider);
      final bookingId = await repository.createBooking(
        rideId: widget.ride!.id,
        riderId: riderId,
        hostId: widget.ride!.hostId,
        paymentMethod: state.paymentMethod ?? 'CASH',
        message: state.message,
        driverName: widget.ride!.driverName,
        fromLocation: widget.ride!.fromLocation,
        toLocation: widget.ride!.toLocation,
        vehicleName: widget.ride!.vehicleName,
        farePerSeat: widget.ride!.farePerSeat,
        departureTime: widget.ride!.departureTime,
      );

      ref.read(monthlyRideFormProvider.notifier).resetForm();
      _messageController.clear();

      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        AppSnackbar.showSuccess(context, 'Ride booked successfully!');
        context.pushNamed(RouteNames.rideConfirmation, extra: bookingId);
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        AppSnackbar.showError(
          context,
          'Failed to book ride. Please try again.',
        );
      }
    }
  }

  void _selectDateFrom() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      final notifier = ref.read(monthlyRideFormProvider.notifier);
      notifier.setDateFrom(picked);
    }
  }

  void _selectDateTo() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      final notifier = ref.read(monthlyRideFormProvider.notifier);
      notifier.setDateTo(picked);
    }
  }

  InputDecoration _fieldDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: AppColors.grey200,
      contentPadding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.lg,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: AppDimensions.thickBorderWidth,
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: AppTextStyles.bodyMedium.copyWith(
        fontWeight: FontWeight.w500,
        color: AppColors.textPrimary,
      ),
    );
  }

  Widget _buildDateTimePicker({
    required String label,
    required String value,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label),
        SizedBox(height: AppSpacing.xs),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.lg,
            ),
            decoration: BoxDecoration(
              color: AppColors.grey200,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  value,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: value == 'Select Date'
                        ? AppColors.hint
                        : AppColors.textPrimary,
                  ),
                ),
                Icon(
                  icon,
                  size: AppDimensions.iconSm,
                  color: AppColors.iconSecondary,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentMethodSection() {
    final state = ref.watch(monthlyRideFormProvider);
    final notifier = ref.read(monthlyRideFormProvider.notifier);
    final options = MonthlyRideFormNotifier.paymentMethodOptions;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.secondary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Payment Method:', style: AppTextStyles.bodyMedium),
          DropdownButton<String>(
            value: state.paymentMethod,
            underline: const SizedBox.shrink(),
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
            ),
            items: options
                .map(
                  (option) =>
                      DropdownMenuItem(value: option, child: Text(option)),
                )
                .toList(),
            onChanged: (value) {
              notifier.setPaymentMethod(value);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMessageField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel('Message (For host)'),
        SizedBox(height: AppSpacing.xs),
        TextFormField(
          controller: _messageController,
          maxLines: 5,
          style: AppTextStyles.bodyMedium,
          onChanged: (value) {
            final notifier = ref.read(monthlyRideFormProvider.notifier);
            notifier.setMessage(value);
          },
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.grey200,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
              borderSide: const BorderSide(
                color: AppColors.primary,
                width: AppDimensions.thickBorderWidth,
              ),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(monthlyRideFormProvider);
    final notifier = ref.read(monthlyRideFormProvider.notifier);
    final isBookingMode = state.isBookingMode;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text('Book Monthly Ride', style: AppTextStyles.headingSmall),
        centerTitle: true,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: AppSpacing.lg),
            child: Image.asset(
              AppImages.bookRideHeaderCar,
              width: AppDimensions.iconLg,
              height: AppDimensions.iconLg,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildDateTimePicker(
              label: 'Date (From)',
              value: state.dateFrom,
              icon: Icons.calendar_today_outlined,
              onTap: _selectDateFrom,
            ),
            SizedBox(height: AppSpacing.lg),
            _buildDateTimePicker(
              label: 'Date (To)',
              value: state.dateTo,
              icon: Icons.calendar_today_outlined,
              onTap: _selectDateTo,
            ),
            SizedBox(height: AppSpacing.lg),
            _buildPaymentMethodSection(),
            SizedBox(height: AppSpacing.lg),
            _buildMessageField(),
            SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: PrimaryButton(
                    text: 'Ok',
                    isLoading: _isLoading,
                    onPressed: _handleBooking,
                  ),
                ),
                SizedBox(width: AppSpacing.sm),

                Expanded(
                  child: PrimaryButton(
                    text: 'Cancel',
                    onPressed: () => context.pop(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
