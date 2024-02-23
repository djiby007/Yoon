import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../utils/constantColor.dart';

class DrawerItem extends StatelessWidget {
  final String iconAssetPath;
 // final String text;
  final VoidCallback onTap;

  const DrawerItem({
    required this.iconAssetPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SvgPicture.asset(
        iconAssetPath,
        width: 35.0,
        height: 35.0,
      ),
      title: Text('', style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        fontFamily: 'Outfit',
        color: colorBackground,
      ),),
      onTap: onTap,
    );
  }
}