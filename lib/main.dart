import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/provider/onboarding/onBoardingProvider.dart';
import 'package:flutter_client_mobile/views/screens/splash_screen/splashLoading.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => OnboardingProvider(),
      child: MyApp(),
    ),
  );

}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Yoon Client',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: SplashLoading(),
    );
  }
}




