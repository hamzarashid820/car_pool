import 'package:car_pool/features/rides/models/available_ride.dart';
import 'package:car_pool/features/rides/presentation/screens/search_ride_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/login_host_screen.dart';
import '../../features/auth/presentation/screens/login_rider_screen.dart';
import '../../features/auth/presentation/screens/reset_password_screen.dart';
import '../../features/auth/presentation/screens/set_new_password_screen.dart';
import '../../features/auth/presentation/screens/signup_host_screen.dart';
import '../../features/auth/presentation/screens/signup_rider_screen.dart';
import '../../features/auth/presentation/screens/signup_role_selection_screen.dart';
import '../../features/auth/providers/user_role_provider.dart';
import '../../features/booking/presentation/screens/book_daily_ride_screen.dart';
import '../../features/booking/presentation/screens/book_monthly_ride_screen.dart';
import '../../features/chat/presentation/screens/chat_with_driver_screen.dart';
import '../../features/commute/presentation/screens/host_my_commutes_screen.dart';
import '../../features/history/presentation/screens/history_screen.dart';
import '../../features/home/models/home_data.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/home/presentation/widgets/side_panel.dart';
import '../../features/notifications/presentation/screens/notification_center_screen.dart';
import '../../features/payment/presentation/screens/host_payment_method_screen.dart';
import '../../features/payment/presentation/screens/user_payment_method_screen.dart';
import '../../features/profile/presentation/screens/host_profile_screen.dart';
import '../../features/profile/presentation/screens/host_profile_settings_screen.dart';
import '../../features/profile/presentation/screens/rider_profile_screen.dart';
import '../../features/profile/presentation/screens/rider_profile_settings_screen.dart';
import '../../features/rides/presentation/screens/available_rides_screen.dart';
import '../../features/rides/presentation/screens/host_post_ride_screen.dart';
import '../../features/rides/presentation/screens/ride_confirmation_screen.dart';
import '../../features/rides/presentation/screens/ride_details_screen.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/support/presentation/screens/help_screen.dart';
import '../../features/auth/presentation/screens/logout_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import 'route_guards.dart';
import 'route_names.dart';
import 'route_paths.dart';

