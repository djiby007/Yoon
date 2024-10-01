// ignore_for_file: non_constant_identifier_names

import 'dart:async';
import 'dart:convert';

import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_client_mobile/src/utils/local_notification_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

@pragma('vm:entry-point')
Future initialize_bg_Service() async {
  final service = FlutterBackgroundService();
  initLocalNotifications();
  await service.configure(
      iosConfiguration: IosConfiguration(
          autoStart: true,
          onForeground: onStart,
          onBackground: iosBackGroundService),
      androidConfiguration: AndroidConfiguration(
          onStart: onStart,
          isForegroundMode: true,
          autoStart: true,
          notificationChannelId: 'high_importance_channel',
          initialNotificationTitle: 'Welcome',
          initialNotificationContent: 'Ravi de vous revoir',
          foregroundServiceNotificationId: 888));

  service.startService();
}

@pragma('vm-entry-point')
Future<bool> iosBackGroundService(ServiceInstance service) async {
  print('fore');
  return true;
}

@pragma("vm:entry-point", "call")
void onStart(ServiceInstance service) async {
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  if (service is AndroidServiceInstance) {
    service.on('setAsForground').listen((event) {
      service.setAsForegroundService();
      print('foreground');
    });
    service.on('setAsBackground').listen((event) {
      service.setAsBackgroundService();
      print('background');
      if (event != null) {
        flutterLocalNotificationsPlugin.show(
            1, event['title'], event['body'], notificationDetails(),
            payload: event['data'] != null ? jsonEncode(event['data']) : null);
      }
    });
  } else {
    service.on('setAsForground').listen((event) {
      print('foreground');
    });
    service.on('setAsBackground').listen((event) {
      print('background');
      if (event != null) {
        flutterLocalNotificationsPlugin.show(
            1, event['title'], event['body'], notificationDetails(),
            payload: event['data'] != null ? jsonEncode(event['data']) : null);
      }
    });
  }
  service.on('stopService').listen((event) {
    print('stop');
    service.stopSelf();
  });

  service.invoke('rideSerice');

/*   Timer.periodic(const Duration(seconds: 2), (timer) async {
    /* if (service is AndroidServiceInstance) {
      if (await service.isForegroundService()) {
        flutterLocalNotificationsPlugin.show(
            1, 'test', 'encore un test', notificationDetails());
      }
    } */
    print('timer');

    flutterLocalNotificationsPlugin.show(
        1, 'test', 'encore un test', notificationDetails());
  }); */
}
