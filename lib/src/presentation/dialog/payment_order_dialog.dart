import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/components/custom_dialog_component.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaymentOrderDialog extends StatelessWidget {
  const PaymentOrderDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomDialogComponent(
        child: Padding(
      padding: const EdgeInsets.only(top: 6,bottom: 23),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        ListTile(
            //contentPadding: EdgeInsets.zero,
            leading: SvgPicture.asset('assets/icons/profile-circle.svg'),
            title: Text('Aïssatou NDIAYE sister',
                style: TextStyle(
                    color: Color(0xFF2B2B2B),
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w600,
                    height: 0)),
            subtitle: Text('78 001 00 02',
                style: TextStyle(
                    color: Color(0xFF2B2B2B),
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                    height: 0))),
        Divider(),
        Padding(
            padding: const EdgeInsets.only(left: 15, right: 15, top: 23.5),
            child: Column(children: [
              SvgPicture.asset('assets/logo/logo.svg',
                  width: 63.28, height: 20.79),
              SizedBox(height: 19),
              Text('Demande de paiement\nde course Yoon',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Color(0xFF1C2240),
                      fontSize: 20,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w700,
                      height: 0,
                      letterSpacing: -0.30)),
              SizedBox(height: 10),
              Text.rich(
                  TextSpan(children: [
                    TextSpan(
                        text:
                            'Cette personne va recevoir une demande de paiement de ',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w300,
                            height: 0,
                            letterSpacing: -0.24)),
                    TextSpan(
                        text: '3500 Frs CFA',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w800,
                            height: 0,
                            letterSpacing: -0.24)),
                    TextSpan(
                        text: ' en votre faveur.',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w300,
                            height: 0,
                            letterSpacing: -0.24))
                  ]),
                  textAlign: TextAlign.center),
              SizedBox(height: 19),
              GestureDetector(onTap: () {
                Navigator.pop(context);
              },
                child: Container(
                    height: 58.33,
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                        color: Color(0xFF1C2240),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(90))),
                    child: Text('Envoyer la demande',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w400,
                            height: 0,
                            letterSpacing: -0.27))),
              )
            ]))
      ]),
    ));
  }
}
