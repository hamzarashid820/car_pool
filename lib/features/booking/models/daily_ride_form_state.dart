class DailyRideFormState {
  final String? paymentMethod;
  final String rideDate;
  final String message;
  final String rideId;
  final String hostId;
  final bool isBookingMode;

  DailyRideFormState({
    this.paymentMethod = 'CASH',
    this.rideDate = 'Select Date',
    this.message = '',
    this.rideId = '',
    this.hostId = '',
    this.isBookingMode = false,
  });

  DailyRideFormState copyWith({
    String? paymentMethod,
    String? rideDate,
    String? message,
    String? rideId,
    String? hostId,
    bool? isBookingMode,
  }) {
    return DailyRideFormState(
      paymentMethod: paymentMethod ?? this.paymentMethod,
      rideDate: rideDate ?? this.rideDate,
      message: message ?? this.message,
      rideId: rideId ?? this.rideId,
      hostId: hostId ?? this.hostId,
      isBookingMode: isBookingMode ?? this.isBookingMode,
    );
  }
}
