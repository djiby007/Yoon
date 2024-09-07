import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/components/back_btn_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/widgets/app_bar_widget.dart';
import 'package:flutter_client_mobile/src/presentation/components/icon_notification_component.dart';
import 'package:flutter_client_mobile/src/presentation/screens/profil/dto/grid_item_dto.dart';
import 'package:flutter_client_mobile/src/presentation/screens/profil/widgets/grid_item_widget.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfilUI extends StatelessWidget {
  const ProfilUI({super.key});

  @override
  Widget build(BuildContext context) {
    List<GridItemDto> gridItems = [
      GridItemDto(
          icon: 'assets/icons/car.svg',
          color: Color(0xFFCCECFF),
          title: '37 Km',
          subTitle: 'parcourus avec Yoon'),
      GridItemDto(
        icon: 'assets/icons/cup.svg',
        color: Color(0xFFFACC15),
        title: '123ème',
        subTitle: 'plus gros voyageur de Yoon Dakar',
      ),
      GridItemDto(
          icon: 'assets/icons/sun.svg',
          color: Color(0xFFE8FFEB),
          title: 'XX CO2',
          subTitle: 'Économisée'),
      GridItemDto(
          icon: 'assets/icons/cloud-drizzle.svg',
          color: Color(0xFF5FF6A4),
          title: 'XXX',
          subTitle: 'Votre empreinte carbonne'),
    ];

    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBarWidget(
            color: Colors.transparent,
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   BackBtnComponent(),
                  const IconNotificationComponent()
                ])),
        body: ListView(
            padding: EdgeInsets.only(top: 152, left: 16, right: 16, bottom: 32),
            children: [
              SvgPicture.asset('assets/logo/logo.svg',
                  width: 130, height: 32.50),
              Container(margin: EdgeInsets.only(bottom: 20.5)),
              Container(
                  width: double.infinity,
                  height: 100,
                  alignment: Alignment.center,
                  padding: const EdgeInsets.only(
                      top: 14, left: 26, right: 26, bottom: 14),
                  clipBehavior: Clip.antiAlias,
                  decoration: ShapeDecoration(
                      shape: RoundedRectangleBorder(
                          side: BorderSide(width: 1, color: Color(0xFF15CF74)),
                          borderRadius: BorderRadius.circular(20)),
                      shadows: [
                        BoxShadow(
                            color: Color(0x0A000000),
                            blurRadius: 32,
                            offset: Offset(0, 0),
                            spreadRadius: 4)
                      ]),
                  child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Fatou,',
                            style: TextStyle(
                                color: Theme.of(context).colorScheme.secondary,
                                fontSize: 24,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w700,
                                height: 0.04)),
                        const SizedBox(height: 8),
                        Text(
                            'Lorem ipsum dolor sit amet consectetur. Vitae nec parturient in turpis tortor etiam at.',
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w400,
                                height: 0,
                                letterSpacing: -0.24))
                      ])),
              const SizedBox(height: 20),
              GridView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: gridItems.length,
                  primary: false,
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      mainAxisExtent: 130,
                      crossAxisCount: 2),
                  itemBuilder: (context, index) =>
                      GridItemWidget(gridItemDto: gridItems[index])),
              const SizedBox(height: 40),
              Text('Partager sur :',
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w600,
                      height: 0,
                      letterSpacing: -0.24)),
              const SizedBox(height: 38),
              sharesWidget()
            ]));
  }

  Widget sharesWidget() {
    List<ShareIconsDto> sharesIcons = [
      ShareIconsDto(callback: () {}, icon: 'assets/icons/facebook.svg'),
      ShareIconsDto(callback: () {}, icon: 'assets/icons/twitter.svg'),
      ShareIconsDto(callback: () {}, icon: 'assets/icons/insta.svg'),
      ShareIconsDto(callback: () {}, icon: 'assets/icons/snapchat.svg'),
      ShareIconsDto(callback: () {}, icon: 'assets/icons/tiktok.svg')
    ];

    return Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(sharesIcons.length,
            (index) => SvgPicture.asset(sharesIcons[index].icon)));
  }
}

class ShareIconsDto {
  VoidCallback callback;
  String icon;

  ShareIconsDto({required this.callback, required this.icon});
}
