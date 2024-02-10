import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/views/screens/home/scroll_controller/home_screen_controller_first.dart';
import 'package:flutter_client_mobile/views/screens/home/scroll_controller/home_screen_controller_second.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';

import '../../widgets/home_screen/NotifButton.dart';
import '../../widgets/home_screen/menu_button.dart';
import 'maps/map_widget_screen.dart';

class HomePageScreenMap extends StatefulWidget {
  @override
  _HomePageScreenMapState createState() => _HomePageScreenMapState();
}

class _HomePageScreenMapState extends State<HomePageScreenMap> {
  final panelController = PanelController();
  final double tabBarHeight = 80;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: MenuButton(),
      actions: [
        const NotifButton(),
      ],
    ),
    body: SlidingUpPanel(
      controller: panelController,
      maxHeight: MediaQuery.of(context).size.height - tabBarHeight,
      panelBuilder: (scrollController) => buildSlidingPanel(
        scrollController: scrollController,
        panelController: panelController,
      ),
      body: MapWidgetScreen(),
    ),
  );

  Widget buildSlidingPanel({
    required PanelController panelController,
    required ScrollController scrollController,}) =>
      DefaultTabController(
        length: 2,
        child: Scaffold(
        /*  appBar: buildTabBar(
            onClicked: panelController.open,
          ),*/
          body: TabBarView(
            children: [
              HomeScreenYoonFirst(scrollController: scrollController),
              HomeScreenYoonSecond(scrollController: scrollController,),
            ],
          ),
        ),
      );

/*  Widget buildTabBar({
    required VoidCallback onClicked,
  }) =>
      PreferredSize(
        preferredSize: Size.fromHeight(tabBarHeight - 8),
        child: GestureDetector(
          onTap: onClicked,
          child: AppBar(
            title: buildDragIcon(), // Icon(Icons.drag_handle),
            centerTitle: true,
            bottom: TabBar(
              tabs: [
                Tab(child: Text('')),
                Tab(child: Text('')),
              ],
            ),
          ),
        ),
      );

  Widget buildDragIcon() => Container(
    decoration: BoxDecoration(
      color: Colors.black.withOpacity(0.3),
      borderRadius: BorderRadius.circular(8),
    ),
    width: 40,
    height: 8,
  );*/
}