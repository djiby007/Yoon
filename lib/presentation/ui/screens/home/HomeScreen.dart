import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  Position _currentPosition = Position(
    latitude: 0.0,
    longitude: 0.0,
    accuracy: 0.0,
    altitude: 0.0,
    altitudeAccuracy: 0.0,
    heading: 0.0,
    headingAccuracy: 0.0,
    speed: 0.0,
    speedAccuracy: 0.0,
    timestamp: DateTime.now(),
  );
  bool _notificationGranted = false;
  String _currentAddress = "";

  @override
  void initState() {
    super.initState();
    _requestNotificationPermission();
    _checkLocationPermission();
  }

  Future<void> _requestNotificationPermission() async {
    var status = await Permission.notification.status;
    if (status.isDenied) {
      await Permission.notification.request();
      // Après la demande, vérifiez à nouveau le statut
      status = await Permission.notification.status;
    }

    setState(() {
      _notificationGranted = status.isGranted;
    });
  }

  _checkLocationPermission() async {
    var status = await Permission.location.status;
    if (status.isDenied) {
      await Permission.location.request();
    } else if (status.isGranted) {
      _getCurrentLocation();
    }
  }


_getCurrentLocation() {
    Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
        forceAndroidLocationManager: true)
        .then((Position position) {
      if (mounted) {

        setState(() {
          _currentPosition = position;
        });
        _getAddressFromLatLng();
      }
    }).catchError((e) {
      print(e);
    });
  }

  _getAddressFromLatLng() async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
          _currentPosition.latitude, _currentPosition.longitude);

      Placemark place = placemarks[0];

      if (mounted) {
        setState(() {
          _currentAddress =
          "${place.locality}, ${place.postalCode}, ${place.country}";
        });
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("HomeScreen"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            if (_currentPosition.latitude != 0 && _currentPosition.longitude != 0)
              Text(
                  "LAT: ${_currentPosition.latitude}, LNG: ${_currentPosition.longitude}"),
            if (_currentAddress.isNotEmpty) Text("Address: $_currentAddress"),
            SizedBox(height: 20),
            _notificationGranted
                ? Text('Autorisation de notification accordée !')
                : Text('L\'autorisation de notification est refusée.'),
          ],
        ),
      ),
    );
  }
}
