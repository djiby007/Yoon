// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/screens/rewards/dto/option_dto.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OptionItemWidget extends StatelessWidget {
  OptionItemWidget({super.key, required this.option});
  OptionDto option;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: option.callback,
      child: Container(
          width: 144,
          padding: EdgeInsets.only(top: 16, left: 16, bottom: 8),
          decoration: ShapeDecoration(
              color: option.color,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20))),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SvgPicture.asset(option.icon),
            const SizedBox(height: 11),
            Text(option.title,
                style: TextStyle(
                    color: Color(0xFF616161),
                    fontSize: 12,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w400,
                    height: 0,
                    letterSpacing: 0.25)),
            const SizedBox(height: 3),
            Text(option.subTitle,
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w500,
                    height: 0,
                    letterSpacing: 0.10))
          ])),
    );
  }
}
