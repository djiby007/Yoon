// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/components/custom_dialog_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/rewards/dto/option_dto.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:sizer/sizer.dart';

class SaveMobileMoneyDialog extends StatefulWidget {
  SaveMobileMoneyDialog(
      {super.key, required this.option, required this.callback});
  OptionDto option;
  VoidCallback callback;

  @override
  State<SaveMobileMoneyDialog> createState() => _SaveMobileMoneyDialogState();
}

class _SaveMobileMoneyDialogState extends State<SaveMobileMoneyDialog> {
  TextEditingController _phoneNbCtrl = TextEditingController();
  String? phoneNumber;

  @override
  void dispose() {
    _phoneNbCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomDialogComponent(
        child: Container(
            padding:
                const EdgeInsets.only(top: 6, bottom: 23, left: 16, right: 16),
            /*  margin: EdgeInsets.only(
              bottom:  MediaQuery.of(context).viewInsets.bottom + 5), */
            decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                shadows: [
                  BoxShadow(
                      color: Color(0x0C000000),
                      blurRadius: 30,
                      offset: Offset(0, 0),
                      spreadRadius: 4)
                ]),
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Container(
                    width: 44,
                    height: 4,
                    decoration: ShapeDecoration(
                        color: Color(0xFFD7D7D7),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20)))),
                const SizedBox(height: 30),
                SizedBox(height: 30),
                Container(
                    //padding: EdgeInsets.all(23),
                    width: 97,
                    height: 97,
                    decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: CircleBorder(
                            side: BorderSide(
                                width: 1, color: Color(0xFF15CF74)))),
                    child:
                        Image.asset(widget.option.icon, fit: BoxFit.contain)),
                SizedBox(height: 20),
                Text('Votre numéro ${widget.option.title}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Color(0xFF1C2240),
                        fontSize: 28,
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.w700,
                        height: 0,
                        letterSpacing: -0.42)),
                SizedBox(height: 9),
                Text('Saisissez le numéro de téléphone associé à votre compte',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.w300,
                        height: 0,
                        letterSpacing: -0.24)),
                SizedBox(height: 27),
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
                        countryNameStyle:
                            TextStyle(fontSize: 16, fontFamily: 'Outfit')),
                    style: TextStyle(fontSize: 16, fontFamily: 'Outfit'),
                    decoration: InputDecoration(
                        border: inputBorder,
                        focusedBorder: inputBorder,
                        focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 1, color: Colors.red),
                            borderRadius: BorderRadius.circular(10.0)),
                        contentPadding: EdgeInsets.zero,
                        counterText: '',
                        //errorText: 'Numéro de téléphone non valide',

                        errorBorder: OutlineInputBorder(
                            borderSide:
                                BorderSide(width: 10, color: Colors.red),
                            borderRadius: BorderRadius.circular(10.0)),
                        prefixIconConstraints: BoxConstraints(minWidth: 25.w)),
                    invalidNumberMessage: 'Numéro de téléphone non valide',
                    showDropdownIcon: false,
                    autofocus: false,
                    cursorColor: Theme.of(context).colorScheme.secondary,
                    searchText: '77 123 00 00',
                    initialCountryCode: 'SN',
                    onChanged: (phone) {
                      String numWithoutPlus =
                          phone.completeNumber.replaceFirst('+', '');
                      phoneNumber = numWithoutPlus;
                    },
                    onCountryChanged: (country) {
                      print('Country changed to: ' + country.name);
                    }),
                SizedBox(height: 20),
                GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      widget.callback();
                    },
                    child: Container(
                        height: 50,
                        alignment: Alignment.center,
                        decoration: ShapeDecoration(
                            color: Color(0xFF1C2240),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(90))),
                        child: Text('Sauvegarder',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w400,
                                height: 0,
                                letterSpacing: -0.27))))
              ]),
            )));
  }

  InputBorder get inputBorder => OutlineInputBorder(
      borderSide:
          BorderSide(width: 1, color: Theme.of(context).colorScheme.secondary),
      borderRadius: BorderRadius.circular(10.0));
}
