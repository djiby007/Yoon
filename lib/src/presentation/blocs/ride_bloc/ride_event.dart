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
  SetCommandeEvent({required this.price, required this.ordertype});
  String price;
  Ordertype ordertype;
}

class AddCommandeEvent extends RideEvent {
  AddCommandeEvent();
}
