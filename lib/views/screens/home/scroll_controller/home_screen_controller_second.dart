import 'package:flutter/material.dart';

import '../../../widgets/home_screen/ui/home_screen_second.dart';


class HomeScreenYoonSecond extends StatelessWidget {
  const HomeScreenYoonSecond({
    required this.scrollController,
  });
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) => HomeScreenSecond(
    scrollController: scrollController,
  );
}
