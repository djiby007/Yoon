import 'package:flutter/material.dart';
import '../../../utils/constantColor.dart';


class CustomListItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String tag;


  CustomListItem({required this.title, required this.subtitle,  required this.tag,});


  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0), // Adjust radius to match your design
        side: const BorderSide(color: colorPoints),
      ),
      color: Colors.white, // Set the background color of the Card to white
      // margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),

      child: ListTile(
        title: Text(title,style: TextStyle(fontSize:20, fontFamily: 'Outfit', color:colorTextPayementAdd1,fontWeight: FontWeight.bold  ),),
        subtitle: Text(subtitle,style: TextStyle(fontSize:15, fontFamily: 'Outfit', color:colorFavorites,fontWeight: FontWeight.w400  ),),
        trailing: Text(tag),
        onTap: () {
          // Item action
        },
      ),
    );
  }
}