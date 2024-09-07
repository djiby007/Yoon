// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class SkeletonComponent extends StatelessWidget {
  SkeletonComponent(
      {super.key, this.height, this.width, this.color, this.child});
  double? height;
  double? width;
  Widget? child;
  Color? color;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
        baseColor: color ?? Colors.white,
        highlightColor: Colors.grey,
        direction: ShimmerDirection.ltr,
        period: const Duration(seconds: 2),
        enabled: true,
        child: Container(
            height: height,
            width: width,
            alignment: Alignment.center,
            decoration: ShapeDecoration(
                color: Colors.white10,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6))),
            child: child));
  }
}
