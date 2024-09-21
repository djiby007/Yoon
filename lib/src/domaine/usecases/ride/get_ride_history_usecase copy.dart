import 'package:flutter_client_mobile/src/domaine/entities/ride_option.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/customer_repository.dart';

class GetRideOptionsUsecase {
  CustomerRepository customerRepository;
  GetRideOptionsUsecase(this.customerRepository);

  Future<List<RideOption>> call() async {
    var result = await customerRepository.getOptions();
    return result.fold((l) => [], (r) => r);
  }
}
