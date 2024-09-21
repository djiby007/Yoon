// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place_element.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place_type.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/customer/add_favorite_places_usecase.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/presentation/screens/favorite_places/dialog/add_place_dialog.dart';
import 'package:flutter_client_mobile/src/presentation/screens/favorite_places/widgets/place_it_maps_widget.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_google_places/flutter_google_places.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class FavHeader extends StatelessWidget {
  FavHeader({super.key, this.home, this.work});
  Place? home;
  Place? work;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      GestureDetector(
          onTap: home != null ? null : () => addFav(context, PlaceType.HOME),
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
          onTap: work != null ? null : () => addFav(context, PlaceType.WORK),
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

  addFav(BuildContext context, PlaceType type) async {
    var searchResult = await PlacesAutocomplete.show(
        context: context,
        overlayBorderRadius: BorderRadius.circular(20),
        apiKey: dotenv.get('API_MAP_KEY'),
        mode: Mode.overlay, // Mode.fullscreen
        language: "fr",
        logo: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              SvgPicture.asset('assets/logo/logo.svg', width: 80)
            ])),
        hint: 'Rechercher un lieu',
        types: [],
        region: 'SN',
        strictbounds: false,
        components: []);

    if (searchResult != null) {
      var resultPosition = await Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  PlaceItMapsWidget(placeId: searchResult.placeId!),
              fullscreenDialog: true,
              barrierDismissible: true));
      if (resultPosition is LatLng) {
        await sl<AddFavoritePlacesUsecase>().call(
            name: '${searchResult.description}',
            location: resultPosition,
            address: '${searchResult.description}',
            placeType: type);
        var placeElement = PlaceElement(
            latitude: resultPosition.latitude,
            longitude: resultPosition.longitude,
            type: type.name);
        type == PlaceType.HOME
            ? home = Place(
                label: '${searchResult.description}', places: [placeElement])
            : work = Place(
                label: '${searchResult.description}', places: [placeElement]);

        showDialog(context: context, builder: (context) => AddPlaceDialog());
      }
    }
  }
}
