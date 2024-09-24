// ignore_for_file: must_be_immutable

part of 'track_ride_bloc.dart';

@immutable
sealed class TrackRideEvent {}

class WaitDriverEvent extends TrackRideEvent {
  WaitDriverEvent(this.driverId);
  String driverId;
}

class RideStartEvent extends TrackRideEvent {}
