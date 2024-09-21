// ignore_for_file: must_be_immutable

import 'package:flutter/cupertino.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place_element.dart';
import 'package:flutter_client_mobile/src/presentation/screens/favorite_places/widgets/place_item_widget.dart';

class PlacesListWidget extends StatelessWidget {
  PlacesListWidget({super.key, required this.places});
  List<PlaceElement> places;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        shrinkWrap: true,
        primary: false,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) => PlaceItemWidget(place: places[index]),
        separatorBuilder: (context, index) => SizedBox(height: 10),
        itemCount: places.length);
  }
}
