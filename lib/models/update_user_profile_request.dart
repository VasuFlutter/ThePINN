class UpdateUserProfileRequest {
  String? userId;
  String? firstname;
  String? lastname;
  String? gender;
  String? dob;
  String? constituency;

  UpdateUserProfileRequest({
    this.userId,
    this.firstname,
    this.lastname,
    this.gender,
    this.dob,
    this.constituency,
  });

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "firstname": firstname,
      "lastname": lastname,
      "gender": gender,
      "dob": dob,
      "constituency": constituency,
    };
  }
}