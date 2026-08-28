import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String _userNameKey = 'user_name';
  static const String _userEmailKey = 'user_email';
  static const String _userRoleKey = 'user_role';

  static String? _cachedRole;

  Future<void> saveUser({
    required String name,
    required String email,
    required String role,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_userNameKey, name);
    await prefs.setString(_userEmailKey, email);
    await prefs.setString(_userRoleKey, role);

    _cachedRole = role;
  }

  Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(_userNameKey);
  }

  Future<String?> getUserEmail() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(_userEmailKey);
  }

  Future<String?> getUserRole() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(_userRoleKey);
  }

  static String? getCachedRole() {
    return _cachedRole;
  }

  static void setCachedRole(String? role) {
    _cachedRole = role;
  }

  Future<bool> isUserStored() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.containsKey(_userEmailKey);
  }

  Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_userNameKey);
    await prefs.remove(_userEmailKey);
    await prefs.remove(_userRoleKey);

    _cachedRole = null;
  }
}
