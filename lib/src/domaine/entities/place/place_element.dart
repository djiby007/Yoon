class PlaceElement {
  int? id;
  String? name;
  String? address;
  double? latitude;
  double? longitude;
  bool? isActive;
  String? type;
  dynamic user;
  int? userId;

  PlaceElement({
    this.id,
    this.name,
    this.address,
    this.latitude,
    this.longitude,
    this.isActive,
    this.type,
    this.user,
    this.userId,
  });

  PlaceElement copyWith({
    int? id,
    String? name,
    String? address,
    double? latitude,
    double? longitude,
    bool? isActive,
    String? type,
    dynamic user,
    int? userId,
  }) =>
      PlaceElement(
        id: id ?? this.id,
        name: name ?? this.name,
        address: address ?? this.address,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        isActive: isActive ?? this.isActive,
        type: type ?? this.type,
        user: user ?? this.user,
        userId: userId ?? this.userId,
      );

  factory PlaceElement.fromJson(Map<String, dynamic> json) => PlaceElement(
        id: json["id"],
        name: json["name"],
        address: json["address"],
        latitude: json["latitude"],
        longitude: json["longitude"],
        isActive: json["isActive"],
        type: json["type"],
        user: json["user"],
        userId: json["userId"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "address": address,
        "latitude": latitude,
        "longitude": longitude,
        "isActive": isActive,
        "type": type,
        "user": user,
        "userId": userId,
      };
}
