import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/components/back_btn_component.dart';
import 'package:flutter_client_mobile/src/presentation/components/icon_notification_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/app_bar_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/rewards/dialog/convertion_dialog.dart';
import 'package:flutter_client_mobile/src/presentation/screens/rewards/dto/option_dto.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ConvertionUI extends StatefulWidget {
  const ConvertionUI({super.key});

  @override
  State<ConvertionUI> createState() => _ConvertionUIState();
}

class _ConvertionUIState extends State<ConvertionUI> {
  OptionDto? _optionDto;
  List<OptionDto> points = [
    OptionDto(
        callback: () {},
        icon: 'assets/icons/driving.svg',
        color: Color(0xFF00A0FF),
        title: '50 Points !',
        subTitle: 'Lorem ipsum dolor '),
    OptionDto(
        callback: () {},
        icon: 'assets/icons/driving.svg',
        color: Color(0xFF15CF74),
        title: '75 Points !',
        subTitle: 'Lorem ipsum dolor '),
    OptionDto(
        callback: () {},
        icon: 'assets/icons/driving.svg',
        color: Color(0xFFFF9C00),
        title: '100 Points !',
        subTitle: 'Lorem ipsum dolor '),
  ];

  List<OptionDto> options = [
    OptionDto(
      callback: () {},
      icon: 'assets/icons/driving.svg',
      color: Color(0xFFEBF6FF),
      title: 'Mes Points',
      subTitle: 'XXX Points',
    ),
    OptionDto(
        callback: () {},
        icon: 'assets/icons/receipt-disscount.svg',
        color: Color(0xffE8FFEB),
        title: 'Lorem ipsum',
        subTitle: '2500 frs')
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
        body: ListView(
            padding: EdgeInsets.only(top: 152, bottom: 32, left: 16, right: 16),
            children: [
              Container(
                  width: double.infinity,
                  height: 150,
                  //  margin: EdgeInsets.symmetric(horizontal: 16),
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
                                          borderRadius:
                                              BorderRadius.circular(6))),
                                  child: SvgPicture.asset(
                                      'assets/logo/logo.svg',
                                      width: 51,
                                      height: 13,
                                      color: Colors.white))
                            ]),
                        const SizedBox(height: 7.38),
                        Expanded(
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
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
              ListView.separated(
                  padding: EdgeInsets.zero,
                  primary: false,
                  shrinkWrap: true,
                  itemBuilder: (context, index) => Container(
                      height: 80,
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: ShapeDecoration(
                          color: Colors.white,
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
                              _optionDto = points[index];
                            });
                          },
                          contentPadding: EdgeInsets.zero,
                          leading: Container(
                              width: 32,
                              height: 32,
                              decoration: ShapeDecoration(
                                  color: points[index].color,
                                  shape: CircleBorder())),
                          title: Text(points[index].title,
                              style: TextStyle(
                                  color: Color(0xFF1C2240),
                                  fontSize: 16,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w600,
                                  height: 0)),
                          subtitle: Text(points[index].subTitle,
                              style: TextStyle(
                                  color: Color(0x8700093A),
                                  fontSize: 14,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w400,
                                  height: 0)),
                          trailing: Icon(
                              _optionDto == points[index]
                                  ? Icons.circle
                                  : Icons.circle_outlined,
                              color: Color(0xFF829BF6)))),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                  itemCount: points.length),
              const SizedBox(height: 20),
              Stack(alignment: Alignment.center, children: [
                GridView.count(
                    padding: EdgeInsets.zero,
                    primary: false,
                    shrinkWrap: true,
                    crossAxisCount: 2,
                    crossAxisSpacing: 20,
                    childAspectRatio: 1.3,
                    children: List.generate(options.length,
                        (index) => optionWidget(options[index]))),
                Container(
                    padding: EdgeInsets.all(12),
                    decoration: ShapeDecoration(
                        color: Color(0xFF000129), shape: CircleBorder()),
                    child: SvgPicture.asset('assets/icons/transactions.svg'))
              ]),
              const SizedBox(height: 30),
              GestureDetector(
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (context) => ConvertionDialog());
                },
                child: Container(
                    width: double.infinity,
                    height: 50,
                    alignment: Alignment.center,
                    decoration: ShapeDecoration(
                        color: Color(0xFF1C2240),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(90))),
                    child: Text('Convertir mes points Yoon',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w400,
                            height: 0,
                            letterSpacing: -0.27))),
              )
            ]));
  }

  Widget optionWidget(OptionDto option) => Container(
      padding: EdgeInsets.only(top: 16, left: 30, right: 30, bottom: 16),
      decoration: ShapeDecoration(
          color: option.color,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        SvgPicture.asset(option.icon),
        const SizedBox(height: 11),
        Text(option.title,
            style: TextStyle(
                color: Color(0xFF616161),
                fontSize: 14,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w400,
                height: 0,
                letterSpacing: 0.25)),
        const SizedBox(height: 3),
        Text(option.subTitle,
            style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w600,
                height: 0,
                letterSpacing: 0.10))
      ]));
}

class PointDto {
  String icon;
  String title;
  String subTitle;
  Color color;

  PointDto(
      {required this.icon,
      required this.color,
      required this.title,
      required this.subTitle});
}
