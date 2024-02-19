import 'package:custom_info_window/custom_info_window.dart';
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
  Marker? locationMarker;
  CustomInfoWindowController _customInfoWindowController = CustomInfoWindowController();
  Marker? _userSelectedMarker;

  @override
  void dispose() {
    _customInfoWindowController.dispose();
    super.dispose();
  }


  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
    _customInfoWindowController.googleMapController = controller;
    _setLocationMarker();
  }

  void _onMarkerTapped(LatLng position) {
    _customInfoWindowController.addInfoWindow!(
      Container(
        width: 250, // Largeur de la fenêtre d'information
        height: 100, // Hauteur de la fenêtre d'information
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 10,
              offset: Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
        child: Column(
          children: [
            // Vous pouvez ajouter une image, du texte ou tout autre widget ici
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                "Votre Localisation",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // D'autres widgets ou texte peuvent être ajoutés ici
          ],
        ),
      ),
      position,
    );
  }

  // Méthode pour mettre à jour la position du marqueur
  void _updateMarker(LatLng position) {
    setState(() {
      _userSelectedMarker = Marker(
        markerId: MarkerId('userSelectedMarker'),
        position: position,
        draggable: true, // Optionnel: si vous voulez que le marqueur soit déplaçable
        onDragEnd: (newPosition) {
          // Optionnel: si vous voulez faire quelque chose lorsque l'utilisateur finit de déplacer le marqueur
        },
        onTap: () {
          _customInfoWindowController.addInfoWindow!(
         /*   Container(
              width: 250,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 10,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  "Position sélectionnée",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),*/
            HomeScreenYoon(),
            position,
          );
        },
      );
    });
  }


  void _setLocationMarker() {
    final mapProvider = Provider.of<MapProvider>(context, listen: false);
    if (mapProvider.currentLocation != null) {
      setState(() {
        locationMarker = Marker(
          markerId: MarkerId('currentLocation'),
          position: mapProvider.currentLocation!,
          infoWindow: InfoWindow(title: 'Votre Position'),
          onTap: (){
            _onMarkerTapped(mapProvider.currentLocation!);
          }
        );
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    final mapProvider = Provider.of<MapProvider>(context);
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: GoogleMap(
              onMapCreated: _onMapCreated,
              initialCameraPosition: CameraPosition(
                target: mapProvider.currentLocation ?? LatLng(14.729742, -17.463795),
                zoom: 15.0,
              ),
              markers: _userSelectedMarker != null ? Set.of([_userSelectedMarker!]) : Set.of([]),
              onTap: (position) {
                _updateMarker(position); // Mettre à jour le marqueur à la position tapée
                _customInfoWindowController.hideInfoWindow!();
              },
              onCameraMove: (position) {
                _customInfoWindowController.onCameraMove!();
              },
            ),
          ),
          CustomInfoWindow(
            controller: _customInfoWindowController,
            height: 225,
            width: 150,
            offset: 50,
          ),
        ],
      ),
    );
  }
}




