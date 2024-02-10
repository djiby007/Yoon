///Code the main screen, including AppBar, and a body containing the rest of the widgets.
///Code l'écran principal, y compris AppBar, et un corps contenant le reste des widgets.
///
///
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/views/widgets/home_screen_widget/add_paiement.dart';
import 'package:flutter_client_mobile/views/widgets/home_screen_widget/points.dart';
import 'package:flutter_svg/svg.dart';
import '../../../utils/constants.dart';
import 'NotifButton.dart';
import 'history.dart';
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
        actions: [
          const NotifButton(),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    color: colorBackground,
                    fontSize: 32,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Outfit',
                  ),
                  children: [
                    TextSpan(
                      text: "Bonjour ",
                      style: TextStyle(fontFamily: 'Outfit'),
                    ),
                    TextSpan(
                      text: "Fatou,\n",
                      style: TextStyle(
                          fontSize: 32,
                          color: colorBackground,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Outfit'),
                    ),
                    TextSpan(
                        text: "prêt pour une ",
                        style: TextStyle(
                            fontSize: 32,
                            color: colorBackground,
                            fontFamily: 'Outfit')),
                    TextSpan(
                      text: "course ?",
                      style: TextStyle(
                          fontSize: 32,
                          color: colorBackground,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Outfit'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: colorBordureTextField),
                    ),
                    labelText: 'Où allez vous ?',
                    suffixIcon: Icon(
                      Icons.search_sharp,
                    ),
                  ),

                ),
              ),
              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  History(rideCount: 3),
                  PointsCard(
                    points: 30,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                width: 364,
                height: 200,
                decoration: const BoxDecoration(
                  color: colorContainer,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        const SizedBox(height: 10),
                        Image.asset(
                          'assets/car_yoon.png',
                          width: 220,
                          alignment: Alignment.topLeft,
                        ),
                        SvgPicture.asset(
                          'assets/svg/arrow_swap.svg',
                          alignment: Alignment.topRight,
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Text(
                            'Déplacez-vous avec Yoon',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Outfit'),
                          ),
                          Text(
                            'Le moyen le plus sure, le plus économique et le plus rapide \n'
                            'pour vos déplacements dans Dakar.',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Outfit'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const PayementAdd()
            ],
          ),
        ),
      ),
    );
  }
}
