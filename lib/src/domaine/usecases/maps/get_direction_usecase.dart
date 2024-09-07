import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/entities/google/maps_route.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/maps_repository.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class GetDirectionUsecase {
  GetDirectionUsecase(this.mapsRepository);
  MapsRepository mapsRepository;

  Future<Either<Failure, MapsRoute>> call(
      {required LatLng origin, required LatLng destination}) {
    return mapsRepository.getDirections(
        origin: origin, destination: destination);
  }
}
