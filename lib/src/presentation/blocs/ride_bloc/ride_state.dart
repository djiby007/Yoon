// ignore_for_file: must_be_immutable

part of 'ride_bloc.dart';

@immutable
sealed class RideState {}

final class RideInitial extends RideState {}

final class RideLoadingState extends RideState {}

final class DirectionLoadedState extends RideState {
  DirectionLoadedState(
      {required this.route, required this.destination, required this.origin});
  MapsRoute route;
  LatLng destination;
  LatLng origin;
}

final class SettingDirectionState extends RideState {
  SettingDirectionState(
      {required this.route,
      required this.origin,
      required this.destination,
      required this.price,
      required this.distance,
      required this.ordertype});
  MapsRoute route;
  LatLng origin;
  LatLng destination;
  String price;
  num distance;
  Ordertype ordertype;
}

final class CommandenAddedState extends RideState {
  CommandenAddedState(
      {required this.route,
      required this.trip,
      required this.origin,
      required this.destination,
      required this.price,
      required this.ordertype});
  MapsRoute route;
  Trip trip;
  LatLng destination;
  LatLng origin;
  String price;
  Ordertype ordertype;
}
