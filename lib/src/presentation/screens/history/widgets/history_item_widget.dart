// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/domaine/entities/ride.dart';
import 'package:flutter_client_mobile/src/presentation/screens/history/ui/history_details_ui.dart';
import 'package:flutter_client_mobile/src/presentation/utils/utils_function.dart';

class HistoryItemWidget extends StatelessWidget {
  HistoryItemWidget({super.key, required this.ride});
  Ride ride;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => HistoryDetailsUI(ride: ride))),
        child: Container(
            width: 363,
            height: 152,
            clipBehavior: Clip.antiAlias,
            padding: EdgeInsets.only(top: 18, left: 21, right: 18, bottom: 18),
            decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                    side: BorderSide(
                        width: 1, color: Theme.of(context).primaryColor),
                    borderRadius: BorderRadius.circular(12)),
                shadows: [
                  BoxShadow(
                      color: Color(0x0A000000),
                      blurRadius: 32,
                      offset: Offset(0, 0),
                      spreadRadius: 4)
                ]),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(ride.rideDestinationAddress ?? '-',
                            style: TextStyle(
                                color: Color(0xFF1C2240),
                                fontSize: 20,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w700,
                                height: 0,
                                letterSpacing: -0.30)),
                        Container(margin: EdgeInsets.only(bottom: 13)),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                  formatDate(
                                      date: ride.rideDate!,
                                      withTime: false,
                                      locale: 'fr_FR'),
                                  style: TextStyle(
                                      color: Color(0xFF494949),
                                      fontSize: 18,
                                      fontFamily: 'Outfit',
                                      fontWeight: FontWeight.w400,
                                      height: 0.05,
                                      letterSpacing: -0.27)),
                              Text('${ride.priceStr}',
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                      color: Color(0xFF294B7D),
                                      fontSize: 18,
                                      fontFamily: 'Outfit',
                                      fontWeight: FontWeight.w700,
                                      height: 0,
                                      letterSpacing: -0.27)),
                            ]),
                      ]),
                  Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${ride.rideStartTime}  -  ${ride.rideEndTime}',
                            style: TextStyle(
                                color: Color(0xFFA2A2A2),
                                fontSize: 14,
                                fontFamily: 'Helvetica Neue',
                                fontWeight: FontWeight.w400,
                                height: 0,
                                letterSpacing: -0.21)),
                        Text('${ride.rideDuration}',
                            textAlign: TextAlign.right,
                            style: TextStyle(
                                color: Color(0xFF6F7071),
                                fontSize: 14,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w400,
                                height: 0,
                                letterSpacing: -0.21))
                      ])
                ])));
  }
}
