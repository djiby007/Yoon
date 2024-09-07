// ignore_for_file: must_be_immutable

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sizer/sizer.dart';

class CustomAuthorizationDialogComponent extends StatelessWidget {
  CustomAuthorizationDialogComponent(
      {super.key,
      required this.image,
      required this.title,
      this.subTitle,
      required this.btnTitle,
      this.cancelBtnTitle,
      this.borderColor,
      this.onTap,
      this.cancelOnTap});
  String title;
  String? subTitle;
  String btnTitle;
  String? cancelBtnTitle;
  String image;
  Color? borderColor;
  Function()? onTap;
  Function()? cancelOnTap;

  @override
  Widget build(BuildContext context) {
    return Dialog(
        backgroundColor: Colors.transparent,
        elevation: 10,
        shadowColor: Colors.black,
        insetAnimationCurve: Curves.linearToEaseOut,
        child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 3.5, sigmaY: 3.5),
            child: SizedBox(
                width: double.infinity,
                child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                    decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                            side: BorderSide(
                                width: 1,
                                color: borderColor ?? Color(0xFF15CF74)),
                            borderRadius: BorderRadius.circular(20))),
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                              width: 44,
                              height: 4,
                              decoration: ShapeDecoration(
                                  color: Color(0xFFD7D7D7),
                                  shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(20)))),
                          SizedBox(height: 24),
                          Container(
                              width: 24.w,
                              height: 24.w,
                              padding: EdgeInsets.all(23),
                              decoration: ShapeDecoration(
                                  color: Color(0x332DA771),
                                  shape: CircleBorder()),
                              child: SvgPicture.asset(image,
                                  color: Color(0xFF2DA771))),
                          SizedBox(height: 13),
                          Text(title,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Color(0xFF1C2240),
                                  fontSize: 24,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w700,
                                  height: 0,
                                  letterSpacing: -0.36)),
                          if (subTitle != null) SizedBox(height: 12),
                          if (subTitle != null)
                            Text(subTitle!,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    fontFamily: 'Outfit',
                                    fontWeight: FontWeight.w300,
                                    height: 0,
                                    letterSpacing: -0.24)),
                          SizedBox(height: 27),
                          GestureDetector(
                              onTap: onTap,
                              child: Container(
                                  height: 50,
                                  alignment: Alignment.center,
                                  decoration: ShapeDecoration(
                                      color: Color(0xFF1C2240),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(90))),
                                  child: Text(btnTitle,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontFamily: 'Outfit',
                                          fontWeight: FontWeight.w400,
                                          height: 0,
                                          letterSpacing: -0.27)))),
                          if (cancelBtnTitle != null) SizedBox(height: 12),
                          if (cancelBtnTitle != null)
                            GestureDetector(
                              onTap:
                                  cancelOnTap ?? () => Navigator.pop(context),
                              child: Container(
                                  height: 50,
                                  alignment: Alignment.center,
                                  decoration: ShapeDecoration(
                                      color: Color(0xFFE8EAE9),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(90))),
                                  child: Text(cancelBtnTitle!,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 14,
                                          fontFamily: 'Outfit',
                                          fontWeight: FontWeight.w400,
                                          height: 0,
                                          letterSpacing: -0.27))),
                            ),
                        ])))));
  }
}
