import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_client_mobile/src/presentation/screens/rewards/dto/option_dto.dart';
import 'package:flutter_client_mobile/src/presentation/screens/rewards/ui/convertion_ui.dart';
import 'package:flutter_client_mobile/src/presentation/screens/rewards/widgets/option_item_widget.dart';

class OptionsWidget extends StatelessWidget {
  const OptionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    List<OptionDto> options = [
      OptionDto(
          callback: () {},
          icon: 'assets/icons/driving.svg',
          color: Color(0xFFEBF6FF),
          title: 'Option 1',
          subTitle: 'Ajouter un Code Promo'),
      OptionDto(
          callback: () => Navigator.push(
              context, MaterialPageRoute(builder: (context) => ConvertionUI())),
          icon: 'assets/icons/receipt-disscount.svg',
          color: Color(0xffE8FFEB),
          title: 'Option 2',
          subTitle: 'Convertir mes moints'),
      OptionDto(
          callback: () {},
          icon: 'assets/icons/ticket.svg',
          color: Color(0xffFFECEF),
          title: 'Option 3',
          subTitle: 'Lorem ipsum'),
    ];

    return SizedBox(
        height: 116,
        child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) =>
                OptionItemWidget(option: options[index]),
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemCount: options.length));
  }
}
