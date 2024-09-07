import 'package:dio/dio.dart';
import 'package:flutter_client_mobile/src/domaine/entities/ride.dart';

class RideDatasource {
  Dio dio;
  RideDatasource(this.dio);

  Future<List<Ride>> getHistory(token) async {
    dio.options.headers['Authorization'] = 'Bearer $token';

    final response = await dio.get('/customer/ride/history');
    var json = response.data;
    return List<Ride>.from((json as List).map((e) => Ride.fromJson(e)));
  }

  Future<String> getPrice(token,
      {required num distance, required String orderType}) async {
    dio.options.headers['Authorization'] = 'Bearer $token';

    final response =
        await dio.get('/price?distance=$distance&orderType=$orderType');
    var json = response.data;
    return json['price'].toString();
  }
}
