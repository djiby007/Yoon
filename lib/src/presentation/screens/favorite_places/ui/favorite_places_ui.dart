import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/components/back_btn_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/favorite_places/widgets/fav_body_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/app_bar_widget.dart';
import 'package:flutter_client_mobile/src/presentation/components/icon_notification_component.dart';

class FavoritePlacesUI extends StatefulWidget {
  const FavoritePlacesUI({super.key});

  @override
  State<FavoritePlacesUI> createState() => _FavoritePlacesUIState();
}

class _FavoritePlacesUIState extends State<FavoritePlacesUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBarWidget(
            color: Colors.transparent,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: [
                    BackBtnComponent(),
                    Container(margin: EdgeInsets.only(right: 25)),
                    Text('Lieux Favoris',
                        style: TextStyle(
                            color: Color(0xFF1C2240),
                            fontSize: 24,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w700,
                            height: 0.04,
                            letterSpacing: -0.36))
                  ]),
                  const IconNotificationComponent()
                ])),
        body: Stack(children: [
          FavBodyWidget(),
          Positioned(
              bottom: MediaQuery.paddingOf(context).bottom + 32,
              left: 16,
              right: 16,
              child: Container(
                  height: 50,
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                      color: Color(0xFF1C2240),
                      shadows: [
                        BoxShadow(
                            color: Colors.black26,
                            blurRadius: 15,
                            offset: Offset(0.4, 0.4),
                            spreadRadius: 4)
                      ],
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(90))),
                  child: Text('Ajouter un lieu',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontFamily: 'Outfit',
                          fontWeight: FontWeight.w400,
                          height: 0,
                          letterSpacing: -0.27))))
        ]));
  }
}
