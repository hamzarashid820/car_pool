import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/monthly_ride_form_state.dart';

final monthlyRideFormProvider =
    StateNotifierProvider<MonthlyRideFormNotifier, MonthlyRideFormState>(
      (ref) => MonthlyRideFormNotifier(),
    );

class MonthlyRideFormNotifier extends StateNotifier<MonthlyRideFormState> {
  MonthlyRideFormNotifier() : super(MonthlyRideFormState());

  static const List<String> paymentMethodOptions = [
    'CASH',
    'EasyPaisa',
    'JazzCash',
    'Visa',
  ];

  void setPaymentMethod(String? value) {
    state = state.copyWith(paymentMethod: value);
  }

  void setDateFrom(DateTime date) {
    state = state.copyWith(
      dateFrom: '${_monthName(date.month)} ${date.day}, ${date.year}',
    );
  }

  void setDateTo(DateTime date) {
    state = state.copyWith(
      dateTo: '${_monthName(date.month)} ${date.day}, ${date.year}',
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
    state = MonthlyRideFormState();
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
