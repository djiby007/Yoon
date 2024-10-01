// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_client_mobile/src/domaine/entities/orderType.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/ride/cancel_trip_usecase.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/presentation/blocs/ride_bloc/ride_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/components/avatar_component.dart';
import 'package:flutter_client_mobile/src/presentation/components/custom_authorization_dialog_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/bloc/track_ride_bloc/track_ride_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/ride/ride_details_widget.dart';
import 'package:flutter_client_mobile/src/utils/utils_function.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';
import 'package:timeline_tile/timeline_tile.dart';

class WaitingRideWidget extends StatefulWidget {
  WaitingRideWidget({super.key});

  @override
  State<WaitingRideWidget> createState() => _WaitingRideWidgetState();
}

class _WaitingRideWidgetState extends State<WaitingRideWidget> {
  bool paymentMethod = false;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
        minChildSize: 0.3,
        initialChildSize: 0.36,
        maxChildSize: 0.75,
        builder: (context, scrollController) =>
            BlocConsumer<RideBloc, RideState>(listener: (context, state) {
              // TODO: implement listener
            }, builder: (context, state) {
              var realState = state as CommandenAddedState;
              return Container(
                  margin: EdgeInsets.only(left: 16, right: 16, bottom: 24),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          width: 1, color: Theme.of(context).primaryColor),
                      boxShadow: [
                        BoxShadow(
                            color: Color(0x0A000000),
                            blurRadius: 32,
                            offset: Offset(0, 0),
                            spreadRadius: 4)
                      ]),
                  alignment: Alignment.bottomCenter,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: SingleChildScrollView(
                        controller: scrollController,
                        physics: ClampingScrollPhysics(),
                        child: Container(
                            clipBehavior: Clip.antiAlias,
                            padding: EdgeInsets.only(
                                bottom: 18, left: 16, right: 16, top: 6),
                            decoration: ShapeDecoration(
                                color: Colors.white,
                                shape: RoundedRectangleBorder(
                                    side: BorderSide(
                                        width: 1,
                                        color: Theme.of(context).primaryColor),
                                    borderRadius: BorderRadius.circular(20)),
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
                                  Center(
                                      child: Container(
                                          width: 44,
                                          height: 4,
                                          decoration: ShapeDecoration(
                                              color: Color(0xFFD7D7D7),
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20))))),
                                  SizedBox(height: 13),
                                  Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        StreamBuilder(
                                            stream: getDurationStream(),
                                            builder: (context, snapshot) {
                                              String? duration;
                                              print(snapshot.data);
                                              if (snapshot.hasData &&
                                                  snapshot.data != null) {
                                                duration = snapshot.data;
                                              }
                                              return Text(
                                                  'Le ${realState.ordertype == Ordertype.RIDE ? 'chauffeur' : 'livreur'} arrive \ndans ${duration ?? 'un instant...'} ',
                                                  style: TextStyle(
                                                      color: Color(0xFF1C2240),
                                                      fontSize: 24,
                                                      fontFamily: 'Outfit',
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      height: 0,
                                                      letterSpacing: -0.36));
                                            }),
                                        Expanded(
                                            child: Image.asset(
                                                'assets/images/${realState.ordertype == Ordertype.RIDE ? 'Car_Yoon_v1' : 'Scooter_Yoon'}.png'))
                                      ]),
                                  SizedBox(height: 8),
                                  Text(
                                      '${realState.ordertype == Ordertype.RIDE ? 'Véhicule' : 'Scooter'} électrique (${realState.trip.driverMatriculate})',
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontFamily: 'Outfit',
                                          fontWeight: FontWeight.w300,
                                          height: 0,
                                          letterSpacing: -0.24)),
                                  SizedBox(height: 8),
                                  Divider(),
                                  SizedBox(height: 8),
                                  Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        driverInfoWidget,
                                        callWidget,
                                        chatWidget
                                      ]),
                                  SizedBox(height: 16),
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 4, horizontal: 16),
                                      decoration: ShapeDecoration(
                                          color: Color(0x0C15CF74),
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20))),
                                      child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            TimelineTile(
                                                isFirst: true,
                                                afterLineStyle:
                                                    LineStyle(thickness: 2),
                                                indicatorStyle: IndicatorStyle(
                                                    padding: EdgeInsets.only(
                                                        right: 11, bottom: 1),
                                                    width: 30,
                                                    height: 30,
                                                    indicator: SvgPicture.asset(
                                                        'assets/icons/location-1.svg')),
                                                endChild: Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 11),
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    constraints:
                                                        const BoxConstraints(
                                                            minHeight: 40),
                                                    child: Text(
                                                        '${realState.trip.pickupAddress}',
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 14,
                                                            fontFamily:
                                                                'Outfit',
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            height: 0)))),
                                            SizedBox(height: 3),
                                            GestureDetector(
                                                onTap: () {},
                                                child: TimelineTile(
                                                    afterLineStyle:
                                                        LineStyle(thickness: 2),
                                                    beforeLineStyle:
                                                        LineStyle(thickness: 2),
                                                    indicatorStyle: IndicatorStyle(
                                                        padding: EdgeInsets.only(
                                                            bottom: 1,
                                                            top: 1,
                                                            right: 20),
                                                        width: 30,
                                                        height: 30,
                                                        indicator: Icon(Icons.add_circle,
                                                            color: Theme.of(context)
                                                                .primaryColor,
                                                            size: 30)),
                                                    endChild: Container(
                                                        padding: EdgeInsets.symmetric(
                                                            horizontal: 11),
                                                        alignment: Alignment
                                                            .centerLeft,
                                                        constraints:
                                                            const BoxConstraints(
                                                                minHeight: 40),
                                                        child: Text('Ajouter un arrêt',
                                                            style: TextStyle(color: Color(0xFF6F7071), fontSize: 14, fontFamily: 'Outfit', fontWeight: FontWeight.w400, height: 0))))),
                                            SizedBox(height: 3),
                                            TimelineTile(
                                                isLast: true,
                                                beforeLineStyle:
                                                    LineStyle(thickness: 2),
                                                indicatorStyle: IndicatorStyle(
                                                    padding: EdgeInsets.only(
                                                        right: 11, top: 1),
                                                    width: 30,
                                                    height: 30,
                                                    indicator: SvgPicture.asset(
                                                        'assets/icons/pin-1.svg')),
                                                endChild: Container(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 11),
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    constraints:
                                                        const BoxConstraints(
                                                            minHeight: 40),
                                                    child: Text(
                                                        '${realState.trip.dropOffAddress}',
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 14,
                                                            fontFamily:
                                                                'Outfit',
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            height: 0))))
                                          ])),
                                  //! Options
                                  if (realState.ordertype == Ordertype.RIDE)
                                    SizedBox(height: 16),
                                  if (realState.ordertype == Ordertype.RIDE)
                                    Text('Plus d’options',
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 14,
                                            fontFamily: 'Outfit',
                                            fontWeight: FontWeight.w600,
                                            height: 0.07)),
                                  //TODO Option ici
                                  //  if (realState.ordertype == Ordertype.RIDE)
                                  SizedBox(height: 16),
                                  if (realState.ordertype == Ordertype.RIDE)
                                    SizedBox(height: 16),
                                  Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 8, horizontal: 8),
                                      decoration: ShapeDecoration(
                                          color: Color(0xFFF3FDF8),
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20))),
                                      child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: 8,
                                                    horizontal: 14),
                                                decoration: ShapeDecoration(
                                                    color: Color(0xFFE8EAE9),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        10))),
                                                child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      SvgPicture.asset(
                                                          'assets/icons/coin.svg',
                                                          color: Colors.black),
                                                      const SizedBox(width: 11),
                                                      Text('Carte',
                                                          style: TextStyle(
                                                              color: Color(
                                                                  0xFF5C5C5C),
                                                              fontSize: 16,
                                                              fontFamily:
                                                                  'Outfit',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              height: 0.06)),
                                                      const SizedBox(width: 22),
                                                      Icon(Icons
                                                          .keyboard_arrow_down_rounded)
                                                    ])),
                                            Text.rich(TextSpan(children: [
                                              TextSpan(
                                                  text:
                                                      ('${num.parse('${realState.trip.price ?? '0'}')}'),
                                                  style: TextStyle(
                                                      color: Color(0xFF294B7D),
                                                      fontSize: 18,
                                                      fontFamily: 'Outfit',
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      height: 0)),
                                              TextSpan(
                                                  text: ' ',
                                                  style: TextStyle(
                                                      color: Color(0xFF294B7D),
                                                      fontSize: 18,
                                                      fontFamily: 'Outfit',
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      height: 0)),
                                              TextSpan(
                                                  text: 'FCFA',
                                                  style: TextStyle(
                                                      color: Color(0xFF294B7D),
                                                      fontSize: 12,
                                                      fontFamily: 'Outfit',
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      height: 0))
                                            ]))
                                          ])),
                                  SizedBox(height: 16),
                                  //! share en cancel
                                  Container(
                                      width: double.infinity,
                                      decoration: ShapeDecoration(
                                          color: Color(0xFFF3FDF8),
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20))),
                                      child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            TextButton.icon(
                                                onPressed: () {
                                                  showDialog(
                                                      //barrierDismissible: false,
                                                      context: context,
                                                      builder: (context) =>
                                                          CustomAuthorizationDialogComponent(
                                                              image:
                                                                  'assets/icons/arrow.svg',
                                                              title:
                                                                  'Partagez votre\nlocalisation pour aider \nle chauffeur d’arriver à temps',
                                                              subTitle:
                                                                  'Autorisez Yoon à utiliser votre localisation.',
                                                              btnTitle:
                                                                  'Garder le partage',
                                                              cancelBtnTitle:
                                                                  'Ne pas partager',
                                                              onTap: () {
                                                                /* int count = 0;
                                                                    Navigator.popUntil(
                                                                        context, (route) {
                                                                      return count++ == 2;
                                                                    }); */
                                                              }));
                                                },
                                                icon: SvgPicture.asset(
                                                    'assets/icons/export.svg'),
                                                label: Text(
                                                    'Partager les détails de la course',
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 16,
                                                        fontFamily: 'Outfit',
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        height: 0))),
                                            TextButton.icon(
                                                onPressed: () {
                                                  showDialog(
                                                      //barrierDismissible: false,
                                                      context: context,
                                                      builder: (context) =>
                                                          CustomAuthorizationDialogComponent(
                                                              image:
                                                                  'assets/icons/close-square.svg',
                                                              title:
                                                                  'Êtes-vous sûr\nd’annuler la course ?',
                                                              subTitle:
                                                                  'L\'annulation de votre course vous sera facturée : 750 FCFA',
                                                              btnTitle:
                                                                  'Attendre le chauffeur',
                                                              cancelBtnTitle:
                                                                  'Annuler la course',
                                                              borderColor: Color(
                                                                  0xFFDE0000),
                                                              onTap: () =>
                                                                  Navigator.pop(
                                                                      context),
                                                              cancelOnTap: () {
                                                                sl<CancelTripUsecase>()
                                                                    .call(
                                                                        '${realState.trip.id}');
                                                                context
                                                                    .read<
                                                                        RideBloc>()
                                                                    .add(
                                                                        RideInitEvent());
                                                                Navigator.pop(
                                                                    context);
                                                              }));
                                                },
                                                icon: SvgPicture.asset(
                                                    'assets/icons/cross.svg'),
                                                label: Text('Annuler la course',
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 16,
                                                        fontFamily: 'Outfit',
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        height: 0)))
                                          ]))
                                ]))),
                  ));
            }));
  }

  Stream getDurationStream() {
    var trackState = context.read<TrackRideBloc>().state;
    if (trackState is WaitingDriver) {
      return trackState.durationStream;
    }
    return Stream.empty();
  }

  Widget get driverInfoWidget => GestureDetector(
      onTap: () =>
          showModal(context: context, height: 80.h, child: RideDetailsWidget()),
      child:
          Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        AvatarComponent(),
        SizedBox(height: 14),
        Text('Chauffeur N°',
            style: TextStyle(
                color: Colors.black,
                fontSize: 12,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w400,
                height: 0,
                letterSpacing: -0.18))
      ]));
  Widget get callWidget => Column(children: [
        Container(
            padding: EdgeInsets.all(18),
            decoration: ShapeDecoration(
                color: Color(0xFF2DA771), shape: CircleBorder()),
            child: SvgPicture.asset('assets/icons/call-calling.svg')),
        SizedBox(height: 14),
        Text('Appeler',
            style: TextStyle(
                color: Colors.black,
                fontSize: 12,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w400,
                height: 0,
                letterSpacing: -0.18))
      ]);

  Widget get chatWidget => Column(children: [
        Container(
            padding: EdgeInsets.all(18),
            decoration: ShapeDecoration(
                color: Color(0x332DA771), shape: CircleBorder()),
            child: SvgPicture.asset('assets/icons/messages.svg')),
        SizedBox(height: 14),
        Text('Message',
            style: TextStyle(
                color: Colors.black,
                fontSize: 12,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w400,
                height: 0,
                letterSpacing: -0.18))
      ]);
}
