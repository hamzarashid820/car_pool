import 'package:cloud_firestore/cloud_firestore.dart';

class RiderProfile {
  final String uid;
  final String name;
  final String phone;
  final String age;
  final String gender;
  final String address;

  const RiderProfile({
    required this.uid,
    required this.name,
    required this.phone,
    required this.age,
    required this.gender,
    required this.address,
  });

  factory RiderProfile.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return RiderProfile(
      uid: doc.id,
      name: data['name'] as String? ?? '',
      phone: data['phone'] as String? ?? '',
      age: data['age']?.toString() ?? '',
      gender: data['gender'] as String? ?? '',
      address: data['address'] as String? ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'phone': phone,
      'age': age,
      'gender': gender,
      'address': address,
      'role': 'rider',
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}
