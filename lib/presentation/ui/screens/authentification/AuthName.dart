import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/presentation/ui/screens/home/ActivationLocation.dart';

import '../../../widgets/utils/constants.dart';


class AuthName extends StatefulWidget {
  const AuthName({super.key});

  @override
  State<AuthName> createState() => _AuthNameState();
}

class _AuthNameState extends State<AuthName> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 25, top: 115.0, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            RichText(
              text: const TextSpan(
                style: TextStyle(
                  color: colorBackground,
                  fontSize: 28,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Outfit',
                ),
                children: [
                  TextSpan(
                    text: "Veuillez saisir votre",
                  ),
                  TextSpan(
                    text: " nom et prénom",
                    style: TextStyle(
                      fontSize: 28,
                      color: colorBackground,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Lorem ipsum dolor sit amet consectetur.',
              style: TextStyle(fontSize: 16, fontFamily: 'Outfit'),
            ),
            const SizedBox(height: 30),
            TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(

                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: colorBordureTextField
                  ),

                ),
                labelText: 'Prénom',
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                      color: colorBordureTextField
                  ),
                ),
                labelText: 'Nom',
              ),
            ),
            const SizedBox(height: 50),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: colorBackground,),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const ActivationLocationUI()),
                );
              },
              child: const Text(
                'Valider',
                style: TextStyle(fontSize: 16, fontFamily: 'Outfit',color: colorWhite,height: 3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
