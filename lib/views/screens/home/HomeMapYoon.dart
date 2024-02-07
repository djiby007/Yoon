import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeScreenYoon extends StatefulWidget {
  const HomeScreenYoon({Key? key}) : super(key: key);

  @override
  State<HomeScreenYoon> createState() => _HomeScreenYoonState();
}

class _HomeScreenYoonState extends State<HomeScreenYoon> {


  GoogleMapController? mapController;
  bool _showInfoWindow = false;
  Offset _infoWindowOffset = Offset(0, 0);
  LatLng _infoWindowLatLng = LatLng(0, 0);
  String _infoWindowText = "My custom info window";

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  void _onMarkerTapped(LatLng position) {
    setState(() {
      _showInfoWindow = true;
      _infoWindowLatLng = position;
      // Vous pouvez ajuster l'offset selon la taille de votre widget
      _infoWindowOffset = Offset(250, 150);
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(14.729742, -17.463795),
                zoom: 20.0,
              ),
            ),
          ),
            SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10.0),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black45,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Ou allez vous ?",
                          border: InputBorder.none,
                          suffixIcon: Icon(Icons.search),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () {
                        // Action pour le bouton
                      },
                      child: Text('Un Bouton'),
                    ),
                  ],
                ),
              )

        ],
      ),
    );
  }
}
