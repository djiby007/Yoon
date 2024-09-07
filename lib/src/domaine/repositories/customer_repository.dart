import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/domaine/entities/orderType.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/entities/location.dart';
import 'package:flutter_client_mobile/src/domaine/entities/ride.dart';

abstract class CustomerRepository {
  Future<Either<Failure, String>> getRewards();
  Future<Either<Failure, bool>> addFavoritePlace(Location location);
  Future<Either<Failure, List<Place>>> getFavoritePlace();
  Future<Either<Failure, List<Ride>>> getRideHistory();
  Future<Either<Failure, String>> getRidePrice({required num distance, required Ordertype orderType});
}
