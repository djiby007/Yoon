import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/presentation/ui/screens/authentification/AuthName.dart';
import 'package:flutter_client_mobile/presentation/widgets/constants.dart';
import 'package:pinput/pinput.dart';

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
      body: Padding(
        padding: const EdgeInsets.only(left: 25, top: 115.0, right: 20),
        child:  Container(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Saisissez le code à 6 chiffres que vous avez reçu.',
                style: TextStyle(fontSize: 28, fontFamily: 'Outfit'),
              ),
              SizedBox(height: 10),
              Text(
                'Nous l’avons envoyé au +221 000 00 00',
                style: TextStyle(fontSize: 16, fontFamily: 'Outfit'),
              ),
              SizedBox(height: 30),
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
              SizedBox(height: 80),
              Text(
                'Vous n’avez pas reçu de code ?',
                style: TextStyle(fontSize: 14, fontFamily: 'Outfit'),
              ),
              Row(

                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(7.0),
                      ),
                      fixedSize: Size.fromWidth(170),
                      side: BorderSide(
                        color: colorResendCode,
                      ),
                      backgroundColor: colorResendCode,
                      padding: EdgeInsets.only(left: 2),
                    ),
                    onPressed: () {

                    },
                    child: Text(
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
      ),
    );
  }
}
