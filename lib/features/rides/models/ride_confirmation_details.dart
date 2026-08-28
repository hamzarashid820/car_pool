class RideConfirmationDetails {
  final String bookingId;
  final String status;
  final DateTime bookingDate;
  final String hostStatus;
  final String paymentMethod;
  final String driverName;
  final String fromLocation;
  final String toLocation;
  final String departureTime;
  final String vehicleName;
  final String farePerSeat;

  const RideConfirmationDetails({
    required this.bookingId,
    required this.status,
    required this.bookingDate,
    required this.hostStatus,
    required this.paymentMethod,
    required this.driverName,
    required this.fromLocation,
    required this.toLocation,
    required this.departureTime,
    required this.vehicleName,
    required this.farePerSeat,
  });
}
