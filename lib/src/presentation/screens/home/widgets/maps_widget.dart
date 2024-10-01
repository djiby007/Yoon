// ignore_for_file: must_be_immutable

import 'dart:async';
import 'dart:typed_data';
import 'dart:ui';
import 'dart:ui' as ui;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_client_mobile/src/domaine/entities/firebase/firebase_user.dart';
import 'package:flutter_client_mobile/src/domaine/entities/firebase/firebase_user_status.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/maps/get_current_location_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/maps/get_my_location_stream_usecase.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/presentation/blocs/authenticate_bloc/authenticate_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/blocs/ride_bloc/ride_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/bloc/track_ride_bloc/track_ride_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_map_math/flutter_geo_math.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
//import 'package:google_places_flutter/google_places_flutter.dart';

class MapsWidget extends StatefulWidget {
  MapsWidget({Key? key}) : super(key: key);

  @override
  State<MapsWidget> createState() => _MapsWidgetState();
}

class _MapsWidgetState extends State<MapsWidget> {
  late FlutterMapMath flutterMapMath;
  GoogleMapController? mapController;
  final API_MAP_KEY = dotenv.get('API_MAP_KEY');
  PolylinePoints polylinePoints = PolylinePoints();
  Map<MarkerId, Marker> markers = {};
  Map<PolylineId, Polyline> polylines = {};
  LatLng? origin;
  LatLng? destination;
  FirebaseUser? driver;
  String distance = "";
  String duration = "";

  late FlutterBackgroundService _bgService;
  late Marker markerOrigin;
  late Marker markerDestination;

  @override
  void initState() {
    super.initState();
    _bgService = FlutterBackgroundService();
    flutterMapMath = FlutterMapMath();
    /*  getCurrentLocation();
    updateRide();
    driverPosition(); */

    bgServiceCaller();
  }

  @override
  void didUpdateWidget(covariant MapsWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    getDirections();
  }

  void getDirections() async {
    if (origin == null || destination == null) return;

    List<LatLng> polylineCoordinates = [];
    polylines = {};
    markers = {};

    if (driver != null) {
      if (driver!.status == FirebaseUserStatus.COMING) {
        PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
            API_MAP_KEY,
            PointLatLng(driver!.localisation!.latitude,
                driver!.localisation!.longitude),
            PointLatLng(origin!.latitude, origin!.longitude),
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

        polylines[id] = polyline;

        if (polylineCoordinates.isNotEmpty) {
          //! Customer Location
          Marker markerCustomer = Marker(
            markerId: MarkerId('destination'),
            icon: AssetMapBitmap('assets/icons/location.png'),
            position: origin!,
          );
          markers[MarkerId('destination')] = markerCustomer;
          //! Driver
          Marker markerDriver = Marker(
              markerId: MarkerId('driver'),
              icon: AssetMapBitmap('assets/images/driver_location.png'),
              position: LatLng(driver!.localisation!.latitude,
                  driver!.localisation!.longitude),
              rotation: driver!.direction.toDouble());
          markers[MarkerId('driver')] = markerDriver;

          markers[MarkerId('driver')] = markerDriver;
        }
        setState(() {});
      } else if (driver!.status == FirebaseUserStatus.DRIVING) {
        PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
            API_MAP_KEY,
            PointLatLng(driver!.localisation!.latitude,
                driver!.localisation!.longitude),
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

        polylines[id] = polyline;

        if (polylineCoordinates.isNotEmpty) {
          //! Customer Location
          Marker markerDestination = Marker(
              markerId: MarkerId('destination'),
              icon: AssetMapBitmap('assets/icons/destination_location.png'),
              position: destination!);
          markers[MarkerId('destination')] = markerDestination;
          //! Driver
          Marker markerDriver = Marker(
              markerId: MarkerId('driver'),
              icon: AssetMapBitmap('assets/images/driver_location.png'),
              position: LatLng(driver!.localisation!.latitude,
                  driver!.localisation!.longitude),
              rotation: driver!.direction.toDouble());
          markers[MarkerId('driver')] = markerDriver;

          markers[MarkerId('driver')] = markerDriver;
        }
        setState(() {});
        //if (origin != null && destination != null)
        /*    mapController?.animateCamera(CameraUpdate.newLatLngBounds(
            LatLngBounds(
              southwest: destination!,
              northeast: LatLng(driver!.localisation!.latitude,
                  driver!.localisation!.longitude),
            ),
            100)); */
      }
    } else {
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

      polylines[id] = polyline;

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

        final Uint8List markerIcon =
            await getBytesFromCanvas(distance, duration);

        Marker marker = Marker(
          markerId: MarkerId('info'),
          position: middlePoint,
          icon: BitmapDescriptor.fromBytes(markerIcon),
        );

        Marker markerDestination = Marker(
            markerId: MarkerId('destination'),
            icon: AssetMapBitmap('assets/icons/destination_location.png'),
            position: destination!);

        Marker markerOrigin = Marker(
            markerId: MarkerId('origin'),
            icon: AssetMapBitmap('assets/icons/location.png'),
            position: origin!);

        setState(() {
          markers[MarkerId('origin')] = markerOrigin;
          markers[MarkerId('info')] = marker;
          markers[MarkerId('destination')] = markerDestination;
        });
      }

      mapController?.animateCamera(CameraUpdate.newLatLngBounds(
          LatLngBounds(southwest: origin!, northeast: destination!), 110));
    }
    // camera view of the map
/* mapController.animateCamera(
  CameraUpdate.newLatLngBounds(
    LatLngBounds(
      northeast: LatLng(northEastLatitude, northEastLongitude),
      southwest: LatLng(southWestLatitude, southWestLongitude),
    ),
    100.0,
  ),
); */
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

