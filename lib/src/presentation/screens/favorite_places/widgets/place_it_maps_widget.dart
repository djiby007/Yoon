// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/maps/get_place_details_usecase.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class PlaceItMapsWidget extends StatefulWidget {
  PlaceItMapsWidget({super.key, required this.placeId});
  String placeId;
  @override
  State<PlaceItMapsWidget> createState() => _PlaceItMapsWidgetState();
}

class _PlaceItMapsWidgetState extends State<PlaceItMapsWidget> {
  LatLng? selectedPosition;
  GoogleMapController? mapController;

  @override
  void initState() {
    getPosition();
    super.initState();
  }

  getPosition() async {
    var result = await sl<GetPlaceDetailsUsecase>().call(widget.placeId);
    result.fold(
      (l) {},
      (r) {
        selectedPosition = r;
        setState(() {});
        mapController
            ?.animateCamera(CameraUpdate.newLatLngZoom(selectedPosition!, 17));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(children: [
      GoogleMap(
        onMapCreated: (controller) {
          mapController = controller;
        },
        initialCameraPosition: CameraPosition(target: LatLng(0, 0), zoom: 17),
        markers: {
          Marker(
              markerId: MarkerId('pin'),
              draggable: true,
              onDragEnd: (value) {
                selectedPosition = value;
                setState(() {});
                mapController?.animateCamera(
                    CameraUpdate.newLatLngZoom(selectedPosition!, 20));
              },
              position: selectedPosition ?? LatLng(0, 0),
              icon: AssetMapBitmap('assets/icons/location.png'))
        },
        myLocationEnabled: true,
        myLocationButtonEnabled: false,
      ),
      Positioned(
          top: MediaQuery.paddingOf(context).top + 16,
          left: 16,
          child: GestureDetector(
              child: Container(
                  padding: EdgeInsets.all(10),
                  decoration: ShapeDecoration(shadows: [
                    BoxShadow(
                        offset: Offset(0.4, 0.4),
                        color: Colors.black,
                        blurRadius: 3,
                        spreadRadius: 1)
                  ], color: Color(0xFF1C2240), shape: CircleBorder()),
                  child: SvgPicture.asset('assets/icons/close-square.svg',
                      width: 28, height: 28)),
              onTap: () {
                Navigator.of(context).pop();
              })),
      Positioned(
          bottom: MediaQuery.paddingOf(context).bottom + 32,
          left: 16,
          right: 16,
          child: GestureDetector(
              onTap: () {
                Navigator.pop(context, selectedPosition);
              },
              child: Container(
                  height: 50,
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                      color: Color(0xFF1C2240),
                      shadows: [
                        BoxShadow(
                            color: Colors.black26,
                            blurRadius: 15,
                            offset: Offset(0.4, 0.4),
                            spreadRadius: 4)
                      ],
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(90))),
                  child: Text('Enrégistrer ce lieu',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontFamily: 'Outfit',
                          fontWeight: FontWeight.w400,
                          height: 0,
                          letterSpacing: -0.27)))))
    ]));
  }
}
