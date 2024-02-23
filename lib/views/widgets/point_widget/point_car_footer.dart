import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../utils/constantColor.dart';


class CarFooterPage extends StatelessWidget {
  const CarFooterPage({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height * 0.25;

    return Container(
      width: screenWidth,
      height: screenHeight,
      decoration: const BoxDecoration(
        color: colorContainer,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
             // const SizedBox(height: 10),
              Image.asset(
                'assets/car_yoon.png',
                width: 220,
                alignment: Alignment.topLeft,
              ),
              SvgPicture.asset(
                'assets/svg/arrow_swap.svg',
               // alignment: Alignment.topRight,
              ),
              SizedBox(
                height: 5,
              )
            ],
          ),

           Padding(
             padding: const EdgeInsets.all(20.0),
             child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
    );
  }
}
