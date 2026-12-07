import 'package:get/get.dart';

class NotificationItem {
  final String title;
  final String body;

  NotificationItem({
    required this.title,
    required this.body,
  });
}

class NotificationController extends GetxController {
  final RxList<NotificationItem> notifications =
      <NotificationItem>[].obs;

  void addNotification({
    required String title,
    required String body,
  }) {
    notifications.insert(
      0,
      NotificationItem(
        title: title,
        body: body,
      ),
    );
  }

  void removeNotification(int index) {
    if (index >= 0 && index < notifications.length) {
      notifications.removeAt(index);
    }
  }

  void clearNotifications() {
    notifications.clear();
  }
}