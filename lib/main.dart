import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/presentation/ui/auth_number_phone.dart';
import 'package:flutter_client_mobile/presentation/ui/onBoarding/onBoadingShared.dart';
import 'package:flutter_client_mobile/presentation/ui/splash_screen/splashLoading.dart';

void main() {
  runApp(MyApp());

}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hero Animation Example',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: SplashLoading(),
    );
  }
}




