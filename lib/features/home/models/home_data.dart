class CurrentRideData {
  const CurrentRideData({
    required this.commuteType,
    required this.fromLocation,
    required this.toLocation,
    required this.hostName,
    required this.fare,
  });

  final String commuteType;
  final String fromLocation;
  final String toLocation;
  final String hostName;
  final String fare;
}

class HomeData {
  const HomeData({
    required this.userName,
    required this.userPhone,
    this.currentRide,
  });

  final String userName;
  final String userPhone;
  final CurrentRideData? currentRide;
}
