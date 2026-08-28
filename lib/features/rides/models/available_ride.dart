import 'package:cloud_firestore/cloud_firestore.dart';

class AvailableRide {
  final String id;
  final String hostId;
  final String driverName;
  final double rating;
  final String vehicleName;
  final int seatsLeft;
  final String fromLocation;
  final String toLocation;
  final String farePerSeat;
  final String departureTime;
  final String status;
  final DateTime createdAt;

  const AvailableRide({
    required this.id,
    required this.hostId,
    required this.driverName,
    required this.rating,
    required this.vehicleName,
    required this.seatsLeft,
    required this.fromLocation,
    required this.toLocation,
    required this.farePerSeat,
    required this.departureTime,
    required this.status,
    required this.createdAt,
  });

  factory AvailableRide.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return AvailableRide(
      id: doc.id,
      hostId: data['hostId'] as String? ?? '',
      driverName: data['driverName'] as String? ?? '',
      rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
      vehicleName: data['vehicleName'] as String? ?? '',
      seatsLeft: (data['seatsLeft'] as num?)?.toInt() ?? 0,
      fromLocation: data['fromLocation'] as String? ?? '',
      toLocation: data['toLocation'] as String? ?? '',
      farePerSeat: data['farePerSeat'] as String? ?? '',
      departureTime: data['departureTime'] as String? ?? '',
      status: data['status'] as String? ?? 'active',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'hostId': hostId,
      'driverName': driverName,
      'rating': rating,
      'vehicleName': vehicleName,
      'seatsLeft': seatsLeft,
      'fromLocation': fromLocation,
      'toLocation': toLocation,
      'farePerSeat': farePerSeat,
      'departureTime': departureTime,
      'status': status,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
