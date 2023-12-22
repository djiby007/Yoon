import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/presentation/widgets/onboarding/onBoarding1.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../widgets/onboarding/onBoarding2.dart';
import '../../widgets/onboarding/onBoarding3.dart';
import '../auth_number_phone.dart';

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
          OnBoardingPage3(),
        ],
      ),
      bottomSheet: _currentPage == 2
          ? Container(
        width: double.infinity,
        height: 60,
        child: ElevatedButton(
          onPressed: () async {

            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('onboardingCompleted', true);


            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
          },
          //Get Started
          child: Text(''),
        ),
      )
          : null,
    );
  }
}


