import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  static const FlutterSecureStorage _storage =
      FlutterSecureStorage();

  static const String _passwordKey = 'pending_signup_password';

  // Save password
  static Future<void> savePassword(String password) async {
    await _storage.write(
      key: _passwordKey,
      value: password,
    );
  }

  // Read password
  static Future<String?> getPassword() async {
    return await _storage.read(key: _passwordKey);
  }

  // Delete password after successful sync
  static Future<void> deletePassword() async {
    await _storage.delete(key: _passwordKey);
  }
}