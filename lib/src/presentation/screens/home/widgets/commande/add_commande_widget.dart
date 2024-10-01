// ignore_for_file: must_be_immutable

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_client_mobile/src/domaine/entities/orderType.dart';
import 'package:flutter_client_mobile/src/domaine/entities/ride_option.dart';
import 'package:flutter_client_mobile/src/domaine/entities/trip/trip.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/ride/get_ride_history_usecase%20copy.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/presentation/blocs/ride_bloc/ride_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/components/back_btn_component.dart';
import 'package:flutter_client_mobile/src/presentation/components/skeleton_component.dart';
import 'package:flutter_client_mobile/src/presentation/dialog/payment_order_dialog.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/payment/payment_methode_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/select_contact_widget.dart';
import 'package:flutter_client_mobile/src/utils/utils_function.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';

class AddCommandeWidget extends StatefulWidget {
  AddCommandeWidget({super.key});

  @override
  State<AddCommandeWidget> createState() => _AddCommandeWidgetState();
}

class _AddCommandeWidgetState extends State<AddCommandeWidget> {
  bool paymentMethod = false;
  List<RideOption>? options;
  List<RideOption> optionsSelected = [];

  getOptions() async {
    options = await sl<GetRideOptionsUsecase>().call();
    WidgetsBinding.instance
        .addPostFrameCallback((timeStamp) => setState(() {}));
  }

