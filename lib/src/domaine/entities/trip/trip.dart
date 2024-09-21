import 'dart:convert';

class Trip {
  int? id;
  double? pickupLatitude;
  double? pickupLongitude;
  String? pickupAddress;
  double? dropOffLatitude;
  double? dropOffLongitude;
  String? dropOffAddress;
  double? distance;
  double? price;
  DateTime? tripDate;
  String? type;
  String? status;
  String? packageDescription;
  dynamic driverMatriculate;
  String? options;
  dynamic appUser;
  dynamic clientRating;
  dynamic driverRating;
  dynamic appUserId;
  dynamic clientRatingId;
  dynamic driverRatingId;

  Trip({
    this.id,
    this.pickupLatitude,
    this.pickupLongitude,
    this.pickupAddress,
    this.dropOffLatitude,
    this.dropOffLongitude,
    this.dropOffAddress,
    this.distance,
    this.price,
    this.tripDate,
    this.type,
    this.status,
    this.packageDescription,
    this.driverMatriculate,
    this.options,
    this.appUser,
    this.clientRating,
    this.driverRating,
    this.appUserId,
    this.clientRatingId,
    this.driverRatingId,
  });

  factory Trip.fromRawJson(String str) => Trip.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Trip.fromJson(Map<String, dynamic> json) => Trip(
        id: json["id"],
        pickupLatitude: json["pickupLatitude"]?.toDouble(),
        pickupLongitude: json["pickupLongitude"]?.toDouble(),
        pickupAddress: json["pickupAddress"],
        dropOffLatitude: json["dropOffLatitude"]?.toDouble(),
        dropOffLongitude: json["dropOffLongitude"]?.toDouble(),
        dropOffAddress: json["dropOffAddress"],
        distance: json["distance"]?.toDouble(),
        price: json["price"]?.toDouble(),
        tripDate:
            json["tripDate"] == null ? null : DateTime.parse(json["tripDate"]),
        type: json["type"],
        status: json["status"],
        packageDescription: json["packageDescription"],
        driverMatriculate: json["driverMatriculate"],
        options: json["options"],
        appUser: json["appUser"],
        clientRating: json["clientRating"],
        driverRating: json["driverRating"],
        appUserId: json["appUserId"],
        clientRatingId: json["clientRatingId"],
        driverRatingId: json["driverRatingId"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "pickupLatitude": pickupLatitude,
        "pickupLongitude": pickupLongitude,
        "pickupAddress": pickupAddress,
        "dropOffLatitude": dropOffLatitude,
        "dropOffLongitude": dropOffLongitude,
        "dropOffAddress": dropOffAddress,
        "distance": distance,
        "price": price,
        "tripDate": tripDate?.toIso8601String(),
        "type": type,
        "status": status,
        "packageDescription": packageDescription,
        "driverMatriculate": driverMatriculate,
        "options": options,
        "appUser": appUser,
        "clientRating": clientRating,
        "driverRating": driverRating,
        "appUserId": appUserId,
        "clientRatingId": clientRatingId,
        "driverRatingId": driverRatingId,
      };
}