  getCurrentLocation() async {
    /*    (await sl<GetMyLocationStreamUsecase>().call()).listen((event) {
      setState(() {
        origin = LatLng(event.latitude, event.longitude);
      });
    }); */
    origin = (await sl<GetCurrentLocationUsecase>().call())!;
    updateAnimateToCurrentLocation();
  }

  void updateAnimateToCurrentLocation() async {
    setState(() {
      //driverPosition();
      markerOrigin = Marker(
          markerId: MarkerId('origin'),
          icon: AssetMapBitmap('assets/icons/location.png'),
          position: origin!);
      markers[MarkerId('origin')] = markerOrigin;
      mapController?.animateCamera(CameraUpdate.newLatLngZoom(origin!, 15));
    });
  }

  updateRide() {
    context.read<RideBloc>().stream.listen((state) {
      if (state is DirectionLoadedState) {
        origin = state.origin;
        destination = state.destination;
        setState(() {});
        getDirections();
      }
      if (state is RideInitial) {
        setState(() {
          origin = null;
          destination = null;
        });
      }
      mapController?.animateCamera(CameraUpdate.newLatLngZoom(origin!, 15));
    });
  }

  driverPosition() async {
    var user = (context.read<AuthenticateBloc>().state as Authenticated).user;
    context.read<TrackRideBloc>().stream.listen(
      (state) {
        if (state is WaitingDriver) {
          state.driver.listen((event) {
            driver = event;
            if (event.status == FirebaseUserStatus.COMING) {
              double distance = flutterMapMath.distanceBetween(
                  origin!.latitude,
                  origin!.longitude,
                  event.localisation!.latitude,
                  event.localisation!.longitude,
                  "meters");
              if (distance <= 50) {
                _bgService.invoke('setAsBackground', {
                  'title': '${user.firstName}, votre chauffeur est arrivé !',
                  'body':
                      'Présentez-vous devant l\'adresse indiquée afin qu\'il vous prenne en charge.'
                });
              }

              //TODO Drivier dois mettre à jour => DRIVING
            } else if (event.status == FirebaseUserStatus.DRIVING) {
              context.read<TrackRideBloc>().add(RideStartEvent());
            }
            getDirections();
          });
        } else if (state is TrackRideStart) {
          state.driver.listen((event) {
            driver = event;
            if (event.status == FirebaseUserStatus.DRIVING) {
              double distance = flutterMapMath.distanceBetween(
                  destination!.latitude,
                  destination!.longitude,
                  event.localisation!.latitude,
                  event.localisation!.longitude,
                  "meters");
              if (distance <= 50) {
                //!TODO mettre à jour
                //!TODO Afficher notification
                print('client est arrvié');
                _bgService.invoke('setAsBackground', {
                  'title':
                      '${user.firstName}, vous êtes arrivé à destination !',
                  'body': 'Merci de bien vouloir donner une note au chauffeur'
                });
              }
            } else if (event.status == FirebaseUserStatus.ARRIVE) {
              //TODO Noter la course
              //context.read<RideBloc>().add(const RideStartEvent());

              //TODO Drivier dois mettre à jour => ARRIVE
            }
            getDirections();
          });
        }
      },
    );
  }

  bgServiceCaller() {
    _bgService = FlutterBackgroundService();
    _bgService.on('rideSerice').listen((event) {
      getCurrentLocation();
      context.read<RideBloc>().stream.listen((state) {
        if (state is DirectionLoadedState) {
          origin = state.origin;
          destination = state.destination;

          //getDirections();
          driverPosition();
        } else if (state is RideInitial) {
          setState(() {
            origin = null;
            destination = null;
          });
        }
        mapController?.animateCamera(CameraUpdate.newLatLngZoom(origin!, 15));
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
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
        myLocationButtonEnabled: false);
  }
}
