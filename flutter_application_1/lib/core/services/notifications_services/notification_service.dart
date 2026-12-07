import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/view/notifications_section/notifications_controller/notifications_controller.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Keep lightweight: Firebase handles message delivery and tap launch.
}

class NotificationService extends GetxService {
  NotificationService();
  

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _androidChannel =
      AndroidNotificationChannel(
    'jeeb_high_importance',
    'High Importance Notifications',
    description: 'Used for important app notifications.',
    importance: Importance.high,
  );

Future<void> initialize({
  required void Function(String token) onToken,
}) async {
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  await _requestPermissions();
  await _initializeLocalNotifications();
  await _configureForegroundMessages();
  await _configureNotificationClickHandling();
  await _loadInitialToken(onToken);
  _listenToTokenRefresh(onToken);
}

Future<void> _requestPermissions() async {
  await _messaging.requestPermission(
    alert: true,
    badge: true,
    sound: true,
    provisional: false,
  );
}

Future<void> _initializeLocalNotifications() async {
  const androidSettings = AndroidInitializationSettings(
    '@mipmap/ic_launcher',
  );

  const iosSettings = DarwinInitializationSettings();

  const initSettings = InitializationSettings(
    android: androidSettings,
    iOS: iosSettings,
  );

  await _localNotificationsPlugin.initialize(
     onDidReceiveNotificationResponse: (details) {
      _handleLocalNotificationClick(details.payload);
    }, settings: initSettings,
  );

  await _localNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(_androidChannel);
}



Future<void> _configureNotificationClickHandling() async {
  FirebaseMessaging.onMessageOpenedApp.listen(_handleRemoteMessageClick);
  final initialMessage = await _messaging.getInitialMessage();
  if (initialMessage != null) {
    _handleRemoteMessageClick(initialMessage);
  }
}

Future<void> _loadInitialToken(void Function(String token) onToken) async {
  final token = await _messaging.getToken();
  if (token != null && token.isNotEmpty) {
    onToken(token);
  }
}

void _listenToTokenRefresh(void Function(String token) onToken) {
  _messaging.onTokenRefresh.listen((token) {
    if (token.isNotEmpty) {
      onToken(token);
    }
  });
}


Future<void> _configureForegroundMessages() async {
  FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
    
     final notification = message.notification;

    Get.find<NotificationController>().addNotification(
      title: notification?.title ?? 'No Title',
      body: notification?.body ?? 'No Body',
    );

    if (notification == null) return;

    final androidDetails = AndroidNotificationDetails(
      _androidChannel.id,
      _androidChannel.name,
      channelDescription: _androidChannel.description,
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails();

    await _localNotificationsPlugin.show(
        id:  notification.hashCode,
        title:notification.title,
        body:notification.body,
      notificationDetails: NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      ),
      payload: message.data.toString(), 
    );
  });
}


void _handleLocalNotificationClick(String? payload) {
  if (payload == null || payload.isEmpty) return;

  debugPrint('Local notification clicked: $payload');

}

void _handleRemoteMessageClick(RemoteMessage message) {
  debugPrint('Remote notification clicked: ${message.messageId}');
  debugPrint('Notification data: ${message.data}');

  
}
void _navigateFromData(Map<String, dynamic> data) {
  final type = data['type'];
  String? id = data['id'];

  if (type == null) return;

  switch (type) {
    case 'order':

      break;

    case 'delivery':

      break;

    default:
      print("Unknown notification type: $type");
  }
}
 
Future<void> sendNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        _androidChannel.id,
        _androidChannel.name,
        channelDescription: _androidChannel.description,
        importance: Importance.high,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
      ),
      iOS: const DarwinNotificationDetails(),
    );

    await _localNotificationsPlugin.show(
      id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title: title,
      body: body,
      notificationDetails: details,
      payload: payload,
    );
     Get.find<NotificationController>().addNotification(
    title: title,
    body: body,
  );
  }
}