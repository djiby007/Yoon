import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class NotificationPermissionHandler {
  static Future<bool> requestNotificationPermission() async {
    PermissionStatus status = await Permission.notification.status;
    if (status.isGranted) {
      return true;
    } else {
      Map<Permission, PermissionStatus> result = await [
        Permission.notification,
      ].request();
      return result[Permission.notification] == PermissionStatus.granted;
    }
  }
}
