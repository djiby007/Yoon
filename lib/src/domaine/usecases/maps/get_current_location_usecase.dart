import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class GetCurrentLocationUsecase {
  GetCurrentLocationUsecase();

  Future<LatLng?> call() async {
    bool serviceEnabled;
    LocationPermission permission;



    /// Les services de localisation ne sont pas activés, ne pas continuer
    /// à demander la permission et informer l'utilisateur.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return null;
    }

// Vérifie l'état actuel des permissions de localisation.
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      // Si les permissions sont refusées, demande à nouveau la permission.
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        /// Les permissions sont refusées, ne pas continuer
        /// à demander la permission et informer l'utilisateur.
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      /// Les permissions sont définitivement refusées, il faut
      /// diriger l'utilisateur vers les paramètres de l'appareil.
      return null;
    }

    /// À ce stade, les permissions de localisation sont accordées et
    /// les services de localisation sont activés.
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    //print('Latitude: ${position.latitude}, Longitude: ${position.longitude}');
    return LatLng(14.732301990257124, -17.286092752327104);
    return LatLng(position.latitude, position.longitude);
  }
}
