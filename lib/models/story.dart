class Story {
  final String id;
  final String title;
  final String content;
  final String author;
  final String category;
  final int readingTime; // in minutes
  final double rating;
  final DateTime createdAt;
  final bool isFeatured;

  Story({
    required this.id,
    required this.title,
    required this.content,
    required this.author,
    required this.category,
    required this.readingTime,
    this.rating = 0.0,
    required this.createdAt,
    this.isFeatured = false,
  });

  factory Story.fromJson(Map<String, dynamic> json) {
    return Story(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      author: json['author'] ?? 'Unknown',
      category: json['category'] ?? 'Horror',
      readingTime: json['readingTime'] ?? 5,
      rating: (json['rating'] ?? 0.0).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toString()),
      isFeatured: json['isFeatured'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'author': author,
      'category': category,
      'readingTime': readingTime,
      'rating': rating,
      'createdAt': createdAt.toIso8601String(),
      'isFeatured': isFeatured,
    };
  }
}