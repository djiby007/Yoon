// To parse this JSON data, do
//
//     final ride = rideFromJson(jsonString);

import 'dart:convert';

Ride rideFromJson(String str) => Ride.fromJson(json.decode(str));

String rideToJson(Ride data) => json.encode(data.toJson());

class Ride {
  String? rideId;
  int? price;
  String? priceStr;
  String? status;
  DateTime? rideDate;
  String? rideStartTime;
  String? rideEndTime;
  String? rideDistance;
  String? rideDuration;
  String? ridePickupAddress;
  String? rideDestinationAddress;
  String? paymentMethod;
  String? carPlateNumber;
  String? driverId;
  String? driverName;

  Ride({
    this.rideId,
    this.price,
    this.priceStr,
    this.status,
    this.rideDate,
    this.rideStartTime,
    this.rideEndTime,
    this.rideDistance,
    this.rideDuration,
    this.ridePickupAddress,
    this.rideDestinationAddress,
    this.paymentMethod,
    this.carPlateNumber,
    this.driverId,
    this.driverName,
  });

  Ride copyWith({
    String? rideId,
    int? price,
    String? priceStr,
    String? status,
    DateTime? rideDate,
    String? rideStartTime,
    String? rideEndTime,
    String? rideDistance,
    String? rideDuration,
    String? ridePickupAddress,
    String? rideDestinationAddress,
    String? paymentMethod,
    String? carPlateNumber,
    String? driverId,
    String? driverName,
  }) =>
      Ride(
        rideId: rideId ?? this.rideId,
        price: price ?? this.price,
        priceStr: priceStr ?? this.priceStr,
        status: status ?? this.status,
        rideDate: rideDate ?? this.rideDate,
        rideStartTime: rideStartTime ?? this.rideStartTime,
        rideEndTime: rideEndTime ?? this.rideEndTime,
        rideDistance: rideDistance ?? this.rideDistance,
        rideDuration: rideDuration ?? this.rideDuration,
        ridePickupAddress: ridePickupAddress ?? this.ridePickupAddress,
        rideDestinationAddress:
            rideDestinationAddress ?? this.rideDestinationAddress,
        paymentMethod: paymentMethod ?? this.paymentMethod,
        carPlateNumber: carPlateNumber ?? this.carPlateNumber,
        driverId: driverId ?? this.driverId,
        driverName: driverName ?? this.driverName,
      );

  factory Ride.fromJson(Map<String, dynamic> json) => Ride(
        rideId: json["rideId"],
        price: json["price"],
        priceStr: json["priceStr"],
        status: json["status"],
        rideDate:
            json["rideDate"] == null ? null : DateTime.parse(json["rideDate"]),
        rideStartTime: json["rideStartTime"],
        rideEndTime: json["rideEndTime"],
        rideDistance: json["rideDistance"],
        rideDuration: json["rideDuration"],
        ridePickupAddress: json["ridePickupAddress"],
        rideDestinationAddress: json["rideDestinationAddress"],
        paymentMethod: json["paymentMethod"],
        carPlateNumber: json["carPlateNumber"],
        driverId: json["driverId"],
        driverName: json["driverName"],
      );

  Map<String, dynamic> toJson() => {
        "rideId": rideId,
        "price": price,
        "priceStr": priceStr,
        "status": status,
        "rideDate":
            "${rideDate!.year.toString().padLeft(4, '0')}-${rideDate!.month.toString().padLeft(2, '0')}-${rideDate!.day.toString().padLeft(2, '0')}",
        "rideStartTime": rideStartTime,
        "rideEndTime": rideEndTime,
        "rideDistance": rideDistance,
        "rideDuration": rideDuration,
        "ridePickupAddress": ridePickupAddress,
        "rideDestinationAddress": rideDestinationAddress,
        "paymentMethod": paymentMethod,
        "carPlateNumber": carPlateNumber,
        "driverId": driverId,
        "driverName": driverName,
      };
}
