class UserPhone {
  int? id;
  String? phoneNumber;

  UserPhone({
    this.id,
    this.phoneNumber,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'phoneNumber': phoneNumber,
    };
  }
}