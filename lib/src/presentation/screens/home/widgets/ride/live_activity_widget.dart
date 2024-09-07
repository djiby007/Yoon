// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/ride/live_driving_card_widget.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LiveActivityWidget extends StatelessWidget {
  LiveActivityWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      minChildSize: 0.4,
      initialChildSize: 0.6,
      maxChildSize: 0.9,
      builder: (context, scrollController) => Container(
          padding:
              EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom + 5),
          alignment: Alignment.bottomCenter,
          child: Container(
              clipBehavior: Clip.antiAlias,
              //padding: EdgeInsets.only(bottom: 18, left: 16, right: 16, top: 6),
              margin: EdgeInsets.only(left: 16, right: 16),
              /* margin: EdgeInsets.only(
                        bottom: MediaQuery.paddingOf(context).bottom + 5), */
              width: double.infinity,
              decoration: ShapeDecoration(
                  color: Color(0xFF15CF74),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  shadows: [
                    BoxShadow(
                        color: Color(0x0A000000),
                        blurRadius: 32,
                        offset: Offset(0, 0),
                        spreadRadius: 4)
                  ]),
              child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(children: [
                    Padding(
                        padding: EdgeInsets.only(left: 16, right: 16, top: 18),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Conseils :',
                                  style: TextStyle(
                                      color: Color(0xFF1C2240),
                                      fontSize: 18,
                                      fontFamily: 'Outfit',
                                      fontWeight: FontWeight.w700,
                                      height: 0)),
                              SizedBox(height: 10),
                              Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                        child: Text(
                                            'N\'oubliez pas d\'attacher votre ceinture, on tient à vous !',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 16,
                                                fontFamily: 'Outfit',
                                                fontWeight: FontWeight.w500,
                                                height: 0))),
                                    Container(
                                        padding: EdgeInsets.all(8),
                                        decoration: ShapeDecoration(
                                            color: Color(0xFFDE0000),
                                            shape: CircleBorder()),
                                        child: SvgPicture.asset(
                                            'assets/icons/Belt.svg'))
                                  ]),
                            ])),
                    SizedBox(height: 21),
                    bottomWidget()
                  ])))),
    );
  }

  Widget bottomWidget() => Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      padding: EdgeInsets.only(left: 16, right: 16, top: 5, bottom: 18),
      decoration: ShapeDecoration(
          color: Color(0xFFF8F8F8),
          shape: RoundedRectangleBorder(
              side: BorderSide(width: 1, color: Color(0xFF15CF74)),
              borderRadius: BorderRadius.circular(20))),
      child: Column(children: [
        Container(
            width: 44,
            height: 4,
            decoration: ShapeDecoration(
                color: Color(0xFFE8E8E8),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)))),
        SizedBox(height: 21),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          SvgPicture.asset('assets/logo/logo.svg', width: 102, height: 26.12),
          Container(
              padding: EdgeInsets.all(8),
              decoration: ShapeDecoration(
                  color: Color(0xFF15CF74), shape: CircleBorder()),
              child: Icon(Icons.access_time_rounded,
                  color: Colors.white, size: 30))
        ]),
        SizedBox(height: 21),
        Text('Votre destination dans 37 mins...',
            style: TextStyle(
                color: Color(0xFF1C2240),
                fontSize: 20,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w700,
                height: 0,
                letterSpacing: -0.30)),
        SizedBox(height: 11),
        Divider(),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text.rich(TextSpan(children: [
            TextSpan(
                text: 'Yoon ',
                style: TextStyle(
                    color: Color(0xFF294B7D),
                    fontSize: 14,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w700,
                    height: 0,
                    letterSpacing: -0.21)),
            TextSpan(
                text: 'Véhicule électrique',
                style: TextStyle(
                    color: Color(0xFF294B7D),
                    fontSize: 14,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w500,
                    height: 0,
                    letterSpacing: -0.21))
          ])),
          Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              clipBehavior: Clip.antiAlias,
              decoration: ShapeDecoration(
                  color: Color(0xFFEFF4FE),
                  shape: RoundedRectangleBorder(
                      side: BorderSide(width: 1, color: Color(0xFFEFF4FE)),
                      borderRadius: BorderRadius.circular(8))),
              child: Text('AA - 000 - DK',
                  style: TextStyle(
                      color: Color(0xFF001A72),
                      fontSize: 14,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w500,
                      height: 0)))
        ]),
        SizedBox(height: 17),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('N° Matricule du Chauffeur :',
              style: TextStyle(
                  color: Color(0xFF294B7D),
                  fontSize: 14,
                  fontFamily: 'Outfit',
                  fontWeight: FontWeight.w500,
                  height: 0,
                  letterSpacing: -0.21)),
          Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              clipBehavior: Clip.antiAlias,
              decoration: ShapeDecoration(
                  color: Color(0xFF276EF1),
                  shape: RoundedRectangleBorder(
                      side: BorderSide(width: 1, color: Color(0xFF175BCC)),
                      borderRadius: BorderRadius.circular(8))),
              child: Text('CYN012',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Color(0xFFEFF4FE),
                      fontSize: 14,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w500,
                      height: 0)))
        ]),
        SizedBox(height: 12),
        Divider(),
        SizedBox(height: 19),
        //! Payment
        Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset('assets/icons/card.svg',
                  color: Color(0xFFA6A4A4)),
              SizedBox(width: 11),
              Expanded(
                  child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text('Paiement par Carte Bancaire',
                        style: TextStyle(
                            color: Color(0xFFA6A4A4),
                            fontSize: 14,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w600,
                            height: 0)),
                    const SizedBox(height: 2),
                    Text('****   ****   ****   1234',
                        style: TextStyle(
                            color: Color(0xFFA6A4A4),
                            fontSize: 12,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w500,
                            height: 0))
                  ])),
              SizedBox(width: 11),
              SvgPicture.asset('assets/icons/arrow-circle-down.svg',
                  color: Color(0xFFA6A4A4))
            ]),
        SizedBox(height: 17),
        Divider(),
        SizedBox(height: 13),
        LiveDrivingCardWidget()
      ]));
}
