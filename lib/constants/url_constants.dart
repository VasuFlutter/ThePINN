class UrlConstants {
  static const String baseUrl =
      "https://thepinn.in/api";

  static const String signInOrSignUpUrl =
      "$baseUrl/user/mobile/signup";

  static const String updateUserInfoUrl =
      "$baseUrl/user/v1/update";

  //=========================================
  // GET POSTS (🔥 UPDATED WITH CATEGORY)
  //=========================================
  static String getPostsUrl(
      int page,
      int limit,
      String category,
      ) {
    return "$baseUrl/posts/v1/posts?page=$page&limit=$limit&category=$category";
  }

  //=========================================
  // GET USER DETAILS
  //=========================================
  static String getUserDetailsUrl(
      String userId,
      ) {
    return "$baseUrl/user/v1/user/$userId";
  }
}







// class UrlConstants {
//   static const String baseUrl =
//       "https://thepinn.in/api";
//
//   static const String signInOrSignUpUrl =
//       "$baseUrl/user/mobile/signup";
//
//   static const String updateUserInfoUrl =
//       "$baseUrl/user/v1/update";
//
//   static String getPostsUrl(
//       int page,
//       int limit,
//       ) {
//     return "$baseUrl/posts/v1/posts?page=$page&limit=$limit";
//   }
//
//   static String getUserDetailsUrl(
//       String userId,
//       ) {
//     return "$baseUrl/user/v1/user/$userId";
//   }
// }