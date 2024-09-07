import 'package:dio/dio.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place.dart';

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

  Future<String> getTotalRewards(token) async {
    dio.options.headers['Authorization'] = 'Bearer $token';

    final response = await dio.get('/customer/rewards');
    var json = response.data;

    print(json);

    return json['totalReward'];
  }
}
