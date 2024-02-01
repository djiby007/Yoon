import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';



class PermissionHandler extends StatefulWidget {
  @override
  _PermissionHandlerState createState() => _PermissionHandlerState();
}

class _PermissionHandlerState extends State<PermissionHandler> {
  @override
  void initState() {
    super.initState();
    _requestNotificationPermission();
    _scheduleNotification();
  }

  Future<void> _requestNotificationPermission() async {
    var status = await Permission.notification.status;
    if (status.isDenied) {
      await Permission.notification.request();
    }
  }
  Future<void> _scheduleNotification() async {
    // Mettez ici la logique pour planifier la notification selon vos besoins
    // Par exemple, pour afficher une notification après un certain délai :
    await Future.delayed(Duration(seconds: 5));
   // await showNotification();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold();
  }
}

/*Future<void> showNotification() async {
  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();
  var android = const AndroidNotificationDetails(
    'channel_id',
    'channel_name',
    importance: Importance.max,
    priority: Priority.high,
  );
  var iOS = IOSNotificationDetails();
  var platform = NotificationDetails(android: android, iOS: iOS);
  await flutterLocalNotificationsPlugin.show(
    0,
    'Titre de la notification',
    'Corps de la notification',
    platform,
  );
}*/
