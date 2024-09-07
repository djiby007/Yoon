import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/components/avatar_component.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DriverProfilWidget extends StatelessWidget {
  const DriverProfilWidget({super.key});

  @override
  Widget build(BuildContext context) {
    List icons = [
      {
        'icon': 'assets/icons/wifi.svg',
        'title': 'Véhicule',
        'value': 'Lorem ipsum'
      },
      {
        'icon': 'assets/icons/drop.svg',
        'title': 'Nombre de courses',
        'value': '72'
      },
      {
        'icon': 'assets/icons/personalcard.svg',
        'title': 'Matricule',
        'value': 'Y0225'
      },
      {
        'icon': 'assets/icons/car.svg',
        'title': 'Plaque d’immatriculation',
        'value': 'AA-000-DK'
      },
      {'icon': 'assets/icons/star.svg', 'title': 'Notes', 'value': '5'},
      {
        'icon': 'assets/icons/language-square.svg',
        'title': 'Langues',
        'value': 'Wolof / Français'
      },
    ];

    return SingleChildScrollView(
        //padding: EdgeInsets.only(left: 16, right: 16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      
      Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AvatarComponent(),
            SizedBox(width: 12),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text('Assane Fall',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontSize: 24,
                          fontFamily: 'Outfit',
                          fontWeight: FontWeight.w700,
                          height: 0,
                          letterSpacing: -0.36)),
                  SizedBox(height: 4),
                  Text.rich(
                    TextSpan(children: [
                      TextSpan(
                          text: 'Matricule Yoon ',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontFamily: 'Outfit',
                              fontWeight: FontWeight.w300,
                              height: 0,
                              letterSpacing: -0.24)),
                      TextSpan(
                          text: '#0000',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w500,
                            height: 0,
                            letterSpacing: -0.24,
                          ))
                    ]),
                    textAlign: TextAlign.center,
                  )
                ]))
          ]),
      SizedBox(height: 24),
      Divider(),
      SizedBox(height: 24),
      //! Action Btn
      Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [callWidget, chatWidget, rateWidget]),
      SizedBox(height: 22),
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
                        height: 0)),
                trailing: Text(icons[index]['value'],
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.w600,
                        height: 0))),
          ))),
    ]));
  }

  Widget get callWidget => Column(children: [
        Container(
            padding: EdgeInsets.all(18),
            decoration: ShapeDecoration(
                color: Color(0xFF2DA771), shape: CircleBorder()),
            child: SvgPicture.asset('assets/icons/call-calling.svg')),
        SizedBox(height: 14),
        Text('Appeler',
            style: TextStyle(
                color: Colors.black,
                fontSize: 12,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w400,
                height: 0,
                letterSpacing: -0.18))
      ]);

  Widget get chatWidget => Column(children: [
        Container(
            padding: EdgeInsets.all(18),
            decoration: ShapeDecoration(
                color: Color(0x332DA771), shape: CircleBorder()),
            child: SvgPicture.asset('assets/icons/messages.svg')),
        SizedBox(height: 14),
        Text('Message',
            style: TextStyle(
                color: Colors.black,
                fontSize: 12,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w400,
                height: 0,
                letterSpacing: -0.18))
      ]);

  Widget get rateWidget => Column(children: [
        Container(
            padding: EdgeInsets.all(18),
            decoration: ShapeDecoration(
                color: Color(0x332DA771), shape: CircleBorder()),
            child: SvgPicture.asset('assets/icons/star.svg')),
        SizedBox(height: 14),
        Text('Noté',
            style: TextStyle(
                color: Colors.black,
                fontSize: 12,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w400,
                height: 0,
                letterSpacing: -0.18))
      ]);
}
