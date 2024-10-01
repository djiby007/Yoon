// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_client_mobile/src/domaine/entities/orderType.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/ride/get_ride_price_usecase.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/presentation/blocs/ride_bloc/ride_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/components/back_btn_component.dart';
import 'package:flutter_client_mobile/src/presentation/components/skeleton_component.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FindDestinationWidget extends StatefulWidget {
  FindDestinationWidget({super.key});

  @override
  State<FindDestinationWidget> createState() => _FindDestinationWidgetState();
}

class _FindDestinationWidgetState extends State<FindDestinationWidget> {
  Ordertype ordertypeSelected = Ordertype.RIDE;
  String? price;
  bool isLoading = false;
  List<String> icons = [
    'assets/icons/drop.svg',
    'assets/icons/wifi.svg',
    'assets/icons/music.svg',
    'assets/icons/wind.svg',
  ];

  getPrice(num distance) async {
    //! get price
    setState(() {
      isLoading = true;
    });

    var resultPrice = await sl<GetRidePriceUsecase>()
        .call(distance: distance, orderType: ordertypeSelected);
    price = resultPrice.fold((l) => null, (r) => r);
    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    var route = (context.read<RideBloc>().state as DirectionLoadedState).route;
    var distnace = route.legs != null && route.legs!.isNotEmpty
        ? num.parse(
            '${route.legs!.first.distance?.text}'.replaceFirst(' km', ''))
        : 0;

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      getPrice(distnace);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
        minChildSize: 0.6,
        initialChildSize: 0.65,
        maxChildSize: 0.65,
        builder: (context, scrollController) =>
            BlocConsumer<RideBloc, RideState>(listener: (context, state) {
              // TODO: implement listener
            }, builder: (context, state) {
              var route = (state as DirectionLoadedState).route;
              var distnace = route.legs != null && route.legs!.isNotEmpty
                  ? num.parse('${route.legs!.first.distance?.text}'
                      .replaceFirst(' km', ''))
                  : 0;
              return Container(
                  margin: EdgeInsets.only(left: 16, right: 16, bottom: 24),
                  decoration: BoxDecoration(
                       // color: Colors.red,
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
                  alignment: Alignment.bottomCenter,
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
                                    callback: () => context
                                        .read<RideBloc>()
                                        .add(RideInitEvent())),
                                SizedBox(height: 12),
                                Container(
                                    clipBehavior: Clip.antiAlias,
                                    padding: EdgeInsets.only(
                                        bottom: 18,
                                        left: 16,
                                        right: 16,
                                        top: 6),
                                    decoration: ShapeDecoration(
                                        color: Colors.white,
                                        shape: RoundedRectangleBorder(
                                            side: BorderSide(
                                                width: 1,
                                                color: Theme.of(context)
                                                    .primaryColor),
                                            borderRadius:
                                                BorderRadius.circular(20)),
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
                                                      BorderRadius.circular(
                                                          20)))),
                                      SizedBox(height: 13),
                                      //! Header with price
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
                                                '${ordertypeSelected == Ordertype.RIDE ? 'Véhicule' : 'Scooter'} Yoon',
                                                style: TextStyle(
                                                    color: Theme.of(context)
                                                        .colorScheme
                                                        .secondary,
                                                    fontSize: 20,
                                                    fontFamily: 'Outfit',
                                                    fontWeight: FontWeight.w600,
                                                    height: 0.07,
                                                    letterSpacing: -0.30)),
                                            //if (distnace != null)

                                            isLoading
                                                ? SkeletonComponent(
                                                    width: 50, height: 16)
                                                : Text.rich(TextSpan(children: [
                                                    TextSpan(
                                                        text: '$price\t',
                                                        style: TextStyle(
                                                            color: Color(
                                                                0xFF00A0FF),
                                                            fontSize: 24,
                                                            fontFamily:
                                                                'Outfit',
                                                            fontWeight:
                                                                FontWeight.w800,
                                                            height: 0.05,
                                                            letterSpacing:
                                                                -0.36)),
                                                    TextSpan(
                                                        text: 'FCFA',
                                                        style: TextStyle(
                                                            color: Color(
                                                                0xFF00A0FF),
                                                            fontSize: 14,
                                                            fontFamily:
                                                                'Outfit',
                                                            fontWeight:
                                                                FontWeight.w800,
                                                            height: 0.13,
                                                            letterSpacing:
                                                                -0.21))
                                                  ]))
                                          ]),
                                      SizedBox(height: 12.74),
                                      Divider(),
                                      SizedBox(height: 27.26),
                                      //! content
                                      ordertypeSelected == Ordertype.RIDE
                                          ? rideContentWidget()
                                          : deliveryContentWidget(),
                                      SizedBox(height: 18),
                                      Row(children: [
                                        GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                ordertypeSelected =
                                                    Ordertype.RIDE;
                                              });
                                              getPrice(distnace);
                                            },
                                            child: Container(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 15,
                                                    vertical: 5),
                                                decoration: BoxDecoration(
                                                    color: ordertypeSelected ==
                                                            Ordertype.RIDE
                                                        ? Colors.black12
                                                        : Colors.transparent,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8)),
                                                child: Text('Course',
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xFF1C2240),
                                                        fontSize: 14,
                                                        fontFamily: 'Outfit',
                                                        fontWeight:
                                                            ordertypeSelected ==
                                                                    Ordertype
                                                                        .RIDE
                                                                ? FontWeight
                                                                    .w600
                                                                : FontWeight
                                                                    .w400,
                                                        height: 0)))),
                                        SizedBox(width: 12),
                                        GestureDetector(
                                            onTap: () {
                                              setState(() {
                                                ordertypeSelected =
                                                    Ordertype.DELIVERY;
                                              });
                                              getPrice(distnace);
                                            },
                                            child: Container(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 15,
                                                    vertical: 5),
                                                decoration: BoxDecoration(
                                                    color: ordertypeSelected ==
                                                            Ordertype.DELIVERY
                                                        ? Colors.black12
                                                        : Colors.transparent,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8)),
                                                child: Text('Livraison',
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xFF1C2240),
                                                        fontSize: 14,
                                                        fontFamily: 'Outfit',
                                                        fontWeight:
                                                            ordertypeSelected ==
                                                                    Ordertype
                                                                        .DELIVERY
                                                                ? FontWeight
                                                                    .w600
                                                                : FontWeight
                                                                    .w400,
                                                        height: 0)))),
                                      ]),
                                      SizedBox(height: 18),
                                      Divider(),
                                      SizedBox(height: 18),
                                      //! Payment
                                      Row(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            SvgPicture.asset(
                                                'assets/icons/card-add.svg',
                                                color: Theme.of(context)
                                                    .primaryColor),
                                            SizedBox(width: 11),
                                            Expanded(
                                                child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                  Text(
                                                      'Ajoutez un moyen de paiement ',
                                                      style: TextStyle(
                                                          color:
                                                              Color(0xFF1C2240),
                                                          fontSize: 14,
                                                          fontFamily: 'Outfit',
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          height: 0)),
                                                  const SizedBox(height: 2),
                                                  Text(
                                                      'Cartes Bancaires, Mobile Money...',
                                                      style: TextStyle(
                                                          color:
                                                              Color(0xFF5C5C5C),
                                                          fontSize: 12,
                                                          fontFamily: 'Outfit',
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          height: 0))
                                                ]))
                                          ]),
                                      SizedBox(height: 15),
                                      if (price != null)
                                        GestureDetector(
                                            onTap: () => context
                                                .read<RideBloc>()
                                                .add(SetCommandeEvent(
                                                    price: price!,
                                                    ordertype:
                                                        ordertypeSelected,
                                                    distance: distnace)),
                                            child: Container(
                                                height: 50,
                                                alignment: Alignment.center,
                                                decoration: ShapeDecoration(
                                                    color: Color(0xFF1C2240),
                                                    shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(90))),
                                                child: Text('Commander Yoon',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 18,
                                                        fontFamily: 'Outfit',
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        height: 0,
                                                        letterSpacing: -0.27))))
                                    ]))
                              ]))));
            }));
  }

  Widget rideContentWidget() {
    return Row(children: [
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
                    height: 0)),
            SizedBox(height: 25),
            Text('Wi-Fi, Radio, Climatisation...',
                style: TextStyle(
                    color: Color(0xFF6F7071),
                    fontSize: 12,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w400,
                    height: 0,
                    letterSpacing: -0.18)),
            SizedBox(height: 15),
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                    icons.length,
                    (index) => Container(
                        padding: EdgeInsets.all(10),
                        decoration: ShapeDecoration(
                            color: Theme.of(context).primaryColor,
                            shape: CircleBorder()),
                        child: SvgPicture.asset(icons[index]))))
          ]))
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
}
