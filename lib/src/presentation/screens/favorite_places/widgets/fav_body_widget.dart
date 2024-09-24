import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/customer/get_favorite_places_usecase.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/presentation/screens/favorite_places/widgets/fav_header.dart';
import 'package:flutter_client_mobile/src/presentation/screens/favorite_places/widgets/places_list_widget.dart';

class FavBodyWidget extends StatelessWidget {
  const FavBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
        future: sl<GetFavoritePlacesUsecase>().call(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            var data = snapshot.data!;
            
            Place? home =
                data.where((element) => element.label == 'HOME').isNotEmpty
                    ? data.where((element) => element.label == 'HOME').first
                    : null;
            Place? work =
                data.where((element) => element.label == 'WORK').isNotEmpty
                    ? data.where((element) => element.label == 'WORK').first
                    : null;
            List<Place> others =
                data.where((element) => element.label == 'OTHER').toList();
            return ListView(
                padding:
                    EdgeInsets.only(top: 152, left: 16, right: 16, bottom: 132),
                children: [
                  FavHeader(home: home, work: work),
                  SizedBox(height: 60),
                  Text('Autres lieux enregistrés',
                      style: TextStyle(
                          color: Color(0xFF1C2240),
                          fontSize: 24,
                          fontFamily: 'Outfit',
                          fontWeight: FontWeight.w700,
                          height: 0.04,
                          letterSpacing: -0.36)),
                  SizedBox(height: 24),
                  if(others.isNotEmpty)
                  PlacesListWidget(places: others.first.places??[])
                ]);
          }
          return Center(child: CircularProgressIndicator());
        });
  }
}
