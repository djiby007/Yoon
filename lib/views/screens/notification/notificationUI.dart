import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/utils/appIcons.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../widgets/notification_widget/notification_tile.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        leading: IconButton(
          icon: SvgPicture.asset('assets/svg/back_svg.svg',
            width: 100,
            height: 80,),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('Notifications', style: TextStyle(
            fontSize: 24,
          fontFamily: 'Outfit',
          fontWeight: FontWeight.bold
        ),),
        backgroundColor: Colors.transparent,
        elevation: 1,
      ),
      body: ListView(
        padding: EdgeInsets.all(30.0),
        children: <Widget>[
          NotificationTile(
           // icon: SvgPicture.asset('assets/svg/notification_bing.svg'),
            icon: AppIcons.notification,
            title: 'Lorem ipsum dolor sit amet!',
            description: 'Lorem ipsum dolor sit amet consectetur. Conque sed urna faucibus luctus porttitor.',
          ),
          NotificationTile(
            icon: SvgPicture.asset('assets/svg/discount_shape.svg'),
            title: 'Expiration du code Promo',
            description: 'Lorem ipsum dolor sit amet consectetur. Conque sed urna faucibus luctus porttitor.',
          ),
          NotificationTile(
            icon: SvgPicture.asset('assets/svg/receipt.svg'),
            title: 'Conversion Points Yoon',
            description: 'Lorem ipsum dolor sit amet consectetur. Conque sed urna faucibus luctus porttitor.',
          ),
          NotificationTile(
            icon: SvgPicture.asset('assets/svg/notification_bing.svg'),
            title: 'Moyen de Paiement ajouté!',
            description: 'Lorem ipsum dolor sit amet consectetur. Conque sed urna faucibus luctus porttitor.',
          ),
        ],
      ),
    );
  }
}
