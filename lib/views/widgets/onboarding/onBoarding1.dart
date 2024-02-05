  import 'package:flutter/material.dart';
  import 'package:provider/provider.dart'; // Importez le package Provider
  import '../../../bloc/onboarding/onBoardingProvider.dart';
import '../../../utils/constants.dart';

  class OnBoardingPage1 extends StatelessWidget {
    const OnBoardingPage1({super.key});

    @override
    Widget build(BuildContext context) {
      return ChangeNotifierProvider(
        create: (context) => OnboardingProvider(),
        child: Scaffold(
          backgroundColor: colorBackgroundOnBoardingOne,
          body: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [                const Padding(
                  padding: EdgeInsets.only(left: 15, top: 60, right: 15),
                  child: Row(
                    children: [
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
                  padding: const EdgeInsets.fromLTRB(35, 20, 120, 0),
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
                            text: "Roulez avec\n",
                            style: TextStyle(color: colorBackground, fontSize: 50)),
                        TextSpan(
                          text: "Yoon",
                          style: TextStyle(
                              color: colorTextYoon,
                              fontSize: 70,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Outfit'),
                        ),
                      ],
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.fromLTRB(35, 10, 120, 0),
                  child: Text(
                    "Une application 100% "
                        "sénégalaise, qui respecte nos coutumes "
                        "et notre environnement",
                    style: TextStyle(
                        color: colorTextYoon,
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Outfit'),
                  ),
                ),
                Expanded(
                  child: Image.asset(
                    'assets/car.png',
                    width: MediaQuery.of(context).size.width,
                    height: double.infinity,
                    fit: BoxFit.fill,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }
