import 'package:flutter/material.dart';

import '../../../../utils/appIcons.dart';
import '../../../../utils/constantColor.dart';


class Option3 extends StatelessWidget {
  final String option3;
  final String description;
  final Widget iconData;

  Option3({
    required this.option3,
    required this.description,
    required this.iconData,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width * 0.4 ;
    double screenHeight = MediaQuery.of(context).size.height * 0.15;

    return Container(
      height: screenHeight,
      width: screenWidth,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: colorOption3, // Adjust the color to match your design
        borderRadius: BorderRadius.circular(20), // Rounded corners

      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 24.0,
            height: 24.0,
            decoration: BoxDecoration(
              color: colorOption3,
              shape: BoxShape.circle,
            ),
            child: AppIcons.ticket,
            // You can set the color of the SVG icon if needed:
            // color: Colors.yourColor,
          ),
          SizedBox(height: 8), // Space between icon and text
          Text(
            option3,
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: colorLightgrayyy,
                fontFamily: 'Outfit'
            ),
          ),
          SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(
                fontSize: 14, // Text size
                fontWeight: FontWeight.w600,
                color: colorTextPayementAdd1,
                fontFamily: 'Outfit'
              // Text color
            ),
          ),
        ],
      ),
    );
  }
}
