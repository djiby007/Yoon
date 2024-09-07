// ignore_for_file: must_be_immutable

import 'dart:ui';

import 'package:flutter/material.dart';

class CustomDialogComponent extends StatelessWidget {
  CustomDialogComponent({super.key, required this.child, this.borderColor});
  Widget child;
  Color? borderColor;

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
                    decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                            side: BorderSide(
                                width: 1,
                                color: borderColor ?? Color(0xFF15CF74)),
                            borderRadius: BorderRadius.circular(20))),
                    child: child))));
  }
}
