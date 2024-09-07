// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/auth/otp_validation_usecase%20.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/presentation/screens/auth/ui/profile_register_ui.dart';
import 'package:pinput/pinput.dart';

class OTPUI extends StatefulWidget {
  OTPUI({super.key, required this.username});
  String username;

  @override
  State<OTPUI> createState() => _OTPUIState();
}

class _OTPUIState extends State<OTPUI> {
  bool submitting = false;
  String? optCode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsets.only(left: 16, right: 16, top: 63),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(TextSpan(children: [
                        TextSpan(
                            text: 'Saisissez le code',
                            style: TextStyle(
                                color: Color(0xFF1C2240),
                                fontSize: 28,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w400,
                                height: 0,
                                letterSpacing: -0.42)),
                        TextSpan(
                            text: ' à 6 \nchiffres',
                            style: TextStyle(
                                color: Color(0xFF1C2240),
                                fontSize: 28,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w700,
                                height: 0,
                                letterSpacing: -0.42)),
                        TextSpan(
                            text: ' que vous avez reçu.',
                            style: TextStyle(
                                color: Color(0xFF1C2240),
                                fontSize: 28,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w400,
                                height: 0,
                                letterSpacing: -0.42))
                      ])),
                      Container(margin: EdgeInsets.only(bottom: 10)),
                      Text('Nous l’avons envoyé au ${widget.username}',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontFamily: 'Outfit',
                              fontWeight: FontWeight.w300,
                              height: 0,
                              letterSpacing: -0.24)),
                      Container(margin: EdgeInsets.only(bottom: 24)),
                      Pinput(
                          length: 6,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          defaultPinTheme: defaultPinTheme,
                          focusedPinTheme: defaultPinTheme.copyWith(
                              decoration: defaultPinTheme.decoration!.copyWith(
                                  border: Border.all(
                                      color: Colors.white, width: 1))),
                          onCompleted: (pin) {
                            setState(() {
                              optCode = pin;
                            });
                          }),
                      Container(margin: EdgeInsets.only(bottom: 32)),
                      GestureDetector(
                          onTap: submitting
                              ? null
                              : () async {
                                  if (optCode != null) {
                                    FocusScopeNode currentFocus =
                                        FocusScope.of(context);
                                    if (!currentFocus.hasPrimaryFocus &&
                                        currentFocus.focusedChild != null) {
                                      currentFocus.focusedChild?.unfocus();
                                    }
                                    setState(() {
                                      submitting = true;
                                    });
                                    var result =
                                        await sl<OtpvalidationUsecase>().call(
                                            phoneNumber: widget.username,
                                            otpCode: optCode!);
                                    result.fold((l) {
                                      print(l);
                                    }, (r) {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  ProfileRegisterUI(
                                                    phoneNumber:
                                                        widget.username,
                                                    token: r,
                                                  )));
                                    });
                                    setState(() {
                                      submitting = false;
                                    });
                                  }
                                },
                          child: Container(
                              width: double.infinity,
                              height: 50,
                              alignment: Alignment.center,
                              decoration: ShapeDecoration(
                                  color:
                                      Theme.of(context).colorScheme.secondary,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(90))),
                              child: submitting
                                  ? SizedBox(
                                      height: 30,
                                      width: 30,
                                      child: CircularProgressIndicator(
                                          strokeWidth: 1, color: Colors.white))
                                  : Text('Valider',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontFamily: 'Outfit',
                                          fontWeight: FontWeight.w400,
                                          height: 0,
                                          letterSpacing: -0.27)))),
                      Container(margin: EdgeInsets.only(bottom: 75)),
                      Text('Vous n’avez pas reçu de code ?',
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontSize: 14,
                              fontFamily: 'Helvetica Neue',
                              fontWeight: FontWeight.w400,
                              height: 0.06,
                              letterSpacing: -0.21)),
                      Container(margin: EdgeInsets.only(bottom: 32)),
                      TextButton(
                          onPressed: () {},
                          child: Text('Renvoyez le code',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w300,
                                  height: 0,
                                  letterSpacing: -0.24)))
                    ]))));
  }

  PinTheme get defaultPinTheme => PinTheme(
      width: 42,
      height: 52,
      textStyle: TextStyle(fontSize: 32, color: Colors.black),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Color(0xFF1C2240), width: 1)));
}
