import 'package:flutter/material.dart';

import '../models/post.dart';
import '../services/api_service.dart';

class NewsProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Post> allNewsItems = [];

  List<Post> newsItems = [];

  bool isLoading = false;

  bool isRefreshing = false;

  int currentPage = 1;

  int totalPages = 1;

  static const int pageSize = 50;

  String selectedCategory = '';

  final List<String> categories = [
    "హోమ్ పేజీ",
    "పబ్లిక్ పెన్",
    "గాసిప్స్-వాస్తవ తనికీ",
    "గ్రౌండ్ రిపోర్ట్స్",
    "ప్రత్యేకమైనది",
    "యూట్యూబ్"
  ];

  final Map<String, List<String>>
  categoryMap = {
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
    ],
  };

  Future<void> loadPosts({
    bool reset = false,
  }) async {
    try {
      isLoading = true;
      notifyListeners();

      if (reset) {
        currentPage = 1;
        allNewsItems.clear();
      }

      final response =
      await _apiService.getPosts(
        page: currentPage,
        limit: pageSize,
      );

      totalPages =
          response.data.pagination.totalPages;

      allNewsItems.addAll(
        response.data.posts,
      );

      if (selectedCategory.isEmpty) {
        selectedCategory =
            categories.first;
      }

      filterNews(
        selectedCategory,
      );
    } catch (e) {
      debugPrint(
        e.toString(),
      );
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    isRefreshing = true;
    notifyListeners();

    await loadPosts(
      reset: true,
    );

    isRefreshing = false;
    notifyListeners();
  }

  Future<void> loadMore() async {
    if (currentPage >= totalPages) {
      return;
    }

    currentPage++;

    await loadPosts();
  }

  void selectCategory(
      String category,
      ) {
    selectedCategory = category;

    filterNews(category);

    notifyListeners();
  }

  void filterNews(
      String category,
      ) {
    if (!categoryMap
        .containsKey(category)) {
      newsItems =
          List.from(allNewsItems);
      return;
    }

    final keywords =
    categoryMap[category]!;

    newsItems =
        allNewsItems.where((post) {
          return keywords.any(
                (keyword) =>
            post.category
                .toLowerCase()
                .trim() ==
                keyword
                    .toLowerCase()
                    .trim(),
          );
        }).toList();

    notifyListeners();
  }
}