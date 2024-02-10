import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class NotifButton extends StatelessWidget {
  const NotifButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
      },
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SvgPicture.asset('assets/svg/notification.svg'),
      ),
    );
  }
}
