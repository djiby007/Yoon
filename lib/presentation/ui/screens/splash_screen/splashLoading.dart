import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/presentation/widgets/onboarding/onBoardingfinal.dart';
import '../../../provider/onBoardingProvider.dart';
import '../../../widgets/constants.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../authentification/auth_number_phone.dart';
import '../onBoarding/onBoadingShared.dart';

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

    Future.delayed(const Duration(seconds: 5), () {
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
