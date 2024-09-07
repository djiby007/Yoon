import 'package:flutter/material.dart';

class AvatarComponent extends StatelessWidget {
  const AvatarComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(alignment: Alignment.bottomRight, children: [
      Container(
          padding: EdgeInsets.all(18),
          decoration: ShapeDecoration(
              shape: CircleBorder(
                  side: BorderSide(color: Color(0xFF2DA771), width: 2))),
          child: Image.network(
              'https://plus.unsplash.com/premium_photo-1683121366070-5ceb7e007a97?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8dXNlcnxlbnwwfHwwfHx8MA%3D%3D',
              width: 50,
              fit: BoxFit.cover)),
      Positioned(
          right: 10,
          child: Icon(Icons.check_circle, color: Color(0xFF2DA771), size: 18))
    ]);
  }
}
