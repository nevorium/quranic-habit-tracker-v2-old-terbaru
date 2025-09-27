import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// This file will contain the NotificationService class, which will be responsible for handling local notifications.
// We're using the flutter_local_notifications package to display notifications.

class NotificationService {
  // We'll use a singleton pattern to ensure that there's only one instance of the NotificationService.
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  // This method will initialize the notification service.
  // We'll call this method from the main.dart file.
  Future<void> init() async {
    // We'll need to configure the notification settings for each platform.
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('app_icon');
    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings();
    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  // This method will display a notification.
  // We'll call this method when we want to show a notification.
  Future<void> showNotification({
    required String title,
    required String body,
  }) async {
    // We'll need to configure the notification details for each platform.
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'your_channel_id',
      'your_channel_name',
      importance: Importance.max,
      priority: Priority.high,
    );
    const NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);

    await _flutterLocalNotificationsPlugin.show(
      0,
      title,
      body,
      platformChannelSpecifics,
    );
  }
}
