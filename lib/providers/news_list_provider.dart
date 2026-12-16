import 'package:flutter/material.dart';

import '../interfaces/i_api_service.dart';
import '../models/get_posts_response.dart';
import '../models/post.dart';

class NewsListProvider extends ChangeNotifier {
  final IApiService apiService;

  NewsListProvider(this.apiService);

  //---------------------------------------
  // DATA
  //---------------------------------------
  List<Post> allNewsItems = [];

  List<Post> newsItems = [];

  //---------------------------------------
  // STATES
  //---------------------------------------
  bool isBusy = false;

  bool isRefreshing = false;

  bool isLoadingMore = false;

  //---------------------------------------
  // PAGINATION
  //---------------------------------------
  int currentPage = 1;

  int totalPages = 1;

  static const int pageSize = 50;

  //---------------------------------------
  // CATEGORIES
  //---------------------------------------
  List<String> categories = [
    "హోమ్ పేజీ",
    "పబ్లిక్ పెన్",
    "గాసిప్స్-వాస్తవ తనికీ",
    "గ్రౌండ్ రిపోర్ట్స్",
    "ప్రత్యేకమైనది",
    "యూట్యూబ్"
  ];

  String selectedCategory = "హోమ్ పేజీ";

  final Map<String, List<String>> categoryMap = {
    "హోమ్ పేజీ": [
      "publicpen",
      "home",
      "headline",
      "main"
    ],
    "పబ్లిక్ పెన్": [
      "publicpen"
    ],
    "గాసిప్స్-వాస్తవ తనికీ": [
      "gossip",
      "fact check"
    ],
    "గ్రౌండ్ రిపోర్ట్స్": [
      "ground report",
      "local"
    ],
    "ప్రత్యేకమైనది": [
      "special",
      "feature"
    ],
    "యూట్యూబ్": [
      "youtube",
      "video"
    ]
  };

  //---------------------------------------
  // LOAD POSTS
  //---------------------------------------
  Future<void> loadPosts({
    bool resetPage = false,
   }) async {
    if (isBusy) return;

    try {
      isBusy = true;
      notifyListeners();

      if (resetPage) {
        currentPage = 1;
        totalPages = 1;

        allNewsItems.clear();
        newsItems.clear();
      }

      final GetPostsResponse response =
      await apiService.getPosts(
        page: currentPage,
        limit: pageSize,
      );

      totalPages =
          response.data.pagination.totalPages;

      final List<Post> fetchedPosts =
          response.data.posts;

      allNewsItems.addAll(
        fetchedPosts,
      );

      filterNewsByCategory(
        selectedCategory,
      );
    } catch (e) {
      debugPrint(
        "LoadPosts Error: $e",
      );
    } finally {
      isBusy = false;
      notifyListeners();
    }
  }

  //---------------------------------------
  // REFRESH
  //---------------------------------------
  Future<void> refreshPosts() async {
    if (isRefreshing) return;

    try {
      isRefreshing = true;
      notifyListeners();

      await loadPosts(
        resetPage: true,
      );
    } finally {
      isRefreshing = false;
      notifyListeners();
    }
  }

  //---------------------------------------
  // LOAD MORE
  //---------------------------------------
  Future<void> loadMore() async {
    if (isLoadingMore ||
        isBusy ||
        currentPage >= totalPages) {
      return;
    }

    isLoadingMore = true;
    notifyListeners();

    try {
      currentPage++;

      final response =
      await apiService.getPosts(
        page: currentPage,
        limit: pageSize,
      );

      totalPages =
          response.data.pagination.totalPages;

      allNewsItems.addAll(
        response.data.posts,
      );

      filterNewsByCategory(
        selectedCategory,
      );
    } catch (e) {
      debugPrint(
        "Load More Error : $e",
      );
    } finally {
      isLoadingMore = false;
      notifyListeners();
    }
  }

  //---------------------------------------
  // SELECT CATEGORY
  //---------------------------------------
  void selectCategory(
      String category,
      ) {
    if (selectedCategory == category) {
      return;
    }

    selectedCategory = category;

    filterNewsByCategory(
      category,
    );
  }

  //---------------------------------------
  // FILTER CATEGORY
  //---------------------------------------
  void filterNewsByCategory(
      String category,
      ) {
    if (!categoryMap.containsKey(
      category,
    )) {
      newsItems =
      List<Post>.from(
        allNewsItems,
      );

      notifyListeners();
      return;
    }

    final List<String> keywords =
    categoryMap[category]!;

    newsItems = allNewsItems.where(
          (Post post) {
        return keywords.any(
              (keyword) =>
          post.category
              .trim()
              .toLowerCase() ==
              keyword
                  .trim()
                  .toLowerCase(),
        );
      },
    ).toList();

    notifyListeners();
  }

  //---------------------------------------
  // HELPERS
  //---------------------------------------
  bool get hasMoreData =>
      currentPage < totalPages;

  bool get isEmpty =>
      newsItems.isEmpty;

  bool get hasNews =>
      newsItems.isNotEmpty;
}