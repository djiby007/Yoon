import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_client_mobile/src/domaine/entities/google/maps_route.dart';
import 'package:flutter_client_mobile/src/domaine/entities/orderType.dart';
import 'package:flutter_client_mobile/src/domaine/entities/ride_option.dart';
import 'package:flutter_client_mobile/src/domaine/entities/trip/trip.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/maps/get_current_location_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/maps/get_direction_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/maps/get_place_details_usecase.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/ride/add_trip_request_usecase.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:meta/meta.dart';

part 'ride_event.dart';
part 'ride_state.dart';

class RideBloc extends Bloc<RideEvent, RideState> {
  GetCurrentLocationUsecase getCurrentLocationUsecase;
  GetPlaceDetailsUsecase getPlaceDetailsUsecase;
  AddTripRequestUsecase addTripRequestUsecase;

  GetDirectionUsecase getDirectionUsecase;
  RideBloc(
      {required this.getCurrentLocationUsecase,
      required this.getPlaceDetailsUsecase,
      required this.getDirectionUsecase,
      required this.addTripRequestUsecase})
      : super(RideInitial()) {
    on<RideInitEvent>(_onRideInitEvent);
    on<LoadDirectionEvent>(_onLoadDirectionEvent);
    on<SetCommandeEvent>(_onSetCommandeEvent);
    on<AddCommandeEvent>(_onAddCommandeEvent);
  }

  _onRideInitEvent(RideInitEvent event, Emitter<RideState> emit) async {
    emit(RideInitial());
  }

  _onLoadDirectionEvent(
      LoadDirectionEvent event, Emitter<RideState> emit) async {
    emit(RideLoadingState());

    LatLng? myLocation =
        //LatLng(14.7226588, -17.467538); //
        await getCurrentLocationUsecase();

    var result = await getPlaceDetailsUsecase(event.placeId);
    LatLng? destination = result.fold((l) => null, (r) => r);

    if (myLocation != null && destination != null) {
      var rslt = await getDirectionUsecase(
          origin: myLocation, destination: destination);
      rslt.fold((left) {}, (right) {
        emit(DirectionLoadedState(
            origin: myLocation, destination: destination, route: right));
      });
    }
  }

  _onSetCommandeEvent(SetCommandeEvent event, Emitter<RideState> emit) async {
    emit(SettingDirectionState(
        route: (state as DirectionLoadedState).route,
        origin: (state as DirectionLoadedState).origin,
        destination: (state as DirectionLoadedState).destination,
        ordertype: event.ordertype,
        price: event.price,
        distance: event.distance));
  }

  _onAddCommandeEvent(AddCommandeEvent event, Emitter<RideState> emit) async {
    //TODO
    var result =
        await addTripRequestUsecase(trip: event.trip, options: event.options);

    result.fold(
      (l) {},
      (r) {
        emit(CommandenAddedState(
            route: (state as SettingDirectionState).route,
            trip: r,
            origin: (state as SettingDirectionState).origin,
            destination: (state as SettingDirectionState).destination,
            ordertype: (state as SettingDirectionState).ordertype,
            price: (state as SettingDirectionState).price));
      },
    );
  }
}
