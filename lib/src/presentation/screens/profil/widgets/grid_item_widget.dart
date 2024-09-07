// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/screens/profil/dto/grid_item_dto.dart';
import 'package:flutter_svg/flutter_svg.dart';

class GridItemWidget extends StatelessWidget {
  GridItemWidget({super.key, required this.gridItemDto});
  GridItemDto gridItemDto;

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 171,
        height: 130,
        padding: EdgeInsets.symmetric(vertical: 14, horizontal: 21),
        decoration: ShapeDecoration(
            color: gridItemDto.color,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SvgPicture.asset(gridItemDto.icon, width: 24, height: 24),
          const SizedBox(height: 6),
          Text(gridItemDto.title,
              style: TextStyle(
                  color: Color(0xFF1C2240),
                  fontSize: 24,
                  fontFamily: 'Outfit',
                  fontWeight: FontWeight.w800,
                  height: 0,
                  letterSpacing: 0.25)),
          const SizedBox(height: 4),
          Text(gridItemDto.subTitle,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontFamily: 'Outfit',
                  fontWeight: FontWeight.w400,
                  height: 0,
                  letterSpacing: 0.10))
        ]));
  }
}
