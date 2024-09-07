import 'package:dio/dio.dart';
import 'package:flutter_client_mobile/src/domaine/entities/google/maps_route.dart';
import 'package:flutter_client_mobile/src/domaine/entities/google/predication.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapsDatasource {
  Dio dio;
  MapsDatasource(this.dio);
  final API_MAP_KEY = dotenv.get('API_MAP_KEY');

  Future<List<Predicaiton>> getSuggestions(String input) async {
    final String urlSuggestion =
        'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&components=country:sn&key=$API_MAP_KEY';

    final response = await dio.get(urlSuggestion);
    var json = response.data;

    List<Predicaiton> predictions = List.from(
        (json['predictions'] as List).map((e) => Predicaiton.fromJson(e)));

    return predictions;
  }

  Future<LatLng> getPlaceDetails(String placeId) async {
    final String urlPlace =
        'https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=$API_MAP_KEY';
    final response = await dio.get(urlPlace);
    var json = response.data;
    LatLng loaction = LatLng(json['result']['geometry']['location']['lat'],
        json['result']['geometry']['location']['lng']);

    return loaction;
  }

  Future<MapsRoute> getDirections(
      {required LatLng origin, required LatLng destination}) async {
    final String url =
        'https://maps.googleapis.com/maps/api/directions/json?origin=${origin.latitude},${origin.longitude}&destination=${destination.latitude},${destination.longitude}&key=$API_MAP_KEY';
    final response = await dio.get(url);

    var json = response.data;

    MapsRoute route = MapsRoute.fromJson((json['routes'] as List).first);
    return route;
  }
}
