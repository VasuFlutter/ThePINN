import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../interfaces/i_api_service.dart';
import '../constants/url_constants.dart';
import '../models/mobile_login_response.dart';
import '../models/get_posts_response.dart';

class ApiService implements IApiService {
  final FlutterSecureStorage storage =
  const FlutterSecureStorage();

  //=========================================
  // MOBILE LOGIN
  //=========================================
  @override
  Future<bool> signInOrSignUp(String mobile) async {
    try {
      final response = await http.post(
        Uri.parse(UrlConstants.signInOrSignUpUrl),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "mobile": mobile,
        }),
      );

      if (response.statusCode == 200) {
        final result =
        MobileLoginResponse.fromJson(
          jsonDecode(response.body),
        );

        if (result.data.accesstoken.isNotEmpty) {
          await storage.write(
            key: "access_token",
            value: result.data.accesstoken,
          );
          return true;
        }
      }

      return false;
    } catch (e) {
      debugPrint("Login Error : $e");
      return false;
    }
  }

  //=========================================
  // GET POSTS (🔥 UPDATED WITH CATEGORY)
  //=========================================
  @override
  Future<GetPostsResponse> getPosts({
    int page = 1,
    int limit = 50,
    String category = "all", // ✅ ADDED
  }) async {
    try {
      final stopwatch = Stopwatch()..start();

      final url = Uri.parse(
        UrlConstants.getPostsUrl(
          page,
          limit,
          category, // 🔥 PASS CATEGORY HERE
        ),
      );

      final response = await http.get(url);

      stopwatch.stop();

      debugPrint(
        "API Time : ${stopwatch.elapsedMilliseconds} ms",
      );

      if (response.statusCode == 200) {
        return GetPostsResponse.fromJson(
          jsonDecode(response.body),
        );
      }

      throw Exception("Failed to load posts");
    } catch (e) {
      throw Exception("Get Posts Error : $e");
    }
  }

  //=========================================
  // GET USER INFO
  //=========================================
  @override
  Future<dynamic> getUserInfo(String userId) async {
    try {
      final token = await storage.read(
        key: "access_token",
      );

      final response = await http.get(
        Uri.parse(
          UrlConstants.getUserDetailsUrl(userId),
        ),
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }

      return null;
    } catch (e) {
      debugPrint("Get User Error : $e");
      return null;
    }
  }
}










// import 'dart:convert';
// import 'package:flutter/foundation.dart';
//
// import 'package:http/http.dart' as http;
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
//
// import '../interfaces/i_api_service.dart';
// import '../constants/url_constants.dart';
// import '../models/mobile_login_response.dart';
// import '../models/get_posts_response.dart';
//
// class ApiService implements IApiService {
//   final FlutterSecureStorage storage =
//  const FlutterSecureStorage();
//
//   //=========================================
//   // MOBILE LOGIN
//   //=========================================
//   @override
//   Future<bool> signInOrSignUp(
//       String mobile,
//       ) async {
//     try {
//       final response = await http.post(
//         Uri.parse(
//           UrlConstants.signInOrSignUpUrl,
//         ),
//         headers: {
//           "Content-Type":
//           "application/json",
//         },
//         body: jsonEncode({
//           "mobile": mobile,
//         }),
//       );
//
//       if (response.statusCode == 200) {
//         final result =
//         MobileLoginResponse.fromJson(
//           jsonDecode(response.body),
//         );
//
//         if (result
//             .data.accesstoken.isNotEmpty) {
//           await storage.write(
//             key: "access_token",
//             value:
//             result.data.accesstoken,
//           );
//
//           return true;
//         }
//       }
//
//       return false;
//     } catch (e) {
//       print(
//         "Login Error : $e",
//       );
//       return false;
//     }
//   }
//
//   //=========================================
//   // GET POSTS
//   //=========================================
//   @override
//   Future<GetPostsResponse> getPosts({
//     int page = 1,
//     int limit = 50,
//    }) async {
//     try {
//
//       final stopwatch = Stopwatch()
//         ..start();
//
//       final response =
//       await http.get(
//         Uri.parse(
//           UrlConstants.getPostsUrl(
//             page,
//             limit,
//           ),
//         ),
//       );
//
//       stopwatch.stop();
//
//       debugPrint(
//         "API Time : ${stopwatch.elapsedMilliseconds} ms",
//       );
//
//       if (response.statusCode == 200) {
//         return GetPostsResponse.fromJson(
//           jsonDecode(response.body),
//         );
//       }
//
//       throw Exception(
//         "Failed to load posts",
//       );
//     } catch (e) {
//       throw Exception(
//         "Get Posts Error : $e",
//       );
//     }
//   }
//   //=========================================
//   // GET USER INFO
//   //=========================================
//   @override
//   Future<dynamic> getUserInfo(
//       String userId,
//       ) async {
//     try {
//       final token =
//       await storage.read(
//         key: "access_token",
//       );
//
//       final response =
//       await http.get(
//         Uri.parse(
//           UrlConstants
//               .getUserDetailsUrl(
//             userId,
//           ),
//         ),
//         headers: {
//           "Authorization":
//           "Bearer $token",
//           "Content-Type":
//           "application/json",
//         },
//       );
//
//       if (response.statusCode == 200) {
//         return jsonDecode(
//           response.body,
//         );
//       }
//
//       return null;
//     } catch (e) {
//       print(
//         "Get User Error : $e",
//       );
//       return null;
//     }
//   }
// }