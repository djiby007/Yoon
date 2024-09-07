import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/data/datasources/maps_datasource.dart';
import 'package:flutter_client_mobile/src/domaine/entities/google/maps_route.dart';
import 'package:flutter_client_mobile/src/domaine/entities/google/predication.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/maps_repository.dart';
import 'package:google_maps_flutter_platform_interface/src/types/location.dart';

class MapsRepositoryImpl extends MapsRepository {
  MapsDatasource mapsDatasource;

  MapsRepositoryImpl(this.mapsDatasource);

  @override
  Future<Either<Failure, MapsRoute>> getDirections(
      {required LatLng origin, required LatLng destination}) async {
    try {
      MapsRoute route = await mapsDatasource.getDirections(
          origin: origin, destination: destination);

      return Right(route);
    } on DioException {
      //      var json = e.response;
      return Left(ServerFailureMsg('error'));
    } catch (_) {
      return Left(ServerFailureMsg('Code Erroné'));
    }
  }

  @override
  Future<Either<Failure, LatLng>> getPlaceDetails(String placeId) async {
    try {
      LatLng location = await mapsDatasource.getPlaceDetails(placeId);

      return Right(location);
    } on DioException catch (e) {
      print(e.response);
      //      var json = e.response;
      return Left(ServerFailureMsg('error'));
    } catch (_) {
      return Left(ServerFailureMsg('Code Erroné'));
    }
  }

  @override
  Future<Either<Failure, List<Predicaiton>>> getSuggestions(
      String input) async {
    try {
      List<Predicaiton> predicaitons =
          await mapsDatasource.getSuggestions(input);

      return Right(predicaitons);
    } on DioException {
      //      var json = e.response;
      return Left(ServerFailureMsg('error'));
    } catch (_) {
      return Left(ServerFailureMsg('Code Erroné'));
    }
  }
}
