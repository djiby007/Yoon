import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../bloc/map/map_bloc.dart';

class HomeScreenYoon extends StatefulWidget {
  const HomeScreenYoon({super.key});

  @override
  State<HomeScreenYoon> createState() => _HomeScreenYoonState();
}

class _HomeScreenYoonState extends State<HomeScreenYoon> {

  void _getMyLocation() async {
    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    print('Latitude: ${position.latitude}, Longitude: ${position.longitude}');
    // on peut passer cette position à ma page suivante ou effectuer d'autres actions nécessaires
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(14.729742, -17.463795), // Position initiale de la carte
          // target: LatLng(14.729742, -17.463795), // Position initiale de la carte
          zoom: 20.0,
        ),
      ),
    );
  }
}

/*class HomeScreenYoon extends StatelessWidget {
  const HomeScreenYoon({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Using BlocBuilder to listen to MapBloc states
    return BlocBuilder<MapBloc, MapState>(
      builder: (context, state) {
        if (state is MapInitial) {
          return Center(child: CircularProgressIndicator());
        } else if (state is MapLoading) {
          return Center(child: CircularProgressIndicator());
        } else if (state is MapLoaded) {
          // When state is MapLoaded, the map is ready to be displayed
          return GoogleMap(
            initialCameraPosition: CameraPosition(
              target: state.position, // The loaded position from the bloc state
              zoom: 20.0,
            ),
          );
        } else if (state is MapError) {
          return Center(child: Text('Error: ${state.message}'));
        } else {
          // Fallback for any unhandled states
          return Center(child: Text('Unknown state'));
        }
      },
    );
  }
}*/
