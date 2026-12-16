class BasicResponse {
  final int? status;
  final String? message;

  BasicResponse({
    this.status,
    this.message,
  });

  factory BasicResponse.fromJson(
      Map<String, dynamic> json) {
    return BasicResponse(
      status: json['Status'],
      message: json['Message'],
    );
  }
}