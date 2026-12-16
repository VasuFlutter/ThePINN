class NewsItem {
  String? title;
  String? image;
  String? content;
  String? category;

  List<String>? imageUrls;

  NewsItem({
    this.title,
    this.image,
    this.content,
    this.category,
    this.imageUrls,
  });

  String? get primaryImage {
    if (imageUrls == null ||
        imageUrls!.isEmpty) {
      return null;
    }

    return imageUrls!.first;
  }
}