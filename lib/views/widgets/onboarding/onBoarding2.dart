import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../provider/onboarding/onBoardingProvider.dart';
import '../../../utils/constantColor.dart';

class OnBoardingPage2 extends StatelessWidget {
  const OnBoardingPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => OnboardingProvider(),
      child: Scaffold(
        backgroundColor: colorWhite,
        body: SingleChildScrollView(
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
                        color: colorDivider,
                        thickness: 2.5,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Divider(
                        color: Colors.grey,
                        thickness: 2.0,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(30, 10, 70, 0),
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
                          text: "Nous aimons votre\n",
                          style: TextStyle(color: colorBackground, fontSize: 50)),
                      TextSpan(
                        text: "Confort",
                        style: TextStyle(
                            color: colorGreen,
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
                child: Row(
                  children: <Widget>[
                    Container(
                      width: 180,
                      height: 360,
                      child:  const Padding(
                        padding: EdgeInsets.only(left: 35.0),
                        child: Text(
                          "Des services "
                              "uniques et gratuits, "
                              "pour assurer votre "
                              "bien-être.",
                          style: TextStyle(
                              color: colorTextYoon,
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              fontFamily: 'Outfit'),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomRight,
                        child: Image.asset(
                          'assets/girl_onBoarding.png',
                          fit: BoxFit.fill,
                        ),
                      ),),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
