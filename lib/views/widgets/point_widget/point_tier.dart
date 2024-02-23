import 'package:flutter/material.dart';

import '../../../utils/constantColor.dart';

class PointTier extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget icon;


  const PointTier({required this.title, required this.subtitle, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
        side: const BorderSide(color: Colors.grey),
      ),
      elevation: 0,
      color: Colors.white,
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
                        color: colorText,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                        fontFamily: 'Outfit'
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                        fontFamily: 'Outfit',
                        color: colorTextParranageSubtitle,
                        fontSize: 14,
                        fontWeight: FontWeight.w700
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 5),
            Radio(
              activeColor: colorText,
              value: false,
              groupValue: null,
              onChanged: (value) {

              },
            ),
          ],
        ),
      ),
    );
  }
}
