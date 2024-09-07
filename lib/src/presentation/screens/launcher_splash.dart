import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class LauncherSplash extends StatefulWidget {
  const LauncherSplash({super.key});

  @override
  State<LauncherSplash> createState() => _LauncherSplashState();
}

class _LauncherSplashState extends State<LauncherSplash> {
  @override
  void initState() {
    super.initState();

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(children: [
      Expanded(
          child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 67),
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Center(child: SvgPicture.asset('assets/logo/logo.svg')),
                    Container(margin: const EdgeInsets.only(bottom: 11)),
                    SizedBox(
                        width: 197,
                        child: Text.rich(
                            TextSpan(children: [
                              TextSpan(
                                  text: 'Déplacez-vous avec ',
                                  style: TextStyle(
                                      color: Theme.of(context).colorScheme.secondary,
                                      fontSize: 24,
                                      fontFamily: 'Outfit',
                                      fontWeight: FontWeight.w300,
                                      letterSpacing: -0.36)),
                              TextSpan(
                                  text: 'confort',
                                  style: TextStyle(
                                      color: Theme.of(context).colorScheme.secondary,
                                      fontSize: 24,
                                      fontFamily: 'Outfit',
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: -0.36)),
                              TextSpan(
                                  text: ' et en toute ',
                                  style: TextStyle(
                                      color: Theme.of(context).colorScheme.secondary,
                                      fontSize: 24,
                                      fontFamily: 'Outfit',
                                      fontWeight: FontWeight.w300,
                                      letterSpacing: -0.36)),
                              TextSpan(
                                  text: 'sécurité',
                                  style: TextStyle(
                                      color: Theme.of(context).colorScheme.secondary,
                                      fontSize: 24,
                                      fontFamily: 'Outfit',
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: -0.36)),
                              TextSpan(
                                  text: '.',
                                  style: TextStyle(
                                      color: Theme.of(context).colorScheme.secondary,
                                      fontSize: 24,
                                      fontFamily: 'Outfit',
                                      fontWeight: FontWeight.w300,
                                      letterSpacing: -0.36))
                            ]),
                            textAlign: TextAlign.right)),
                    Container(margin: const EdgeInsets.only(bottom: 1))
                  ]))),
      Expanded(
          child: Stack(fit: StackFit.expand, children: [
        Positioned(
            top: 13,
            right: 68,
            child: Text('yoon.sn',
                textAlign: TextAlign.right,
                style: TextStyle(
                    color: Theme.of(context).colorScheme.secondary,
                    fontSize: 18,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w300,
                    height: 0,
                    letterSpacing: -0.27))),
        Positioned(
            bottom: 0,
            child:
                SvgPicture.asset('assets/images/cars.svg', fit: BoxFit.contain))
      ]))
    ]));
  }
}
