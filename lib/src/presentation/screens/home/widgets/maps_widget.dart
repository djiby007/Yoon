// ignore_for_file: must_be_immutable

import 'dart:typed_data';
import 'dart:ui';
import 'dart:ui' as ui;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
//import 'package:google_places_flutter/google_places_flutter.dart';

class MapsWidget extends StatefulWidget {
  LatLng currentLocation;
  LatLng? destiantion;
  final String polylinePoints;

  MapsWidget(
      {Key? key,
      required this.currentLocation,
      this.destiantion,
      required this.polylinePoints})
      : super(key: key);

  @override
  State<MapsWidget> createState() => _MapsWidgetState();
}

class _MapsWidgetState extends State<MapsWidget> {
  GoogleMapController? mapController;
  final API_MAP_KEY = dotenv.get('API_MAP_KEY');
  PolylinePoints polylinePoints = PolylinePoints();
  Map<MarkerId, Marker> markers = {};
  Map<PolylineId, Polyline> polylines = {};
  LatLng? origin;
  LatLng? destination;
  String distance = "";
  String duration = "";

  @override
  void initState() {
    super.initState();
    updateAnimateToCurrentLocation();
  }

  @override
  void didUpdateWidget(covariant MapsWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.destiantion != null) {
      setState(() {
        destination = widget.destiantion;
      });
      if (destination != null && origin != null) getDirections();
    }

    if (oldWidget.currentLocation != widget.currentLocation) {
      updateAnimateToCurrentLocation();
    }
  }

  void updateAnimateToCurrentLocation() async {
    setState(() {
      origin = widget.currentLocation;
      Marker markerOrigin = Marker(
          markerId: MarkerId('origin'),
          icon: AssetMapBitmap('assets/icons/location.png'),
          position: origin!);
      markers[MarkerId('origin')] = markerOrigin;
      mapController?.animateCamera(CameraUpdate.newLatLngZoom(origin!, 15));
    });
  }

  void getDirections() async {
    if (origin == null || destination == null) return;

    List<LatLng> polylineCoordinates = [];

    PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
        API_MAP_KEY,
        PointLatLng(origin!.latitude, origin!.longitude),
        PointLatLng(destination!.latitude, destination!.longitude),
        travelMode: TravelMode.driving);

    if (result.points.isNotEmpty) {
      result.points.forEach((PointLatLng point) {
        polylineCoordinates.add(LatLng(point.latitude, point.longitude));
      });
    }

    PolylineId id = PolylineId("poly");
    Polyline polyline = Polyline(
      polylineId: id,
      color: Colors.blue,
      points: polylineCoordinates,
      width: 5,
    );

    setState(() {
      polylines[id] = polyline;
    });

    var response = await sl<Dio>(instanceName: 'Empty_DIO').get(
        'https://maps.googleapis.com/maps/api/distancematrix/json?origins=${origin!.latitude},${origin!.longitude}&destinations=${destination!.latitude},${destination!.longitude}&key=$API_MAP_KEY');
    var data = response.data;

    setState(() {
      distance = data['rows'][0]['elements'][0]['distance']['text'];
      duration = data['rows'][0]['elements'][0]['duration']['text'];
    });

    if (polylineCoordinates.isNotEmpty) {
      int middleIndex = (polylineCoordinates.length / 2).floor();
      LatLng middlePoint = polylineCoordinates[middleIndex];

      final Uint8List markerIcon = await getBytesFromCanvas(distance, duration);

      Marker marker = Marker(
        markerId: MarkerId('info'),
        position: middlePoint,
        icon: BitmapDescriptor.fromBytes(markerIcon),
      );

      // marker of destination
      /* final Uint8List markerIconDestination =
          await getBytesFromAsset('assets/images/flutter.png', 100); */
      Marker markerDestination = Marker(
          markerId: MarkerId('destination'),
          icon: AssetMapBitmap('assets/icons/myLocation.png'),
          position: destination!);

      setState(() {
        markers[MarkerId('info')] = marker;
        markers[MarkerId('destination')] = markerDestination;
      });
    }

    //if (origin != null && destination != null)
      mapController?.animateCamera(CameraUpdate.newLatLngBounds(
          LatLngBounds(southwest: origin!, northeast: destination!), 100));
  }

  Future<Uint8List> getBytesFromCanvas(String distance, String duration) async {
    final ui.PictureRecorder pictureRecorder = ui.PictureRecorder();

    final Canvas canvas = Canvas(pictureRecorder);

    final Paint paint = Paint()..color = Color(0xFF00A0FF);
    final Paint paint2 = Paint()..color = Color(0x6615CF74);

    canvas.drawCircle(Offset(150, 250), 80, paint2);
    canvas.drawCircle(Offset(150, 250), 70, paint);

    TextPainter distancePainter = TextPainter(
        textDirection: TextDirection.ltr, textAlign: TextAlign.center);
    distancePainter.text = TextSpan(
      text: distance,
      style: TextStyle(
        fontSize: 25,
        color: Colors.white,
        fontFamily: 'Outfit',
        fontWeight: FontWeight.w700,
        height: 0,
        letterSpacing: -0.10,
      ),
    );
    distancePainter.layout();
    distancePainter.paint(canvas, Offset(100, 250));

    TextPainter durationPainter = TextPainter(
        textDirection: TextDirection.ltr, textAlign: TextAlign.center);
    durationPainter.text = TextSpan(
      text: duration,
      style: TextStyle(
        fontSize: 25,
        color: Colors.white,
        fontFamily: 'Outfit',
        fontWeight: FontWeight.w700,
        height: 0,
        letterSpacing: -0.10,
      ),
    );
    durationPainter.layout();
    durationPainter.paint(canvas, Offset(100, 220));

    final img = await pictureRecorder.endRecording().toImage(300, 330);
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    return data!.buffer.asUint8List();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: (controller) {
              mapController = controller;
              if (origin != null) {
                mapController
                    ?.animateCamera(CameraUpdate.newLatLngZoom(origin!, 13));
              }
            },
            initialCameraPosition:
                CameraPosition(target: origin ?? LatLng(0, 0), zoom: 13),
            polylines: Set<Polyline>.of(polylines.values),
            markers: Set<Marker>.of(markers.values),
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
          ),
        ],
      ),
    );
  }
}
