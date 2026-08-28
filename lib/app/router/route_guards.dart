import 'package:go_router/go_router.dart';

final class RouteGuards {
  const RouteGuards._();

  static String? redirectIfAuthenticated(GoRouterState state) {
    return null;
  }

  static String? redirectIfUnauthenticated(GoRouterState state) {
    return null;
  }

  static String? redirectIfOffline(GoRouterState state) {
    return null;
  }
}
