class UserProfile {
  int? id;

  String? firstName;
  String? lastName;
  String? gender;

  DateTime? dateOfBirth;

  String? phoneNumber;
  String? constituency;
  String? profileImagePath;

  UserProfile({
    this.id,
    this.firstName,
    this.lastName,
    this.gender,
    this.dateOfBirth,
    this.phoneNumber,
    this.constituency,
    this.profileImagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'gender': gender,
      'dateOfBirth':
      dateOfBirth?.toIso8601String(),
      'phoneNumber': phoneNumber,
      'constituency': constituency,
      'profileImagePath': profileImagePath,
    };
  }
}