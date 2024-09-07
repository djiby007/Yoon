// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_google_places/flutter_google_places.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FavHeader extends StatelessWidget {
  FavHeader({super.key, this.home, this.work});
  Place? home;
  Place? work;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      GestureDetector(
          onTap: /*  home != null ? null : */ () async {
        var r=    await PlacesAutocomplete.show(
                context: context,
                overlayBorderRadius: BorderRadius.circular(20),
                apiKey: dotenv.get('API_MAP_KEY'),
                mode: Mode.overlay, // Mode.fullscreen
                language: "fr",
                logo: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset('assets/logo/logo.svg', width: 80)
                        ])),
                hint: 'Rechercher un lieu',
                types: [],region: 'SN',
                strictbounds: false,
                components: []);
                print(r?.description);
                print(r?.types);
          },
          child: Container(
              padding: EdgeInsets.symmetric(vertical: 23, horizontal: 18),
              clipBehavior: Clip.antiAlias,
              decoration: ShapeDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  shadows: [
                    BoxShadow(
                        color: Color(0x0A000000),
                        blurRadius: 32,
                        offset: Offset(0, 0),
                        spreadRadius: 4)
                  ]),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset('assets/icons/house-2.svg',
                        color: Colors.white),
                    Text(
                        home != null
                            ? '${home?.places?.first.address}'
                            : 'Ajouter votre adresse de domicile',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w500,
                            height: 0.06)),
                    Icon(
                        home != null
                            ? Icons.check_circle_outline_outlined
                            : Icons.add_circle_outline_sharp,
                        color: Colors.white)
                  ]))),
      const SizedBox(height: 10),
      GestureDetector(
          onTap: work != null ? null : () {},
          child: Container(
              padding: EdgeInsets.symmetric(vertical: 23, horizontal: 18),
              clipBehavior: Clip.antiAlias,
              decoration: ShapeDecoration(
                  color: Theme.of(context).primaryColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  shadows: [
                    BoxShadow(
                        color: Color(0x0A000000),
                        blurRadius: 32,
                        offset: Offset(0, 0),
                        spreadRadius: 4)
                  ]),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset('assets/icons/building-4.svg',
                        color: Colors.white),
                    Text(
                        work != null
                            ? '${work?.places?.first.address}'
                            : 'Ajouter votre lieu de travail',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w500,
                            height: 0.06)),
                    Icon(
                        work != null
                            ? Icons.check_circle_outline_outlined
                            : Icons.add_circle_outline_sharp,
                        color: Colors.white)
                  ])))
    ]);
  }
}
