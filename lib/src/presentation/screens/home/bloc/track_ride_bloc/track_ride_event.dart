// ignore_for_file: must_be_immutable

part of 'track_ride_bloc.dart';

@immutable
sealed class TrackRideEvent {}

class WaitDriverEvent extends TrackRideEvent {
  WaitDriverEvent({required this.driverId, required this.origin});
  String driverId;
  LatLng origin;
}

class RideStartEvent extends TrackRideEvent {}
