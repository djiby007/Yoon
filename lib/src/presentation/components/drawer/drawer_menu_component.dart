import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/components/drawer/drawer_item_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/favorite_places/ui/favorite_places_ui.dart';
import 'package:flutter_client_mobile/src/presentation/screens/history/ui/history_ui.dart';
import 'package:flutter_client_mobile/src/presentation/screens/notifications/ui/notification_ui.dart';
import 'package:flutter_client_mobile/src/presentation/screens/profil/ui/profil_ui.dart';
import 'package:flutter_client_mobile/src/presentation/screens/rewards/ui/rewards_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DrawerMenuComponent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    List<DrawerItemDto> items = [
      DrawerItemDto(
          callback: () => Navigator.push(context,
              MaterialPageRoute(builder: (context) => const ProfilUI())),
          icon: 'assets/icons/profile-circle.svg',
          color: Color(0x3300A0FF),
          text: 'Profil'),
      DrawerItemDto(
          callback: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const FavoritePlacesUI())),
          icon: 'assets/icons/location-tick.svg',
          color: Color(0x4CFFA500),
          text: 'Mes lieux favoris'),
      DrawerItemDto(
          callback: () => Navigator.push(context,
              MaterialPageRoute(builder: (context) => const HistoryUI())),
          icon: 'assets/icons/document-text.svg',
          color: Color(0x33294B7D),
          text: 'Historique des courses'),
      DrawerItemDto(
          callback: () => Navigator.push(context,
              MaterialPageRoute(builder: (context) => const RewardsUI())),
          icon: 'assets/icons/gift.svg',
          color: Color(0x3315CF74),
          text: 'Mes Points / BONUS'),
      DrawerItemDto(
          callback: () => Navigator.push(context,
              MaterialPageRoute(builder: (context) => const NotificationUI())),
          icon: 'assets/icons/notification 2.svg',
          color: Color(0x33DE0000),
          text: 'Notifications'),
      DrawerItemDto(
          callback: () {},
          icon: 'assets/icons/setting-2.svg',
          color: Color(0x337B61FF),
          text: 'Paramètres'),
      DrawerItemDto(
          callback: () {},
          icon: 'assets/icons/message-question.svg',
          color: Color(0x3300A0FF),
          text: 'Assistance'),
    ];

    return Drawer(
        shape: RoundedRectangleBorder(),
        backgroundColor: Colors.white,
        child: SafeArea(
          child: Column(
              //padding: EdgeInsets.zero,
              children: [
                /*  DrawerHeader(
                padding: EdgeInsets.zero,
                child: Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                        icon: SvgPicture.asset('assets/svg/fermer.svg',
                            width: iconSize, height: iconSize),
                        onPressed: () {
                          Navigator.of(context).pop();
                        }))), */
                Container(
                    alignment: Alignment.topLeft,
                    height: 150,
                    child: IconButton(
                        icon: Container(
                            padding: EdgeInsets.all(10),
                            decoration: ShapeDecoration(
                                color: Color(0xFF1C2240),
                                shape: CircleBorder()),
                            child: SvgPicture.asset(
                                'assets/icons/close-square.svg',
                                width: 28,
                                height: 28)),
                        onPressed: () {
                          Navigator.of(context).pop();
                        })),
                Expanded(
                    child: ListView.separated(
                        primary: false,
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) =>
                            DrawerItemComponent(drawerItemDto: items[index]),
                        separatorBuilder: (context, index) =>
                            Divider(color: Color(0xFFE8EAE9), thickness: 1),
                        itemCount: items.length)),
                Container(margin: EdgeInsets.only(bottom: 24)),
                Padding(
                    padding: const EdgeInsets.only(left: 40),
                    child: Align(
                        alignment: FractionalOffset.bottomLeft,
                        child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              SvgPicture.asset('assets/logo/logo.svg',
                                  fit: BoxFit.contain,
                                  width: 80,
                                  height: 20.49),
                              Container(margin: EdgeInsets.only(bottom: 6)),
                              Text('Yoon Client Version 1.0',
                                  style: TextStyle(
                                    color: Color(0xFFA6A4A4),
                                    fontSize: 14,
                                    fontFamily: 'Outfit',
                                    fontWeight: FontWeight.w400,
                                    height: 0.13,
                                    letterSpacing: -0.21,
                                  ))
                            ])))
              ]),
        ));
  }
}

class DrawerItemDto {
  String icon;
  String text;
  Color color;
  VoidCallback callback;

  DrawerItemDto(
      {required this.callback,
      required this.icon,
      required this.color,
      required this.text});
}
