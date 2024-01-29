import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../../../widgets/constants.dart';
import 'ActivationNotification.dart';


class ActivationLocationUI extends StatefulWidget {
  const ActivationLocationUI({super.key});

  @override
  State<ActivationLocationUI> createState() => _ActivationLocationUIState();
}

class _ActivationLocationUIState extends State<ActivationLocationUI> {

  Future<void> _requestLocationPermission() async {
    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      // L'utilisateur a refusé l'autorisation
      // Gérer le cas où l'autorisation est refusée
    }
  }

  void _getCurrentLocation() async {
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    print('Latitude: ${position.latitude}, Longitude: ${position.longitude}');
    // on peut passer cette position à ma page suivante ou effectuer d'autres actions nécessaires
  }


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 25, top: 115.0, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(
              'assets/LogoYoon.png',
              width: 100,
              height: 100,
            ),
            SizedBox(
              height: 20,
            ),
            Image.asset(
              'assets/icon_localisation.png',
              width: 100,
              height: 100,
            ),
            SizedBox(
              height: 50,
            ),
        Padding(
          padding: const EdgeInsets.only(left: 50, right: 30),
          child: RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: TextStyle(
                      color: colorBackground,
                      fontSize: 40,
                      fontWeight: FontWeight.w100,
                      fontFamily: 'Outfit',
                    ),
                    children: [
                      TextSpan(
                        text: "Autoriser Yoon à utiliser votre ",
                      ),
                      TextSpan(
                        text: "localisation",
                        style: TextStyle(
                          fontSize: 40,
                          color: colorBackground,
                          fontWeight: FontWeight.w600,

                        ),
                      ),
                    ],
                  ),
                ),
        ),
            const SizedBox(
              height: 20,
            ),
            const Text(
              'Lorem ipsum dolor sit amet',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: colorBackground,
              ),
             ),
             const SizedBox(height: 25),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: colorBackground,),
              onPressed: () async {
                await _requestLocationPermission();
                _getCurrentLocation();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const ActivationNotifUI()),
                );
              },
              child: const Text(
                'Autoriser la localisation',
                style: TextStyle(fontSize: 16, fontFamily: 'Outfit',color: colorWhite,height: 3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
