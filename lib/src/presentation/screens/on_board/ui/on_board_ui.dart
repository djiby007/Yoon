import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_client_mobile/src/presentation/screens/auth/ui/login_ui.dart';
import 'package:flutter_client_mobile/src/presentation/screens/on_board/widgets/page_format_widget.dart';
import 'package:sizer/sizer.dart';

class OnBoardUI extends StatefulWidget {
  const OnBoardUI({super.key});

  @override
  State<OnBoardUI> createState() => _OnBoardUIState();
}

class _OnBoardUIState extends State<OnBoardUI>
    with SingleTickerProviderStateMixin {
  int pageIndex = 0;
  late AnimationController animationController;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
        vsync: this, duration: Duration(milliseconds: 1500));
    animation = Tween(begin: 0.5, end: 1.0).animate(animationController);

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) => animateFunc());
  }

  animateFunc() async {
    await Future.doWhile(() async {
      animationController.repeat();
      if (pageIndex == 2) {
        return false;
      }
      await Future.delayed(Duration(milliseconds: 1500), () {
        setState(() {
          pageIndex++;
        });
      });

      return true;
    });
    await Future.delayed(Duration(milliseconds: 1500), () {
      animationController.stop();
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _listPages = [
      PageFormatWidget(
        title: Text.rich(
            TextSpan(children: [
              TextSpan(
                  text: 'Roulez\navec\n',
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontSize: 40.sp,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w700,
                      height: 0.0,
                      letterSpacing: -0.90)),
              TextSpan(
                  text: 'Yoon',
                  style: TextStyle(
                      color: Color(0xFF2D4A9A),
                      fontSize: 80,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w700,
                      height: 0.0,
                      letterSpacing: -1.20))
            ]),
            textAlign: TextAlign.left),
        caption: SizedBox(
            width: 195,
            child: Text.rich(TextSpan(children: [
              TextSpan(
                  text: 'Une application ',
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontSize: 18,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w400,
                      height: 0,
                      letterSpacing: -0.27)),
              TextSpan(
                  text: '100% sénégalaise',
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontSize: 18,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w600,
                      height: 0,
                      letterSpacing: -0.27)),
              TextSpan(
                  text: ', qui respecte nos coutumes et notre environnement',
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontSize: 18,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w400,
                      height: 0,
                      letterSpacing: -0.27))
            ]))),
        image: 'assets/images/Vehicule_Yoon.png',
        imageAlign: Alignment.center,
        captionAlign: Alignment.topLeft,
      ),
      PageFormatWidget(
        title: Text.rich(
            TextSpan(children: [
              TextSpan(
                  text: 'Nous\naimons\nvotre\n',
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontSize: 40.sp,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w700,
                      height: 0.99,
                      letterSpacing: -0.90)),
              TextSpan(
                  text: 'Confort',
                  style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontSize: 50.sp,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w700,
                      height: 0.99,
                      letterSpacing: -1.20))
            ]),
            textAlign: TextAlign.left),
        caption: SizedBox(
            width: 156,
            child: Text(
                'Des services uniques et gratuits, pour assurer votre bien-être.',
                style: TextStyle(
                    color: Theme.of(context).colorScheme.secondary,
                    fontSize: 18,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w400,
                    height: 0,
                    letterSpacing: -0.27))),
        image: 'assets/images/Mask group.png',
        imageAlign: Alignment.bottomRight,
        captionAlign: Alignment.topLeft,
      ),
      PageFormatWidget(
          title: Text.rich(
              TextSpan(children: [
                TextSpan(
                    text: 'Nous respectons\nvotre\n',
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                        fontSize: 60,
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.w700,
                        height: 0.0,
                        letterSpacing: -0.90)),
                TextSpan(
                    text: 'Sécurité',
                    style: TextStyle(
                        color: Color(0xFF3EC3FF),
                        fontSize: 80,
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.w700,
                        height: 0.0,
                        letterSpacing: -1.20))
              ]),
              textAlign: TextAlign.right),
          caption: SizedBox(
              width: 162,
              child: Text(
                  'Des chauffeurs employés et formés pour garantir votre tranquilité.',
                  textAlign: TextAlign.right,
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontSize: 18,
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w300,
                      height: 0,
                      letterSpacing: -0.27))),
          image: 'assets/images/Mask group2.png',
          imageAlign: Alignment.bottomLeft,
          captionAlign: Alignment.topRight),
    ];

    return Scaffold(
        backgroundColor: pageIndex == 1 ? Colors.white : Color(0xFFEDF4F4),
        body: SafeArea(
            bottom: false,
            child: FadeTransition(
                opacity: animation,
                child: Column(children: [
                  Container(margin: EdgeInsets.only(bottom: 3.5)),
                  Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                          children: List.generate(
                              _listPages.length,
                              (index) => Expanded(
                                  child: Container(
                                      height: 3,
                                      margin:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      decoration: BoxDecoration(
                                          color: Color(index == pageIndex
                                              ? 0xff3ec3ff
                                              : 0xffc4c4c4))))))),
                  Container(margin: EdgeInsets.only(bottom: 26.5)),
                  Expanded(child: _listPages[pageIndex])
                ]))),
        floatingActionButtonAnimator: FloatingActionButtonAnimator.noAnimation,
        floatingActionButton: !(pageIndex == _listPages.length - 1)
            ? null
            : GestureDetector(
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => LoginUI()),
                      (route) => route.isFirst);
                },
                child: Container(
                        width: 162,
                        height: 50,
                        alignment: Alignment.center,
                        decoration: ShapeDecoration(
                            color: Theme.of(context).primaryColor,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(90))),
                        child: Text('Commencer',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontFamily: 'Outfit',
                                fontWeight: FontWeight.w400,
                                height: 0,
                                letterSpacing: -0.27)))
                    .animate()
                    .fadeIn()));
  }
}
