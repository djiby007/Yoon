// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/blocs/ride_bloc/ride_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/bloc/track_ride_bloc/track_ride_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/ride/live_activity_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/trip/waiting_ride_widget.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TripWidget extends StatefulWidget {
  TripWidget({super.key});

  @override
  State<TripWidget> createState() => _TripWidgetState();
}

class _TripWidgetState extends State<TripWidget> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TrackRideBloc, TrackRideState>(
        builder: (context, state) {
          if (state is TrackRideInitial) {
            WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
              //TODO Changer l'id par l'ID du chaffeur
              Future.delayed(
                  Duration(seconds: 3),
                  () => context.read<TrackRideBloc>().add(WaitDriverEvent(
                      driverId: '221778218837',
                      origin: (context.read<RideBloc>().state
                              as CommandenAddedState)
                          .origin)));
            });
          }
          if (state is TrackRideStart) return LiveActivityWidget();
          //TODO si state = end => noter la course

          return WaitingRideWidget();
        },
        listener: (context, state) {});
  }
}
