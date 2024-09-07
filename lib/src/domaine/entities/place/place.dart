// To parse this JSON data, do
//
//     final place = placeFromJson(jsonString);

import 'dart:convert';

import 'package:flutter_client_mobile/src/domaine/entities/place/place_element.dart';

Place placeFromJson(String str) => Place.fromJson(json.decode(str));

String placeToJson(Place data) => json.encode(data.toJson());

class Place {
  String? label;
  String? pic;
  List<PlaceElement>? places;

  Place({
    this.label,
    this.pic,
    this.places,
  });

  Place copyWith({
    String? label,
    String? pic,
    List<PlaceElement>? places,
  }) =>
      Place(
        label: label ?? this.label,
        pic: pic ?? this.pic,
        places: places ?? this.places,
      );

  factory Place.fromJson(Map<String, dynamic> json) => Place(
        label: json["label"],
        pic: json["pic"],
        places: json["places"] == null
            ? []
            : List<PlaceElement>.from(
                json["places"]!.map((x) => PlaceElement.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "label": label,
        "pic": pic,
        "places": places == null
            ? []
            : List<dynamic>.from(places!.map((x) => x.toJson())),
      };
}
