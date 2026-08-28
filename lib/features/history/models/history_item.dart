class HistoryItem {
  const HistoryItem({
    required this.dateTime,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.vehicleName,
    required this.rating,
    required this.fare,
  });

  final String dateTime;
  final String pickupLocation;
  final String dropoffLocation;
  final String vehicleName;
  final double rating;
  final String fare;
}
