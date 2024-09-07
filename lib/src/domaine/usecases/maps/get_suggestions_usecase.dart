import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/entities/google/predication.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/maps_repository.dart';

class GetSuggestionsUsecase {
  GetSuggestionsUsecase(this.mapsRepository);
  MapsRepository mapsRepository;

  Future<Either<Failure, List<Predicaiton>>> call(String input) {
    return mapsRepository.getSuggestions(input);
  }
}
