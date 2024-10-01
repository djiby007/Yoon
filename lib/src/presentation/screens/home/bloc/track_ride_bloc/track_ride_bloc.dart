import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_client_mobile/src/domaine/entities/firebase/firebase_user.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/customer/get_driver_ride_usecase.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:meta/meta.dart';

part 'track_ride_event.dart';
part 'track_ride_state.dart';

class TrackRideBloc extends Bloc<TrackRideEvent, TrackRideState> {
  GetDriverRideUsecase getDriverRideUsecase;
  Dio dio;
  TrackRideBloc({required this.getDriverRideUsecase, required this.dio})
      : super(TrackRideInitial()) {
    on<WaitDriverEvent>(_onWaitDriverEvent);
    on<RideStartEvent>(_onRideStartEvent);
  }

  _onWaitDriverEvent(
      WaitDriverEvent event, Emitter<TrackRideState> emit) async {
    emit(TrackRideLoading());
    var result = getDriverRideUsecase(event.driverId);
    result.fold((l) {}, (r) async {
      var controller = StreamController();
      //Stream durationStream = Stream.empty();
      //durationStream = controller.stream;
      r.listen((driverEvent) async {
        var duration = await updateDriverComingDuration(
            event.origin,
            LatLng(driverEvent.localisation!.latitude,
                driverEvent.localisation!.longitude));
        controller.add(duration);
        // durationStream = controller.stream;
      });
      // durationStream = controller.stream;
      //updateDriverComingDuration(event.origin,r.)
      emit(WaitingDriver(driver: r, durationStream: controller.stream));
    });
  }

  updateDriverComingDuration(LatLng origin, LatLng driver) async {
    final API_MAP_KEY = dotenv.get('API_MAP_KEY');
    var response = await dio.get(
        'https://maps.googleapis.com/maps/api/distancematrix/json?origins=${driver.latitude},${driver.longitude}&destinations=${origin.latitude},${origin.longitude}&key=$API_MAP_KEY');
    var data = response.data;

    var duration = data['rows'][0]['elements'][0]['duration']['text'];
    return duration;
  }

  _onRideStartEvent(RideStartEvent event, Emitter<TrackRideState> emit) async {
    if (state is WaitingDriver) {
      var driverStream = (state as WaitingDriver).driver;
      emit(TrackRideStart(driverStream));
    }
  }
}
