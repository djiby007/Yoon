import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/components/back_btn_component.dart';
import 'package:flutter_client_mobile/src/presentation/components/icon_notification_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/app_bar_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/payment/dialog/save_mobile_money_dialog.dart';
import 'package:flutter_client_mobile/src/presentation/screens/rewards/dto/option_dto.dart';

class AddPaymentMethodeUI extends StatefulWidget {
  const AddPaymentMethodeUI({super.key});

  @override
  State<AddPaymentMethodeUI> createState() => _AddPaymentMethodeUIState();
}

class _AddPaymentMethodeUIState extends State<AddPaymentMethodeUI> {
  OptionDto? paymentSelected;
  List<OptionDto> paymentMethods = [
    OptionDto(
      callback: () {},
      icon: 'assets/logo/wavemoney.png',
      color: Colors.white,
      title: 'Wave',
      subTitle: '77 100 20 30',
    ),
    OptionDto(
        callback: () {},
        icon: 'assets/logo/OM.png',
        color: Colors.white,
        title: 'Orange Money',
        subTitle: '77 100 20 30'),
    OptionDto(
        callback: () {},
        icon: 'assets/logo/freemoney.png',
        color: Colors.white,
        title: 'Free Mobile',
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
          ListView.separated(
              padding:
                  EdgeInsets.only(top: 152, bottom: 32, left: 16, right: 16),
              itemBuilder: (context, index) => Container(
                  height: 100,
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
                            color: paymentMethods[index].color == Colors.white
                                ? Color(0xFF1C2240)
                                : Colors.white,
                            fontSize: 16,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w600,
                            height: 0)),
                    subtitle: Text(paymentMethods[index].subTitle,
                        style: TextStyle(
                            color: paymentMethods[index].color == Colors.white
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
                                    color:
                                        paymentMethods[index] == paymentSelected
                                            ? Color(0xFF00A0FF)
                                            : Color(0xFFE5EDF2))))),
                  )),
              separatorBuilder: (context, index) => const SizedBox(height: 10),
              itemCount: paymentMethods.length),
          Positioned(
              bottom: 32,
              left: 16,
              right: 16,
              child: GestureDetector(
                onTap: () {
                  if (paymentSelected != null) {
                    showDialog(
                        context: context,
                        builder: (context) => SaveMobileMoneyDialog(
                            option: paymentSelected!, callback: () {}));
                  }
                },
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
                            letterSpacing: -0.27))),
              ))
        ]));
  }
}
