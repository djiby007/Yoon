import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/maps/get_current_location_usecase.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/presentation/blocs/ride_bloc/ride_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/components/drawer/drawer_menu_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/commande/add_commande_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/app_bar_widget.dart';
import 'package:flutter_client_mobile/src/presentation/components/drawer/drawer_btn_component.dart';
import 'package:flutter_client_mobile/src/presentation/components/icon_notification_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/commande/find_destination_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/home_bottom_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/maps_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/commande/final_commande_widget.dart';
import 'package:flutter_client_mobile/src/presentation/utils/background_service.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class HomeUI extends StatefulWidget {
  const HomeUI({super.key});

  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {
  LatLng _initialPosition = LatLng(14.6928, -17.4467);
  String _initialPolylinePoints = '';
  LatLng? destination;
  @override
  void initState() {
    super.initState();
    initialize_bg_Service();
    getCurrentLocation();
  }

  getCurrentLocation() async {
    //WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
    _initialPosition = (await sl<GetCurrentLocationUsecase>().call())!;
    setState(() {});
    print('initial $_initialPosition');
    //});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        drawer: DrawerMenuComponent(),
        appBar: AppBarWidget(
            padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 16, bottom: 16),
            color: Colors.transparent,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [DrawerBtnComponent(), IconNotificationComponent()])),
        body: Stack(children: [
          MapsWidget(
              currentLocation: _initialPosition,
              destiantion: destination,
              polylinePoints: _initialPolylinePoints),
          BlocConsumer<RideBloc, RideState>(
              builder: (context, state) {
                if (state is DirectionLoadedState) {
                  if (destination != state.destination) {
                    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
                      _initialPolylinePoints =
                          state.route.overviewPolyline?.points ?? '';
                      destination = state.destination;
                      setState(() {});
                    });
                  }
                  return FindDestinationWidget();
                }
                if (state is SettingDirectionState) {
                  return AddCommandeWidget();
                }
                if (state is CommandenAddedState) {
                  return FinalCommandeWidget();
                }
                return HomeBottomWidget();
              },
              listener: (context, state) {})
        ]));
  }
}
