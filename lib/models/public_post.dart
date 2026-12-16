class PublicPost {
  String title;
  String subTitle;
  String description;
  String stability;
  String publisher;
  String phoneNumber;
  String? imagePath;

  PublicPost({
    required this.title,
    required this.subTitle,
    required this.description,
    required this.stability,
    required this.publisher,
    required this.phoneNumber,
    this.imagePath,
  });
}




// class PublicPost {
//   int? id;
//
//   String? title;
//   String? subTitle;
//   String? imagePath;
//
//   String? description;
//   String? stability;
//   String? publisher;
//   String? phoneNumber;
//
//   PublicPost({
//     this.id,
//     this.title,
//     this.subTitle,
//     this.imagePath,
//     this.description,
//     this.stability,
//     this.publisher,
//     this.phoneNumber,
//   });
//
//   Map<String, dynamic> toMap() {
//     return {
//       'id': id,
//       'title': title,
//       'subTitle': subTitle,
//       'imagePath': imagePath,
//       'description': description,
//       'stability': stability,
//       'publisher': publisher,
//       'phoneNumber': phoneNumber,
//     };
//   }
// }