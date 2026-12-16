class MobileLoginResponse {
  final int status;
  final String message;
  final LoginData data;

  MobileLoginResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory MobileLoginResponse.fromJson(
      Map<String, dynamic> json,
      ) {
    return MobileLoginResponse(
      status: json['status'],
      message: json['message'],
      data: LoginData.fromJson(
        json['data'],
      ),
    );
  }
}

class LoginData {
  final bool verified;
  final User? user;
  final User? userSaved;
  final String accesstoken;

  LoginData({
    required this.verified,
    this.user,
    this.userSaved,
    required this.accesstoken,
  });

  factory LoginData.fromJson(
      Map<String, dynamic> json,
      ) {
    return LoginData(
      verified: json['verified'] ?? false,
      user: json['user'] != null
          ? User.fromJson(
        json['user'],
      )
          : null,
      userSaved:
      json['userSaved'] != null
          ? User.fromJson(
        json['userSaved'],
      )
          : null,
      accesstoken:
      json['accesstoken'] ?? '',
    );
  }
}

class User {
  final String id;
  final String verified;
  final String mobile;
  final String status;

  User({
    required this.id,
    required this.verified,
    required this.mobile,
    required this.status,
  });

  factory User.fromJson(
      Map<String, dynamic> json,
      ) {
    return User(
      id: json['_id'] ?? '',
      verified:
      json['verified'] ?? '',
      mobile: json['mobile'] ?? '',
      status: json['status'] ?? '',
    );
  }
}