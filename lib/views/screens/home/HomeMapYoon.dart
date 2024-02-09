import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../../../provider/map/mapProvider.dart';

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
    final mapProvider = Provider.of<MapProvider>(context);
    // Utilisez mapProvider pour accéder aux données et aux méthodes du provider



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


       /*   Consumer<MapProvider>(
            builder: (context, mapProvider, child) {
              // Utilisez mapProvider pour accéder aux données et aux méthodes du provider
              // Retournez un widget qui a besoin de s'actualiser en fonction des données de mapProvider
              // Par exemple, si vous avez un marker qui doit se déplacer en fonction de la localisation :
              return mapProvider.currentLocation != null
                  ? Marker(
                position: mapProvider.currentLocation.toLatLng(),
                onTap: () => _onMarkerTapped(mapProvider.currentLocation.toLatLng()),
              )
                  : Container(); // ou un widget de chargement
            },
          ),*/

        ],
      ),
    );
  }
}
