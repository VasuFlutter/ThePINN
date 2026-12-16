import 'post.dart';

class GetPostsResponse {
  final int status;
  final String message;
  final GetPostsData data;

  GetPostsResponse({
    required this.status,
    required this.message,
    required this.data,
  });

  factory GetPostsResponse.fromJson(
      Map<String, dynamic> json,
      ) {
    return GetPostsResponse(
      status: json['Status'],
      message: json['Message'],
      data: GetPostsData.fromJson(
        json['Data'],
      ),
    );
  }
}

class GetPostsData {
  final List<Post> posts;
  final Pagination pagination;

  GetPostsData({
    required this.posts,
    required this.pagination,
  });

  factory GetPostsData.fromJson(
      Map<String, dynamic> json,
      ) {
    return GetPostsData(
      posts:
      (json['Posts'] as List)
          .map(
            (e) => Post.fromJson(
          e,
        ),
      )
          .toList(),
      pagination:
      Pagination.fromJson(
        json['Pagination'],
      ),
    );
  }
}

class Pagination {
  final int total;
  final int page;
  final int limit;
  final int totalPages;

  Pagination({
    required this.total,
    required this.page,
    required this.limit,
    required this.totalPages,
  });

  factory Pagination.fromJson(
      Map<String, dynamic> json,
      ) {
    return Pagination(
      total: json['Total'] ?? 0,
      page: json['Page'] ?? 1,
      limit: json['Limit'] ?? 50,
      totalPages:
      json['TotalPages'] ?? 1,
    );
  }
}