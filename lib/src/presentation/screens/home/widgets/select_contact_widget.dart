import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:sizer/sizer.dart';

class SelectContactWidget extends StatefulWidget {
  const SelectContactWidget({super.key});

  @override
  State<SelectContactWidget> createState() => _SelectContactWidgetState();
}

class _SelectContactWidgetState extends State<SelectContactWidget> {
  TextEditingController _phoneNbCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(children: [
        Text('Saisissez le numéro de téléphone\nde la personne',
            textAlign: TextAlign.center,
            style: TextStyle(
                color: Color(0xFF1C2240),
                fontSize: 20,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w600,
                height: 0,
                letterSpacing: -0.30)),
        Container(margin: EdgeInsets.only(bottom: 12)),
        IntlPhoneField(
            controller: _phoneNbCtrl,
            pickerDialogStyle: PickerDialogStyle(
                searchFieldCursorColor: Theme.of(context).colorScheme.secondary,
                listTileDivider: Divider(color: Colors.black12),
                searchFieldPadding: EdgeInsets.only(top: 12),
                countryCodeStyle: TextStyle(
                    fontSize: 12,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w500),
                countryNameStyle:
                    TextStyle(fontSize: 16, fontFamily: 'Outfit')),
            style: TextStyle(fontSize: 16, fontFamily: 'Outfit'),
            decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                        width: 1,
                        color: Theme.of(context).colorScheme.secondary),
                    borderRadius: BorderRadius.circular(10.0)),
                focusedErrorBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 1, color: Colors.red),
                    borderRadius: BorderRadius.circular(10.0)),
                contentPadding: EdgeInsets.zero,
                counterText: '',
                //errorText: 'Numéro de téléphone non valide',

                errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(width: 10, color: Colors.red),
                    borderRadius: BorderRadius.circular(10.0)),
                prefixIconConstraints: BoxConstraints(minWidth: 25.w)),
            invalidNumberMessage: 'Numéro de téléphone non valide',
            showDropdownIcon: false,
            autofocus: true,
            cursorColor: Theme.of(context).colorScheme.secondary,
            searchText: 'Rechercher un pays',
            initialCountryCode: 'SN',
            onChanged: (phone) {
              /* String numWithoutPlus = phone.completeNumber.replaceFirst('+', '');
                  setState(() {
                    phoneNumber = numWithoutPlus;
                  });
                  print(phoneNumber); // Affiche le numéro sans le "+" */
            },
            onCountryChanged: (country) {
              print('Country changed to: ' + country.name);
            }),
        Container(margin: EdgeInsets.only(bottom: 4)),
        ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text('Mes Contact',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w700,
                    height: 0,
                    letterSpacing: -0.24))),
        Divider(height: 0),
        Expanded(
            child: ListView.separated(
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading:
                        SvgPicture.asset('assets/icons/profile-circle.svg'),
                    title: Text('Maman ❤️',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w600,
                            height: 0)),
                    subtitle: Text('78 001 00 02',
                        style: TextStyle(
                            color: Color(0xFF6F7071),
                            fontSize: 12,
                            fontFamily: 'Outfit',
                            fontWeight: FontWeight.w500,
                            height: 0.08))),
                separatorBuilder: (context, index) => Divider(height: 0),
                itemCount: 10))
      ]),
    );
  }
}
