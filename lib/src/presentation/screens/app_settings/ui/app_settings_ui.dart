import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/screens/app_settings/widgets/app_setting_widget.dart';
import 'package:flutter_client_mobile/src/presentation/screens/home/ui/home_ui.dart';
import 'package:flutter_svg/svg.dart';

class AppSettingsUI extends StatefulWidget {
  const AppSettingsUI({super.key});

  @override
  State<AppSettingsUI> createState() => _AppSettingsUIState();
}

class _AppSettingsUIState extends State<AppSettingsUI> {
  int pageIndex = 0;
  late PageController pageController;
  bool showFirstSettings = true;

  Widget get locationWidget => AppSettingWidget(
      callback: () {
        setState(() {
          showFirstSettings = false;
        });
        /* pageController.animateToPage(pageIndex + 1,
            duration: const Duration(milliseconds: 500), curve: Curves.ease); */
      },
      image: 'assets/icons/map.svg',
      title: Text.rich(
          TextSpan(children: [
            TextSpan(
                text: 'Autoriser Yoon\nà utiliser votre\n',
                style: TextStyle(
                    color: Color(0xFF1C2240),
                    fontSize: 40,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w300,
                    height: 0,
                    letterSpacing: -0.60)),
            TextSpan(
                text: 'localisation',
                style: TextStyle(
                    color: Color(0xFF1C2240),
                    fontSize: 40,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w700,
                    height: 0,
                    letterSpacing: -0.60))
          ]),
          textAlign: TextAlign.center),
      subTitle: 'Lorem ipsum dolor sit amet');

  Widget get notificationWidget => AppSettingWidget(
      callback: () {
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => HomeUI()),
            (route) => route.isFirst);
      },
      image: 'assets/icons/notification-bing.svg',
      title: Text.rich(
          TextSpan(children: [
            TextSpan(
                text: 'Ne ratez pas les\n',
                style: TextStyle(
                    color: Color(0xFF1C2240),
                    fontSize: 40,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w300,
                    height: 0,
                    letterSpacing: -0.60)),
            TextSpan(
                text: 'mises à jour',
                style: TextStyle(
                    color: Color(0xFF1C2240),
                    fontSize: 40,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w700,
                    height: 0,
                    letterSpacing: -0.60)),
            TextSpan(
                text: ' et nos\n',
                style: TextStyle(
                    color: Color(0xFF1C2240),
                    fontSize: 40,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w300,
                    height: 0,
                    letterSpacing: -0.60)),
            TextSpan(
                text: 'promotions',
                style: TextStyle(
                    color: Color(0xFF1C2240),
                    fontSize: 40,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w700,
                    height: 0,
                    letterSpacing: -0.60))
          ]),
          textAlign: TextAlign.center),
      subTitle:
          'Mises à jours, Promotions avec nos partenaires, Bonus, les points et d’autres...',
      withCancelBtn: true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
            child: Padding(
                padding: const EdgeInsets.only(top: 78, left: 24, right: 24),
                child: Column(children: [
                  SvgPicture.asset('assets/logo/logo.svg',
                      width: 130, height: 32.50),
                  Container(margin: const EdgeInsets.only(bottom: 50.5)),
                  Expanded(
                      child: AnimatedCrossFade(
                          firstChild: locationWidget,
                          secondChild: notificationWidget,
                          crossFadeState: showFirstSettings
                              ? CrossFadeState.showFirst
                              : CrossFadeState.showSecond,
                          duration: const Duration(milliseconds: 200)))
                ]))));
  }
}
