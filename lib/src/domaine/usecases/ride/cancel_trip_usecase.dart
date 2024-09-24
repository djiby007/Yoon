import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/customer_repository.dart';

class CancelTripUsecase {
  CustomerRepository customerRepository;
  CancelTripUsecase(this.customerRepository);

  Future<Either<Failure, bool>> call(String tripId) async {
    return customerRepository.cancelTrip(tripId);
  }
}