final class AppRouter {
  const AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: RoutePaths.splash,
    redirect: (context, state) {
      return RouteGuards.redirectIfOffline(state) ??
          RouteGuards.redirectIfUnauthenticated(state) ??
          RouteGuards.redirectIfAuthenticated(state);
    },
    routes: [
      GoRoute(
        name: RouteNames.splash,
        path: RoutePaths.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        name: RouteNames.signupRoleSelection,
        path: RoutePaths.signupRoleSelection,
        builder: (context, state) => const SignupRoleSelectionScreen(),
      ),
      GoRoute(
        name: RouteNames.signupRider,
        path: RoutePaths.signupRider,
        builder: (context, state) => const SignupRiderScreen(),
      ),
      GoRoute(
        name: RouteNames.signupHost,
        path: RoutePaths.signupHost,
        builder: (context, state) => const SignupHostScreen(),
      ),
      GoRoute(
        name: RouteNames.loginRider,
        path: RoutePaths.loginRider,
        builder: (context, state) => const LoginRiderScreen(),
      ),
      GoRoute(
        name: RouteNames.loginHost,
        path: RoutePaths.loginHost,
        builder: (context, state) => const LoginHostScreen(),
      ),
      GoRoute(
        name: RouteNames.forgotPassword,
        path: RoutePaths.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        name: RouteNames.resetPassword,
        path: RoutePaths.resetPassword,
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        name: RouteNames.setNewPassword,
        path: RoutePaths.setNewPassword,
        builder: (context, state) => const SetNewPasswordScreen(),
      ),
      GoRoute(
        name: RouteNames.home,
        path: RoutePaths.home,
        builder: (context, state) {
          return Consumer(
            builder: (context, ref, child) {
              final role = ref.watch(userRoleProvider);

              return HomeScreen(
                homeData: const HomeData(
                  userName: '',
                  userPhone: '',
                  currentRide: null,
                ),
                onMenu: () => context.pushNamed(RouteNames.sidePanel),
                onBookRide: () => context.pushNamed(RouteNames.availableRides),
                onDailyRide: () => context.pushNamed(RouteNames.availableRides),
                onMonthlyCommute: () =>
                    context.pushNamed(RouteNames.hostMyCommutes),
                onProfile: () {
                  if (role == 'host') {
                    context.pushNamed(RouteNames.hostProfile);
                  } else {
                    context.pushNamed(RouteNames.riderProfile);
                  }
                },
                onHostMode: () => context.pushNamed(RouteNames.hostMyCommutes),
                onHelp: () => context.pushNamed(RouteNames.help),
                onLogout: () => context.pushNamed(RouteNames.logout),
              );
            },
          );
        },
      ),
      GoRoute(
        name: RouteNames.sidePanel,
        path: RoutePaths.sidePanel,
        builder: (context, state) {
          return Consumer(
            builder: (context, ref, child) {
              final role = ref.watch(userRoleProvider);

              return SidePanel(
                userName: 'Umer Hassan',
                userPhone: '+92-000-0000-000',
                isVerified: true,
                onBack: () => context.pop(),
                onHistory: () => context.pushNamed(RouteNames.history),
                onHelp: () => context.pushNamed(RouteNames.help),
                onPaymentMethod: () {
                  if (role == 'host') {
                    context.pushNamed(RouteNames.hostPaymentMethod);
                  } else {
                    context.pushNamed(RouteNames.userPaymentMethod);
                  }
                },
                onNotifications: () =>
                    context.pushNamed(RouteNames.notificationCenter),
                onSettings: () {
                  if (role == 'host') {
                    context.pushNamed(RouteNames.hostProfileSettings);
                  } else {
                    context.pushNamed(RouteNames.riderProfileSettings);
                  }
                },
                onLogout: () => context.goNamed(RouteNames.logout),
              );
            },
          );
        },
      ),
      GoRoute(
        name: RouteNames.bookDailyRide,
        path: RoutePaths.bookDailyRide,
        builder: (context, state) {
          final ride = state.extra as AvailableRide?;
          return BookDailyRideScreen(ride: ride);
        },
      ),
      GoRoute(
        name: RouteNames.bookMonthlyRide,
        path: RoutePaths.bookMonthlyRide,
        builder: (context, state) {
          final ride = state.extra as AvailableRide?;
          return BookMonthlyRideScreen(ride: ride);
        },
      ),
      GoRoute(
        name: RouteNames.hostPostRide,
        path: RoutePaths.hostPostRide,
        builder: (context, state) => const HostPostRideScreen(),
      ),
      GoRoute(
        name: RouteNames.searchRide,
        path: RoutePaths.searchRide,
        builder: (context, state) => const SearchRideScreen(),
      ),
      GoRoute(
        name: RouteNames.settings,
        path: RoutePaths.settings,
        builder: (context, state) {
          return Consumer(
            builder: (context, ref, child) {
              final role = ref.watch(userRoleProvider);

              return SettingsScreen(
                onProfile: () {
                  if (role == 'host') {
                    context.pushNamed(RouteNames.hostProfile);
                  } else {
                    context.pushNamed(RouteNames.riderProfile);
                  }
                },
                onNotifications: () =>
                    context.pushNamed(RouteNames.notificationCenter),
                onPaymentMethod: () {
                  if (role == 'host') {
                    context.pushNamed(RouteNames.hostPaymentMethod);
                  } else {
                    context.pushNamed(RouteNames.userPaymentMethod);
                  }
                },
                onChangePassword: () =>
                    context.pushNamed(RouteNames.setNewPassword),
                onHelp: () => context.pushNamed(RouteNames.help),
                onLogout: () => context.pushNamed(RouteNames.logout),
              );
            },
          );
        },
      ),
      GoRoute(
        name: RouteNames.logout,
        path: RoutePaths.logout,
        builder: (context, state) => LogoutScreen(
          onCancel: () => context.pop(),
          onLogout: () => context.goNamed(RouteNames.loginRider),
        ),
      ),
      GoRoute(
        name: RouteNames.availableRides,
        path: RoutePaths.availableRides,
        builder: (context, state) => const AvailableRidesScreen(),
      ),
      GoRoute(
        name: RouteNames.chatWithDriver,
        path: RoutePaths.chatWithDriver,
        builder: (context, state) => const ChatWithDriverScreen(onBack: null),
      ),
      GoRoute(
        name: RouteNames.riderProfile,
        path: RoutePaths.riderProfile,
        builder: (context, state) => const RiderProfileScreen(),
      ),
      GoRoute(
        name: RouteNames.riderProfileSettings,
        path: RoutePaths.riderProfileSettings,
        builder: (context, state) => const RiderProfileSettingsScreen(),
      ),
      GoRoute(
        name: RouteNames.hostProfile,
        path: RoutePaths.hostProfile,
        builder: (context, state) => const HostProfileScreen(),
      ),
      GoRoute(
        name: RouteNames.hostProfileSettings,
        path: RoutePaths.hostProfileSettings,
        builder: (context, state) => const HostProfileSettingsScreen(),
      ),
      GoRoute(
        name: RouteNames.rideConfirmation,
        path: RoutePaths.rideConfirmation,
        builder: (context, state) {
          final bookingId = state.extra as String? ?? '';
          return RideConfirmationScreen(bookingId: bookingId);
        },
      ),
      GoRoute(
        name: RouteNames.rideDetails,
        path: RoutePaths.rideDetails,
        builder: (context, state) => const RideDetailsScreen(),
      ),
      GoRoute(
        name: RouteNames.history,
        path: RoutePaths.history,
        builder: (context, state) => HistoryScreen(
          onViewDetails: (item) => context.pushNamed(RouteNames.rideDetails),
        ),
      ),
      GoRoute(
        name: RouteNames.help,
        path: RoutePaths.help,
        builder: (context, state) => const HelpScreen(),
      ),
      GoRoute(
        name: RouteNames.notificationCenter,
        path: RoutePaths.notificationCenter,
        builder: (context, state) => const NotificationCenterScreen(),
      ),
      GoRoute(
        name: RouteNames.userPaymentMethod,
        path: RoutePaths.userPaymentMethod,
        builder: (context, state) => const UserPaymentMethodScreen(),
      ),
      GoRoute(
        name: RouteNames.hostPaymentMethod,
        path: RoutePaths.hostPaymentMethod,
        builder: (context, state) => const HostPaymentMethodScreen(),
      ),
      GoRoute(
        name: RouteNames.hostMyCommutes,
        path: RoutePaths.hostMyCommutes,
        builder: (context, state) => const HostMyCommutesScreen(),
      ),
    ],
  );
}
