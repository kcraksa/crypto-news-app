import '../../domain/entities/news.dart';

class NewsModel extends News {
  NewsModel({
    required int id,
    required String title,
    required String content,
    required String summary,
    String? image,
    required String category,
    required String author,
    required int views,
    required DateTime publishedAt,
  }) : super(
    id: id,
    title: title,
    content: content,
    summary: summary,
    image: image,
    category: category,
    author: author,
    views: views,
    publishedAt: publishedAt,
  );

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    DateTime publishedDate = DateTime.now();
    try {
      if (json['published_at'] != null && json['published_at'].toString().isNotEmpty) {
        publishedDate = DateTime.parse(json['published_at'] as String);
      }
    } catch (e) {
      print('DEBUG: Error parsing published_at: ${json['published_at']}, Error: $e');
    }
    
    return NewsModel(
      id: json['id'] as int,
      title: json['title'] as String? ?? 'No Title',
      content: json['content'] as String? ?? '',
      summary: json['summary'] as String? ?? '',
      image: json['image'] as String?,
      category: json['category'] as String? ?? 'Uncategorized',
      author: json['author'] as String? ?? 'Unknown',
      views: json['views'] as int? ?? 0,
      publishedAt: publishedDate,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'summary': summary,
      'image': image,
      'category': category,
      'author': author,
      'views': views,
      'published_at': publishedAt.toIso8601String(),
    };
  }
}
