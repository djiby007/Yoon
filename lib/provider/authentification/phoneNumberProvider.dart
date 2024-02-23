import 'package:flutter/material.dart';

class PhoneNumberProvider with ChangeNotifier {
  String selectedCountryCode = '+221'; // Indicatif du Sénégal
  TextEditingController phoneNumberController = TextEditingController();
  FocusNode focusNode = FocusNode();

  void updateCountryCode(String code) {
    selectedCountryCode = code;
    notifyListeners();
  }

// Ajoutez d'autres méthodes ou propriétés selon vos besoins
}
