import 'package:geolocator/geolocator.dart';

class GetMyLocationStreamUsecase {
  GetMyLocationStreamUsecase();

  Future<Stream<Position>> call() async {
    bool serviceEnabled;
    LocationPermission permission;

    /// Les services de localisation ne sont pas activés, ne pas continuer
    /// à demander la permission et informer l'utilisateur.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Stream.empty();
    }

// Vérifie l'état actuel des permissions de localisation.
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      // Si les permissions sont refusées, demande à nouveau la permission.
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        /// Les permissions sont refusées, ne pas continuer
        /// à demander la permission et informer l'utilisateur.
        return Stream.empty();
      }
    }

    if (permission == LocationPermission.deniedForever) {
      /// Les permissions sont définitivement refusées, il faut
      /// diriger l'utilisateur vers les paramètres de l'appareil.
      return Stream.empty();
    }

    /// À ce stade, les permissions de localisation sont accordées et
    /// les services de localisation sont activés.

    return Geolocator.getPositionStream();
  }
}
