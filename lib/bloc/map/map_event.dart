///  Événements comme demander la position actuelle, ajouter un marqueur, etc.


part of 'map_bloc.dart';

abstract class MapEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class MapStarted extends MapEvent {}
