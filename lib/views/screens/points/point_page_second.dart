import 'package:flutter/material.dart';

import '../../../utils/appIcons.dart';
import '../../../utils/constantColor.dart';
import '../../widgets/point_widget/option/option_3.dart';
import '../../widgets/point_widget/option/option_code.dart';
import '../../widgets/point_widget/option/option_convertion_point.dart';
import '../../widgets/point_widget/point_header.dart';
import '../../widgets/point_widget/point_list.dart';
import '../../widgets/point_widget/point_tier.dart';

class PointsPageSecond extends StatelessWidget {
  const PointsPageSecond({super.key});

  @override
  Widget build(BuildContext context) {
    double _screenHeightScond = MediaQuery.of(context).size.height * 0.2;
    double _screenWidthBtn = MediaQuery.of(context).size.width * 0.80;
    double _screenHeightBtn = MediaQuery.of(context).size.height * 0.06;


    return Scaffold(
      appBar: AppBar(
        leading: AppIcons.backSizeProfil,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              PointsHeader(),
              SizedBox(height: 20),
              PointsList(),
              Container(
                height: _screenHeightScond,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    OptionCode(
                        optionCode: 'Mes points',
                        description: 'XXX points',
                        iconData: AppIcons.sun_profil),
                    Center(child: AppIcons.arrow),
                    OptionConversion(
                        optionConversion: 'Lorem ipsum',
                        description: '2500 frs',
                        iconData: AppIcons.receipt_disscount),
                  ],
                ),
              ),
              SizedBox(height: 10),

              TextButton(
                  onPressed: () {

                  },
                  child: Text('Convertir mes points Yoon',
                      style: TextStyle(fontSize: 18, fontFamily: 'Outfit',fontWeight: FontWeight.w400)),
                  style: TextButton.styleFrom(
                    backgroundColor: colorTextPayementAdd1,
                    primary: Colors.white,
                    minimumSize: Size(_screenWidthBtn, _screenHeightBtn),
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(90)),
                    ),
                  ),
                ),

            ],
          ),
        ),
    );
  }
}
