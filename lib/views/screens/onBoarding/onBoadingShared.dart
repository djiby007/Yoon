import 'package:flutter/material.dart';

import '../../widgets/onboarding/onBoarding1.dart';
import '../../widgets/onboarding/onBoarding2.dart';
import '../../widgets/onboarding/onBoardingfinal.dart';


class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (int page) {
          setState(() {
            _currentPage = page;
          });
        },
        children: const [
          OnBoardingPage1(),
          OnBoardingPage2(),
          OnBoardingFinal(),
        ],
      ),
    );
  }
}


