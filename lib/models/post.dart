class Post {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String category;
  final String createdBy;
  final String status;

  Post({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.category,
    required this.createdBy,
    required this.status,
  });

  factory Post.fromJson(
      Map<String, dynamic> json,
      ) {
    return Post(
      id: json['_id'] ?? '',
      title: json['Title'] ?? '',
      subtitle: json['Subtitle'] ?? '',
      description:
      json['Description'] ?? '',
      category:
      json['Category'] ?? '',
      createdBy:
      json['CreatedBy'] ?? '',
      status: json['Status'] ?? '',
    );
  }
}