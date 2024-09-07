// ignore_for_file: must_be_immutable

import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BackBtnComponent extends StatelessWidget {
  BackBtnComponent({super.key, this.callback});
  VoidCallback? callback;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: callback ?? () => Navigator.pop(context),
        child: Container(
            padding: EdgeInsets.all(10),
            decoration: ShapeDecoration(
                color: Color(0xFF1C2240), shape: CircleBorder()),
            child: SvgPicture.asset('assets/icons/arrow-left.svg')));
  }
}
