import '../models/get_posts_response.dart';

abstract class IApiService {
  Future<bool> signInOrSignUp(
      String mobileNumber,
      );

  Future<GetPostsResponse> getPosts({
    int page = 1,
    int limit = 50,
  });

  Future<dynamic> getUserInfo(
      String userId,
      );
}