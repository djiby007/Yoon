import 'package:flutter_client_mobile/src/domaine/entities/ride.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/customer_repository.dart';

class GetRideHistoryUsecase {
  CustomerRepository customerRepository;
  GetRideHistoryUsecase(this.customerRepository);

  Future<List<Ride>> call() async {
    var result = await customerRepository.getRideHistory();
    return result.fold((l) => [], (r) => r);
  }
}
