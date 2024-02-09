///A custom widget for the menu button on the top left
///Un widget personnalisé pour le bouton de menu en haut à gauche.
///
import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/utils/constants.dart';

class MenuButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      color: colorBackground,
      icon: Icon(Icons.menu,color: colorWhite,),
      onPressed: () => Scaffold.of(context).openDrawer(),
    );
  }
}
