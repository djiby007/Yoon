import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DrawerBtnComponent extends StatelessWidget {
  const DrawerBtnComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
          Scaffold.of(context).openDrawer();
        },
        child: Container(
            margin: EdgeInsets.only(left: 16),
            padding: EdgeInsets.all(10),
            decoration: ShapeDecoration(shadows: [
              BoxShadow(
                  offset: Offset(0.4, 0.4),
                  color: Colors.black,
                  blurRadius: 3,
                  spreadRadius: 1)
            ], color: Color(0xFF1C2240), shape: CircleBorder()),
            child: SvgPicture.asset('assets/icons/menu.svg')));
  }
}
