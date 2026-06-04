class LoginModel {
  final bool status;
  final String message;
  final String token;
  final UserModel user;

  LoginModel({
    required this.status,
    required this.message,
    required this.token,
    required this.user,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      status: json["status"],
      message: json["message"],
      token: json["token"],
      user: UserModel.fromJson(json["user"]),
    );
  }
}

class UserModel {
  final int userId;
  final String firstName;
  final String mobileNumber;

  UserModel({
    required this.userId,
    required this.firstName,
    required this.mobileNumber,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json["user_id"],
      firstName: json["first_name"],
      mobileNumber: json["mobile_number"],
    );
  }
}
