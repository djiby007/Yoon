import 'package:dio/dio.dart';
import 'package:flutter_client_mobile/src/domaine/entities/ride.dart';
import 'package:flutter_client_mobile/src/domaine/entities/ride_option.dart';
import 'package:flutter_client_mobile/src/domaine/entities/trip/trip.dart';
import 'package:flutter_client_mobile/src/domaine/entities/trip/trip_rate.dart';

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
    print(json);
    return json['price'].toString();
  }

  Future<List<RideOption>> getOptions(token) async {
    dio.options.headers['Authorization'] = 'Bearer $token';

    final response = await dio.get('/options');
    var json = response.data;
    return List<RideOption>.from(
        (json['options'] as List).map((e) => RideOption.fromJson(e)));
  }

  Future<bool> cancelTrip(token, tripId) async {
    dio.options.headers['Authorization'] = 'Bearer $token';

    final response = await dio.get('/trip/request/cancel/$tripId');

    return response.statusCode == 200 || response.statusCode == 201;
  }

  Future<Trip> addTripRequest(token, Trip trip) async {
    dio.options.headers['Authorization'] = 'Bearer $token';
    print(trip.toJson());
    final response = await dio.post('/trip/request', data: {
      ...trip.toJson(),
      "pickupAddress": "123 Market St, San Francisco, CA 94105",
      "dropOffAddress": "456 Elm St, San Francisco, CA 94109",
    });
    var json = response.data;
    print(json);
    return Trip.fromJson(json);
  }

  Future<bool> rateTrip(token, TripRate tripRate) async {
    dio.options.headers['Authorization'] = 'Bearer $token';

    final response = await dio.post('/trip/rate', data: tripRate.toJson());
    return response.statusCode == 200 || response.statusCode == 201;
  }
}
