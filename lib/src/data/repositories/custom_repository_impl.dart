import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_client_mobile/src/domaine/entities/orderType.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/core/local/local_storage.dart';
import 'package:flutter_client_mobile/src/data/datasources/customer_datasource.dart';
import 'package:flutter_client_mobile/src/data/datasources/ride_datasource.dart';
import 'package:flutter_client_mobile/src/domaine/entities/location.dart';
import 'package:flutter_client_mobile/src/domaine/entities/ride.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/customer_repository.dart';

class CustomerRepositoryImpl extends CustomerRepository {
  LocalStorage localStorage;
  RideDatasource rideDatasource;
  CustomerDatasource customerDatasource;

  CustomerRepositoryImpl(
      {required this.localStorage,
      required this.rideDatasource,
      required this.customerDatasource});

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
  Future<Either<Failure, bool>> addFavoritePlace(Location location) {
    // TODO: implement addFavoritePlace
    throw UnimplementedError();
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
}
