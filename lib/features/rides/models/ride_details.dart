class RideDetails {
  const RideDetails({
    required this.rideId,
    required this.status,
    required this.bookingDate,
    required this.confirmationDate,
    required this.commuteTitle,
    required this.fromLocation,
    required this.toLocation,
    required this.hostName,
    required this.isHostVerified,
    required this.fare,
    required this.paymentMethod,
  });

  final String rideId;
  final String status;
  final String bookingDate;
  final String confirmationDate;
  final String commuteTitle;
  final String fromLocation;
  final String toLocation;
  final String hostName;
  final bool isHostVerified;
  final String fare;
  final String paymentMethod;

  // Factory method for default/initial data
  factory RideDetails.defaultData() {
    return const RideDetails(
      rideId: 'Ride ID #55555',
      status: 'In Progress',
      bookingDate: 'September 04, 2025 - 11:00 AM',
      confirmationDate: 'September 04, 2025 - 11:00 AM',
      commuteTitle: 'Active Daily Commute',
      fromLocation: 'Taxila Chowk',
      toLocation: 'G-6, Islamabad',
      hostName: 'Hussain Khan',
      isHostVerified: true,
      fare: '280 PKR',
      paymentMethod: 'CASH',
    );
  }
}
