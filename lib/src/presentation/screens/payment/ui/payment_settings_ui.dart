import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/components/back_btn_component.dart';
import 'package:flutter_client_mobile/src/presentation/components/icon_notification_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/app_bar_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/payment/ui/add_payment_methode_ui.dart';
import 'package:flutter_client_mobile/src/presentation/screens/rewards/dto/option_dto.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaymentSettingsUI extends StatefulWidget {
  const PaymentSettingsUI({super.key});

  @override
  State<PaymentSettingsUI> createState() => _PaymentSettingsUIState();
}

class _PaymentSettingsUIState extends State<PaymentSettingsUI> {
  OptionDto? paymentSelected;
  List<OptionDto> paymentMethods = [
    OptionDto(
        callback: () {},
        icon: 'assets/logo/Visa.png',
        color: Color(0xFF15CF74),
        title: 'Fatou GUEYE',
        subTitle: '****  ****  ****  1234'),
    OptionDto(
        callback: () {},
        icon: 'assets/logo/OM.png',
        color: Colors.white,
        title: 'Orange Money',
        subTitle: '77 100 20 30')
  ];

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
        body: Stack(children: [
          ListView(
              padding:
                  EdgeInsets.only(top: 152, bottom: 32, left: 16, right: 16),
              children: [
                Container(
                    width: double.infinity,
                    height: 200,
                    //  margin: EdgeInsets.symmetric(horizontal: 16),
                    padding: EdgeInsets.symmetric(horizontal: 19, vertical: 15),
                    decoration: ShapeDecoration(
                        color: Color(0xFF3B46F1),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20))),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Align(
                              alignment: Alignment.topRight,
                              child: SvgPicture.asset('assets/logo/logo.svg',
                                  width: 100, height: 25, color: Colors.white)),
                          const SizedBox(height: 20),
                          Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text('SOLDE YOON',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontFamily: 'Outfit',
                                        fontWeight: FontWeight.w500,
                                        height: 0,
                                        letterSpacing: 1)),
                                const SizedBox(height: 5),
                                Text.rich(TextSpan(children: [
                                  TextSpan(
                                      text: '23 000',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 30,
                                          fontFamily: 'Outfit',
                                          fontWeight: FontWeight.w700,
                                          height: 0,
                                          letterSpacing: 1.50)),
                                  TextSpan(
                                      text: ' ',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 30,
                                          fontFamily: 'Outfit',
                                          fontWeight: FontWeight.w500,
                                          height: 0,
                                          letterSpacing: 1.50)),
                                  TextSpan(
                                      text: 'XOF',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 30,
                                          fontFamily: 'Outfit',
                                          fontWeight: FontWeight.w400,
                                          height: 0,
                                          letterSpacing: 1.50))
                                ])),
                              ]),
                          const SizedBox(height: 5),
                          Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Fatou NDIAYE',
                                    style: TextStyle(
                                        color: Colors.white
                                            .withOpacity(0.4000000059604645),
                                        fontSize: 14,
                                        fontFamily: 'Outfit',
                                        fontWeight: FontWeight.w400,
                                        height: 0,
                                        letterSpacing: 1)),
                                Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 6),
                                    clipBehavior: Clip.antiAlias,
                                    decoration: ShapeDecoration(
                                        color: Color(0xFFEAF6ED),
                                        shape: RoundedRectangleBorder(
                                            side: BorderSide(
                                                width: 1,
                                                color: Color(0xFFEAF6ED)),
                                            borderRadius:
                                                BorderRadius.circular(8))),
                                    child: Text('Principal',
                                        style: TextStyle(
                                            color: Color(0xFF15CF74),
                                            fontSize: 14,
                                            fontFamily: 'Outfit',
                                            fontWeight: FontWeight.w500,
                                            height: 0)))
                              ])
                        ])),
                const SizedBox(height: 15),
                ListView.separated(
                    padding: EdgeInsets.zero,
                    primary: false,
                    shrinkWrap: true,
                    itemBuilder: (context, index) => Container(
                        height: 80,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: ShapeDecoration(
                            color: paymentMethods[index].color,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                            shadows: [
                              BoxShadow(
                                  color: Color(0x3F2951E1),
                                  blurRadius: 8,
                                  offset: Offset(0, 2),
                                  spreadRadius: 0)
                            ]),
                        child: ListTile(
                          onTap: () {
                            setState(() {
                              paymentSelected = paymentMethods[index];
                            });
                          },
                          contentPadding: EdgeInsets.zero,
                          leading: Container(
                              width: 42,
                              height: 42,
                              decoration: ShapeDecoration(
                                  shape: CircleBorder(
                                      side: BorderSide(
                                          width: 1, color: Color(0xFF15CF74)))),
                              child: Image.asset(paymentMethods[index].icon)),
                          title: Text(paymentMethods[index].title,
                              style: TextStyle(
                                  color: paymentMethods[index].color ==
                                          Colors.white
                                      ? Color(0xFF1C2240)
                                      : Colors.white,
                                  fontSize: 16,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w600,
                                  height: 0)),
                          subtitle: Text(paymentMethods[index].subTitle,
                              style: TextStyle(
                                  color: paymentMethods[index].color ==
                                          Colors.white
                                      ? Color(0x8700093A)
                                      : Colors.white,
                                  fontSize: 14,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w400,
                                  height: 0)),
                          trailing: Container(
                              width: 24,
                              height: 24,
                              decoration: ShapeDecoration(
                                  shape: CircleBorder(
                                      side: BorderSide(
                                          width: 7,
                                          color: paymentMethods[index] ==
                                                  paymentSelected
                                              ? Color(0xFF00A0FF)
                                              : Color(0xFFE5EDF2))))),
                        )),
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 10),
                    itemCount: paymentMethods.length),
                const SizedBox(height: 35),
                Container(
                    height: 80,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                            side:
                                BorderSide(width: 1, color: Color(0xFF15CF74)),
                            borderRadius: BorderRadius.circular(20)),
                        shadows: [
                          BoxShadow(
                              color: Color(0x0A000000),
                              blurRadius: 32,
                              offset: Offset(0, 0),
                              spreadRadius: 4)
                        ]),
                    child: ListTile(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => AddPaymentMethodeUI()));
                        },
                        contentPadding: EdgeInsets.zero,
                        leading: SvgPicture.asset('assets/icons/card-add.svg',
                            color: Color(0xFF15CF74)),
                        title: Text('Ajoutez un autre moyen de paiement',
                            style: TextStyle(
                                color: Color(0xFF1C2240),
                                fontSize: 14,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w600,
                                height: 0)),
                        subtitle: Text(
                            'Carte Visa, Carte MasterCard, Prépayée...',
                            style: TextStyle(
                                color: Color(0xFF5C5C5C),
                                fontSize: 12,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w500,
                                height: 0)),
                        trailing: Icon(Icons.add_circle_outline,
                            color: Colors.black, size: 24))),
                const SizedBox(height: 10),
                Container(
                    height: 80,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: ShapeDecoration(
                        color: Color(0xFF001A72),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)),
                        shadows: [
                          BoxShadow(
                              color: Color(0x0A000000),
                              blurRadius: 32,
                              offset: Offset(0, 0),
                              spreadRadius: 4)
                        ]),
                    child: ListTile(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => PaymentSettingsUI()));
                        },
                        contentPadding: EdgeInsets.zero,
                        leading: SvgPicture.asset('assets/icons/card-add.svg',
                            color: Color(0xFF15CF74)),
                        title: Text('Recharger mon Solde Yoon',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w600,
                                height: 0)),
                        subtitle: Text('Lorem ipsum dolor',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w500,
                                height: 0)),
                        trailing: Icon(Icons.add_circle_outline,
                            color: Colors.white, size: 24))),
                const SizedBox(height: 20),
              ]),
          Positioned(
              bottom: 32,
              left: 16,
              right: 16,
              child: Container(
                  height: 50,
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                      color: Color(0xFF1C2240),
                      shadows: [
                        BoxShadow(
                            color: Colors.black26,
                            blurRadius: 15,
                            offset: Offset(0.4, 0.4),
                            spreadRadius: 4)
                      ],
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(90))),
                  child: Text('Continuer',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontFamily: 'Outfit',
                          fontWeight: FontWeight.w400,
                          height: 0,
                          letterSpacing: -0.27))))
        ]));
  }
}
