import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/services/local_storage_service.dart';
import '../services/auth_services.dart';
import 'user_role_provider.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(ref: ref);
});

final currentUserRoleProvider = Provider<String?>((ref) {
  final cachedRole = LocalStorageService.getCachedRole();
  if (cachedRole != null) {
    return cachedRole;
  }
  return ref.watch(userRoleProvider);
});
