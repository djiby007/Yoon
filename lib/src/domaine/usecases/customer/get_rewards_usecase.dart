import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/customer_repository.dart';

class GetRewardsUsecase {
  CustomerRepository customerRepository;
  GetRewardsUsecase(this.customerRepository);

  Future<Either<Failure, String>> call() async {
    return customerRepository.getRewards();
  }
}
