import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/entities/google/maps_route.dart';
import 'package:flutter_client_mobile/src/domaine/entities/google/predication.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

abstract class MapsRepository {
  Future<Either<Failure, List<Predicaiton>>> getSuggestions(String input);
  Future<Either<Failure, LatLng>> getPlaceDetails(String placeId);
  Future<Either<Failure, MapsRoute>> getDirections(
      {required LatLng origin, required LatLng destination});
}
