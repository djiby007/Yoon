import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/presentation/ui/screens/authentification/AuthOTP.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../../widgets/utils/constants.dart';



class AuthNumScreen extends StatefulWidget {
  @override
  _AuthNumScreenState createState() => _AuthNumScreenState();
}


class _AuthNumScreenState extends State<AuthNumScreen> {

  String selectedCountryCode = '+221'; // Indicatif du Sénégal
  TextEditingController _phoneNumberController = TextEditingController();
  FocusNode focusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 35, top: 115.0, right: 25),
        child: Container(
          child:  Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
             /* Text(
                'Saisissez votre numéro de téléphone',
                style: TextStyle(
                    fontSize: 28, fontFamily: 'Outfit'
                ),
              ),*/
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    color: colorBackground,
                    fontSize: 28,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Outfit',
                  ),
                  children: [
                    TextSpan(
                      text: "Saisissez votre ",
                    ),
                    TextSpan(
                      text: "numero de téléphone",
                      style: TextStyle(
                        fontSize: 28,
                        color: colorBackground,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Vous allez recevoir un code de validation par SMS',
                style: TextStyle(fontSize: 16, fontFamily: 'Outfit'),
              ),
              SizedBox(height: 20),

              IntlPhoneField(
                style: TextStyle(fontSize: 16, fontFamily: 'Outfit'),
                focusNode: focusNode,
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  border: OutlineInputBorder(
                    borderSide: BorderSide(),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  //errorText: 'Numéro invalide',
                  contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 12), // Ajustez la marge ici
                  prefixIconConstraints: BoxConstraints(
                    minWidth: 40,
                  ),
                ),
                showDropdownIcon: false,
                languageCode: "SN",
                initialCountryCode: 'SN',

                onChanged: (phone) {
                  print(phone.completeNumber);
                },
                onCountryChanged: (country) {
                  print('Country changed to: ' + country.name);
                },
              ),
              SizedBox(height: 50),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: colorBackground,),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => AuthOTP()),
                  );
                },
                child: Text(
                  'Suivant',
                  style: TextStyle(fontSize: 16, fontFamily: 'Outfit',color: colorWhite,height: 3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
