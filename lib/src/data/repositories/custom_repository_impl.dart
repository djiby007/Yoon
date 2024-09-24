import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_client_mobile/src/data/datasources/firebase_datasource.dart';
import 'package:flutter_client_mobile/src/domaine/entities/firebase/firebase_user.dart';
import 'package:flutter_client_mobile/src/domaine/entities/orderType.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/core/local/local_storage.dart';
import 'package:flutter_client_mobile/src/data/datasources/customer_datasource.dart';
import 'package:flutter_client_mobile/src/data/datasources/ride_datasource.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place_type.dart';
import 'package:flutter_client_mobile/src/domaine/entities/ride.dart';
import 'package:flutter_client_mobile/src/domaine/entities/ride_option.dart';
import 'package:flutter_client_mobile/src/domaine/entities/trip/trip.dart';
import 'package:flutter_client_mobile/src/domaine/entities/trip/trip_rate.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/customer_repository.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CustomerRepositoryImpl extends CustomerRepository {
  LocalStorage localStorage;
  RideDatasource rideDatasource;
  CustomerDatasource customerDatasource;
  FirebaseDatasource firebaseDatasource;

  CustomerRepositoryImpl(
      {required this.localStorage,
      required this.rideDatasource,
      required this.customerDatasource,
      required this.firebaseDatasource});

  @override
  Future<Either<Failure, List<Ride>>> getRideHistory() async {
    try {
      var token = localStorage.getToken();
      List<Ride> results = await rideDatasource.getHistory(token);

      return Right(results);
    } on DioException catch (e) {
      print(e.message);
      //      var json = e.response;
      return Left(AuthFailure('error'));
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> addFavoritePlace(
      {required String name,
      required LatLng location,
      required String address,
      required PlaceType placeType}) async {
    try {
      var token = localStorage.getToken();

      bool results = await customerDatasource.addFavoritePlace(token,
          name: name,
          location: location,
          address: address,
          placeType: placeType);

      return Right(results);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        print('unAuth');
      }
      //      var json = e.response;
      return Left(AuthFailure('error'));
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<Place>>> getFavoritePlace() async {
    try {
      var token = localStorage.getToken();

      List<Place> results = await customerDatasource.getFavoritePlace(token);

      return Right(results);
    } on DioException {
      //      var json = e.response;
      return Left(AuthFailure('error'));
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, String>> getRewards() async {
    try {
      var token = localStorage.getToken();

      String results = await customerDatasource.getTotalRewards(token);

      return Right(results);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        print('unAuth');
      }
      //      var json = e.response;
      return Left(AuthFailure('error'));
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, String>> getRidePrice(
      {required num distance, required Ordertype orderType}) async {
    try {
      var token = localStorage.getToken();

      String results = await rideDatasource.getPrice(token,
          distance: distance, orderType: orderType.name);
      return Right(results);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        print('unAuth');
      }
      //      var json = e.response;
      return Left(AuthFailure('error'));
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<RideOption>>> getOptions() async {
    try {
      var token = localStorage.getToken();
      List<RideOption> results = await rideDatasource.getOptions(token);

      return Right(results);
    } on DioException catch (e) {
      print(e.message);
      //      var json = e.response;
      return Left(AuthFailure('error'));
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Trip>> addTripRequest(
      {required Trip trip, required List<RideOption> options}) async {
    try {
      var token = localStorage.getToken();

      trip.options = options.map((e) => e.code).join(',');

      var results = await rideDatasource.addTripRequest(token, trip);

      return Right(results);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        print('unAuth');
      }
      //      var json = e.response;
      return Left(AuthFailure('error'));
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> cancelTrip(String tripId) async {
    try {
      var token = localStorage.getToken();
      var results = await rideDatasource.cancelTrip(token, tripId);

      return Right(results);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        print('unAuth');
      }
      //      var json = e.response;
      return Left(AuthFailure('error'));
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> rateTrip(TripRate tripRate) async {
    try {
      var token = localStorage.getToken();

      var results = await rideDatasource.rateTrip(token, tripRate);

      return Right(results);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        print('unAuth');
      }
      //      var json = e.response;
      return Left(AuthFailure('error'));
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  @override
  Either<Failure, Stream<FirebaseUser>> getDriverRide(String id) {
    try {
      Stream<FirebaseUser> result = firebaseDatasource.getDriverRide(id);
      return Right(result);
    } catch (_) {
      return Left(FirebaseFailure());
    }
  }
}
