// To parse this JSON data, do
//
//     final mapsRoute = mapsRouteFromJson(jsonString);

import 'dart:convert';

MapsRoute mapsRouteFromJson(String str) => MapsRoute.fromJson(json.decode(str));

String mapsRouteToJson(MapsRoute data) => json.encode(data.toJson());

class MapsRoute {
  List<Leg>? legs;
  Polyline? overviewPolyline;
  String? summary;

  MapsRoute({
    this.legs,
    this.overviewPolyline,
    this.summary,
  });

  MapsRoute copyWith({
    List<Leg>? legs,
    Polyline? overviewPolyline,
    String? summary,
  }) =>
      MapsRoute(
        legs: legs ?? this.legs,
        overviewPolyline: overviewPolyline ?? this.overviewPolyline,
        summary: summary ?? this.summary,
      );

  factory MapsRoute.fromJson(Map<String, dynamic> json) => MapsRoute(
        legs: json["legs"] == null
            ? []
            : List<Leg>.from(json["legs"]!.map((x) => Leg.fromJson(x))),
        overviewPolyline: json["overview_polyline"] == null
            ? null
            : Polyline.fromJson(json["overview_polyline"]),
        summary: json["summary"],
      );

  Map<String, dynamic> toJson() => {
        "legs": legs == null
            ? []
            : List<dynamic>.from(legs!.map((x) => x.toJson())),
        "overview_polyline": overviewPolyline?.toJson(),
        "summary": summary,
      };
}

class Leg {
  Distance? distance;
  Distance? duration;
  List<Step>? steps;

  Leg({
    this.distance,
    this.duration,
    this.steps,
  });

  Leg copyWith({
    Distance? distance,
    Distance? duration,
    List<Step>? steps,
  }) =>
      Leg(
        distance: distance ?? this.distance,
        duration: duration ?? this.duration,
        steps: steps ?? this.steps,
      );

  factory Leg.fromJson(Map<String, dynamic> json) => Leg(
        distance: json["distance"] == null
            ? null
            : Distance.fromJson(json["distance"]),
        duration: json["duration"] == null
            ? null
            : Distance.fromJson(json["duration"]),
        steps: json["steps"] == null
            ? []
            : List<Step>.from(json["steps"]!.map((x) => Step.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "distance": distance?.toJson(),
        "duration": duration?.toJson(),
        "steps": steps == null
            ? []
            : List<dynamic>.from(steps!.map((x) => x.toJson())),
      };
}

class Distance {
  String? text;
  int? value;

  Distance({
    this.text,
    this.value,
  });

  Distance copyWith({
    String? text,
    int? value,
  }) =>
      Distance(
        text: text ?? this.text,
        value: value ?? this.value,
      );

  factory Distance.fromJson(Map<String, dynamic> json) => Distance(
        text: json["text"],
        value: json["value"],
      );

  Map<String, dynamic> toJson() => {
        "text": text,
        "value": value,
      };
}

class Step {
  Distance? distance;
  Distance? duration;
  Location? endLocation;
  String? htmlInstructions;
  Polyline? polyline;
  Location? startLocation;
  TravelMode? travelMode;
  String? maneuver;

  Step({
    this.distance,
    this.duration,
    this.endLocation,
    this.htmlInstructions,
    this.polyline,
    this.startLocation,
    this.travelMode,
    this.maneuver,
  });

  Step copyWith({
    Distance? distance,
    Distance? duration,
    Location? endLocation,
    String? htmlInstructions,
    Polyline? polyline,
    Location? startLocation,
    TravelMode? travelMode,
    String? maneuver,
  }) =>
      Step(
        distance: distance ?? this.distance,
        duration: duration ?? this.duration,
        endLocation: endLocation ?? this.endLocation,
        htmlInstructions: htmlInstructions ?? this.htmlInstructions,
        polyline: polyline ?? this.polyline,
        startLocation: startLocation ?? this.startLocation,
        travelMode: travelMode ?? this.travelMode,
        maneuver: maneuver ?? this.maneuver,
      );

  factory Step.fromJson(Map<String, dynamic> json) => Step(
        distance: json["distance"] == null
            ? null
            : Distance.fromJson(json["distance"]),
        duration: json["duration"] == null
            ? null
            : Distance.fromJson(json["duration"]),
        endLocation: json["end_location"] == null
            ? null
            : Location.fromJson(json["end_location"]),
        htmlInstructions: json["html_instructions"],
        polyline: json["polyline"] == null
            ? null
            : Polyline.fromJson(json["polyline"]),
        startLocation: json["start_location"] == null
            ? null
            : Location.fromJson(json["start_location"]),
        travelMode: travelModeValues.map[json["travel_mode"]]!,
        maneuver: json["maneuver"],
      );

  Map<String, dynamic> toJson() => {
        "distance": distance?.toJson(),
        "duration": duration?.toJson(),
        "end_location": endLocation?.toJson(),
        "html_instructions": htmlInstructions,
        "polyline": polyline?.toJson(),
        "start_location": startLocation?.toJson(),
        "travel_mode": travelModeValues.reverse[travelMode],
        "maneuver": maneuver,
      };
}

class Location {
  double? lat;
  double? lng;

  Location({
    this.lat,
    this.lng,
  });

  Location copyWith({
    double? lat,
    double? lng,
  }) =>
      Location(
        lat: lat ?? this.lat,
        lng: lng ?? this.lng,
      );

  factory Location.fromJson(Map<String, dynamic> json) => Location(
        lat: json["lat"]?.toDouble(),
        lng: json["lng"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "lat": lat,
        "lng": lng,
      };
}

class Polyline {
  String? points;

  Polyline({
    this.points,
  });

  Polyline copyWith({
    String? points,
  }) =>
      Polyline(
        points: points ?? this.points,
      );

  factory Polyline.fromJson(Map<String, dynamic> json) => Polyline(
        points: json["points"],
      );

  Map<String, dynamic> toJson() => {
        "points": points,
      };
}

enum TravelMode { DRIVING }

final travelModeValues = EnumValues({"DRIVING": TravelMode.DRIVING});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
