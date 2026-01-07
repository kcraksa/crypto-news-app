import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/news_provider.dart';
import '../providers/auth_provider.dart';
import '../../core/constants/app_constants.dart';

// Simple helper to build image URL
String _buildImageUrl(String? imagePath) {
  if (imagePath == null || imagePath.isEmpty) {
    return 'https://picsum.photos/400/250';
  }
  
  // If already a complete URL (http/https), extract path
  if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
    final uri = Uri.parse(imagePath);
    imagePath = uri.path;
  }
  
  // Use API endpoint for images (has proper CORS headers)
  return '${AppConstants.baseUrl}/news/image?path=$imagePath';
}

class NewsDetailScreen extends StatefulWidget {
  final int newsId;

  const NewsDetailScreen({Key? key, required this.newsId}) : super(key: key);

  @override
  State<NewsDetailScreen> createState() => _NewsDetailScreenState();
}

class _NewsDetailScreenState extends State<NewsDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<NewsProvider>(
        context,
        listen: false,
      ).getNewsDetail(widget.newsId);
    });
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      final months = [
        'January',
        'February',
        'March',
        'April',
        'May',
        'June',
        'July',
        'August',
        'September',
        'October',
        'November',
        'December',
      ];

      final day = date.day;
      final month = months[date.month - 1];
      final year = date.year;
      final hour = date.hour.toString().padLeft(2, '0');
      final minute = date.minute.toString().padLeft(2, '0');

      return '$month $day, $year, $hour:$minute WIB';
    } catch (e) {
      return dateString;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<NewsProvider>(
        builder: (context, newsProvider, _) {
          if (newsProvider.isLoading) {
            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  pinned: true,
                  backgroundColor: Colors.transparent,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
            );
          }

          if (newsProvider.error != null) {
            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  pinned: true,
                  backgroundColor: Colors.transparent,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error_outline, size: 48, color: Colors.red),
                        const SizedBox(height: 16),
                        Text('Terjadi kesalahan: ${newsProvider.error}'),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }

          final news = newsProvider.currentNews;
          if (news == null) {
            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  pinned: true,
                  backgroundColor: Colors.transparent,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
                SliverFillRemaining(
                  child: Center(child: Text('Berita tidak ditemukan')),
                ),
              ],
            );
          }

          final isLoggedIn = context.watch<AuthProvider>().isLoggedIn;
          final isSaved = newsProvider.isSaved(news.id);

          return Scaffold(
            backgroundColor: Colors.black,
            body: CustomScrollView(
              slivers: [
                // App Bar with Image
                SliverAppBar(
                  pinned: false,
                  elevation: 0,
                  backgroundColor: Colors.black,
                  expandedHeight: 250,
                  leading: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CircleAvatar(
                      backgroundColor: Colors.black.withOpacity(0.5),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                        padding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    background: CachedNetworkImage(
                      imageUrl: _buildImageUrl(news.image),
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: const Color(0xFF1A1A1A),
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: const Color(0xFF1A1A1A),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.broken_image, size: 48, color: Colors.grey[700]),
                              const SizedBox(height: 8),
                              Text('Error loading image', style: TextStyle(color: Colors.grey[400])),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                // Content
                SliverToBoxAdapter(
                  child: Container(
                    color: Colors.black,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Like and Bookmark Icons
                          Row(
                            children: [
                              Icon(
                                Icons.favorite_border,
                                color: Colors.white,
                                size: 24,
                              ),
                              const SizedBox(width: 16),
                              if (isLoggedIn)
                                GestureDetector(
                                  onTap: () {
                                    if (isSaved) {
                                      newsProvider.unsaveNews(news.id);
                                    } else {
                                      newsProvider.saveNews(news.id);
                                    }
                                  },
                                  child: Icon(
                                    isSaved
                                        ? Icons.bookmark
                                        : Icons.bookmark_border,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          // Title
                          Text(
                            news.title,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Date
                          Text(
                            _formatDate(news.publishedAt.toString()),
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(height: 24),
                          // Content
                          Text(
                            news.content,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[400],
                              height: 1.6,
                            ),
                          ),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
