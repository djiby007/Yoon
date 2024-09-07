import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/maps_repository.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class GetPlaceDetailsUsecase {
  GetPlaceDetailsUsecase(this.mapsRepository);
  MapsRepository mapsRepository;

  Future<Either<Failure, LatLng>> call(String placeId) {
    return mapsRepository.getPlaceDetails(placeId);
  }
}
