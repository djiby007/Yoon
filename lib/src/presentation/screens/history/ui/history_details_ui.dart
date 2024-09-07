// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/domaine/entities/ride.dart';
import 'package:flutter_client_mobile/src/presentation/components/back_btn_component.dart';
import 'package:flutter_client_mobile/src/presentation/components/icon_notification_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/app_bar_widget.dart';
import 'package:flutter_client_mobile/src/presentation/utils/utils_function.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HistoryDetailsUI extends StatelessWidget {
  HistoryDetailsUI({super.key, required this.ride});
  Ride ride;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.grey.shade400,
        extendBodyBehindAppBar: true,
        appBar: AppBarWidget(
            color: Colors.transparent,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: [
                    BackBtnComponent(),
                    Container(margin: EdgeInsets.only(right: 16)),
                    Text('Détails de la course',
                        style: TextStyle(
                            color: Color(0xFF1C2240),
                            fontSize: 24,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w700,
                            height: 0.04,
                            letterSpacing: -0.36))
                  ]),
                  const IconNotificationComponent()
                ])),
        body: ListView(
            padding: EdgeInsets.only(top: 152, left: 16, right: 16, bottom: 32),
            children: [
              Container(
                  clipBehavior: Clip.antiAlias,
                  padding:
                      EdgeInsets.only(top: 36, left: 21, right: 16, bottom: 31),
                  decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                          side: BorderSide(width: 1, color: Color(0xFF15CF74)),
                          borderRadius: BorderRadius.circular(12)),
                      shadows: [
                        BoxShadow(
                            color: Color(0x0A000000),
                            blurRadius: 32,
                            offset: Offset(0, 0),
                            spreadRadius: 4)
                      ]),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SvgPicture.asset('assets/logo/logo.svg',
                                        width: 102, height: 26.12),
                                    const SizedBox(width: 13),
                                    Container(
                                        height: 32,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8),
                                        alignment: Alignment.center,
                                        clipBehavior: Clip.antiAlias,
                                        decoration: ShapeDecoration(
                                            color: Color(0xFFEFF4FE),
                                            shape: RoundedRectangleBorder(
                                                side: BorderSide(
                                                    width: 1,
                                                    color: Color(0xFFEFF4FE)),
                                                borderRadius:
                                                    BorderRadius.circular(8))),
                                        child: Text('${ride.rideId}',
                                            style: TextStyle(
                                                color: Color(0xFF1C2240),
                                                fontSize: 14,
                                                fontFamily: 'Outfit',
                                                fontWeight: FontWeight.w500,
                                                height: 0.10)))
                                  ]),
                              Image.asset('assets/images/Car_Yoon_v1.png',
                                  width: 110, height: 44)
                            ]),
                        Container(margin: EdgeInsets.only(bottom: 16)),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text( formatDate(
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
                        Container(margin: EdgeInsets.only(bottom: 16)),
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
                            ]),
                        Divider(height: 35),
                        Container(margin: EdgeInsets.only(bottom: 16)),
                        Text('${ride.rideDestinationAddress}',
                            style: TextStyle(
                                color: Color(0xFF0F172A),
                                fontSize: 18,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w400,
                                height: 0.05,
                                letterSpacing: -0.27)),
                        Container(margin: EdgeInsets.only(bottom: 16)),
                        Divider(),
                        Container(margin: EdgeInsets.only(bottom: 16)),
                        Text('${ride.ridePickupAddress}',
                            style: TextStyle(
                                color: Color(0xFF0F172A),
                                fontSize: 18,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w400,
                                height: 0.05,
                                letterSpacing: -0.27)),
                        Container(margin: EdgeInsets.only(bottom: 16)),
                        Divider(),
                        Container(margin: EdgeInsets.only(bottom: 16)),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Coût de la course',
                                  style: TextStyle(
                                      color: Color(0xFF0F172A),
                                      fontSize: 18,
                                      fontFamily: 'Outfit',
                                      fontWeight: FontWeight.w400,
                                      height: 0.05,
                                      letterSpacing: -0.27)),
                              Text('${ride.priceStr}',
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                      color: Color(0xFF001A72),
                                      fontSize: 18,
                                      fontFamily: 'Outfit',
                                      fontWeight: FontWeight.w700,
                                      height: 0.05,
                                      letterSpacing: -0.27))
                            ]),
                        Container(margin: EdgeInsets.only(bottom: 16)),
                        Divider(),
                        Container(margin: EdgeInsets.only(bottom: 16)),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Paiement',
                                  style: TextStyle(
                                      color: Color(0xFF001A72),
                                      fontSize: 18,
                                      fontFamily: 'Outfit',
                                      fontWeight: FontWeight.w400,
                                      height: 0.05,
                                      letterSpacing: -0.27)),
                              Text('${ride.paymentMethod}',
                                  textAlign: TextAlign.right,
                                  style: TextStyle(
                                      color: Color(0xFF294B7D),
                                      fontSize: 18,
                                      fontFamily: 'Outfit',
                                      fontWeight: FontWeight.w700,
                                      height: 0.05,
                                      letterSpacing: -0.27))
                            ])
                      ])),
              const SizedBox(height: 20),
              Container(
                  padding:
                      EdgeInsets.only(top: 36, left: 21, right: 16, bottom: 31),
                  clipBehavior: Clip.antiAlias,
                  decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                          side: BorderSide(width: 1, color: Color(0xFF15CF74)),
                          borderRadius: BorderRadius.circular(12)),
                      shadows: [
                        BoxShadow(
                            color: Color(0x0A000000),
                            blurRadius: 32,
                            offset: Offset(0, 0),
                            spreadRadius: 4)
                      ]),
                  child: Column(children: [
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Détails du véhicule',
                              style: TextStyle(
                                  color: Color(0xFF15CF74),
                                  fontSize: 24,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w700,
                                  height: 0,
                                  letterSpacing: -0.36)),
                          Container(
                              height: 32,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              alignment: Alignment.center,
                              clipBehavior: Clip.antiAlias,
                              decoration: ShapeDecoration(
                                  color: Color(0xFFEFF4FE),
                                  shape: RoundedRectangleBorder(
                                      side: BorderSide(
                                          width: 1, color: Color(0xFFEFF4FE)),
                                      borderRadius: BorderRadius.circular(8))),
                              child: Text('${ride.rideId}',
                                  style: TextStyle(
                                      color: Color(0xFF1C2240),
                                      fontSize: 14,
                                      fontFamily: 'Outfit',
                                      fontWeight: FontWeight.w500,
                                      height: 0.10)))
                        ]),
                    const SizedBox(height: 16),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Immatriculation',
                              style: TextStyle(
                                  color: Color(0xFF0F172A),
                                  fontSize: 18,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w400,
                                  height: 0,
                                  letterSpacing: -0.27)),
                          Text('${ride.carPlateNumber}',
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                  color: Color(0xFF001A72),
                                  fontSize: 18,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w700,
                                  height: 0,
                                  letterSpacing: -0.27))
                        ]),
                    const SizedBox(height: 16),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Chauffeur',
                              style: TextStyle(
                                  color: Color(0xFF0F172A),
                                  fontSize: 18,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w400,
                                  height: 0,
                                  letterSpacing: -0.27)),
                          Text('${ride.driverId}',
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                  color: Color(0xFF001A72),
                                  fontSize: 18,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w700,
                                  height: 0,
                                  letterSpacing: -0.27))
                        ])
                  ]))
            ]));
  }
}
