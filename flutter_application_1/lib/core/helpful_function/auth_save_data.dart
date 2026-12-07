import 'package:shared_preferences/shared_preferences.dart';

class AuthStorage {
  static Future<void> saveUser({
    required String username,
    required String email,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('username', username);
    await prefs.setString('email', email);
    await prefs.setBool('isLoggedIn', true);
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool('isLoggedIn') ?? false;
  }

  static Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString('username');
  }

  static Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString('email');
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove('username');
    await prefs.remove('email');
    await prefs.setBool('isLoggedIn', false);
    await prefs.setBool('rememberMe', false);
  }
  static Future<void> saveRememberMe(bool value) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('rememberMe', value);
}

static Future<bool> getRememberMe() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getBool('rememberMe') ?? false;
}
}