// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/customer/get_rewards_usecase.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/presentation/blocs/authenticate_bloc/authenticate_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/components/input_component.dart';
import 'package:flutter_client_mobile/src/presentation/components/skeleton_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/history/ui/history_ui.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/payment/payment_methode_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/rewards/ui/rewards_ui.dart';
import 'package:flutter_client_mobile/src/presentation/utils/utils_function.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sizer/sizer.dart';

class SearchWidget extends StatefulWidget {
  SearchWidget({super.key, required this.callback});

  VoidCallback callback;

  @override
  State<SearchWidget> createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  String totalReward = '';

  @override
  void initState() {
    getRewards();
    super.initState();
  }

  getRewards() async {
    var result = await sl<GetRewardsUsecase>().call();
    result.fold(
      (l) {},
      (r) {
        setState(() {
          totalReward = r;
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    var user = (context.read<AuthenticateBloc>().state as Authenticated).user;
    return DraggableScrollableSheet(
        minChildSize: 0.25,
        initialChildSize: 0.47,
        maxChildSize: 0.83,
        builder: (context, scrollController) => Container(
            clipBehavior: Clip.antiAlias,
            padding: EdgeInsets.only(top: 24, bottom: 16, left: 7, right: 7),
            margin: EdgeInsets.only(left: 16, right: 16, bottom: 24),
            decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                shadows: [
                  BoxShadow(
                      color: Color(0x0A000000),
                      blurRadius: 32,
                      offset: Offset(0, 0),
                      spreadRadius: 4)
                ]),
            child: SingleChildScrollView(
                controller: scrollController,
                //padding: EdgeInsets.only(bottom: 2),
                child: Column(children: [
                  Text.rich(TextSpan(children: [
                    TextSpan(
                        text: 'Bonjour ',
                        style: TextStyle(
                            color: Color(0xFF1C2240),
                            fontSize: 32,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w300,
                            height: 0,
                            letterSpacing: -0.48)),
                    TextSpan(
                        text: '${user.firstName}',
                        style: TextStyle(
                            color: Color(0xFF1C2240),
                            fontSize: 32,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w700,
                            height: 0,
                            letterSpacing: -0.48)),
                    TextSpan(
                        text: ',',
                        style: TextStyle(
                            color: Color(0xFF1C2240),
                            fontSize: 32,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w400,
                            height: 0,
                            letterSpacing: -0.48)),
                    TextSpan(
                        text: ' \nprêt(e) pour une ',
                        style: TextStyle(
                            color: Color(0xFF1C2240),
                            fontSize: 32,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w300,
                            height: 0,
                            letterSpacing: -0.48)),
                    TextSpan(
                        text: 'course ',
                        style: TextStyle(
                            color: Color(0xFF1C2240),
                            fontSize: 32,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w700,
                            height: 0,
                            letterSpacing: -0.48)),
                    TextSpan(
                        text: '?',
                        style: TextStyle(
                            color: Color(0xFF1C2240),
                            fontSize: 32,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w300,
                            height: 0,
                            letterSpacing: -0.48))
                  ])),
                  SizedBox(height: 19),
                  GestureDetector(
                      onTap: widget.callback,
                      child: AbsorbPointer(
                          absorbing: true,
                          child: InputComponent(
                              hinText: 'Où allez-vous ?',
                              sufixIcon: SvgPicture.asset(
                                  'assets/icons/search.svg',
                                  width: 24)))),
                  SizedBox(height: 23),
                  GridView.count(
                      shrinkWrap: true,
                      primary: false,
                      padding: EdgeInsets.zero,
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      children: [
                        GestureDetector(
                            onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => HistoryUI())),
                            child: Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 15, horizontal: 18),
                                decoration: ShapeDecoration(
                                    color: Color(0xFF0F172A),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(20))),
                                child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                                clipBehavior: Clip.antiAlias,
                                                padding: EdgeInsets.all(8),
                                                decoration: ShapeDecoration(
                                                    color: Color(0xFF001A72),
                                                    shape: CircleBorder()),
                                                child: SvgPicture.asset(
                                                    'assets/icons/bill.svg')),
                                            Text('03',
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 36,
                                                    fontFamily: 'Outfit',
                                                    fontWeight: FontWeight.w700,
                                                    height: 0.03,
                                                    letterSpacing: -0.54))
                                          ]),
                                      Text('Historique\ndes courses',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 20,
                                              fontFamily: 'Outfit',
                                              fontWeight: FontWeight.w700,
                                              height: 0,
                                              letterSpacing: -0.30))
                                    ]))),
                        GestureDetector(
                          onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => RewardsUI())),
                          child: Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 15, horizontal: 18),
                              decoration: ShapeDecoration(
                                  color: Color(0xFF15CF74),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20))),
                              child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                              clipBehavior: Clip.antiAlias,
                                              padding: EdgeInsets.all(8),
                                              decoration: ShapeDecoration(
                                                  color: Color(0xFF2DA771),
                                                  shape: CircleBorder()),
                                              child: SvgPicture.asset(
                                                  'assets/icons/gift.svg',
                                                  color: Colors.white)),
                                          if (totalReward.isEmpty)
                                            SkeletonComponent(color: Colors.red,
                                                width: 50, height: 14),
                                          if (totalReward.isNotEmpty)
                                            Text(totalReward,
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 36,
                                                    fontFamily: 'Outfit',
                                                    fontWeight: FontWeight.w700,
                                                    height: 0.03,
                                                    letterSpacing: -0.54))
                                        ]),
                                    Text('Mes points\nYoon',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 20,
                                            fontFamily: 'Outfit',
                                            fontWeight: FontWeight.w700,
                                            height: 0,
                                            letterSpacing: -0.30))
                                  ])),
                        )
                      ]),
                  SizedBox(height: 18),
                  Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                      decoration: ShapeDecoration(
                          color: Color(0xFF1DAEEF),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20))),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                      child: Image.asset(
                                          'assets/images/Vehicule_Yoon.png')),
                                  SizedBox(width: 12),
                                  Container(
                                      padding: EdgeInsets.all(12),
                                      decoration: ShapeDecoration(
                                          color: Color(0x6D000129),
                                          shape: CircleBorder()),
                                      child: SvgPicture.asset(
                                          'assets/icons/transactions.svg'))
                                ]),
                            SizedBox(width: 11),
                            Text('Déplacez-vous avec Yoon',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontFamily: 'Outfit',
                                    fontWeight: FontWeight.w700,
                                    height: 0,
                                    letterSpacing: -0.36)),
                            SizedBox(width: 9),
                            Text(
                                'Le moyen le plus sure, le plus économique et le plus rapide pour vos déplacements dans Dakar.',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontFamily: 'Outfit',
                                    fontWeight: FontWeight.w400,
                                    height: 0,
                                    letterSpacing: -0.21))
                          ])),
                  SizedBox(height: 18),
                  //! payment
                  GestureDetector(
                    onTap: () => showModalTransparent(
                        context: context,
                        height: 75.h,
                        child: PaymentMethodeWidget()),
                    child: Container(
                        padding:
                            EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                        clipBehavior: Clip.antiAlias,
                        decoration: ShapeDecoration(
                            color: Color(0xFFFACC2C),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                            shadows: [
                              BoxShadow(
                                  color: Color(0x0A000000),
                                  blurRadius: 32,
                                  offset: Offset(0, 0),
                                  spreadRadius: 4)
                            ]),
                        child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset('assets/icons/card-add.svg'),
                              SizedBox(width: 11),
                              Expanded(
                                  child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                    Text('Ajoutez un moyen de paiement ',
                                        style: TextStyle(
                                            color: Color(0xFF1C2240),
                                            fontSize: 14,
                                            fontFamily: 'Outfit',
                                            fontWeight: FontWeight.w600,
                                            height: 0)),
                                    const SizedBox(height: 2),
                                    Text('Cartes Bancaires, Mobile Money...',
                                        style: TextStyle(
                                            color: Color(0xFF5C5C5C),
                                            fontSize: 12,
                                            fontFamily: 'Outfit',
                                            fontWeight: FontWeight.w500,
                                            height: 0))
                                  ])),
                              SizedBox(width: 11),
                              Icon(Icons.add_circle_outline_sharp)
                            ])),
                  )
                ]))));
  }
}
