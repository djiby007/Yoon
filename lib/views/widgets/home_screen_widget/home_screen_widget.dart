///Code the main screen, including AppBar, and a body containing the rest of the widgets.
///Code l'écran principal, y compris AppBar, et un corps contenant le reste des widgets.
///
///
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'menu_button.dart';


class HomeScreenWidget extends StatefulWidget {
  const HomeScreenWidget({super.key});

  @override
  State<HomeScreenWidget> createState() => _HomeScreenWidgetState();
}

class _HomeScreenWidgetState extends State<HomeScreenWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(),
      appBar: AppBar(
        leading: MenuButton(),
        title: Text('Yoon Ride-Sharing'),
      ),
      body: Stack(
        children: <Widget>[
          Container(
            // Placeholder for map image
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/map_placeholder.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Column(
            children: <Widget>[
              SearchBar(),
              SizedBox(height: 20),
              Expanded(
                child: ListView(
                  children: <Widget>[
                   // RideHistoryCard(),
                   // PointsCard(),
                  ],
                ),
              ),
            //  RideOptionCard(),
            ],
          ),
        ],
      ),
    );
  }
}
