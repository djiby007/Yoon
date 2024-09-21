// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place_element.dart';

class PlaceItemWidget extends StatelessWidget {
  PlaceItemWidget({super.key, required this.place});
  PlaceElement place;

  @override
  Widget build(BuildContext context) {
    return Container(
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        padding: EdgeInsets.all(20),
        decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
                side: BorderSide(width: 1, color: Color(0xFF15CF74)),
                borderRadius: BorderRadius.circular(20)),
            shadows: [
              BoxShadow(
                  color: Color(0x0A000000),
                  blurRadius: 32,
                  offset: Offset(0, 0),
                  spreadRadius: 4)
            ]),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${place.name}',
                  style: TextStyle(
                      color: Color(0xFF1C2240),
                      fontSize: 20,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w700,
                      height: 0,
                      letterSpacing: -0.30)),
              SizedBox(height: 8),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('${place.address}',
                    style: TextStyle(
                        color: Color(0xFF494949),
                        fontSize: 18,
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.w400,
                        height: 0,
                        letterSpacing: -0.27)),
                Text('##',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                        color: Color(0xFF294B7D),
                        fontSize: 18,
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.w700,
                        height: 0,
                        letterSpacing: -0.27))
              ])
            ]));
  }
}
