import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/utils/appIcons.dart';
import 'package:flutter_client_mobile/views/widgets/profil/info_sun.dart';
import 'package:flutter_client_mobile/views/widgets/profil/info_travel.dart';
import 'package:flutter_svg/svg.dart';

import '../../../utils/constantColor.dart';
import '../../widgets/profil/info_carbone.dart';
import '../../widgets/profil/info_distance.dart';

class Profil_UI extends StatefulWidget {
  const Profil_UI({super.key});

  @override
  State<Profil_UI> createState() => _Profil_UIState();
}

class _Profil_UIState extends State<Profil_UI> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: SvgPicture.asset('assets/svg/back_svg.svg',width: 48, height: 48), // Replace with actual icons
          onPressed: () {

          },
        ),
        actions: <Widget>[
/*
          IconButton(
            icon: Icon(Icons.notifications), // Replace with actual icons
            onPressed: () {
              // Handle notifications button press
            },
          ),*/
        ],
        backgroundColor: Colors.transparent,
        elevation: 0, //
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(height: 20,),
              Center(
                child: AppIcons.logoyoonprofil,
              ),
              SizedBox(height: 20),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(
                      20.0), // Adjust radius to match your design
                  side: const BorderSide(color: colorPoints),
                ),
                color:
                    Colors.white, // Set the background color of the Card to white
                // margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),

                child: ListTile(
                  title: Text(
                    'Fatou,',
                    style: TextStyle(
                        fontSize: 24,
                        fontFamily: 'Outfit',
                        color: colorTextPayementAdd1,
                        fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Lorem ipsum dolor sit amet consectetur. Vitae nec parturient in turpis tortor etiam at.',
                    style: TextStyle(
                        fontSize: 16,
                        fontFamily: 'Outfit',
                        color: colorFavorites,
                        fontWeight: FontWeight.w400),
                  ),
                  // trailing: Text(tag),
                  onTap: () {
                    // Item action
                  },
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InfoCardDistance(
                      distance: '37 Km',
                      description: 'parcourus avec \nYoon',
                      iconData: AppIcons.car_profil),
                  Info_travel(
                      travel: '123 ème',
                      description: 'plus gros voyageur \nde Yoon Dakar',
                      iconData: AppIcons.car_profil),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InfoSun(
                      sun: 'XX CO2',
                      description: 'Économisée',
                      iconData: AppIcons.sun_profil),
                  InfoCarbone(
                      carbone: 'XXX',
                      description: 'Votre empreinte \n carbonne',
                      iconData: AppIcons.cloud_drizzl_profil),
                ],
              ),
              SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  'Partager sur :',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap: () {
                      print('Facebook tapped');
                    },
                    child: AppIcons.facebook,
                  ),
                  InkWell(
                    onTap: () {
                      print('X tapped');
                    },
                    child: AppIcons.x,
                  ),
                  InkWell(
                    onTap: () {
                      print('Instagram tapped');
                    },
                    child: AppIcons.instagram,
                  ),
                  InkWell(
                    onTap: () {

                      print('Snapchat tapped');
                    },
                    child: AppIcons.snapchat,
                  ),
                  InkWell(
                    onTap: () {

                      print('TikTok tapped');
                    },
                    child: AppIcons.tiktok, )
                ],
              )

            ],
          ),
        ),
      ),
    );
  }


}
