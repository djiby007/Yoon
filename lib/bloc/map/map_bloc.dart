///  Gère la logique d'affichage et d'interaction avec la carte

import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../repository/location_repository.dart';

part 'map_event.dart';
part 'map_state.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final LocationRepository locationRepository;

  MapBloc({required this.locationRepository}) : super(MapInitial());

  @override
  Stream<MapState> mapEventToState(
      MapEvent event,
      ) async* {
    if (event is MapStarted) {
      yield* _mapStartedToState();
    }
  }

  Stream<MapState> _mapStartedToState() async* {
    try {
      yield MapLoading();
      final LatLng position = await locationRepository.getCurrentLocation();
      yield MapLoaded(position: position);
    } catch (e) {
      yield MapError("Couldn't fetch location");
    }
  }
}
