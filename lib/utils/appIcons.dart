import 'package:flutter_svg/flutter_svg.dart';

///classe de constant des svg utilisées


class AppIcons {

  ///logo yoon
  static SvgPicture get logoyooon => SvgPicture.asset('assets/svg/logoyoon.svg');
  static SvgPicture get logoyooon1 => SvgPicture.asset('assets/svg/yoon1.svg');


  static SvgPicture get search => SvgPicture.asset('assets/svg/search.svg', width: 24, height: 24);
  static SvgPicture get settings => SvgPicture.asset('assets/svg/settings.svg', width: 24, height: 24);

  /// svg back menu
  static SvgPicture get back => SvgPicture.asset('assets/svg/back_svg.svg',);


  ///svg picture notification
  static SvgPicture get notification => SvgPicture.asset('assets/svg/notification_bing.svg');

  ///svg picture tick_circle dialog
  static SvgPicture get tick_circle => SvgPicture.asset('assets/svg/tick_circle.svg');

  ///svg picture lieu favoris
  static SvgPicture get house => SvgPicture.asset('assets/svg/house.svg');
  static SvgPicture get building => SvgPicture.asset('assets/svg/building.svg');
  static SvgPicture get add_circle_white => SvgPicture.asset('assets/svg/add-circle-white.svg');
  static SvgPicture get tick_circle_fav => SvgPicture.asset('assets/svg/tick-circle-white.svg');




}
