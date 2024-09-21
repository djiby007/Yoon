import 'package:bloc/bloc.dart';
import 'package:flutter_client_mobile/src/domaine/entities/firebase/firebase_user.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/customer/get_driver_ride_usecase.dart';
import 'package:meta/meta.dart';

part 'track_ride_event.dart';
part 'track_ride_state.dart';

class TrackRideBloc extends Bloc<TrackRideEvent, TrackRideState> {
  GetDriverRideUsecase getDriverRideUsecase;
  TrackRideBloc({required this.getDriverRideUsecase})
      : super(TrackRideInitial()) {
    on<WaitDriverEvent>(_onWaitDriverEvent);
  }

  _onWaitDriverEvent(
      WaitDriverEvent event, Emitter<TrackRideState> emit) async {
    emit(TrackRideLoading());
    var result = getDriverRideUsecase(event.driverId);
    result.fold((l) {}, (r) {
      emit(WaitingDriver(r));
    });
  }
}
