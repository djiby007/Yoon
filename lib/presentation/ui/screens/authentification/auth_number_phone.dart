import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 35, top: 115.0, right: 25),
        child: Container(
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Saisissez votre numéro de téléphone',
                  style: TextStyle(fontSize: 28, fontFamily: 'Outfit')),
              SizedBox(height: 10),
              Text('Vous allez recevoir un code de validation par SMS',
                  style: TextStyle(fontSize: 16, fontFamily: 'Outfit')),
            ],
          ),
        ),
      ),
    );
  }
}
