import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/components/back_btn_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/app_bar_widget.dart';
import 'package:flutter_client_mobile/src/presentation/components/icon_notification_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/rewards/widgets/options_widget.dart';
import 'package:flutter_svg/flutter_svg.dart';

class RewardsUI extends StatefulWidget {
  const RewardsUI({super.key});

  @override
  State<RewardsUI> createState() => _RewardsUIState();
}

class _RewardsUIState extends State<RewardsUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBarWidget(
            color: Colors.transparent,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BackBtnComponent(),
                  const IconNotificationComponent()
                ])),
        body:
            ListView(padding: EdgeInsets.only(top: 152, bottom: 32), children: [
          Container(
              width: double.infinity,
              height: 150,
              margin: EdgeInsets.symmetric(horizontal: 16),
              padding: EdgeInsets.symmetric(horizontal: 19, vertical: 15),
              decoration: ShapeDecoration(
                  color: Theme.of(context).primaryColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20))),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('MES POINTS YOON',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w600,
                                  height: 0,
                                  letterSpacing: 1)),
                          Container(
                              padding: EdgeInsets.all(6),
                              decoration: ShapeDecoration(
                                  color: Color(0xFF2DA771),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6))),
                              child: SvgPicture.asset('assets/logo/logo.svg',
                                  width: 51, height: 13, color: Colors.white))
                        ]),
                    const SizedBox(height: 7.38),
                    Expanded(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                          Text('100 points',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w700,
                                  height: 0,
                                  letterSpacing: 1.50)),

                          //const SizedBox(height: 31),
                          Text('Lorem ipsum dolor',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontFamily: 'SF Pro Text',
                                  fontWeight: FontWeight.w400,
                                  height: 0,
                                  letterSpacing: 1))
                        ]))
                  ])),
          const SizedBox(height: 20),
          OptionsWidget(),
          const SizedBox(height: 20),
          Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.only(
                  top: 26, left: 18, right: 24, bottom: 26),
              clipBehavior: Clip.antiAlias,
              decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      side: BorderSide(width: 1, color: Color(0xFF15CF74)),
                      borderRadius: BorderRadius.circular(20)),
                  shadows: [
                    BoxShadow(
                        color: Color(0x0A000000),
                        blurRadius: 32,
                        offset: Offset(0, 0),
                        spreadRadius: 4)
                  ]),
              child: Row(children: [
                SvgPicture.asset('assets/icons/user-add.svg'),
                const SizedBox(width: 11),
                Expanded(
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                      Text(
                          'Invitez un ami et gagnez 500 FCFA dès sa première course !',
                          style: TextStyle(
                              color: Color(0xFF1C2240),
                              fontSize: 14,
                              fontFamily: 'Outfit',
                              fontWeight: FontWeight.w500,
                              height: 0)),
                      const SizedBox(height: 8),
                      Text.rich(TextSpan(children: [
                        TextSpan(
                            text: 'Votre code de parrainage : ',
                            style: TextStyle(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 12,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w400,
                                height: 0)),
                        TextSpan(
                            text: 'XhYgs772',
                            style: TextStyle(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 14,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w700,
                                height: 0.08))
                      ]))
                    ])),
                const SizedBox(width: 11),
                SvgPicture.asset('assets/icons/document-copy.svg')
              ])),
          const SizedBox(height: 18),
          Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              padding: EdgeInsets.symmetric(vertical: 18, horizontal: 20),
              decoration: ShapeDecoration(
                  color: Color(0xFF1DAEEF),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20))),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                              child: Image.asset(
                                  'assets/images/Car_Yoon_v1.png')),
                          SizedBox(width: 12),
                          Container(
                              padding: EdgeInsets.all(12),
                              decoration: ShapeDecoration(
                                  color: Color(0x6D000129),
                                  shape: CircleBorder()),
                              child: SvgPicture.asset(
                                  'assets/icons/transactions.svg'))
                        ]),
                    SizedBox(width: 11),
                    Text('Déplacez-vous avec Yoon',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w700,
                            height: 0,
                            letterSpacing: -0.36)),
                    SizedBox(width: 9),
                    Text(
                        'Le moyen le plus sure, le plus économique et le plus rapide pour vos déplacements dans Dakar.',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w400,
                            height: 0,
                            letterSpacing: -0.21))
                  ])),
        ]));
  }
}
