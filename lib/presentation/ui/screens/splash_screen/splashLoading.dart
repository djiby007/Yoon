import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/presentation/widgets/onboarding/onBoardingfinal.dart';
import '../../../provider/onBoardingProvider.dart';
import '../../../widgets/constants.dart';
import 'package:provider/provider.dart';


class SplashLoading extends StatelessWidget {
  const SplashLoading({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => OnboardingProvider(),
      builder: (context, _) {
        return _SplashLoadingContent();
      },
    );
  }
}

class _SplashLoadingContent extends StatefulWidget {
  @override
  _SplashLoadingState createState() => _SplashLoadingState();
}

class _SplashLoadingState extends State<_SplashLoadingContent>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    final onboardingProvider = Provider.of<OnboardingProvider>(context, listen: false);

    onboardingProvider.setContext(context);

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOutBack,
      ),
    );

    _animationController.forward();

    Future.delayed(const Duration(seconds: 3), () {
      onboardingProvider.checkOnboardingStatus();

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnBoardingFinal()),
      );
    });

    /*Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, AppRoutes.authNumScreen);
    });*/

  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        //color: colorBackground,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [colorWhite, colorBackgroundOnBoardingOne],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0.0, 1.0],
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child:  Hero(
              tag: 'hero-tag-splash',
              child: Padding(
                padding: const EdgeInsets.only(top: 274.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                 // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Image.asset(
                      alignment: Alignment.center,
                      "assets/LogoYoon.png",
                      height: 65,
                      width: 259,
                    ),
                      const SizedBox(height: 5),
                    Padding(
                        padding: const EdgeInsets.only(left: 140.0, right:50),
                        child: RichText(text: const TextSpan(
                          style: TextStyle(
                            color: colorBackground,
                            fontSize: 24,
                            //fontWeight: FontWeight.w100,
                            fontFamily: 'Outfit',
                          ),
                          children: [
                            TextSpan(
                              text: "Déplacez-vous avec  ",
                              style: TextStyle(
                                fontSize: 24,
                                color: colorBackground,
                                letterSpacing: -1.0, // Ajustez cette valeur selon vos préférences
                                fontWeight: FontWeight.w200,
                                //fontWeight: FontWeight.w100,

                              ),
                            ),
                            TextSpan(
                              text: "confort ",
                              style: TextStyle(
                                fontSize: 24,
                                color: colorBackground,
                                fontWeight: FontWeight.w600,

                              ),
                            ),
                            TextSpan(
                              text: "et en toute ",
                              style: TextStyle(
                                fontSize: 24,
                                color: colorBackground,
                                letterSpacing: -1.5
                                //fontWeight: FontWeight.w100,

                              ),
                            ),
                            TextSpan(
                              text: "sécurité",
                              style: TextStyle(
                                fontSize: 24,
                                color: colorBackground,
                                fontWeight: FontWeight.w600,

                              ),
                            ),
                          ],
                        ),),
                      ),
                const Padding(
                  padding: EdgeInsets.only(left: 265.0, right:50),
                  child: Text(
                    "yoon.sn",
                    //textAlign: TextAlign.center,
                    style: TextStyle(
                      color: colorBackground,
                      fontSize: 18.0,
                      fontFamily: 'Outfit',
                    )),
                ),
                    const SizedBox(height: 1),
                    Expanded(
                      child: Image.asset(
                        'assets/cars_group.png',
                        width: MediaQuery.of(context).size.width,
                        height: double.infinity,
                        fit: BoxFit.fitWidth,
                      ),
                    ),
                  ],
                ),
              )
            ),
          ),
        ),
      ),
    );
  }
}
