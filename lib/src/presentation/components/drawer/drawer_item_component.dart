// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/components/drawer/drawer_menu_component.dart';
import 'package:flutter_svg/svg.dart';

class DrawerItemComponent extends StatelessWidget {
  DrawerItemDto drawerItemDto;

  DrawerItemComponent({required this.drawerItemDto});

  @override
  Widget build(BuildContext context) {
    return ListTile(
        onTap: drawerItemDto.callback,
        leading: Container(
            padding: EdgeInsets.all(5.33),
            decoration: ShapeDecoration(
                color: drawerItemDto.color, shape: CircleBorder()),
            child: SvgPicture.asset(drawerItemDto.icon,
                width: 21.33, height: 21.33)),
        title: Text(drawerItemDto.text,
            style: TextStyle(
                fontSize: 20,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w600,
                height: 0.07,
                letterSpacing: -0.30,
                color: Theme.of(context).colorScheme.secondary),
            textAlign: TextAlign.left));
  }
}
