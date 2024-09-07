import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/components/avatar_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/driver_profil_widget.dart';
import 'package:flutter_client_mobile/src/presentation/utils/utils_function.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';
import 'package:timeline_tile/timeline_tile.dart';

class RideDetailsWidget extends StatelessWidget {
  const RideDetailsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    List icons = [
      {'icon': 'assets/icons/wifi.svg', 'title': 'wifi'},
      {'icon': 'assets/icons/drop.svg', 'title': 'drop'},
      {'icon': 'assets/icons/music.svg', 'title': 'music'},
      {'icon': 'assets/icons/wind.svg', 'title': 'wind'},
    ];

    return SingleChildScrollView(
        //padding: EdgeInsets.only(left: 16, right: 16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      
      Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Détails de la course',
                  style: TextStyle(
                      color: Color(0xFF1C2240),
                      fontSize: 24,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w700,
                      height: 0,
                      letterSpacing: -0.36)),
              SizedBox(height: 1),
              Text('Véhicule électrique (AA-000-DK)',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w300,
                      height: 0,
                      letterSpacing: -0.24))
            ]),
            Expanded(child: Image.asset('assets/images/Car_Yoon_v1.png'))
          ]),
      SizedBox(height: 8),
      Divider(),
      SizedBox(height: 8),
      //! Driver info
      Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AvatarComponent(),
            SizedBox(width: 17),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text('Chauffeur',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontFamily: 'Outfit',
                          fontWeight: FontWeight.w300,
                          height: 0,
                          letterSpacing: -0.24)),
                  SizedBox(height: 3),
                  Text('Assane Fall',
                      style: TextStyle(
                          color: Color(0xFF1C2240),
                          fontSize: 24,
                          fontFamily: 'Outfit',
                          fontWeight: FontWeight.w700,
                          height: 0,
                          letterSpacing: -0.36)),
                  SizedBox(height: 5),
                  Text('Matricule Yoon 00000',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontFamily: 'Outfit',
                          fontWeight: FontWeight.w300,
                          height: 0,
                          letterSpacing: -0.24))
                ]))
          ]),
      SizedBox(height: 17),
      //! Btn Actions
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Expanded(
            child: GestureDetector(
                onTap: () {},
                child: Container(
                    height: 44,
                    alignment: Alignment.center,
                    clipBehavior: Clip.antiAlias,
                    decoration: ShapeDecoration(
                        color: Color(0xFF15CF74),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(55))),
                    child: Text('Appeler le chauffeur',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontFamily: 'Helvetica Neue',
                            fontWeight: FontWeight.w700,
                            height: 0,
                            letterSpacing: -0.18))))),
        SizedBox(width: 20),
        Expanded(
          child: GestureDetector(
              onTap: () {
                showModal(
                    context: context,
                    height: 80.h,
                    child: DriverProfilWidget());
              },
              child: Container(
                  height: 44,
                  alignment: Alignment.center,
                  clipBehavior: Clip.antiAlias,
                  decoration: ShapeDecoration(
                      color: Color(0xFF294B7D),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(55))),
                  child: Text('Voir le profil',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontFamily: 'Helvetica Neue',
                          fontWeight: FontWeight.w700,
                          height: 0,
                          letterSpacing: -0.18)))),
        )
      ]),
      SizedBox(height: 16),
      //! Location detials
      Container(
          padding: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
          decoration: ShapeDecoration(
              color: Color(0x0C15CF74),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20))),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            TimelineTile(
                isFirst: true,
                afterLineStyle: LineStyle(thickness: 2),
                indicatorStyle: IndicatorStyle(
                    padding: EdgeInsets.only(right: 11, bottom: 1),
                    width: 30,
                    height: 30,
                    indicator: SvgPicture.asset('assets/icons/location-1.svg')),
                endChild: Container(
                    padding: EdgeInsets.symmetric(horizontal: 11),
                    alignment: Alignment.centerLeft,
                    constraints: const BoxConstraints(minHeight: 40),
                    child: Text('Parcelles Assainies U19',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w600,
                            height: 0)))),
            SizedBox(height: 3),
            GestureDetector(
                onTap: () {},
                child: TimelineTile(
                    afterLineStyle: LineStyle(thickness: 2),
                    beforeLineStyle: LineStyle(thickness: 2),
                    indicatorStyle: IndicatorStyle(
                        padding: EdgeInsets.only(bottom: 1, top: 1, right: 20),
                        width: 30,
                        height: 30,
                        indicator: Icon(Icons.add_circle,
                            color: Theme.of(context).primaryColor, size: 30)),
                    endChild: Container(
                        padding: EdgeInsets.symmetric(horizontal: 11),
                        alignment: Alignment.centerLeft,
                        constraints: const BoxConstraints(minHeight: 40),
                        child: Text('Ajouter un arrêt',
                            style: TextStyle(
                                color: Color(0xFF6F7071),
                                fontSize: 14,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w400,
                                height: 0))))),
            SizedBox(height: 3),
            TimelineTile(
                isLast: true,
                beforeLineStyle: LineStyle(thickness: 2),
                indicatorStyle: IndicatorStyle(
                    padding: EdgeInsets.only(right: 11, top: 1),
                    width: 30,
                    height: 30,
                    indicator: SvgPicture.asset('assets/icons/pin-1.svg')),
                endChild: Container(
                    padding: EdgeInsets.symmetric(horizontal: 11),
                    alignment: Alignment.centerLeft,
                    constraints: const BoxConstraints(minHeight: 40),
                    child: Text('Sea Plaza',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w600,
                            height: 0))))
          ])),
      SizedBox(height: 19),
      Text('Plus d’options',
          style: TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontFamily: 'Outfit',
              fontWeight: FontWeight.w600,
              height: 0.07)),
      SizedBox(height: 16),
      Container(
          padding: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
          decoration: ShapeDecoration(
              color: Color(0x0C15CF74),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20))),
          child: Column(
              children: List.generate(
            icons.length,
            (index) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: SvgPicture.asset(icons[index]['icon'],
                    width: 24,
                    height: 25.62,
                    color: Theme.of(context).colorScheme.secondary),
                title: Text(icons[index]['title'],
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.w400,
                        height: 0.06)),
                trailing: Icon(Icons.check_circle,
                    color: Theme.of(context).primaryColor)),
          ))),
      SizedBox(height: 12),

      Container(
          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          decoration: ShapeDecoration(
              color: Color(0xFFF3FDF8),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20))),
          child:
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Container(
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 14),
                decoration: ShapeDecoration(
                    color: Color(0xFFE8EAE9),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10))),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SvgPicture.asset('assets/icons/card.svg',
                          color: Colors.black),
                      const SizedBox(width: 11),
                      Text('Carte',
                          style: TextStyle(
                              color: Color(0xFF5C5C5C),
                              fontSize: 16,
                              fontFamily: 'Outfit',
                              fontWeight: FontWeight.w400,
                              height: 0.06)),
                      const SizedBox(width: 22),
                      Icon(Icons.keyboard_arrow_down_rounded)
                    ])),
            Text.rich(TextSpan(children: [
              TextSpan(
                  text: '3500',
                  style: TextStyle(
                      color: Color(0xFF294B7D),
                      fontSize: 18,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w800,
                      height: 0)),
              TextSpan(
                  text: ' ',
                  style: TextStyle(
                      color: Color(0xFF294B7D),
                      fontSize: 18,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w700,
                      height: 0)),
              TextSpan(
                  text: 'FCFA',
                  style: TextStyle(
                      color: Color(0xFF294B7D),
                      fontSize: 12,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w700,
                      height: 0))
            ]))
          ])),
    ]));
  }
}
