import 'dart:ui';

class OptionDto {
  String icon;
  String title;
  String subTitle;
  Color color;
  VoidCallback callback;

  OptionDto(
      {required this.icon,
      required this.color,
      required this.title,
      required this.subTitle,
      required this.callback});
}
