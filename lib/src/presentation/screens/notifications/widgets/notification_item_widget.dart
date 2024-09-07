import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NotificationItemWidget extends StatelessWidget {
  const NotificationItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding:
            const EdgeInsets.only(top: 27, left: 18, right: 59, bottom: 27),
        clipBehavior: Clip.antiAlias,
        decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
                side:
                    BorderSide(width: 1, color: Theme.of(context).primaryColor),
                borderRadius: BorderRadius.circular(20)),
            shadows: [
              BoxShadow(
                  color: Color(0x0A000000),
                  blurRadius: 32,
                  offset: Offset(0, 0),
                  spreadRadius: 4)
            ]),
        child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset('assets/icons/notification-bing.svg',
                  width: 24, height: 24),
              Container(margin: EdgeInsets.only(right: 11)),
              Expanded(
                  child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text('Lorem ipsum dolor sit amet !',
                        style: TextStyle(
                            color: Color(0xFF1C2240),
                            fontSize: 14,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w600,
                            height: 0)),
                    const SizedBox(height: 8),
                    SizedBox(
                        width: 272,
                        child: Text(
                            'Lorem ipsum dolor sit amet consectetur. Congue sed urna faucibus luctus porttitor.',
                            style: TextStyle(
                                color: Color(0xFF5C5C5C),
                                fontSize: 12,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w400,
                                height: 0)))
                  ]))
            ]));
  }
}
