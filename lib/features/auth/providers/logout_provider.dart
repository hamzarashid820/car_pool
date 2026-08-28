import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../booking/providers/daily_ride_form_provider.dart';
import '../../booking/providers/monthly_ride_form_provider.dart';
import '../../profile/providers/host_profile_provider.dart';
import '../../profile/providers/rider_profile_provider.dart';
import '../../profile/providers/rider_profile_settings_provider.dart';
import 'auth_provider.dart';

final logoutProvider = Provider<LogoutService>((ref) {
  return LogoutService(ref);
});

class LogoutService {
  LogoutService(this.ref);

  final Ref ref;

  Future<void> logout() async {
    try {
      ref.invalidate(riderProfileProvider(''));
      ref.invalidate(hostProfileProvider(''));
      ref.invalidate(riderProfileSettingsProvider);
      ref.invalidate(dailyRideFormProvider);
      ref.invalidate(monthlyRideFormProvider);

      await ref.read(authServiceProvider).signOut();
    } catch (e) {
      print('Logout error: $e');
      rethrow;
    }
  }
}
