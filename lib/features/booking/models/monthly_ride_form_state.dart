class MonthlyRideFormState {
  final String? paymentMethod;
  final String dateFrom;
  final String dateTo;
  final String message;
  final String rideId;
  final String hostId;
  final bool isBookingMode;

  MonthlyRideFormState({
    this.paymentMethod = 'CASH',
    this.dateFrom = 'Select Date',
    this.dateTo = 'Select Date',
    this.message = '',
    this.rideId = '',
    this.hostId = '',
    this.isBookingMode = false,
  });

  MonthlyRideFormState copyWith({
    String? paymentMethod,
    String? dateFrom,
    String? dateTo,
    String? message,
    String? rideId,
    String? hostId,
    bool? isBookingMode,
  }) {
    return MonthlyRideFormState(
      paymentMethod: paymentMethod ?? this.paymentMethod,
      dateFrom: dateFrom ?? this.dateFrom,
      dateTo: dateTo ?? this.dateTo,
      message: message ?? this.message,
      rideId: rideId ?? this.rideId,
      hostId: hostId ?? this.hostId,
      isBookingMode: isBookingMode ?? this.isBookingMode,
    );
  }
}
