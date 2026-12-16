class GetUserResponse {
  final int? status;
  final String? message;
  final GetUserData? data;

  GetUserResponse({
    this.status,
    this.message,
    this.data,
  });

  factory GetUserResponse.fromJson(
      Map<String, dynamic> json) {
    return GetUserResponse(
      status: json['Status'],
      message: json['Message'],
      data: json['Data'] != null
          ? GetUserData.fromJson(
        json['Data'],
      )
          : null,
    );
  }
}

class GetUserData {
  final String? id;
  final String? firstname;
  final String? lastname;
  final String? gender;
  final String? dob;
  final String? constituency;

  GetUserData({
    this.id,
    this.firstname,
    this.lastname,
    this.gender,
    this.dob,
    this.constituency,
  });

  factory GetUserData.fromJson(
      Map<String, dynamic> json) {
    return GetUserData(
      id: json['_id'],
      firstname: json['Firstname'],
      lastname: json['Lastname'],
      gender: json['Gender'],
      dob: json['Dob'],
      constituency: json['Constituency'],
    );
  }
}