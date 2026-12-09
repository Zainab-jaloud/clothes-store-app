
import 'package:get/get.dart';
import '../core/services/native_detection_service/root_detection_service.dart';

class RootDetectionController extends GetxController {
  final RootDetectionService _service = RootDetectionService();

  final isChecking = false.obs;
  final isRooted = RxnBool();

  Future<bool> checkDeviceSecurity() async {
    try {
      isChecking.value = true;

      final result = await _service.isDeviceRooted();

      isRooted.value = result;

      return !result;
    } catch (e) {
      Get.snackbar(
        'Security Error',
        'Could not verify device security.',
      );

      return false;
    } finally {
      isChecking.value = false;
    }
  }
}
