import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/ride_details.dart';

// State class for the provider
class RideDetailsState {
  final bool isLoading;
  final bool hasError;
  final RideDetails? details;

  const RideDetailsState({
    this.isLoading = true,
    this.hasError = false,
    this.details,
  });

  RideDetailsState copyWith({
    bool? isLoading,
    bool? hasError,
    RideDetails? details,
  }) {
    return RideDetailsState(
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      details: details ?? this.details,
    );
  }
}

// Provider
final rideDetailsProvider =
    StateNotifierProvider<RideDetailsNotifier, RideDetailsState>(
      (ref) => RideDetailsNotifier(),
    );

// Notifier class
class RideDetailsNotifier extends StateNotifier<RideDetailsState> {
  RideDetailsNotifier() : super(const RideDetailsState()) {
    loadRideDetails();
  }

  Future<void> loadRideDetails() async {
    state = state.copyWith(isLoading: true, hasError: false);

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(milliseconds: 500));

      // Load success - use default data
      state = state.copyWith(
        isLoading: false,
        hasError: false,
        details: RideDetails.defaultData(),
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, hasError: true, details: null);
    }
  }

  void retryLoading() {
    loadRideDetails();
  }
}
