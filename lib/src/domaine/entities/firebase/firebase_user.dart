import 'package:flutter_client_mobile/src/domaine/entities/firebase/firebase_user_type.dart';
import 'package:flutter_client_mobile/src/domaine/entities/user.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class FirebaseUser {
  String? id;
  String name;
  String phone;
  FirebaseUserType type;
  LatLng? localisation;
  String? pushToken;

  FirebaseUser({
    this.id,
    required this.name,
    required this.phone,
    required this.type,
    this.localisation,
    this.pushToken,
  });

  factory FirebaseUser.fromJson(Map<String, dynamic> json) => FirebaseUser(
      id: json["id"],
      name: json['data']["name"],
      phone: json['data']["phone"],
      localisation: LatLng.fromJson(json['data']["localisation"]),
      pushToken: json['data']["push_token"],
      type: FirebaseUserType.fromJson(json['data']["status"]));

  Map<String, dynamic> toJson() => {
        "name": name,
        "phone": phone,
        "localisation": localisation?.toJson(),
        "push_token": pushToken,
        "type": type.toJson()
      };

  factory FirebaseUser.formUser(User user) => FirebaseUser(
      phone: user.phoneNumber!,
      name: '${user.firstName} ${user.lastName}',
      type: FirebaseUserType.DRIVER,);
}
