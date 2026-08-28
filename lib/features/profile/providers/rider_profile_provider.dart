import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/rider_profile.dart';

/// Provider to fetch rider profile details from Firestore
final riderProfileProvider = FutureProvider.family<RiderProfile?, String>((
  ref,
  riderId,
) async {
  final targetUid = riderId.isNotEmpty
      ? riderId
      : FirebaseAuth.instance.currentUser?.uid ?? '';

  if (targetUid.isEmpty) {
    return null;
  }

  final doc = await FirebaseFirestore.instance
      .collection('users')
      .doc(targetUid)
      .get();

  if (!doc.exists) {
    return null;
  }

  return RiderProfile.fromFirestore(doc);
});
