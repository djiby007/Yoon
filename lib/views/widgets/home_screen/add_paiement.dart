///Widget de l'ajout de paiement

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../utils/constantColor.dart';


class PayementAdd extends StatelessWidget {
  const PayementAdd({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 32, vertical: 15), /// Ajoutez un peu d'espace autour du texte et de l'icône
      decoration: BoxDecoration(
        color: colorPayementAdd, /// La couleur de fond du container
        borderRadius: BorderRadius.circular(20), /// Bords arrondis
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, /// Pour que le conteneur s'adapte au contenu
        children: [
          SvgPicture.asset(
              'assets/svg/card-add.svg',
              alignment: Alignment.centerLeft),
          SizedBox(width: 10),
          Column(
            children: [
              Text(
                "Ajoutez un moyen de paiement",
                style: TextStyle(
                    color: colorTextPayementAdd1,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    fontFamily: 'Outfit'

                ),
              ),
              Text(
                "Cartes Bancaires, Mobile Money...",
                style: TextStyle(
                    color: colorTextPayementAdd2,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                  fontFamily: 'Outfit'
                ),
              ),
            ],
          ),

          Spacer(),
          GestureDetector(
            onTap: () {
              // Action pour l'icône de gauche
              print('Right icon clicked');
            },
              child: SvgPicture.asset(
                  'assets/svg/add-circle.svg',
                  alignment: Alignment.centerRight),
          ),

        ],
      ),
    );
  }
}
