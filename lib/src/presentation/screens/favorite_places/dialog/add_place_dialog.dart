import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/components/custom_dialog_component.dart';

class AddPlaceDialog extends StatelessWidget {
  const AddPlaceDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomDialogComponent(
        child: Container(
            padding:
                const EdgeInsets.only(top: 6, bottom: 23, left: 16, right: 16),
            decoration: ShapeDecoration(
                color: Color(0xFF15CF74),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                shadows: [
                  BoxShadow(
                      color: Color(0x0C000000),
                      blurRadius: 30,
                      offset: Offset(0, 0),
                      spreadRadius: 4)
                ]),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                  width: 44,
                  height: 4,
                  decoration: ShapeDecoration(
                      color: Color(0xFFD7D7D7),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)))),
              const SizedBox(height: 30),
              SizedBox(height: 30),
              Container(
                  padding: EdgeInsets.all(23),
                  decoration: ShapeDecoration(
                      color: Colors.white, shape: CircleBorder()),
                  child: Icon(Icons.check_circle_outline_rounded,
                      size: 46, color: Color(0xFF2DA771))),
              SizedBox(height: 20),
              Text('Enregistré !',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Color(0xFF1C2240),
                      fontSize: 24,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w700,
                      height: 0.04,
                      letterSpacing: -0.36)),
              SizedBox(height: 18),
              Text('Lieu sauvegardé avec succès',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w400,
                      height: 0,
                      letterSpacing: -0.21)),
              SizedBox(height: 20),
              GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                      height: 50,
                      alignment: Alignment.center,
                      decoration: ShapeDecoration(
                          color: Color(0xFF1C2240),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(90))),
                      child: Text('Commander Yoon',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontFamily: 'Outfit',
                              fontWeight: FontWeight.w400,
                              height: 0,
                              letterSpacing: -0.27))))
            ])));
  }
}
