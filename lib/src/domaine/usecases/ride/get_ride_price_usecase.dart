import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/core/error/failures.dart';
import 'package:flutter_client_mobile/src/domaine/entities/orderType.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/customer_repository.dart';

class GetRidePriceUsecase {
  CustomerRepository customerRepository;
  GetRidePriceUsecase(this.customerRepository);

  Future<Either<Failure, String>> call(
      {required num distance, required Ordertype orderType}) async {
    return customerRepository.getRidePrice(
        distance: distance, orderType: orderType);
  }
}
