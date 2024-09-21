import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/entities/firebase/firebase_user.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/customer_repository.dart';

class GetDriverRideUsecase {
  CustomerRepository customerRepository;
  GetDriverRideUsecase(this.customerRepository);

  Either<Failure, Stream<FirebaseUser>> call(String id) {
    return customerRepository.getDriverRide(id);
  }
}
