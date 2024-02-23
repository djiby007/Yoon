import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/utils/appIcons.dart';
import 'package:flutter_client_mobile/views/widgets/point_widget/point_tier.dart';

class PointsList extends StatelessWidget {
  const PointsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
        children: [
          PointTier(icon: AppIcons.etoile,title: '50 Points !', subtitle: 'Lorem ipsum dolor'),
          PointTier(icon: AppIcons.favv,title: '75 Points !', subtitle: 'Lorem ipsum dolor'),
          PointTier(icon: AppIcons.medal,title: '100 Points !', subtitle: 'Lorem ipsum dolor'),
        ],
      ),
    );
  }
}