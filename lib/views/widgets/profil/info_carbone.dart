import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/utils/appIcons.dart';
import '../../../utils/constantColor.dart';

class InfoCarbone extends StatelessWidget {
  final String carbone;
  final String description;
  final Widget iconData;

  InfoCarbone({
    required this.carbone,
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
        color: colorInfoCarbone, // Adjust the color to match your design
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
              color: colorInfoCarbone,
              shape: BoxShape.circle,
            ),
            child: AppIcons.cloud_drizzl_profil, // Replace 'your_icon.svg' with your actual svg file path
              // You can set the color of the SVG icon if needed:
              // color: Colors.yourColor,
            ),
          SizedBox(height: 8), // Space between icon and text
          Text(
            carbone,
            style: TextStyle(
              fontSize: 24, // Text size
              fontWeight: FontWeight.bold,
              color: colorTextPayementAdd1,
                fontFamily: 'Outfit'// Text color
            ),
          ),
          SizedBox(height: 8),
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

