import 'package:cloud_firestore/cloud_firestore.dart';

class HostProfile {
  final String uid;
  final String fullName;
  final int age;
  final String education;
  final String profession;
  final String organization;
  final String vehicle;
  final String route;
  final String startTime;
  final String endTime;

  const HostProfile({
    required this.uid,
    required this.fullName,
    required this.age,
    required this.education,
    required this.profession,
    required this.organization,
    required this.vehicle,
    required this.route,
    required this.startTime,
    required this.endTime,
  });

  factory HostProfile.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return HostProfile(
      uid: doc.id,
      fullName: data['name'] as String? ?? '',
      age: (data['age'] as num?)?.toInt() ?? 0,
      education: data['education'] as String? ?? '',
      profession: data['profession'] as String? ?? '',
      organization: data['organization'] as String? ?? '',
      vehicle: data['vehicleName'] as String? ?? '',
      route: data['route'] as String? ?? '',
      startTime: data['startTime'] as String? ?? '07:00 AM',
      endTime: data['endTime'] as String? ?? '07:00 PM',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': fullName,
      'role': 'host',
      'age': age,
      'education': education,
      'profession': profession,
      'organization': organization,
      'vehicleName': vehicle,
      'route': route,
      'startTime': startTime,
      'endTime': endTime,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}
