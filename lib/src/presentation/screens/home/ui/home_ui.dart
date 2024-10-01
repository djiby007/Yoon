import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_client_mobile/src/domaine/entities/firebase/firebase_user_status.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/presentation/blocs/ride_bloc/ride_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/components/drawer/drawer_menu_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/bloc/track_ride_bloc/track_ride_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/commande/add_commande_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/app_bar_widget.dart';
import 'package:flutter_client_mobile/src/presentation/components/drawer/drawer_btn_component.dart';
import 'package:flutter_client_mobile/src/presentation/components/icon_notification_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/commande/find_destination_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/home_bottom_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/maps_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/trip/trip_widget.dart';
import 'package:flutter_client_mobile/src/utils/background_service.dart';
import 'package:flutter_map_math/flutter_geo_math.dart';

class HomeUI extends StatefulWidget {
  const HomeUI({super.key});

  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {
  late TrackRideBloc trackRideBloc;

  @override
  void initState() {
    super.initState();
    trackRideBloc = TrackRideBloc(
        dio: sl<Dio>(instanceName: 'Empty_DIO'), getDriverRideUsecase: sl());
    initialize_bg_Service();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        drawer: DrawerMenuComponent(),
        appBar: AppBarWidget(
            withBackdropFilter: false,
            padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 16, bottom: 16),
            color: Colors.transparent,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [DrawerBtnComponent(), IconNotificationComponent()])),
        body: BlocProvider.value(
            value: trackRideBloc,
            child: Stack(children: [
              MapsWidget(),
              BlocConsumer<RideBloc, RideState>(
                  builder: (context, state) {
                    if (state is DirectionLoadedState) {
                      return FindDestinationWidget();
                    }
                    if (state is SettingDirectionState) {
                      return AddCommandeWidget();
                    }
                    if (state is CommandenAddedState) {
                      return BlocProvider.value(
                          value: trackRideBloc, child: TripWidget());
                    }
                    return HomeBottomWidget();
                  },
                  listener: (context, state) {})
            ])));
  }
}
