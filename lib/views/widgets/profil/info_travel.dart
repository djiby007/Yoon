import 'package:flutter/material.dart';

import '../../../utils/appIcons.dart';
import '../../../utils/constantColor.dart';

class Info_travel extends StatelessWidget {
  final String travel;
  final String description;
  final Widget iconData;

  Info_travel({
    required this.travel,
    required this.description,
    required this.iconData,
  });

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      height: screenHeight * 0.17,
      width: screenWidth * 0.42,

      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: colorInfoTravel, // Adjust the color to match your design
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
              color: colorInfoTravel,
              shape: BoxShape.circle,
            ),
            child: AppIcons.cup_profil,
            // color: Colors.yourColor,
          ),
          //SizedBox(height: 5), // Space between icon and text
          Text(
            travel,
            style: TextStyle(
                fontSize: 24, // Text size
                fontWeight: FontWeight.bold,
                color: colorTextPayementAdd1,
                fontFamily: 'Outfit'// Text color
            ),
          ),
          //SizedBox(height: 5),
          Text(
            description,
            style: TextStyle(
                fontSize: 14,
                color: colorLightGray,
                fontFamily: 'Outfit'// Text color
            ),
          ),
        ],
      ),
    );
  }
}
