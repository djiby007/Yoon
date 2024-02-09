/// logique au MapProvider, nous devons définir les fonctionnalités.
///  Par exemple, je vais supposer que votre LocationRepository a des méthodes pour obtenir la localisation actuelle de l'utilisateur et
///  pour écouter les changements de localisation. En fonction de cela, voici comment la classe MapProvider pourrait être structurée

import 'package:flutter/cupertino.dart';
import '../../repository/location_repository.dart';

class MapProvider extends ChangeNotifier {
  final LocationRepository locationRepository;
  MapProvider({required this.locationRepository});

/// Ajoutez votre logique ici

}


