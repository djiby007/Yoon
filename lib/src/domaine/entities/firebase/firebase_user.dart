import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_client_mobile/src/domaine/entities/firebase/firebase_user_status.dart';
import 'package:flutter_client_mobile/src/domaine/entities/firebase/firebase_user_type.dart';
import 'package:flutter_client_mobile/src/domaine/entities/user.dart';

class FirebaseUser {
  String? id;
  String name;
  String phone;
  num direction;
  FirebaseUserType type;
  FirebaseUserStatus status;
  GeoPoint? localisation;
  String? pushToken;

  FirebaseUser({
    this.id,
    required this.name,
    required this.phone,
    required this.type,
    required this.status,
    this.direction = 0.0,
    this.localisation,
    this.pushToken,
  });

  factory FirebaseUser.fromJson(Map<String, dynamic> json) => FirebaseUser(
        id: json["id"],
        name: json['data']["name"],
        phone: json['data']["phone"],
        localisation: json['data']["localisation"],
        direction: json['data']["direction"],
        pushToken: json['data']["push_token"],
        type: FirebaseUserType.fromJson(json['data']["type"]),
        status: FirebaseUserStatus.fromJson(json['data']["status"]),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "phone": phone,
        "localisation": {
          'latitude': localisation?.latitude,
          'longitude': localisation?.longitude
        },
        "push_token": pushToken,
        "type": type.toJson(),
        "status": status.toJson(),
      };

  factory FirebaseUser.formUser(User user) => FirebaseUser(
      phone: user.phoneNumber!,
      name: '${user.firstName} ${user.lastName}',
      type: FirebaseUserType.DRIVER,
      status: FirebaseUserStatus.INIT);
}
