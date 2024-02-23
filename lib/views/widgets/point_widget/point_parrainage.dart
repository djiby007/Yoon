import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/utils/appIcons.dart';

import '../../../utils/constantColor.dart';


class ParrainageTile extends StatelessWidget {
  final Widget icon;
  final String title;
  final String description;

  ParrainageTile({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
        side: const BorderSide(color: colorPoints),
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
                        color: colorTextPayementAdd1,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        fontFamily: 'Outfit'
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      color: colorTextParranageSubtitle,
                      fontSize: 12,
                      fontWeight: FontWeight.w700
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 5),
            InkWell(
              child: AppIcons.document,
              onTap: (){

              },
            ),
          ],
        ),
      ),
    );
  }
}
