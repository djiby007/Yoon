import 'package:flutter/material.dart';

class PlaceItemWidget extends StatelessWidget {
  const PlaceItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 363,
      height: 100,
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide(width: 1, color: Color(0xFF15CF74)),
          borderRadius: BorderRadius.circular(20),
        ),
        shadows: [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 32,
            offset: Offset(0, 0),
            spreadRadius: 4,
          )
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: 21,
            top: 27,
            child: Text(
              'Sea Plaza',
              style: TextStyle(
                color: Color(0xFF1C2240),
                fontSize: 20,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w700,
                height: 0.04,
                letterSpacing: -0.30,
              ),
            ),
          ),
          Positioned(
            left: 21,
            top: 58,
            child: Text(
              'Corniche Dakar, Dakar',
              style: TextStyle(
                color: Color(0xFF494949),
                fontSize: 18,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w400,
                height: 0.05,
                letterSpacing: -0.27,
              ),
            ),
          ),
          Positioned(
            left: 321,
            top: 58,
            child: Text(
              '##',
              textAlign: TextAlign.right,
              style: TextStyle(
                color: Color(0xFF294B7D),
                fontSize: 18,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w700,
                height: 0.05,
                letterSpacing: -0.27,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
