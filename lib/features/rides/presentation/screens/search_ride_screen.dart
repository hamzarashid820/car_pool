import 'package:car_pool/features/rides/providers/available_rides_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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

class SearchRideScreen extends ConsumerStatefulWidget {
  const SearchRideScreen({super.key});

  @override
  ConsumerState<SearchRideScreen> createState() => _SearchRideScreenState();
}

class _SearchRideScreenState extends ConsumerState<SearchRideScreen> {
  String? _departureStop;
  String? _destinationStop;
  String _departureTime = 'Select Time';
  bool _isLoading = false;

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

  Future<void> _searchRides() async {
    if (_departureStop == null || _departureStop!.isEmpty) {
      AppSnackbar.showError(context, 'Please select departure stop.');
      return;
    }
    if (_destinationStop == null || _destinationStop!.isEmpty) {
      AppSnackbar.showError(context, 'Please select destination stop.');
      return;
    }
    if (_departureTime == 'Select Time') {
      AppSnackbar.showError(context, 'Please select departure time.');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final repository = ref.read(rideRepositoryProvider);
      final results = await repository.searchRides(
        departureStop: _departureStop,
        destinationStop: _destinationStop,
      );

      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      Navigator.of(context).pop(results);
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      AppSnackbar.showError(
        context,
        'Failed to search rides. Please try again.',
      );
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
              'Search Ride',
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
              value: _departureStop,
              options: _departureStopOptions,
              onChanged: (value) {
                setState(() {
                  _departureStop = value;
                });
              },
            ),
            SizedBox(height: AppSpacing.lg),
            _buildDropdownField(
              label: 'Destination Stop',
              value: _destinationStop,
              options: _destinationStopOptions,
              onChanged: (value) {
                setState(() {
                  _destinationStop = value;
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
            SizedBox(height: AppSpacing.xxl),
            PrimaryButton(
              text: 'Search Ride',
              isLoading: _isLoading,
              onPressed: _searchRides,
            ),
          ],
        ),
      ),
    );
  }
}
