import 'package:dio/dio.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place_type.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CustomerDatasource {
  Dio dio;
  CustomerDatasource(this.dio);

  Future<List<Place>> getFavoritePlace(token) async {
    dio.options.headers['Authorization'] = 'Bearer $token';

    final response = await dio.get('/customer/favorite/places');
    var json = response.data['favoritePlaces'];

    var r = List<Place>.from((json as List).map((e) => Place.fromJson(e)));
    return r;
  }

  Future<bool> addFavoritePlace(token,
      {required String name,
      required LatLng location,
      required String address,
      required PlaceType placeType}) async {
    dio.options.headers['Authorization'] = 'Bearer $token';

    final response = await dio.post('/customer/favorite/places/new', data: {
      'name': name,
      'address': address,
      'latitude': location.latitude,
      'longitude': location.longitude,
      'type': placeType.name
    });
    return response.statusCode == 200 || response.statusCode == 201;
  }

  Future<String> getTotalRewards(token) async {
    dio.options.headers['Authorization'] = 'Bearer $token';

    final response = await dio.get('/customer/rewards');
    var json = response.data;

    print(json);

    return json['totalReward'];
  }
}
