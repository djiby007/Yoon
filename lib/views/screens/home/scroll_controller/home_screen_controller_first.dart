import 'package:flutter/material.dart';

import '../../../widgets/home_screen/ui/home_screen_first.dart';


class HomeScreenYoonFirst extends StatelessWidget {
  const HomeScreenYoonFirst({
    required this.scrollController,
  });
  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) => HomeScreenFirst(
        scrollController: scrollController,
      );
}
