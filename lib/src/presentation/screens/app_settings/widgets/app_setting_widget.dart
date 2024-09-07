// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppSettingWidget extends StatelessWidget {
  AppSettingWidget(
      {super.key,
      required this.image,
      required this.title,
      required this.subTitle,
      required this.callback,
      this.withCancelBtn});
  String image;
  Widget title;
  String subTitle;
  bool? withCancelBtn;
  VoidCallback callback;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
          width: 128,
          height: 128,
          padding: EdgeInsets.all(32),
          decoration:
              ShapeDecoration(color: Color(0x332DA771), shape: OvalBorder()),
          child: SvgPicture.asset(image)),
      Container(margin: const EdgeInsets.only(bottom: 51)),
      title,
      Container(margin: const EdgeInsets.only(bottom: 19)),
      Text(subTitle,
          textAlign: TextAlign.center,
          style: TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontFamily: 'Outfit',
              fontWeight: FontWeight.w300,
              height: 0,
              letterSpacing: -0.24)),
      Container(
          margin: EdgeInsets.only(
              bottom:
                  withCancelBtn != null && withCancelBtn == true ? 13 : 33)),
      GestureDetector(
          onTap: callback,
          child: Container(
              width: 363,
              height: 50,
              alignment: Alignment.center,
              decoration: ShapeDecoration(
                  color: Theme.of(context).colorScheme.secondary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(90))),
              child: Text('Autoriser la localisation',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w400,
                      height: 0,
                      letterSpacing: -0.27)))),
      if (withCancelBtn != null && withCancelBtn == true)
        Container(margin: const EdgeInsets.only(bottom: 16)),
      if (withCancelBtn != null && withCancelBtn == true)
        GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
                width: 363,
                height: 50,
                alignment: Alignment.center,
                decoration: ShapeDecoration(
                    color: Color(0xffe8eae9),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(90))),
                child: Text("Ignorer",
                    style: const TextStyle(
                        color: const Color(0xff707072),
                        fontWeight: FontWeight.w400,
                        fontFamily: "Outfit",
                        fontStyle: FontStyle.normal,
                        fontSize: 18.0),
                    textAlign: TextAlign.center)))
    ]);
  }
}
