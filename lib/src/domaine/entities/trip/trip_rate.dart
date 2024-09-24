// To parse this JSON data, do
//
//     final tripRate = tripRateFromJson(jsonString);

import 'dart:convert';

TripRate tripRateFromJson(String str) => TripRate.fromJson(json.decode(str));

String tripRateToJson(TripRate data) => json.encode(data.toJson());

class TripRate {
  String tripId;
  String rating;
  String? comment;
  String? ratedBy;

  TripRate({
    required this.tripId,
    required this.rating,
    this.comment,
    this.ratedBy,
  });

  factory TripRate.fromJson(Map<String, dynamic> json) => TripRate(
        tripId: json["tripId"],
        rating: json["rating"],
        comment: json["comment"],
        ratedBy: json["ratedBy"],
      );

  Map<String, dynamic> toJson() => {
        "tripId": tripId,
        "rating": rating,
        "comment": comment,
        "ratedBy": ratedBy,
      };
}
