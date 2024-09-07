// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/blocs/authenticate_bloc/authenticate_bloc.dart';
import 'package:flutter_client_mobile/src/presentation/screens/auth/widgets/input_widget.dart';

class ProfileRegisterUI extends StatefulWidget {
  ProfileRegisterUI(
      {super.key, required this.phoneNumber, required this.token});
  String phoneNumber;
  String token;

  @override
  State<ProfileRegisterUI> createState() => _ProfileRegisterUIState();
}

class _ProfileRegisterUIState extends State<ProfileRegisterUI> {
  bool submitting = false;
  TextEditingController _firstnameCtrl = TextEditingController();
  TextEditingController _lastnameCtrl = TextEditingController();

  @override
  void dispose() {
    _firstnameCtrl.dispose();
    _lastnameCtrl.dispose();
    super.dispose();
  }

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
                            text: 'Veuillez saisir votre',
                            style: TextStyle(
                                color: Color(0xFF1C2240),
                                fontSize: 28,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w400,
                                height: 0,
                                letterSpacing: -0.42)),
                        TextSpan(
                            text: ' nom\net prénom',
                            style: TextStyle(
                                color: Color(0xFF1C2240),
                                fontSize: 28,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w700,
                                height: 0,
                                letterSpacing: -0.42))
                      ])),
                      Container(margin: EdgeInsets.only(bottom: 10)),
                      Text('Lorem ipsum dolor sit amet consectetur.',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontFamily: 'Outfit',
                              fontWeight: FontWeight.w300,
                              height: 0,
                              letterSpacing: -0.24)),
                      Container(margin: EdgeInsets.only(bottom: 24)),
                      InputWidget(
                          hintext: 'Prénom',
                          obscureText: false,
                          textEditingController: _firstnameCtrl),
                      Container(margin: EdgeInsets.only(bottom: 20)),
                      InputWidget(
                          hintext: 'Nom',
                          obscureText: false,
                          textEditingController: _lastnameCtrl),
                      Container(margin: EdgeInsets.only(bottom: 32)),
                      GestureDetector(
                        onTap: () async {
                          if (_firstnameCtrl.text.isNotEmpty &&
                              _lastnameCtrl.text.isNotEmpty) {
                            FocusScopeNode currentFocus =
                                FocusScope.of(context);
                            if (!currentFocus.hasPrimaryFocus &&
                                currentFocus.focusedChild != null) {
                              currentFocus.focusedChild?.unfocus();
                            }
                            setState(() {
                              submitting = true;
                            });

                            //! login user
                            context.read<AuthenticateBloc>().add(
                                LoginAuthenticateEvent(
                                    token: widget.token,
                                    firstName: _firstnameCtrl.text,
                                    lastName: _lastnameCtrl.text));

                            WidgetsBinding.instance
                                .addPostFrameCallback((timeStamp) {
                              Navigator.popUntil(
                                  context, (route) => route.isFirst);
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
                                color: Theme.of(context).colorScheme.secondary,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(90))),
                            child: Text('Suivant',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontFamily: 'Outfit',
                                    fontWeight: FontWeight.w400,
                                    height: 0,
                                    letterSpacing: -0.27))),
                      )
                    ]))));
  }
}
