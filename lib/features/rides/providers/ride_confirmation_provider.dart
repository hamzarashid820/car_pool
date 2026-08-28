import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/ride_confirmation_details.dart';

// State class for the provider
class RideConfirmationState {
  final bool isLoading;
  final bool hasError;
  final RideConfirmationDetails? details;

  const RideConfirmationState({
    this.isLoading = true,
    this.hasError = false,
    this.details,
  });

  RideConfirmationState copyWith({
    bool? isLoading,
    bool? hasError,
    RideConfirmationDetails? details,
  }) {
    return RideConfirmationState(
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      details: details ?? this.details,
    );
  }
}

// Provider
final rideConfirmationProvider =
    StateNotifierProvider.family<
      RideConfirmationNotifier,
      RideConfirmationState,
      String
    >((ref, bookingId) {
      return RideConfirmationNotifier(bookingId);
    });

// Notifier class
class RideConfirmationNotifier extends StateNotifier<RideConfirmationState> {
  final String bookingId;
  final FirebaseFirestore _firestore;

  RideConfirmationNotifier(this.bookingId, {FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance,
      super(const RideConfirmationState()) {
    loadRideDetails();
  }

  Future<void> loadRideDetails() async {
    state = state.copyWith(isLoading: true, hasError: false);

    try {
      final doc = await _firestore
          .collection('bookings')
          .where('bookingId', isEqualTo: bookingId)
          .get();

      if (doc.docs.isEmpty) {
        state = state.copyWith(isLoading: false, hasError: true, details: null);
        return;
      }

      final data = doc.docs.first.data();
      final bookingDate = (data['createdAt'] as Timestamp?)?.toDate();

      final details = RideConfirmationDetails(
        bookingId: data['bookingId'] ?? bookingId,
        status: data['status'] ?? 'pending',
        bookingDate: bookingDate ?? DateTime.now(),
        hostStatus: data['status'] ?? 'pending',
        paymentMethod: data['paymentMethod'] ?? 'CASH',
        driverName: data['driverName'] ?? '',
        fromLocation: data['fromLocation'] ?? '',
        toLocation: data['toLocation'] ?? '',
        departureTime: data['departureTime'] ?? '',
        vehicleName: data['vehicleName'] ?? '',
        farePerSeat: data['farePerSeat'] ?? '',
      );

      state = state.copyWith(
        isLoading: false,
        hasError: false,
        details: details,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, hasError: true, details: null);
    }
  }

  void retryLoading() {
    loadRideDetails();
  }
}
