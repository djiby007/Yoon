// To parse this JSON data, do
//
//     final location = locationFromJson(jsonString);

import 'dart:convert';

Location locationFromJson(String str) => Location.fromJson(json.decode(str));

String locationToJson(Location data) => json.encode(data.toJson());

class Location {
  int? id;
  String? name;
  String? address;
  String? latitude;
  String? longitude;
  String? type;

  Location({
    this.id,
    this.name,
    this.address,
    this.latitude,
    this.longitude,
    this.type,
  });

  Location copyWith({
    int? id,
    String? name,
    String? address,
    String? latitude,
    String? longitude,
    String? type,
  }) =>
      Location(
        id: id ?? this.id,
        name: name ?? this.name,
        address: address ?? this.address,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        type: type ?? this.type,
      );

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        id: json["id"],
        name: json["name"],
        address: json["address"],
        latitude: json["latitude"],
        longitude: json["longitude"],
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "address": address,
        "latitude": latitude,
        "longitude": longitude,
        "type": type,
      };
}
