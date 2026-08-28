import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/available_ride.dart';

class RideRepository {
  final FirebaseFirestore _firestore;

  RideRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  Stream<List<AvailableRide>> getAvailableRides() {
    print('Fetching available rides from Firestore...');
    return _firestore
        .collection('rides')
        .where('status', isEqualTo: 'active')
        .snapshots()
        .map((snapshot) {
          print('rides found: ${snapshot.docs.length}');
          return snapshot.docs
              .map((doc) => AvailableRide.fromFirestore(doc))
              .toList();
        });
  }

  Future<List<AvailableRide>> searchRides({
    String? departureStop,
    String? destinationStop,
  }) async {
    Query query = _firestore
        .collection('rides')
        .where('status', isEqualTo: 'active');

    if (departureStop != null && departureStop.isNotEmpty) {
      query = query.where('fromLocation', isEqualTo: departureStop);
    }

    if (destinationStop != null && destinationStop.isNotEmpty) {
      query = query.where('toLocation', isEqualTo: destinationStop);
    }

    final querySnapshot = await query.get();
    return querySnapshot.docs
        .map((doc) => AvailableRide.fromFirestore(doc))
        .toList();
  }

  Future<String> postRide(AvailableRide ride) async {
    final docRef = await _firestore.collection('rides').add(ride.toFirestore());
    return docRef.id;
  }

  Future<String> _generateBookingId() async {
    final countSnapshot = await _firestore.collection('bookings').get();
    final count = countSnapshot.docs.length;

    final bookingNumber = (count + 1).toString().padLeft(3, '0');
    return 'BK-$bookingNumber';
  }

  Future<String> createBooking({
    required String rideId,
    required String riderId,
    required String hostId,
    required String paymentMethod,
    required String message,
    required String driverName,
    required String fromLocation,
    required String toLocation,
    required String vehicleName,
    required String farePerSeat,
    required String departureTime,
  }) async {
    final bookingId = await _generateBookingId();

    await _firestore.collection('bookings').add({
      'rideId': rideId,
      'riderId': riderId,
      'hostId': hostId,
      'paymentMethod': paymentMethod,
      'message': message,
      'status': 'pending',
      'bookingId': bookingId,
      'driverName': driverName,
      'fromLocation': fromLocation,
      'toLocation': toLocation,
      'vehicleName': vehicleName,
      'farePerSeat': farePerSeat,
      'departureTime': departureTime,
      'createdAt': FieldValue.serverTimestamp(),
    });

    return bookingId;
  }
}
