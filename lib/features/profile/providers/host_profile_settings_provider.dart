import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/host_profile.dart';

class HostProfileState {
  final DateTime? dateOfBirth;
  final String? selectedEducation;
  final String? selectedProfession;
  final TimeOfDay startTime;
  final TimeOfDay endTime;
  final bool isLoading;
  final int availableSeats;
  final String farePerSeat;

  const HostProfileState({
    this.dateOfBirth,
    this.selectedEducation,
    this.selectedProfession,
    this.startTime = const TimeOfDay(hour: 7, minute: 0),
    this.endTime = const TimeOfDay(hour: 19, minute: 0),
    this.isLoading = false,
    this.availableSeats = 4,
    this.farePerSeat = 'Rs. 300',
  });

  HostProfileState copyWith({
    DateTime? dateOfBirth,
    String? selectedEducation,
    String? selectedProfession,
    TimeOfDay? startTime,
    TimeOfDay? endTime,
    bool? isLoading,
    int? availableSeats,
    String? farePerSeat,
  }) {
    return HostProfileState(
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      selectedEducation: selectedEducation ?? this.selectedEducation,
      selectedProfession: selectedProfession ?? this.selectedProfession,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      isLoading: isLoading ?? this.isLoading,
      availableSeats: availableSeats ?? this.availableSeats,
      farePerSeat: farePerSeat ?? this.farePerSeat,
    );
  }

  String get ageDisplay {
    if (dateOfBirth == null) return 'Select Date';
    final now = DateTime.now();
    int age = now.year - dateOfBirth!.year;
    if (now.month < dateOfBirth!.month ||
        (now.month == dateOfBirth!.month && now.day < dateOfBirth!.day)) {
      age--;
    }
    return '$age yrs';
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

class HostProfileNotifier extends StateNotifier<HostProfileState> {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  HostProfileNotifier({FirebaseFirestore? firestore, FirebaseAuth? auth})
    : _firestore = firestore ?? FirebaseFirestore.instance,
      _auth = auth ?? FirebaseAuth.instance,
      super(const HostProfileState());

  void setDateOfBirth(DateTime date) {
    state = state.copyWith(dateOfBirth: date);
  }

  void setEducation(String? education) {
    state = state.copyWith(selectedEducation: education);
  }

  void setProfession(String? profession) {
    state = state.copyWith(selectedProfession: profession);
  }

  void setStartTime(TimeOfDay time) {
    state = state.copyWith(startTime: time);
  }

  void setEndTime(TimeOfDay time) {
    state = state.copyWith(endTime: time);
  }

  void setAvailableSeats(int seats) {
    state = state.copyWith(availableSeats: seats);
  }

  void setFarePerSeat(String fare) {
    state = state.copyWith(farePerSeat: fare);
  }

  /// Save Host Profile to Firestore (Only Profile - No Ride)
  Future<bool> saveProfile({
    required String fullName,
    required String organization,
    required String vehicle,
    required String route,
    required BuildContext context,
  }) async {
    state = state.copyWith(isLoading: true);

    try {
      final user = _auth.currentUser;
      final uid = user?.uid ?? DateTime.now().millisecondsSinceEpoch.toString();

      final profile = HostProfile(
        uid: uid,
        fullName: fullName,
        age: state.ageInYears,
        education: state.selectedEducation ?? '',
        profession: state.selectedProfession ?? '',
        organization: organization,
        vehicle: vehicle,
        route: route,
        startTime: state.startTime.format(context),
        endTime: state.endTime.format(context),
      );

      await _firestore
          .collection('users')
          .doc(uid)
          .set(profile.toFirestore(), SetOptions(merge: true));

      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false);
      return false;
    }
  }
}

final hostProfileProvider =
    StateNotifierProvider.autoDispose<HostProfileNotifier, HostProfileState>((
      ref,
    ) {
      return HostProfileNotifier();
    });
