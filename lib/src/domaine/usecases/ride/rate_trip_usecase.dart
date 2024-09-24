import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/entities/trip/trip_rate.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/customer_repository.dart';

class RateTripUsecase {
  CustomerRepository customerRepository;
  RateTripUsecase(this.customerRepository);

  Future<Either<Failure, bool>> call(TripRate tripRate) async {
    return customerRepository.rateTrip(tripRate);
  }
}
