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
import '../../../../core/constants/app_assets.dart';
import '../../../../core/responsive/responsive_container.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/snackbars/app_snackbar.dart';
import '../../../../shared/widgets/loaders/app_loader.dart';
import '../../models/available_ride.dart';
import '../../providers/available_rides_provider.dart';

class HostPostRideScreen extends ConsumerStatefulWidget {
  const HostPostRideScreen({super.key});

  @override
  ConsumerState<HostPostRideScreen> createState() => _HostPostRideScreenState();
}

class _HostPostRideScreenState extends ConsumerState<HostPostRideScreen> {
  late final TextEditingController _vehicleController;
  late final TextEditingController _seatsController;
  late final TextEditingController _fareController;

  String? _fromLocation;
  String? _toLocation;
  String _departureTime = 'Select Time';
  bool _isLoading = false;
  bool _isCheckingRole = true;
  String _userName = '';

  final List<String> _departureStopOptions = const [
    'Aslam Market, Wah Cantt',
    'Lala Rukh, Wah Cantt',
    'Anwar Chowk, Wah Cantt',
    'Taxila Chowk, Wah Cantt',
  ];

  final List<String> _destinationStopOptions = const [
    'Blue Area Islamabad',
    'G/6 Islamabad',
    'Faizabad, Islamabad',
  ];

  @override
  void initState() {
    super.initState();
    _vehicleController = TextEditingController();
    _seatsController = TextEditingController();
    _fareController = TextEditingController();
    _checkUserRole();
  }

  @override
  void dispose() {
    _vehicleController.dispose();
    _seatsController.dispose();
    _fareController.dispose();
    super.dispose();
  }

