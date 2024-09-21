// ignore_for_file: must_be_immutable

part of 'ride_bloc.dart';

@immutable
sealed class RideEvent {}

class RideInitEvent extends RideEvent {
  RideInitEvent();
}

class LoadDirectionEvent extends RideEvent {
  LoadDirectionEvent(this.placeId);
  String placeId;
}

class SetCommandeEvent extends RideEvent {
  SetCommandeEvent(
      {required this.price, required this.ordertype, required this.distance});
  String price;
  Ordertype ordertype;
  num distance;
}

class AddCommandeEvent extends RideEvent {
  Trip trip;
  List<RideOption> options;
  
  AddCommandeEvent({required this.trip, required this.options});
}
