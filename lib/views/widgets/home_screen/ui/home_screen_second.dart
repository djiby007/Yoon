///Code the main screen, including AppBar, and a body containing the rest of the widgets.
///Code l'écran principal, y compris AppBar, et un corps contenant le reste des widgets.
///
///
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/views/widgets/point_widget/point_car_footer.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../utils/constantColor.dart';
import '../NotifButton.dart';
import '../add_paiement.dart';
import '../history.dart';
import '../menu_button.dart';
import '../points.dart';

class HomeScreenSecond extends StatefulWidget {
  final ScrollController scrollController;

  const HomeScreenSecond({super.key, required this.scrollController});

  @override
  State<HomeScreenSecond> createState() => _HomeScreenSecondState();
}

class _HomeScreenSecondState extends State<HomeScreenSecond> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                      borderSide:
                          const BorderSide(color: colorBordureTextField),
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
              CarFooterPage(),
              const SizedBox(height: 20),
              const PayementAdd()
            ],
          ),
        ),
      ),
    );
  }
}
