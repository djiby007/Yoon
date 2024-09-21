// ignore_for_file: must_be_immutable

import 'package:flutter/cupertino.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/search/search_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/search/home_widget.dart';

class HomeBottomWidget extends StatefulWidget {
  HomeBottomWidget({super.key});

  @override
  State<HomeBottomWidget> createState() => _HomeBottomWidgetState();
}

class _HomeBottomWidgetState extends State<HomeBottomWidget> {
  bool onSearchTapped = false;
  @override
  Widget build(BuildContext context) {
    return  onSearchTapped
            ? SearchWidget(
                callback: () {
                  setState(() {
                    onSearchTapped = false;
                  });
                })
            : HomeWidget(
                callback: () {
                  setState(() {
                    onSearchTapped = true;
                  });
                });
  }
}
