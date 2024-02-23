import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/utils/appIcons.dart';

import '../../../utils/constantColor.dart';
import 'fav_place_second.dart';

class FavoritePlacesFirst extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    double _screenWidthBtn = MediaQuery.of(context).size.width * 0.80;
    double _screenHeightBtn = MediaQuery.of(context).size.height * 0.06;

    return Scaffold(
      appBar: AppBar(
        leading: AppIcons.back,
        title: Text('Lieux Favoris',
            style: TextStyle(
                color: colorTextPayementAdd1,
                fontWeight: FontWeight.w700,
                fontSize: 24,
                fontFamily: 'Outfit')),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          /*IconButton(
            icon: Icon(Icons.notification_add, color: Colors.black),
            onPressed: () {
              // Refresh action
            },
          ),*/
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(26.0),
        child: Column(
          children: [
            ListTile(
              leading: AppIcons.house,
              title: Text('Ajouter votre adresse de domicile',
                  style: TextStyle(color: Colors.white, fontSize: 14)),
              trailing: AppIcons.add_circle_white,
              tileColor: colorAdresseDomicile,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),
              onTap: () {
                // Add home address action
              },
            ),
            SizedBox(height: 10),
            ListTile(
              leading: AppIcons.building,
              title: Text('Ajouter votre lieu de travail',
                  style: TextStyle(color: Colors.white, fontSize: 14)),
              trailing: AppIcons.add_circle_white,
              tileColor: colorPoints,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),
              onTap: () {
                // Add work address action
              },
            ),
            Spacer(),
            Align(
              alignment: Alignment.center,
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>  FavoritePlaceSecond()),
                  );
                },
                child: Text('Ajouter un lieu',
                    style: TextStyle(fontSize: 18, fontFamily: 'Outfit')),
                style: TextButton.styleFrom(
                  backgroundColor: colorTextPayementAdd1,
                  primary: Colors.white,
                  minimumSize: Size(_screenWidthBtn, _screenHeightBtn),
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(90)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
