import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/domaine/entities/firebase/firebase_user.dart';
import 'package:flutter_client_mobile/src/domaine/entities/orderType.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/entities/place/place_type.dart';
import 'package:flutter_client_mobile/src/domaine/entities/ride.dart';
import 'package:flutter_client_mobile/src/domaine/entities/ride_option.dart';
import 'package:flutter_client_mobile/src/domaine/entities/trip/trip.dart';
import 'package:flutter_client_mobile/src/domaine/entities/trip/trip_rate.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

abstract class CustomerRepository {
  Future<Either<Failure, String>> getRewards();
  Future<Either<Failure, bool>> addFavoritePlace(
      {required String name,
      required String address,
      required LatLng location,
      required PlaceType placeType});
  Future<Either<Failure, List<Place>>> getFavoritePlace();
  Future<Either<Failure, List<Ride>>> getRideHistory();
  Future<Either<Failure, List<RideOption>>> getOptions();
  Future<Either<Failure, String>> getRidePrice(
      {required num distance, required Ordertype orderType});
  Future<Either<Failure, Trip>> addTripRequest(
      {required Trip trip, required List<RideOption> options});
  Future<Either<Failure, bool>> rateTrip(TripRate tripRate);
  Future<Either<Failure, bool>> cancelTrip(String tripId);
  Either<Failure, Stream<FirebaseUser>> getDriverRide(String id);
}
