import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'high_importance_channel', 'High Importance Notifications',
    description: 'This channel is use for important notification',
    importance: Importance.max);

FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future initLocalNotifications() async {
  var androidInitializationSettings =
      const AndroidInitializationSettings('@mipmap/ic_launcher');
  var iosInitializationSettings = DarwinInitializationSettings(
    requestAlertPermission: true,
    requestBadgePermission: true,
    requestSoundPermission: true,
    // onDidReceiveLocalNotification removed in flutter_local_notifications v18.0+
  );

  var initializationSettings = InitializationSettings(
      android: androidInitializationSettings, iOS: iosInitializationSettings);

  await flutterLocalNotificationsPlugin.initialize(initializationSettings,
      onDidReceiveNotificationResponse: (details) {
    print(details.payload);
    var json = jsonDecode(details.payload!);
    _handMessageRxItem(json);
    /* final message = RemoteMessage.fromMap(jsonDecode(details.payload!));
      _handMessage(message); */
  });

  final platform =
      flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
  await platform?.createNotificationChannel(channel);

  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
}

Future _handMessageRxItem(item) async {
  print(json);
  /* navigatorKey.currentState?.push(
        MaterialPageRoute(builder: (context) => const NotificationPage())); */
}

notificationDetails() {
  AndroidNotificationDetails androidNotificationDetails =
      AndroidNotificationDetails(channel.id, channel.name,
          channelDescription: channel.description,
          importance: Importance.max,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
          ticker: 'ticker');

  const DarwinNotificationDetails darwinNotificationDetails =
      DarwinNotificationDetails(
          presentAlert: true, presentBadge: true, presentSound: true);

  return NotificationDetails(
      android: androidNotificationDetails, iOS: darwinNotificationDetails);
}

Future showNotification(
    {int id = 0, String? title, String? body, String? payload}) async {
  flutterLocalNotificationsPlugin
      .show(id, title, body, await notificationDetails(), payload: payload);
  /* flutterLocalNotificationsPlugin.zonedSchedule(id, title, body,
        tz.TZDateTime.utc(2023, 11, 10, 23, 09), await notificationDetails(),
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime); */
  /*  flutterLocalNotificationsPlugin.periodicallyShow(id, title, body,
        RepeatInterval.everyMinute, await notificationDetails(),
        payload: payload); */
}
