import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../utils/constantColor.dart';

class History extends StatelessWidget {
  final int rideCount;
  const History({super.key, required this.rideCount});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
          width: 164,
          height: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: colorHistorique,
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only( top: 15.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    SvgPicture.asset('assets/svg/historique.svg',alignment: Alignment.centerLeft),
                    const Text(
                      '03',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.bold),
                    )
                    //  SvgPicture.asset('assets/svg/gift.svg'),
                  ],
                ),
              ),
              const Padding(
                  padding: EdgeInsets.only(left: 15, top: 30),
                  child: Text(
                    'Historique des courses',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  )),
            ],
          )),
    );
  }
}
