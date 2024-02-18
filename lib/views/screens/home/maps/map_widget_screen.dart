import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';


class MapWidgetScreen extends StatefulWidget {
  const MapWidgetScreen({super.key});

  @override
  State<MapWidgetScreen> createState() => _MapWidgetScreenState();
}

class _MapWidgetScreenState extends State<MapWidgetScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
          children : [
            GoogleMap(
              // onMapCreated: _onMapCreated,
              initialCameraPosition: CameraPosition(
                target: LatLng(14.729742, -17.463795),
                zoom: 20.0,
              ),
            ),

          ]
      ),
    );
  }
}

