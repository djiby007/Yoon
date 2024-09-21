import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/screens/notifications/ui/notification_ui.dart';
import 'package:flutter_svg/svg.dart';

class IconNotificationComponent extends StatelessWidget {
  const IconNotificationComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: IconButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const NotificationUI()));
            },
            icon: Badge(
                isLabelVisible: true,
                backgroundColor: Colors.red,
                smallSize: 11.39,
                textStyle: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white),
                child: SvgPicture.asset('assets/icons/Notification.svg'))),
      ),
    );
  }
}
