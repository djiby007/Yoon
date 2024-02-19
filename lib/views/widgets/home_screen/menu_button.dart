///A custom widget for the menu button on the top left
///Un widget personnalisé pour le bouton de menu en haut à gauche.
///
import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/utils/constantColor.dart';
import 'package:flutter_svg/svg.dart';

class MenuButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () =>
        Scaffold.of(context).openDrawer(),
      child: SvgPicture.asset('assets/svg/menu.svg'),
    );
  }
}
