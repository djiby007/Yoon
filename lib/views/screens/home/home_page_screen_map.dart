import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/views/screens/home/scroll_controller/home_screen_controller_first.dart';
import 'package:flutter_client_mobile/views/screens/home/scroll_controller/home_screen_controller_second.dart';
import 'package:flutter_client_mobile/views/screens/profil/profil_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';
import '../../../utils/constantColor.dart';
import '../../widgets/dialog_widget/custom_dialog.dart';
import '../../widgets/drawer_menu/drawer_item.dart';
import '../fav_place/fav_place_first.dart';
import '../notification/notificationUI.dart';
import '../points/point_page_first.dart';
import '../points/point_page_second.dart';
import 'maps/map_widget_screen.dart';


class HomePageScreenMap extends StatefulWidget {
  @override
  _HomePageScreenMapState createState() => _HomePageScreenMapState();
}


class _HomePageScreenMapState extends State<HomePageScreenMap> {
  final panelController = PanelController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();


  @override
  Widget build(BuildContext context) => Scaffold(
    key: _scaffoldKey,
    appBar: AppBar(
      leading: Builder(
        builder: (context) => IconButton(
          icon: SvgPicture.asset('assets/svg/menu.svg'),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
      ),
    ),
    drawer: Drawer(
      backgroundColor: Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            child: Row(
              children: <Widget>[
                IconButton(
                  icon: SvgPicture.asset('assets/svg/fermer.svg', width: 60, height: 60),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
          DrawerItem(
           // text: 'Mon profil',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) =>  Profil_UI()),
              );
            }, iconAssetPath: 'assets/svg/profil.svg',
          ),
          Divider(),
          DrawerItem(
            iconAssetPath: 'assets/svg/lieu_favoris.svg',
           // text: 'Mes lieux favoris',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) =>  FavoritePlacesFirst()),
              );
            },
          ),
          Divider(),
          DrawerItem(
            iconAssetPath: 'assets/svg/historique_course.svg',
           // text: 'Historique des courses',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) =>  PointsPageSecond()),
              );

            },
          ),
          Divider(),
          DrawerItem(
            iconAssetPath: 'assets/svg/points.svg',
           // text: 'Mes Points / BONUS',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) =>  PointsPageFirst()),
              );
            },
          ),
          Divider(),
          DrawerItem(
            iconAssetPath: 'assets/svg/notification.svg',
           // text: '',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const NotificationPage()),
              );
            },
          ),
          Divider(),
          DrawerItem(
            iconAssetPath: 'assets/svg/settings.svg',
            //text: 'Paramètres',
            onTap: () {
              // Handle navigation
            },
          ),
          Divider(),
          DrawerItem(
            iconAssetPath: 'assets/svg/assistance.svg',
           // text: 'Assistance',
            onTap: () {

            },
          ),

          ListTile(
            title: Align(
              alignment: Alignment.bottomLeft, // Aligne le contenu de la colonne en bas à gauche
              child: Column(
                mainAxisSize: MainAxisSize.min, // Utilisez min pour prendre le moins d'espace possible
                crossAxisAlignment: CrossAxisAlignment.start, // Alignez le texte à gauche
                children: <Widget>[
                  SizedBox(
                    height: 50.0, // Hauteur du SVG
                    width: 80.0, // Largeur du SVG
                    child: SvgPicture.asset(
                      'assets/svg/yoon1.svg',
                      fit: BoxFit.contain,
                    ),
                  ),
                  Text(
                    'Yoon Client Version 1.0',
                    style: TextStyle(color: colorNameVersionDrawer,fontFamily: 'Outfit',fontSize: 14),
                  ),
                  // Pas besoin de Padding ici à moins que vous ne vouliez plus d'espace autour du texte
                ],
              ),
            ),
            onTap: () {
              // Gérer la navigation
            },
          ),

        ],
      ),
    ),

    body: SlidingUpPanel(
      controller: panelController,
      maxHeight: MediaQuery.of(context).size.height * 0.75,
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
}