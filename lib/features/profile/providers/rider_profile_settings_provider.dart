import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/rider_profile.dart';

class RiderProfileSettingsState {
  final DateTime? dateOfBirth;
  final String? selectedGender;
  final bool isLoading;

  const RiderProfileSettingsState({
    this.dateOfBirth,
    this.selectedGender,
    this.isLoading = false,
  });

  RiderProfileSettingsState copyWith({
    DateTime? dateOfBirth,
    String? selectedGender,
    bool? isLoading,
  }) {
    return RiderProfileSettingsState(
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      selectedGender: selectedGender ?? this.selectedGender,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  String get ageDisplay {
    if (dateOfBirth == null) return 'Select Date of Birth';
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[dateOfBirth!.month - 1]} ${dateOfBirth!.day}, ${dateOfBirth!.year}';
  }

  int get ageInYears {
    if (dateOfBirth == null) return 0;
    final now = DateTime.now();
    int age = now.year - dateOfBirth!.year;
    if (now.month < dateOfBirth!.month ||
        (now.month == dateOfBirth!.month && now.day < dateOfBirth!.day)) {
      age--;
    }
    return age;
  }
}

class RiderProfileSettingsNotifier
    extends StateNotifier<RiderProfileSettingsState> {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  RiderProfileSettingsNotifier({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
  }) : _firestore = firestore ?? FirebaseFirestore.instance,
       _auth = auth ?? FirebaseAuth.instance,
       super(const RiderProfileSettingsState());

  void setDateOfBirth(DateTime date) {
    state = state.copyWith(dateOfBirth: date);
  }

  void setGender(String? gender) {
    state = state.copyWith(selectedGender: gender);
  }

  /// Saves rider profile updates to Firestore
  Future<bool> saveProfile({
    required String fullName,
    required String phone,
    required String address,
  }) async {
    state = state.copyWith(isLoading: true);

    try {
      final uid =
          _auth.currentUser?.uid ??
          DateTime.now().millisecondsSinceEpoch.toString();

      final profile = RiderProfile(
        uid: uid,
        name: fullName,
        phone: phone,
        age: state.ageInYears.toString(),
        gender: state.selectedGender ?? 'Male',
        address: address,
      );

      await _firestore
          .collection('users')
          .doc(uid)
          .set(profile.toFirestore(), SetOptions(merge: true));

      state = state.copyWith(isLoading: false);
      return true;
    } catch (_) {
      state = state.copyWith(isLoading: false);
      return false;
    }
  }
}

final riderProfileSettingsProvider =
    StateNotifierProvider.autoDispose<
      RiderProfileSettingsNotifier,
      RiderProfileSettingsState
    >((ref) {
      return RiderProfileSettingsNotifier();
    });
