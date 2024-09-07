// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class InputWidget extends StatelessWidget {
  InputWidget(
      {super.key,
      this.padding,
      required this.hintext,
      required this.obscureText,
      this.prefixIcon,
      this.sufixIcon,
      this.label,
      this.txtFieldValue,
      this.minLines,
      this.maxLine,
      this.color,
      required this.textEditingController,
      this.keyboardType});

  EdgeInsetsGeometry? padding;
  String hintext;
  bool obscureText;
  Widget? prefixIcon;
  Widget? sufixIcon;
  String? txtFieldValue;
  String? label;
  int? maxLine;
  int? minLines;
  Color? color;
  TextEditingController textEditingController;
  TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextField(
        controller: textEditingController,
        cursorColor: Theme.of(context).colorScheme.secondary,
        decoration: inputDecoration);
  }

  InputDecoration get inputDecoration => InputDecoration(
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.black38, width: 0.5)),
      focusedBorder:  OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.blue, width: 1)),
      border: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black12, width: 0)),
      hintStyle: const TextStyle(
          color: Color(0xFFA6A4A4),
          fontSize: 16,
          fontFamily: 'Outfit',
          fontWeight: FontWeight.w300,
          height: 0,
          letterSpacing: -0.24),
      hintText: hintext);
}
