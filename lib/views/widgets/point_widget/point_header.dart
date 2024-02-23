import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/utils/appIcons.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../utils/constantColor.dart';

class PointsHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height * 0.2;

    return Container(
        height: screenHeight,
        width: screenWidth,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: colorPoints,
          borderRadius: BorderRadius.circular(20),
        ),
        child:  Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  'MES POINTS YOON',
                  style: TextStyle(
                      fontSize: 12,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Outfit'),
                ),
                // Add some space between the text and the icon
                Container(
                  width : 65,
                  height : 22,
                  decoration: BoxDecoration(
                    color: colorLogoMesPoints, // Set the background color to blue
                    borderRadius: BorderRadius.circular(1), // Set the corner radius if you want rounded corners
                  ),
                  child: SvgPicture.asset(
                    'assets/svg/Logo_yoon.svg', // Replace 'your_icon.svg' with your actual SVG file path
                    // Adjust the size as needed
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            SizedBox(height: 5),
            Text(
              'XXX points',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Outfit'),
            ),
            SizedBox(height: 40),
            Text('Lorem ipsum dolor', style: TextStyle(color: Colors.white,fontSize: 14,
                fontWeight: FontWeight.w400,
                fontFamily: 'Outfit'
            )),
          ],
        ),

    );
  }
}
