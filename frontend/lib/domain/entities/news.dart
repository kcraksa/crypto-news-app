class News {
  final int id;
  final String title;
  final String content;
  final String summary;
  final String? image;
  final String category;
  final String author;
  final int views;
  final DateTime publishedAt;

  News({
    required this.id,
    required this.title,
    required this.content,
    required this.summary,
    this.image,
    required this.category,
    required this.author,
    required this.views,
    required this.publishedAt,
  });
}
