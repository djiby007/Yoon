import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LiveDrivingCardWidget extends StatefulWidget {
  const LiveDrivingCardWidget({super.key});

  @override
  State<LiveDrivingCardWidget> createState() => _LiveDrivingCardWidgetState();
}

class _LiveDrivingCardWidgetState extends State<LiveDrivingCardWidget> {
  final GlobalKey _roadKey = GlobalKey();
  final GlobalKey _carKey = GlobalKey();
  var min = 0.0;
  var max = 0.0;
  var currentValue = 0.0;
  var roadWith = 0.0;
  var carWith = 0.0;

  @override
  void initState() {
    super.initState();
    min = 0;
    max = 100;
    currentValue = 70;
    carWith = 48.0;
    WidgetsBinding.instance.addPostFrameCallback((_) => getSizeAndPosition());
  }

  getSizeAndPosition() {
    //if (_roadBox.currentContext != null) {
    RenderBox _roadBox =
        _roadKey.currentContext?.findRenderObject() as RenderBox;
    roadWith = _roadBox.size.width;
    //}
  }

  @override
  Widget build(BuildContext context) {
    var currentPosition = currentValue / max * roadWith;
    //TODO si currentPosition > 0 => montrer le temps d'arrivé
    //TODO si currentPosition = max => event to trackBloc pour noter le trip
    return Container(
        padding: EdgeInsets.symmetric(vertical: 11, horizontal: 6),
        decoration: ShapeDecoration(
            color: Color(0x1915CF74),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20))),
        child: Column(children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Sea Plaza, Corniche Dakar',
                style: TextStyle(
                    color: Color(0xFF1C2240),
                    fontSize: 16,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w700,
                    height: 0,
                    letterSpacing: -0.24)),
            Text('37 min',
                textAlign: TextAlign.right,
                style: TextStyle(
                    color: Color(0xFF15CF74),
                    fontSize: 16,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w400,
                    height: 0,
                    letterSpacing: -0.24))
          ]),
          SizedBox(height: 7),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Départ',
                style: TextStyle(
                    color: Color(0xFF494949),
                    fontSize: 14,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w500,
                    height: 0,
                    letterSpacing: -0.21)),
            Text('Destination',
                textAlign: TextAlign.right,
                style: TextStyle(
                    color: Color(0xFF494949),
                    fontSize: 14,
                    fontFamily: 'Outfit',
                    fontWeight: FontWeight.w500,
                    height: 0,
                    letterSpacing: -0.21))
          ]),
          SizedBox(height: 20),
          Row(children: [
            Icon(Icons.circle,
                color: Theme.of(context).colorScheme.primary, size: 12),
            Expanded(
                child: SizedBox(
                    key: _roadKey,
                    height: 50,
                    child: Stack(alignment: Alignment.center, children: [
                      Positioned(
                          left: 0,
                          right: 0,
                          child: DottedLine(
                              direction: Axis.horizontal,
                              alignment: WrapAlignment.center,
                              lineLength: double.infinity,
                              lineThickness: 1,
                              dashLength: 5.0,
                              dashColor: Theme.of(context).colorScheme.primary,
                              dashGapLength: 3.0,
                              dashGapColor: Colors.transparent,
                              dashGapRadius: 0.0)),
                      Positioned(
                          left: 0,
                          child: Container(
                              width: currentPosition,
                              height: 5,
                              color: Color(0xFF2DA771))),
                      Positioned(
                          key: _carKey,
                          left: currentPosition == 0
                              ? 0
                              : (currentPosition - carWith),
                          child: SvgPicture.asset(
                              'assets/images/driving-car.svg',
                              width: carWith))
                    ]))),
            Container(
                //padding: EdgeInsets.all(8),
                decoration: ShapeDecoration(
                    color: Color(0xFF1C2240),
                    shape: OvalBorder(
                        side: BorderSide(width: 5, color: Color(0xFF15CF74)))),
                child: Icon(Icons.circle,
                    color: Theme.of(context).colorScheme.secondary, size: 12))
          ])
        ]));
  }
}