  @override
  void initState() {
    getOptions();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
        minChildSize: 0.3,
        initialChildSize: 0.75,
        maxChildSize: 0.75,
        builder: (context, scrollController) => Container(
            margin: EdgeInsets.only(left: 16, right: 16),
            decoration: BoxDecoration(
                //  color: Colors.red,
                borderRadius: BorderRadius.circular(20),
                border: Border(
                    bottom: BorderSide(
                        width: 1, color: Theme.of(context).primaryColor)),
                boxShadow: [
                  BoxShadow(
                      color: Color(0x0A000000),
                      blurRadius: 32,
                      offset: Offset(0, 0),
                      spreadRadius: 4)
                ]),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SingleChildScrollView(
                  controller: scrollController,
                  physics: const ClampingScrollPhysics(),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        BackBtnComponent(
                            callback: () =>
                                context.read<RideBloc>().add(RideInitEvent())),
                        SizedBox(height: 12),
                        BlocConsumer<RideBloc, RideState>(
                            listener: (context, state) {
                          // TODO: implement listener
                        }, builder: (context, state) {
                          var realState = state as SettingDirectionState;
                          return Container(
                              clipBehavior: Clip.antiAlias,
                              padding: EdgeInsets.only(
                                  bottom: 18, left: 16, right: 16, top: 6),
                              /* margin: EdgeInsets.only(
                                              bottom: MediaQuery.paddingOf(context).bottom + 5), */
                              decoration: ShapeDecoration(
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                      side: BorderSide(
                                          width: 1,
                                          color:
                                              Theme.of(context).primaryColor),
                                      borderRadius: BorderRadius.circular(20)),
                                  shadows: [
                                    BoxShadow(
                                        color: Color(0x0A000000),
                                        blurRadius: 32,
                                        offset: Offset(0, 0),
                                        spreadRadius: 4)
                                  ]),
                              child: Column(children: [
                                Container(
                                    width: 44,
                                    height: 4,
                                    decoration: ShapeDecoration(
                                        color: Color(0xFFD7D7D7),
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(20)))),
                                SizedBox(height: 13),
                                //! Header
                                Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                          padding: EdgeInsets.all(12),
                                          decoration: ShapeDecoration(
                                              color: Color(0xB2E8F2FE),
                                              shape: CircleBorder()),
                                          child: SvgPicture.asset(
                                              'assets/logo/Calque_1.svg')),
                                      Text(
                                          '${realState.ordertype == Ordertype.RIDE ? 'Véhicule' : 'Scooter'} Yoon',
                                          style: TextStyle(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .secondary,
                                              fontSize: 20,
                                              fontFamily: 'Outfit',
                                              fontWeight: FontWeight.w600,
                                              height: 0.07,
                                              letterSpacing: -0.30)),
                                      Text.rich(TextSpan(children: [
                                        TextSpan(
                                            text: '${realState.price} ',
                                            style: TextStyle(
                                                color: Color(0xFF00A0FF),
                                                fontSize: 24,
                                                fontFamily: 'Outfit',
                                                fontWeight: FontWeight.w800,
                                                height: 0.05,
                                                letterSpacing: -0.36)),
                                        TextSpan(
                                            text: 'FCFA',
                                            style: TextStyle(
                                                color: Color(0xFF00A0FF),
                                                fontSize: 14,
                                                fontFamily: 'Outfit',
                                                fontWeight: FontWeight.w800,
                                                height: 0.13,
                                                letterSpacing: -0.21))
                                      ]))
                                    ]),
                                SizedBox(height: 12.74),
                                Divider(),
                                SizedBox(height: 27.26),
                                //! Content
                                realState.ordertype == Ordertype.RIDE
                                    ? rideSettingsWidget()
                                    : deliveryContentWidget(),
                                SizedBox(height: 18),
                                Divider(),
                                SizedBox(height: 18),
                                if (!paymentMethod)
                                  //! Payement
                                  Row(children: [
                                    Expanded(
                                        child: GestureDetector(
                                      onTap: () => showModalTransparent(
                                          context: context,
                                          height: 75.h,
                                          child: PaymentMethodeWidget()),
                                      child: Container(
                                          padding: EdgeInsets.symmetric(
                                              vertical: 20, horizontal: 8.74),
                                          decoration: ShapeDecoration(
                                              color: Color(0xFFFACC2C),
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          20))),
                                          child: Row(children: [
                                            SvgPicture.asset(
                                                'assets/icons/card-add.svg'),
                                            SizedBox(width: 8),
                                            Expanded(
                                                child: Text(
                                                    'Ajouter un moyen de paiement',
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xFF1C2240),
                                                        fontSize: 12,
                                                        fontFamily: 'Outfit',
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        height: 0,
                                                        letterSpacing: 0.25)))
                                          ])),
                                    )),
                                    SizedBox(width: 20),
                                    Expanded(
                                        child: GestureDetector(
                                            onTap: () async {
                                              await showModal(
                                                  context: context,
                                                  child: SelectContactWidget());

                                              //if (result)
                                              showDialog(
                                                  context: context,
                                                  builder: (context) =>
                                                      PaymentOrderDialog());
                                            },
                                            child: Container(
                                                padding: EdgeInsets.symmetric(
                                                    vertical: 20,
                                                    horizontal: 8.74),
                                                decoration: ShapeDecoration(
                                                    color: Color(0xFF15CF74),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        20))),
                                                child: Row(children: [
                                                  SvgPicture.asset(
                                                      'assets/icons/wallet.svg'),
                                                  SizedBox(width: 8),
                                                  Expanded(
                                                      child: Text(
                                                          'Demander à un autre de payer',
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 12,
                                                              fontFamily:
                                                                  'Outfit',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              height: 0,
                                                              letterSpacing:
                                                                  0.25)))
                                                ]))))
                                  ]),
                                if (paymentMethod) payment_methode_widget(),
                                SizedBox(height: 15),
                                GestureDetector(
                                    onTap: () => context.read<RideBloc>().add(AddCommandeEvent(
                                        options: optionsSelected,
                                        trip: Trip(
                                            pickupLatitude:
                                                realState.origin.latitude,
                                            pickupLongitude:
                                                realState.origin.longitude,
                                            dropOffLatitude:
                                                realState.destination.latitude,
                                            dropOffLongitude:
                                                realState.destination.longitude,
                                            distance:
                                                realState.distance.toDouble(),
                                            price:
                                                double.parse(realState.price),
                                            type: realState.ordertype.name,
                                            packageDescription:
                                                'Standard package'))),
                                    child: Container(
                                        height: 50,
                                        alignment: Alignment.center,
                                        decoration: ShapeDecoration(
                                            color: Color(0xFF1C2240),
                                            shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(90))),
                                        child: Text('Commander Yoon', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 18, fontFamily: 'Outfit', fontWeight: FontWeight.w400, height: 0, letterSpacing: -0.27))))
                              ]));
                        })
                      ])),
            )));
  }

  Widget rideSettingsWidget() {
    return Column(children: [
      //! Content
      Row(children: [
        Expanded(child: Image.asset('assets/images/Car_Yoon_v1.png')),
        Expanded(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              Text('Voiture Electrique',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w600,
                      height: 0)),
              Text('Écologique',
                  style: TextStyle(
                      color: Color(0xFF15CF74),
                      fontSize: 14,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w500,
                      height: 0))
            ]))
      ]),
      SizedBox(height: 18),
      Divider(),
      SizedBox(height: 18),
      //! Options
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text('Vos options de voyage',
            style: TextStyle(
                color: Color(0xFF1C2240),
                fontSize: 20,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w600,
                height: 0.07,
                letterSpacing: -0.30)),
        Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
            clipBehavior: Clip.antiAlias,
            decoration: ShapeDecoration(
                color: Color(0xFFEAF6ED),
                shape: RoundedRectangleBorder(
                    side: BorderSide(width: 1, color: Color(0xFFEAF6ED)),
                    borderRadius: BorderRadius.circular(8))),
            child: Text('GRATUIT',
                style: TextStyle(
                    color: Color(0xFF7FD99A),
                    fontSize: 14,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w500,
                    height: 0.10)))
      ]),
      SizedBox(height: 15),
      options_widget(),
    ]);
  }

  Widget deliveryContentWidget() {
    return Row(children: [
      Expanded(child: Image.asset('assets/images/Scooter_Yoon.png')),
      Expanded(
          child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            Text('Scooter Electrique',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w600,
                    height: 0)),
            Text('Écologique',
                style: TextStyle(
                    color: Color(0xFF15CF74),
                    fontSize: 14,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w500,
                    height: 0))
          ]))
    ]);
  }

  Widget options_widget() {
    if (options != null) {
      return Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(
              options!.length,
              (index) => InkWell(
                  onTap: () {
                    setState(() {
                      if (!optionsSelected.contains(options![index]))
                        optionsSelected.add(options![index]);
                      else
                        optionsSelected.removeWhere(
                            (element) => options![index] == element);
                    });
                  },
                  child: Column(children: [
                    Container(
                        padding: EdgeInsets.all(12),
                        decoration: ShapeDecoration(
                            color: optionsSelected.contains(options![index])
                                ? Theme.of(context).primaryColor
                                : Color(
                                    0xFFE8EAE9), // Theme.of(context).primaryColor,
                            shape: CircleBorder()),
                        child: SvgPicture.memory(
                            base64Decode('${options![index].picture}'),
                            width: 24,
                            height: 24,
                            color: optionsSelected.contains(options![index])
                                ? Colors.white
                                : Colors.black.withOpacity(0.25))),
                    SizedBox(height: 9),
                    Text('${options![index].name}',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w300,
                            height: 0,
                            letterSpacing: -0.18))
                  ]))));
    }
    return Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(
            4,
            (index) => Column(children: [
                  Container(
                      padding: EdgeInsets.all(12),
                      decoration: ShapeDecoration(shape: CircleBorder()),
                      child: SkeletonComponent(width: 24, height: 24)),
                  SizedBox(height: 9),
                  SkeletonComponent(height: 12, width: 40)
                ])));
  }

  Widget payment_methode_widget() {
    return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset('assets/icons/card.svg',
              color: Theme.of(context).primaryColor),
          SizedBox(width: 11),
          Expanded(
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text('Paiement par Carte Bancaire',
                    style: TextStyle(
                        color: Color(0xFF1C2240),
                        fontSize: 14,
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.w600,
                        height: 0)),
                const SizedBox(height: 2),
                Text('****   ****   ****   1234',
                    style: TextStyle(
                        color: Color(0xFF5C5C5C),
                        fontSize: 12,
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.w500,
                        height: 0))
              ])),
          SizedBox(width: 11),
          SvgPicture.asset('assets/icons/arrow-circle-down.svg')
        ]);
  }
}
