// ignore_for_file: must_be_immutable

part of 'ride_bloc.dart';

@immutable
sealed class RideState {}

final class RideInitial extends RideState {}

final class RideLoadingState extends RideState {}

final class DirectionLoadedState extends RideState {
  DirectionLoadedState({required this.route, required this.destination});
  MapsRoute route;
  LatLng destination;
}

final class SettingDirectionState extends RideState {
  SettingDirectionState(
      {required this.route,
      required this.destination,
      this.price,
      required this.ordertype});
  MapsRoute route;
  LatLng destination;
  String? price;
  Ordertype ordertype;
}

final class CommandenAddedState extends RideState {
  CommandenAddedState(
      {required this.route,
      required this.destination,
      this.price,
      required this.ordertype});
  MapsRoute route;
  LatLng destination;
  String? price;
  Ordertype ordertype;
}
