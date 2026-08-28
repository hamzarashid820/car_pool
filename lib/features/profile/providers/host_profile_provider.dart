import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/host_profile.dart';

/// Provider to fetch host profile details from Firestore by hostId
final hostProfileProvider = FutureProvider.family<HostProfile?, String>((
  ref,
  hostId,
) async {
  final targetUid = hostId.isNotEmpty
      ? hostId
      : FirebaseFirestore.instance.collection('users').doc().id;

  if (targetUid.isEmpty) return null;

  final doc = await FirebaseFirestore.instance
      .collection('users')
      .doc(targetUid)
      .get();

  if (!doc.exists) {
    return null;
  }
  return HostProfile.fromFirestore(doc);
});
