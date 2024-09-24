enum FirebaseUserStatus {
  INIT,
  COMING,
  DRIVING,
  ARRIVE;

  String toJson() => name;
  static FirebaseUserStatus fromJson(String json) => values.byName(json);
}
