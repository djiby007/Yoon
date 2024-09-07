import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/domaine/usecases/auth/signin_usecase.dart';
import 'package:flutter_client_mobile/src/injection_container.dart';
import 'package:flutter_client_mobile/src/presentation/screens/auth/ui/otp_ui.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:sizer/sizer.dart';

class LoginUI extends StatefulWidget {
  const LoginUI({super.key});

  @override
  State<LoginUI> createState() => _LoginUIState();
}

class _LoginUIState extends State<LoginUI> {
  TextEditingController _phoneNbCtrl = TextEditingController();
  String? phoneNumber;
  bool submitting = false;

  @override
  void dispose() {
    _phoneNbCtrl.dispose();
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
                            text: 'Saisissez votre ',
                            style: TextStyle(
                                color: Theme.of(context).colorScheme.secondary,
                                fontSize: 28,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w400,
                                height: 0,
                                letterSpacing: -0.42)),
                        TextSpan(
                            text: 'numéro\nde téléphone',
                            style: TextStyle(
                                color: Theme.of(context).colorScheme.secondary,
                                fontSize: 28,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w700,
                                height: 0,
                                letterSpacing: -0.42))
                      ])),
                      Container(margin: EdgeInsets.only(bottom: 10)),
                      Text('Vous allez recevoir un code de validation par SMS',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontFamily: 'Outfit',
                              fontWeight: FontWeight.w300,
                              height: 0,
                              letterSpacing: -0.24)),
                      Container(margin: EdgeInsets.only(bottom: 24)),
                      IntlPhoneField(
                          controller: _phoneNbCtrl,
                          pickerDialogStyle: PickerDialogStyle(
                              searchFieldCursorColor:
                                  Theme.of(context).colorScheme.secondary,
                              listTileDivider: Divider(color: Colors.black12),
                              searchFieldPadding: EdgeInsets.only(top: 12),
                              countryCodeStyle: TextStyle(
                                  fontSize: 12,
                                  fontFamily: 'Outfit',
                                  fontWeight: FontWeight.w500),
                              countryNameStyle: TextStyle(
                                  fontSize: 16, fontFamily: 'Outfit')),
                          style: TextStyle(fontSize: 16, fontFamily: 'Outfit'),
                          decoration: InputDecoration(
                              border: inputBorder,
                              focusedBorder: inputBorder,
                              focusedErrorBorder: OutlineInputBorder(
                                  borderSide:
                                      BorderSide(width: 1, color: Colors.red),
                                  borderRadius: BorderRadius.circular(10.0)),
                              contentPadding: EdgeInsets.zero,
                              counterText: '',
                              //errorText: 'Numéro de téléphone non valide',

                              errorBorder: OutlineInputBorder(
                                  borderSide:
                                      BorderSide(width: 10, color: Colors.red),
                                  borderRadius: BorderRadius.circular(10.0)),
                              prefixIconConstraints:
                                  BoxConstraints(minWidth: 25.w)),
                          invalidNumberMessage:
                              'Numéro de téléphone non valide',
                          showDropdownIcon: false,
                          autofocus: true,
                          cursorColor: Theme.of(context).colorScheme.secondary,
                          searchText: 'Rechercher un pays',
                          initialCountryCode: 'SN',
                          onChanged: (phone) {
                            String numWithoutPlus =
                                phone.completeNumber.replaceFirst('+', '');
                            phoneNumber = numWithoutPlus;
                          },
                          onCountryChanged: (country) {
                            print('Country changed to: ' + country.name);
                          }),
                      Container(margin: EdgeInsets.only(bottom: 32)),
                      GestureDetector(
                          onTap: submitting
                              ? null
                              : () async {
                                  print(_phoneNbCtrl.text);
                                  print(phoneNumber);
                                  if (phoneNumber != null) {
                                    FocusScopeNode currentFocus =
                                        FocusScope.of(context);
                                    if (!currentFocus.hasPrimaryFocus &&
                                        currentFocus.focusedChild != null) {
                                      currentFocus.focusedChild?.unfocus();
                                    }
                                    setState(() {
                                      submitting = true;
                                    });
                                    var result = await sl<SigninUsecase>()
                                        .call(phoneNumber!);
                                    result.fold((l) {
                                      print(l);
                                    }, (r) {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  OTPUI(username: r)));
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
                                  : Text('Suivant',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontFamily: 'Outfit',
                                          fontWeight: FontWeight.w400,
                                          height: 0,
                                          letterSpacing: -0.27))))
                    ]))));
  }

  InputBorder get inputBorder => OutlineInputBorder(
      borderSide:
          BorderSide(width: 1, color: Theme.of(context).colorScheme.secondary),
      borderRadius: BorderRadius.circular(10.0));
}
