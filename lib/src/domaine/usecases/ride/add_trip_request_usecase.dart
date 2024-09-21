import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/entities/ride_option.dart';
import 'package:flutter_client_mobile/src/domaine/entities/trip/trip.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/customer_repository.dart';

class AddTripRequestUsecase {
  CustomerRepository customerRepository;
  AddTripRequestUsecase(this.customerRepository);

  Future<Either<Failure, Trip>> call(
      {required Trip trip, required List<RideOption> options}) async {
    return customerRepository.addTripRequest(trip: trip, options: options);
  }
}
