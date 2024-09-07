// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class InputComponent extends StatelessWidget {
  InputComponent(
      {super.key,
      required this.hinText,
      this.sufixIcon,
      this.color,
      this.textEditingController,
      this.keyboardType,
      this.autofocus = false});

  String hinText;
  Widget? sufixIcon;
  Color? color;
  TextEditingController? textEditingController;
  TextInputType? keyboardType;
  bool autofocus;

  @override
  Widget build(BuildContext context) {
    return TextField(
        controller: textEditingController,
        autofocus: autofocus,
        cursorColor: Theme.of(context).colorScheme.secondary,cursorHeight: 14,
        decoration: InputDecoration(
            suffixIconConstraints:
                const BoxConstraints(maxWidth: 50, maxHeight: 50),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide:
                    BorderSide(color: Theme.of(context).colorScheme.secondary)),
            hintText: hinText,
            hintStyle: TextStyle(
                color: Color(0xFF5E5E5E),
                fontSize: 16,
                fontFamily: 'Outfit',
                fontWeight: FontWeight.w300,
                height: 0.09),
            suffixIcon:
                Padding(padding: const EdgeInsets.all(8.0), child: sufixIcon)),
        onTap: () {},
        style: TextStyle(
            color: Theme.of(context).colorScheme.secondary,
            fontSize: 16,
            fontFamily: 'Outfit',
            fontWeight: FontWeight.w300,
            height: 0.09));
  }
}
