import 'package:flutter/material.dart';

import '../../../utils/appIcons.dart';
import '../../../utils/constantColor.dart';

class CustomDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
      ),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: contentBox(context),
    );
  }

  contentBox(context) {
    return Stack(
      children: <Widget>[
        Container(
          padding: EdgeInsets.only(left: 20, top: 65, right: 20, bottom: 20),
          margin: EdgeInsets.only(top: 45),
          decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            color: colorPoints,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                  color: Colors.black, offset: Offset(0, 10), blurRadius: 10),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              CircleAvatar(
                backgroundColor: Colors.white,
                radius: 45,
                child: AppIcons.tick_circle,
              ),
              SizedBox(height: 15),
              Text('Félicitations !',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: colorTextPayementAdd1,
                  )),
              SizedBox(height: 15),
              Text(
                '2500 FCFA ont été ajoutés à votre Solde Yoon.\nVous pouvez les utiliser dès maintenant :',
                style: TextStyle(
                    fontSize: 14, color: Colors.white, fontFamily: 'Outfit'),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 22),
              Align(
                alignment: Alignment.center,
                child: TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text('Commander Yoon',
                      style: TextStyle(fontSize: 18, fontFamily: 'Outfit')),
                  style: TextButton.styleFrom(
                    backgroundColor: colorTextPayementAdd1,
                    primary: Colors.white,
                    minimumSize: Size(300, 50),
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(90)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
