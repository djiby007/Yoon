/// logique au MapProvider, nous devons définir les fonctionnalités.
///  Par exemple, je vais supposer que votre LocationRepository a des méthodes pour obtenir la localisation actuelle de l'utilisateur et
///  pour écouter les changements de localisation. En fonction de cela, voici comment la classe MapProvider pourrait être structurée

import 'package:flutter/cupertino.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../repository/location_repository.dart';

class MapProvider extends ChangeNotifier {
  final LocationRepository locationRepository;
  LatLng? currentLocation;

  MapProvider({required this.locationRepository}){
    _getCurrentLocation();
  }

/// Ajoutez votre logique ici
  void _getCurrentLocation() async {
    final location = await locationRepository.getCurrentLocation();
    currentLocation = LatLng(location.latitude, location.longitude);
    notifyListeners();
  }

}


