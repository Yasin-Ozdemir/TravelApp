class UserSingleton {
  static final UserSingleton instance = UserSingleton._internal();

  String? uid;
  String? fullName;
  DateTime? createdDate;
  DateTime? lastSignInDate;

  UserSingleton._internal();
}