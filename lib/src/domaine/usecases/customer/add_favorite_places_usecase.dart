import 'package:flutter_client_mobile/src/domaine/entities/place/place_type.dart';
import 'package:flutter_client_mobile/src/domaine/repositories/customer_repository.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddFavoritePlacesUsecase {
  CustomerRepository customerRepository;
  AddFavoritePlacesUsecase(this.customerRepository);

  Future<bool> call(
      {required String name,
      required LatLng location,
      required String address,
      required PlaceType placeType}) async {
    var result = await customerRepository.addFavoritePlace(
        name: name,
        location: location,
        address: address,
        placeType: placeType);
    return result.fold((l) => false, (r) => r);
  }
}
