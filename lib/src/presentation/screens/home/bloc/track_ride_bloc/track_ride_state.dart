// ignore_for_file: must_be_immutable

part of 'track_ride_bloc.dart';

@immutable
sealed class TrackRideState {}

final class TrackRideInitial extends TrackRideState {}

final class TrackRideLoading extends TrackRideState {}

final class WaitingDriver extends TrackRideState {
  Stream<FirebaseUser> driver;
  Stream durationStream;
  WaitingDriver({required this.driver, required this.durationStream});
}

final class TrackRideStart extends TrackRideState {
  Stream<FirebaseUser> driver;
  TrackRideStart(this.driver);
}

final class TrackRideEnd extends TrackRideState {}
