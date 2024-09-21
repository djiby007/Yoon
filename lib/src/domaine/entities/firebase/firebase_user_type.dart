enum FirebaseUserType {
  DRIVER,
  CUSTOMER;

  String toJson() => name;
  static FirebaseUserType fromJson(String json) => values.byName(json);
}
