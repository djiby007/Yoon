import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/presentation/ui/onBoarding/onBoadingShared.dart';
import 'package:flutter_client_mobile/presentation/widgets/onboarding/onBoarding1.dart';
import 'package:flutter_client_mobile/presentation/widgets/onboarding/onBoarding2.dart';

import '../../widgets/constants.dart';
import '../../widgets/onboarding/onBoarding3.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashLoading extends StatefulWidget {
  const SplashLoading({super.key});

  @override
  _SplashLoadingState createState() => _SplashLoadingState();
}

class _SplashLoadingState extends State<SplashLoading>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Vérifie si l'utilisateur a déjà vu les pages onboarding
    //checkOnboardingStatus();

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

    // Start the animation
    _animationController.forward();

    // Delay navigation by 3 seconds
    Future.delayed(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnBoardingPage2()),
      );
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

/*  void checkOnboardingStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool onboardingCompleted = prefs.getBool('onboardingCompleted') ?? false;

    if (onboardingCompleted) {
      // L'utilisateur a déjà vu les pages onboarding, naviguez vers la page d'accueil
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => HomeScreen()));
    } else {
      // L'utilisateur n'a pas encore vu les pages onboarding, naviguez vers les pages onboarding
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => OnboardingPages()));
    }
  }*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: colorBackground,
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Hero(
              tag: 'hero-tag-splash',
              child: Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/yoon_logo.png'),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
