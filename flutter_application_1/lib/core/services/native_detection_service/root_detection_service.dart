
import 'package:flutter/services.dart';

class RootDetectionService {
  static const MethodChannel _channel = MethodChannel(
    'com.example.flutter_application_1/root_detection',
  );

  Future<bool> isDeviceRooted() async {
    try {
      final bool result = await _channel.invokeMethod<bool>(
        'isDeviceRooted',
      ) ?? false;

      return result;
    } on PlatformException catch (e) {
      throw Exception('Root detection failed: ${e.message}');
    }
  }
}