  Future<void> _checkUserRole() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      if (mounted) {
        AppSnackbar.showError(context, 'Please login first.');
        context.pop();
      }
      return;
    }

    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      final role = doc.data()?['role'] as String? ?? 'rider';

      if (role != 'host') {
        if (mounted) {
          AppSnackbar.showError(context, 'Only hosts can post rides.');
          context.pop();
        }
        return;
      }

      final name = doc.data()?['name'] as String? ?? user.displayName ?? '';
      setState(() {
        _userName = name;
        _isCheckingRole = false;
      });
    } catch (e) {
      if (mounted) {
        AppSnackbar.showError(context, 'Failed to verify user role.');
        context.pop();
      }
    }
  }

  void _selectDepartureTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _departureTime = picked.format(context);
      });
    }
  }

  void _postRide() async {
    if (_fromLocation == null || _fromLocation!.isEmpty) {
      AppSnackbar.showError(context, 'Please select departure stop.');
      return;
    }
    if (_toLocation == null || _toLocation!.isEmpty) {
      AppSnackbar.showError(context, 'Please select destination stop.');
      return;
    }
    if (_departureTime == 'Select Time') {
      AppSnackbar.showError(context, 'Please select departure time.');
      return;
    }
    if (_vehicleController.text.trim().isEmpty) {
      AppSnackbar.showError(context, 'Please enter vehicle details.');
      return;
    }
    if (_seatsController.text.trim().isEmpty) {
      AppSnackbar.showError(context, 'Please enter available seats.');
      return;
    }
    final seats = int.tryParse(_seatsController.text.trim());
    if (seats == null || seats <= 0) {
      AppSnackbar.showError(context, 'Please enter a valid number of seats.');
      return;
    }
    if (_fareController.text.trim().isEmpty) {
      AppSnackbar.showError(context, 'Please enter fare per seat.');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final user = FirebaseAuth.instance.currentUser;
      final uid = user?.uid ?? '';

      if (uid.isEmpty) {
        AppSnackbar.showError(context, 'User not authenticated.');
        setState(() {
          _isLoading = false;
        });
        return;
      }

      final newRide = AvailableRide(
        id: '',
        hostId: uid,
        driverName: _userName.isNotEmpty ? _userName : 'Host',
        rating: 5.0,
        vehicleName: _vehicleController.text.trim(),
        seatsLeft: int.parse(_seatsController.text.trim()),
        fromLocation: _fromLocation!,
        toLocation: _toLocation!,
        farePerSeat: _fareController.text.trim(),
        departureTime: _departureTime,
        status: 'active',
        createdAt: DateTime.now(),
      );

      final repository = ref.read(rideRepositoryProvider);
      await repository.postRide(newRide);

      setState(() {
        _isLoading = false;
      });

      AppSnackbar.showSuccess(context, 'Ride posted successfully!');
      context.goNamed(RouteNames.home);
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      AppSnackbar.showError(context, 'Failed to post ride. Please try again.');
    }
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

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> options,
    required ValueChanged<String?>? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label),
        SizedBox(height: AppSpacing.xs),
        Container(
          decoration: BoxDecoration(
            color: AppColors.grey200,
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: DropdownButtonFormField<String>(
            value: value,
            style: AppTextStyles.bodyMedium,
            icon: const Icon(
              Icons.keyboard_arrow_down,
              color: AppColors.iconSecondary,
            ),
            decoration: _fieldDecoration(),
            items: options
                .map(
                  (option) =>
                      DropdownMenuItem(value: option, child: Text(option)),
                )
                .toList(),
            onChanged: onChanged,
          ),
        ),
      ],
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
                    color: value == 'Select Time'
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

  @override
  Widget build(BuildContext context) {
    if (_isCheckingRole) {
      return Scaffold(
        backgroundColor: AppColors.surface,
        body: const Center(child: AppLoader(message: 'Verifying user role...')),
      );
    }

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
              'Post a Ride',
              style: AppTextStyles.headingSmall.copyWith(
                fontSize: AppDimensions.sp(context, 18),
              ),
            ),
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
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildDropdownField(
              label: 'Departure Stop',
              value: _fromLocation,
              options: _departureStopOptions,
              onChanged: (value) {
                setState(() {
                  _fromLocation = value;
                });
              },
            ),
            SizedBox(height: AppSpacing.lg),
            _buildDropdownField(
              label: 'Destination Stop',
              value: _toLocation,
              options: _destinationStopOptions,
              onChanged: (value) {
                setState(() {
                  _toLocation = value;
                });
              },
            ),
            SizedBox(height: AppSpacing.lg),
            _buildDateTimePicker(
              label: 'Departure Time',
              value: _departureTime,
              icon: Icons.access_time,
              onTap: _selectDepartureTime,
            ),
            SizedBox(height: AppSpacing.lg),
            _buildLabel('Vehicle Number & Model'),
            SizedBox(height: AppSpacing.xs),
            Container(
              decoration: BoxDecoration(
                color: AppColors.grey200,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: TextFormField(
                controller: _vehicleController,
                style: AppTextStyles.bodyMedium,
                decoration: _fieldDecoration(),
              ),
            ),
            SizedBox(height: AppSpacing.lg),
            _buildLabel('Available Seats'),
            SizedBox(height: AppSpacing.xs),
            Container(
              decoration: BoxDecoration(
                color: AppColors.grey200,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: TextFormField(
                controller: _seatsController,
                keyboardType: TextInputType.number,
                style: AppTextStyles.bodyMedium,
                decoration: _fieldDecoration(),
              ),
            ),
            SizedBox(height: AppSpacing.lg),
            _buildLabel('Fare Per Seat (PKR)'),
            SizedBox(height: AppSpacing.xs),
            Container(
              decoration: BoxDecoration(
                color: AppColors.grey200,
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              child: TextFormField(
                controller: _fareController,
                style: AppTextStyles.bodyMedium,
                decoration: _fieldDecoration(),
              ),
            ),
            SizedBox(height: AppSpacing.xxl),
            PrimaryButton(
              text: 'Post Ride',
              isLoading: _isLoading,
              onPressed: _postRide,
            ),
          ],
        ),
      ),
    );
  }
}
