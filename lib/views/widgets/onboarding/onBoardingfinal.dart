import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../provider/onboarding/onBoardingProvider.dart';
import '../../../utils/constantColor.dart';
import '../../screens/authentification/auth_number_phone.dart';



class OnBoardingFinal extends StatefulWidget {
  const OnBoardingFinal({super.key});

  @override
  State<OnBoardingFinal> createState() => _OnBoardingFinalState();
}

class _OnBoardingFinalState extends State<OnBoardingFinal> {


  @override
  void initState() {
    super.initState();

  }


  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => OnboardingProvider(),
      child: Scaffold(
        backgroundColor: colorBackgroundOnBoardingOne,
        body: Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 15, top: 60, right: 15),
                child: Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: Colors.grey,
                        thickness: 2.0,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Divider(
                        color: Colors.grey,
                        thickness: 2.0,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Divider(
                        color: colorDivider,
                        thickness: 2.5,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(90, 10, 0, 7),
                child: RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      color: colorBackground,
                      fontSize: 60,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Outfit',
                      letterSpacing: 1,
                    ),
                    children: [
                      TextSpan(
                          text: "Nous \n respectons votre\n",
                          style: TextStyle(color: colorBackground, fontSize: 50)),
                      TextSpan(
                        text: "Sécurité",
                        style: TextStyle(
                            color: colorDivider,
                            fontSize: 60,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Outfit'),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 1),
                child: Row(children: <Widget>[
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Image.asset(
                        'assets/gentle_onBoarding3.png',
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Container(
                    width: 180,
                    height: 360,
                    child:  Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(right: 5.0),
                          child: Text(
                            "Des chauffeurs employés "
                                "et formés pour garantir"
                                " votre tranquilité.",
                            style: TextStyle(
                                color: colorTextYoon,
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                                fontFamily: 'Outfit'),
                          ),
                        ),
                        SizedBox(height: 170,),
                        Padding(
                          padding: EdgeInsets.only(right: 5.0),
                          child: ElevatedButton(
                            onPressed: () async {
                              SharedPreferences prefs = await SharedPreferences.getInstance();
                              prefs.setBool('onboardingCompleted', true);

                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (context) => AuthNumScreen()),
                              );
                            },
                            style: OutlinedButton.styleFrom(
                              fixedSize: Size(200, 50),
                              backgroundColor: colorGreen
                            ),
                            child: Text(
                              'Commencer',
                              style: TextStyle(
                                color: colorWhite,
                                fontSize: 18,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w400,
                              ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ]),
              ),
            ],
          ),
        ),
      ),
    );
  }

}
