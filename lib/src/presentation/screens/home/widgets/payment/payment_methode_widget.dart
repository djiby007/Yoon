import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/payment/add_card_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/payment/ui/payment_settings_ui.dart';
import 'package:flutter_client_mobile/src/presentation/utils/utils_function.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';

class PaymentMethodeWidget extends StatelessWidget {
  const PaymentMethodeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        padding: EdgeInsets.only(left: 16, right: 16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Container(
              width: double.infinity,
              height: 90,
              padding: EdgeInsets.symmetric(vertical: 13, horizontal: 15),
              decoration: ShapeDecoration(
                  color: Color(0xFF15CF74),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16))),
              child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                      //padding: EdgeInsets.all(10),
                      width: 40,
                      height: 45,
                      child: Stack(alignment: Alignment.topRight, children: [
                        Positioned(
                            left: 0,
                            bottom: 0,
                            child: Container(
                                width: 36.98,
                                height: 38,
                                decoration: ShapeDecoration(
                                    color: Color(0xFF2D4A9A),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(10))))),
                        Icon(Icons.circle, color: Color(0xFFFFA500))
                      ])),
                  title: Opacity(
                      opacity: 0.90,
                      child: Text('Gagnez des points avec Yoon !',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontFamily: 'Outfit',
                              fontWeight: FontWeight.w700,
                              height: 0,
                              letterSpacing: -0.14))),
                  subtitle: Text(
                      'Vous gagnez des points à chaque fois que vous preniez Yoon',
                      style: TextStyle(
                          color: Color(0xFF1C2240),
                          fontSize: 12,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w400,
                          height: 0)),
                  trailing: Container(
                      padding: EdgeInsets.all(8),
                      decoration: ShapeDecoration(
                          color: Color(0xFF2D4A9A), shape: CircleBorder()),
                      child: Icon(Icons.arrow_forward_ios_rounded,
                          color: Colors.white)))),
          const SizedBox(height: 10),
          Container(
              width: double.infinity,
              padding: EdgeInsets.only(top: 6, bottom: 18, left: 16, right: 16),
              clipBehavior: Clip.antiAlias,
              decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      side: BorderSide(width: 1, color: Color(0xFF15CF74)),
                      borderRadius: BorderRadius.circular(20)),
                  shadows: [
                    BoxShadow(
                        color: Color(0x0C000000),
                        blurRadius: 30,
                        offset: Offset(0, 0),
                        spreadRadius: 4)
                  ]),
              child: Column(children: [
                Container(
                    width: 44,
                    height: 4,
                    decoration: ShapeDecoration(
                        color: Color(0xFFD7D7D7),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)))),
                SizedBox(height: 17),
                Container(
                    padding: EdgeInsets.all(23),
                    decoration: ShapeDecoration(
                        color: Color(0x332DA771), shape: CircleBorder()),
                    child: SvgPicture.asset('assets/icons/card-add.svg',
                        width: 46, height: 46)),
                SizedBox(height: 12),
                Text('Choisissez votre\nméthode de paiement',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Color(0xFF1C2240),
                        fontSize: 28,
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.w700,
                        height: 0,
                        letterSpacing: -0.42)),
                SizedBox(height: 12),
                SizedBox(
                    width: 267,
                    child: Text(
                        'Payer comme vous voulez ! Yoon s\'adapte à vos préférences.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w300,
                            height: 0,
                            letterSpacing: -0.24))),
                SizedBox(height: 12),
                ListTile(
                    onTap: () {},
                    contentPadding: EdgeInsets.zero,
                    leading: SvgPicture.asset('assets/icons/empty-wallet.svg'),
                    title: Text('Paiement en Cash',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w600,
                            height: 0)),
                    subtitle: Text('FCFA, Euro et Dollar acceptés',
                        style: TextStyle(
                            color: Color(0xFF6F7071),
                            fontSize: 12,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w500,
                            height: 0)),
                    trailing: Container(
                        decoration: ShapeDecoration(
                            shape: CircleBorder(
                                side: BorderSide(
                                    width: 7, color: Color(0xFF00A0FF)))),
                        child:
                            Icon(Icons.circle, color: Colors.white, size: 12))),
                Divider(height: 0),
                ListTile(
                    onTap: () => showModal(
                        context: context, height: 55.h, child: AddCardWidget()),
                    contentPadding: EdgeInsets.zero,
                    leading: SvgPicture.asset('assets/icons/card.svg',
                        color: Color(0xFF00A0FF)),
                    title: Text('Par Carte Bancaire',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w600,
                            height: 0)),
                    subtitle: Text('Carte Visa, Mastercard, Prépayée...',
                        style: TextStyle(
                            color: Color(0xFF6F7071),
                            fontSize: 12,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w500,
                            height: 0)),
                    trailing: Icon(Icons.add_circle_outline,
                        color: Colors.black, size: 24)),
                Divider(height: 0),
                ListTile(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => PaymentSettingsUI()));
                    },
                    contentPadding: EdgeInsets.zero,
                    leading: SvgPicture.asset('assets/icons/card-add.svg',
                        color: Color(0xFF15CF74)),
                    title: Text('Ajouter un moyen de paiement',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w600,
                            height: 0)),
                    subtitle: Text('Mobile Money (OM, Wave, Free Money...)',
                        style: TextStyle(
                            color: Color(0xFF6F7071),
                            fontSize: 12,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w500,
                            height: 0)),
                    trailing: Icon(Icons.add_circle_outline,
                        color: Colors.black, size: 24))
              ]))
        ]));
  }
}
