// To parse this JSON data, do
//
//     final rideOption = rideOptionFromJson(jsonString);

import 'dart:convert';

RideOption rideOptionFromJson(String str) => RideOption.fromJson(json.decode(str));

String rideOptionToJson(RideOption data) => json.encode(data.toJson());

class RideOption {
    int? id;
    String? name;
    String? description;
    String? picture;
    bool? isActive;
    String? code;

    RideOption({
        this.id,
        this.name,
        this.description,
        this.picture,
        this.isActive,
        this.code,
    });

    RideOption copyWith({
        int? id,
        String? name,
        String? description,
        String? picture,
        bool? isActive,
        String? code,
    }) => 
        RideOption(
            id: id ?? this.id,
            name: name ?? this.name,
            description: description ?? this.description,
            picture: picture ?? this.picture,
            isActive: isActive ?? this.isActive,
            code: code ?? this.code,
        );

    factory RideOption.fromJson(Map<String, dynamic> json) => RideOption(
        id: json["id"],
        name: json["name"],
        description: json["description"],
        picture: json["picture"],
        isActive: json["isActive"],
        code: json["code"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        "picture": picture,
        "isActive": isActive,
        "code": code,
    };
}
