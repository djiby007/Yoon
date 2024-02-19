import 'package:flutter/material.dart';

import '../../../utils/appIcons.dart';
import '../../../utils/constantColor.dart';
import '../../widgets/favorites_place/custom_list_item.dart';



class FavoritePlaceSecond extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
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
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            ListTile(
              leading: AppIcons.house,
              title: Text('Parcelles Assainies, U19',
                  style: TextStyle(color: Colors.white, fontSize: 14)),
              trailing: AppIcons.tick_circle_fav,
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
              title: Text('Point E, Rue Kaolack',
                  style: TextStyle(color: Colors.white, fontSize: 14)),
              trailing: AppIcons.tick_circle_fav,
              tileColor: colorPoints,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.0),
              ),
              onTap: () {
                // Add work address action
              },
            ),
            SizedBox(height: 30,),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Autres lieux enregistrés',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Outfit',
                  color: colorTextPayementAdd1,
                ),
              ),
            ),


            CustomListItem(title: 'Sea Plaza', subtitle: 'Corniche Dakar, Dakar',tag: '##',),
            CustomListItem(title: 'Place de l\'Indépendance', subtitle: 'Centre Ville, Dakar',tag: '##',),
            CustomListItem(title: 'Hypermarché Exclusive', subtitle: 'VDN Dakar, Dakar Région',tag: '##',),
          ],
        ),
      ),
    );
  }
}


