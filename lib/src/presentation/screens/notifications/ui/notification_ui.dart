import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/components/back_btn_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/app_bar_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/notifications/widgets/notification_item_widget.dart';

class NotificationUI extends StatelessWidget {
  const NotificationUI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBarWidget(
            color: Colors.transparent,
            child: Row(mainAxisAlignment: MainAxisAlignment.start, children: [
               BackBtnComponent(),
              Container(margin: EdgeInsets.only(right: 25)),
              Text('Notifications',
                  style: TextStyle(
                      color: Color(0xFF1C2240),
                      fontSize: 24,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w600,
                      height: 0.04,
                      letterSpacing: -0.36))
            ])),
        body: ListView.separated(
            padding: EdgeInsets.only(top: 152, left: 16, right: 16, bottom: 32),
            itemCount: 10,
            separatorBuilder: (context, index) =>
                Container(margin: EdgeInsets.only(bottom: 10)),
            itemBuilder: (context, index) => NotificationItemWidget()));
  }
}
