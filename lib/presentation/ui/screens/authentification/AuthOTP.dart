import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/presentation/ui/screens/authentification/AuthName.dart';
import 'package:pinput/pinput.dart';

import '../../../widgets/utils/constants.dart';

class AuthOTP extends StatefulWidget {
  const AuthOTP({super.key});

  @override
  State<AuthOTP> createState() => _AuthOTPState();
}

class _AuthOTPState extends State<AuthOTP> {
  @override
  Widget build(BuildContext context) {

    final defaultPinTheme = PinTheme(
      width: 56,
      height: 60,
      textStyle: const TextStyle(
        fontSize: 22,
        color: Colors.black,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black),
      ),
    );

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 25, top: 115.0, right: 20),
        child:  Column(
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
                    text: "Saisissez le code",
                  ),
                  TextSpan(
                    text: " à 6 chiffres ",
                    style: TextStyle(
                      fontSize: 28,
                      color: colorBackground,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextSpan(
                    text: "que vous avez reçu.",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Nous l’avons envoyé au +221 000 00 00',
              style: TextStyle(fontSize: 16, fontFamily: 'Outfit'),
            ),
            const SizedBox(height: 30),
            Pinput(
              length: 6,
              defaultPinTheme: defaultPinTheme,
              focusedPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  border: Border.all(color: Colors.white),
                ),
              ),
              onCompleted: (pin) => debugPrint(pin),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: colorBackground,),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const AuthName()),
                );
              },
              child: const Text(
                  'Valider',
                style: TextStyle(fontSize: 16, fontFamily: 'Outfit',color: colorWhite,height: 3),
              ),
            ),
            const SizedBox(height: 80),
            const Text(
              'Vous n’avez pas reçu de code ?',
              style: TextStyle(fontSize: 14, fontFamily: 'Outfit'),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7.0),
                    ),
                    fixedSize: const Size.fromWidth(170),
                    side: const BorderSide(
                      color: colorResendCode,
                    ),
                    backgroundColor: colorResendCode,
                    padding: const EdgeInsets.only(left: 2),
                  ),
                  onPressed: () {

                  },
                  child: const Text(
                    'Renvoyez le code ',
                    style: TextStyle(
                      fontSize: 16,
                      fontFamily: 'Outfit',
                      color: Colors.black,
                      fontWeight: FontWeight.w100,
                    ),
                  ),
                ),
              ],
            ),

          ],
        ),
      ),
    );
  }
}
