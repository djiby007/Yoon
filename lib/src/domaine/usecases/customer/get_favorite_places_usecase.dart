import 'package:flutter_client_mobile/src/domaine/entities/place/place.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/customer_repository.dart';

class GetFavoritePlacesUsecase {
  CustomerRepository customerRepository;
  GetFavoritePlacesUsecase(this.customerRepository);

  Future<List<Place>> call() async {
    var result = await customerRepository.getFavoritePlace();
    return result.fold((l) => [], (r) => r);
  }
}
