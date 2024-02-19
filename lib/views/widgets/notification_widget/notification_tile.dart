import 'package:flutter/material.dart';


import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../utils/constantColor.dart';

class NotificationTile extends StatelessWidget {
  final Widget icon;
  final String title;
  final String description;

  NotificationTile({
    required this.icon, // Modifiez cette ligne pour accepter un Widget
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0), // Adjust radius to match your design
        side: const BorderSide(color: colorPoints),
      ),
      elevation: 0, // Remove shadow if necessary
      color: Colors.white, // Background color of the card
      margin: EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: <Widget>[
            CircleAvatar(
              backgroundColor: Colors.white,
              child: icon,
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      fontFamily: 'Outfit'
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      color: colorTextPayementAdd2,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
