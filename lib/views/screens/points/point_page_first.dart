import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/utils/appIcons.dart';
import '../../widgets/point_widget/option/option_3.dart';
import '../../widgets/point_widget/option/option_code.dart';
import '../../widgets/point_widget/option/option_convertion_point.dart';
import '../../widgets/point_widget/point_car_footer.dart';
import '../../widgets/point_widget/point_header.dart';
import '../../widgets/point_widget/point_parrainage.dart';

class PointsPageFirst extends StatelessWidget {
  const PointsPageFirst({super.key});

  @override
  Widget build(BuildContext context) {
    double _screenHeightCardScrool = MediaQuery.of(context).size.height * 0.15;

    return Scaffold(
      appBar: AppBar(
        leading: AppIcons.backSizeProfil,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              PointsHeader(),
              SizedBox(height: 20),
              Container(
                height: _screenHeightCardScrool,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    OptionCode(
                        optionCode: 'Option 1',
                        description: 'Ajouter un Code Promo',
                        iconData: AppIcons.sun_profil),
                    SizedBox(width: 15),
                    OptionConversion(
                        optionConversion: 'Option 2',
                        description: 'Convertir mes points',
                        iconData: AppIcons.receipt_disscount),
                    SizedBox(width: 15),
                    Option3(
                        option3: 'Option 3',
                        description: 'Lorem ipsum dolor',
                        iconData: AppIcons.ticket),
                  ],
                ),
              ),
              SizedBox(height: 20),
              ParrainageTile(
                icon: AppIcons.addUser,
                title: 'Invitez un ami et gagnez 500 FCFA dès \nsa première course !',
                description: 'Votre code de parrainage : XhYgs772',
              ),
              SizedBox(height: 20),
              CarFooterPage(),
            ],
          ),
        ),
      ),
    );
  }
}
