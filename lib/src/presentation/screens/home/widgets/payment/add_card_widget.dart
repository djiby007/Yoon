import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/components/input_component.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AddCardWidget extends StatefulWidget {
  const AddCardWidget({super.key});

  @override
  State<AddCardWidget> createState() => _AddCardWidgetState();
}

class _AddCardWidgetState extends State<AddCardWidget> {
  TextEditingController nameCtrl = TextEditingController();
  TextEditingController numberCardCtrl = TextEditingController();
  TextEditingController expireCtrl = TextEditingController();
  TextEditingController codeCtrl = TextEditingController();

  bool asDefault = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        //padding: EdgeInsets.only(left: 16, right: 16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Text('Ajoutez une carte',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Color(0xFF1C2240),
                  fontSize: 28,
                  fontFamily: 'Outfit',
                  fontWeight: FontWeight.w700,
                  height: 0,
                  letterSpacing: -0.42)),
          SizedBox(height: 11),
          Text(
              'Veuillez saisir les informations présentes sur votre carte bancaire.',
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontFamily: 'Outfit',
                  fontWeight: FontWeight.w300,
                  height: 0,
                  letterSpacing: -0.24)),
          SizedBox(height: 16),
          InputComponent(
              autofocus: false,
              textEditingController: nameCtrl,
              hinText: 'Nom & Prénoms',
              sufixIcon:
                  SvgPicture.asset('assets/icons/search.svg', width: 24)),
          SizedBox(height: 12),
          InputComponent(
              autofocus: false,
              textEditingController: numberCardCtrl,
              hinText: 'Numéro de la carte',
              sufixIcon:
                  SvgPicture.asset('assets/icons/search.svg', width: 24)),
          SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(
                child: InputComponent(
                    autofocus: false,
                    textEditingController: expireCtrl,
                    hinText: 'MM/AA',
                    sufixIcon: SvgPicture.asset('assets/icons/search.svg',
                        width: 24))),
            SizedBox(width: 20),
            Expanded(
                child: InputComponent(
                    autofocus: false,
                    textEditingController: codeCtrl,
                    hinText: 'CVC',
                    sufixIcon: SvgPicture.asset('assets/icons/search.svg',
                        width: 24))),
          ]),
          SizedBox(height: 24),
          ListTile(
              onTap: () {
                setState(() {
                  asDefault = !asDefault;
                });
              },
              contentPadding: EdgeInsets.zero,
              leading: Container(
                  width: 24,
                  height: 24,
                  decoration: ShapeDecoration(
                      shape: CircleBorder(
                          side: BorderSide(
                              width: 7,
                              color: asDefault
                                  ? Color(0xFF00A0FF)
                                  : Color(0xFFE5EDF2))))),
              title: Text('Définir comme carte par défaut',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w600,
                      height: 0))),
          SizedBox(height: 24),
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
                width: double.infinity,
                alignment: Alignment.center,
                height: 50,
                decoration: ShapeDecoration(
                    color: Color(0xFF1C2240),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(90),
                    )),
                child: Text('Sauvegarder',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.w400,
                        height: 0,
                        letterSpacing: -0.27))),
          )
        ]));
  }
}
