// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class PageFormatWidget extends StatelessWidget {
  PageFormatWidget({
    super.key,
    required this.title,
    required this.caption,
    required this.image,
    required this.captionAlign,
    required this.imageAlign,
  });
  String image;
  Alignment imageAlign;
  Alignment captionAlign;
  Widget title;
  Widget caption;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Container(
          padding: EdgeInsets.symmetric(horizontal: 16),
          width: double.infinity,
          child: title),
      Container(padding: EdgeInsets.only(bottom: 28)),
      Expanded(
          child: Stack(
              fit: StackFit.expand,
              alignment: Alignment.bottomRight,
              children: [
            Align(alignment: imageAlign, child: Image.asset(image)),
            Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Align(alignment: captionAlign, child: caption))
          ]))
    ]);
  }
}
