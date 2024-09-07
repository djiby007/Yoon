import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  SharedPreferences sharedPreferences;
  LocalStorage(this.sharedPreferences) {
    language = ValueNotifier<String>('fr');
    getLanguage();
  }

  late ValueNotifier<String> language; // = ValueNotifier<String>('en');

  String? getToken() {
    return sharedPreferences.getString('TOKEN');
  }

  Future<bool> setToken(token) {
    return sharedPreferences.setString('TOKEN', token);
  }

  String? getUsername() {
    return sharedPreferences.getString('USERNAME');
  }

  Future<bool> setUsername(username) {
    return sharedPreferences.setString('USERNAME', username);
  }

  getUser() {
    return sharedPreferences.getString('USER');
  }

  Future setUser(user) {
    return sharedPreferences.setString('USER', user);
  }

  getLanguage() {
    String? lg = sharedPreferences.getString('LANGUAGE');
    lg ??= 'fr';
    language.value = lg;
  }

  Future setLanguage(String languageValue) {
    var lg = sharedPreferences.setString('LANGUAGE', languageValue);
    language.value = languageValue;
    return lg;
  }

  Future removeAll() {
    return sharedPreferences.clear();
  }
}
