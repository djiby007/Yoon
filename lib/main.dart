import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/presentation/ui/screens/splash_screen/splashLoading.dart';

void main() {
  runApp(MyApp());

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




