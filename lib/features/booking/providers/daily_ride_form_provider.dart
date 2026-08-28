import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/daily_ride_form_state.dart';

final dailyRideFormProvider =
    StateNotifierProvider<DailyRideFormNotifier, DailyRideFormState>(
      (ref) => DailyRideFormNotifier(),
    );

class DailyRideFormNotifier extends StateNotifier<DailyRideFormState> {
  DailyRideFormNotifier() : super(DailyRideFormState());

  static const List<String> paymentMethodOptions = [
    'CASH',
    'EasyPaisa',
    'JazzCash',
    'Visa',
  ];
  void setPaymentMethod(String? value) {
    state = state.copyWith(paymentMethod: value);
  }

  void setRideDate(DateTime date) {
    state = state.copyWith(
      rideDate: '${_monthName(date.month)} ${date.day}, ${date.year}',
    );
  }

  void setMessage(String value) {
    state = state.copyWith(message: value);
  }

  void setRideId(String value) {
    state = state.copyWith(rideId: value);
  }

  void setHostId(String value) {
    state = state.copyWith(hostId: value);
  }

  void setIsBookingMode(bool value) {
    state = state.copyWith(isBookingMode: value);
  }

  void resetForm() {
    state = DailyRideFormState();
  }

  String _monthName(int month) {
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
    return months[month - 1];
  }
}
