import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place_type.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/customer/add_favorite_places_usecase.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/presentation/components/back_btn_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/favorite_places/dialog/add_place_dialog.dart';
import 'package:flutter_client_mobile/src/presentation/screens/favorite_places/widgets/fav_body_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/favorite_places/widgets/place_it_maps_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/app_bar_widget.dart';
import 'package:flutter_client_mobile/src/presentation/components/icon_notification_component.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_google_places/flutter_google_places.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class FavoritePlacesUI extends StatefulWidget {
  const FavoritePlacesUI({super.key});

  @override
  State<FavoritePlacesUI> createState() => _FavoritePlacesUIState();
}

class _FavoritePlacesUIState extends State<FavoritePlacesUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBarWidget(
            color: Colors.transparent,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: [
                    BackBtnComponent(),
                    Container(margin: EdgeInsets.only(right: 25)),
                    Text('Lieux Favoris',
                        style: TextStyle(
                            color: Color(0xFF1C2240),
                            fontSize: 24,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w700,
                            height: 0.04,
                            letterSpacing: -0.36))
                  ]),
                  const IconNotificationComponent()
                ])),
        body: Stack(children: [
          FavBodyWidget(),
          Positioned(
              bottom: MediaQuery.paddingOf(context).bottom + 32,
              left: 16,
              right: 16,
              child: GestureDetector(
                  onTap: () async {
                    await addFav(context, PlaceType.OTHER);
                    setState(() {});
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
                      child: Text('Ajouter un lieu',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontFamily: 'Outfit',
                              fontWeight: FontWeight.w400,
                              height: 0,
                              letterSpacing: -0.27)))))
        ]));
  }

  Future addFav(BuildContext context, PlaceType type) async {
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

        showDialog(context: context, builder: (context) => AddPlaceDialog());
      }
    }
  }
}
