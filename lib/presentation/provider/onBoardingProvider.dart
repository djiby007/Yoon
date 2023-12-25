import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../ui/screens/authentification/auth_number_phone.dart';
import '../ui/screens/onBoarding/onBoadingShared.dart';

class OnboardingProvider extends ChangeNotifier {
  BuildContext? _context; // Store the context to be used for navigation

  void setContext(BuildContext context) {
    _context = context;
  }

  bool _isOnboardingCompleted = false;
  bool get isOnboardingCompleted => _isOnboardingCompleted;

  Future<void> checkOnboardingStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool onboardingCompleted = prefs.getBool('onboardingCompleted') ?? false;

    if (onboardingCompleted) {
      // Navigate to HomeScreen or another screen
      navigateToHomeScreen();
    } else {
      // Navigate to OnboardingScreen or another screen
      navigateToOnboardingScreen();
    }
  }

  Future<void> navigateToHomeScreen() async {
    if (_context != null) {
      Navigator.of(_context!).pushReplacement(MaterialPageRoute(builder: (context) => HomeScreen()));
    }
  }

  Future<void> navigateToOnboardingScreen() async {
    if (_context != null) {
      Navigator.of(_context!).pushReplacement(MaterialPageRoute(builder: (context) => OnboardingScreen()));
    }
  }
}
