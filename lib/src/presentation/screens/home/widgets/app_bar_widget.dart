// ignore_for_file: must_be_immutable, use_super_parameters

import 'dart:ui';

import 'package:flutter/material.dart';

class AppBarWidget extends PreferredSize {
  AppBarWidget(
      {super.key, required child, this.color, this.height, this.padding})
      : super(preferredSize: Size.fromHeight(height ?? 80), child: child);

  Color? color;
  double? height;
  EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
        preferredSize: preferredSize, // Set this height
        child: ClipRRect(
            child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                child: Container(
                    padding: padding ??
                        EdgeInsets.only(
                            top: MediaQuery.of(context).padding.top + 16,
                            left: 16,
                            right: 16,
                            bottom: 16),
                    decoration: BoxDecoration(color: color),
                    child: child))));
  }
}
