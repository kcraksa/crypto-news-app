import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/news_provider.dart';
import '../providers/auth_provider.dart';
import 'news_detail_screen.dart';
import '../../core/constants/app_constants.dart';

// Simple helper to build image URL
String _buildImageUrl(String? imagePath) {
  if (imagePath == null || imagePath.isEmpty) {
    return 'https://picsum.photos/400/200'; // Random placeholder
  }
  
  // If already a complete URL (http/https), extract path
  if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
    final uri = Uri.parse(imagePath);
    imagePath = uri.path;
  }
  
  // Use API endpoint for images (has proper CORS headers)
  return '${AppConstants.baseUrl}/news/image?path=$imagePath';
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _scrollController.addListener(_onScroll);

    // Load initial news
    Future.microtask(() {
      Provider.of<NewsProvider>(context, listen: false).loadNews();
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      context.read<NewsProvider>().loadMoreNews();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Header + categories (match design)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            'assets/logo_white.png',
                            height: 20,
                          ),
                        ],
                      ),
                      const SizedBox(width: 24),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 32,
                    child: Consumer<NewsProvider>(
                      builder: (context, newsProvider, _) {
                        return Row(
                          children: NewsProvider.categories.map((category) {
                            final isSelected = newsProvider.currentCategory == category;
                            return Expanded(
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 4),
                                child: GestureDetector(
                                  onTap: () {
                                    context.read<NewsProvider>().changeCategory(category);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: isSelected ? Colors.white : const Color(0xFF1A1A1A),
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    child: Center(
                                      child: Text(
                                        category,
                                        style: TextStyle(
                                          color: isSelected ? Colors.black : Colors.white,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            // News List
            Expanded(
              child: Consumer<NewsProvider>(
                builder: (context, newsProvider, _) {
                  if (newsProvider.isLoading &&
                      newsProvider.newsList.isEmpty) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (newsProvider.error != null &&
                      newsProvider.newsList.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.error_outline,
                              size: 48, color: Colors.red),
                          const SizedBox(height: 16),
                          Text('Terjadi kesalahan: ${newsProvider.error}'),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              newsProvider.loadNews();
                            },
                            child: const Text('Coba Lagi'),
                          ),
                        ],
                      ),
                    );
                  }

                  if (newsProvider.newsList.isEmpty) {
                    return const Center(
                      child: Text('Tidak ada berita ditemukan'),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () => newsProvider.loadNews(),
                    child: ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: newsProvider.newsList.length +
                          (newsProvider.hasMorePages && newsProvider.isLoading ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == newsProvider.newsList.length) {
                          return const Padding(
                            padding: EdgeInsets.all(16.0),
                            child: CircularProgressIndicator(),
                          );
                        }

                        final news = newsProvider.newsList[index];
                        final isLoggedIn = context.watch<AuthProvider>().isLoggedIn;
                        final isSaved = newsProvider.isSaved(news.id);

                        if (index == 0) {
                          // Hero card for first news item
                          return _buildHeroNewsCard(context, news, isLoggedIn, isSaved, newsProvider);
                        }

                        // Smaller list items below hero
                        return _buildListNewsItem(context, news);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildHeroNewsCard(BuildContext context, news, bool isLoggedIn, bool isSaved, NewsProvider newsProvider) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => NewsDetailScreen(newsId: news.id),
        ),
      );
    },
    child: Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              height: 220,
              width: double.infinity,
              child: CachedNetworkImage(
                imageUrl: _buildImageUrl(news.image),
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Colors.grey[800],
                  child: const Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey[800],
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.broken_image, size: 48, color: Colors.grey[600]),
                        const SizedBox(height: 8),
                        Text('Image not available', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            news.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            _formatWibDateTime(news.publishedAt),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[400],
                ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildListNewsItem(BuildContext context, news) {
  final subtitle = '${news.category} | ' + _formatWibDateTime(news.publishedAt);

  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => NewsDetailScreen(newsId: news.id),
        ),
      );
    },
    child: Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  news.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: CachedNetworkImage(
              imageUrl: _buildImageUrl(news.image),
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                width: 80,
                height: 80,
                color: Colors.grey[800],
                child: const Center(child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))),
              ),
              errorWidget: (context, url, error) => Container(
                width: 80,
                height: 80,
                color: Colors.grey[800],
                child: Icon(Icons.broken_image, size: 24, color: Colors.grey[600]),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

String _formatWibDateTime(DateTime date) {
  final month = _monthName(date.month);
  final day = date.day.toString().padLeft(2, '0');
  final hour = date.hour.toString().padLeft(2, '0');
  final minute = date.minute.toString().padLeft(2, '0');
  return '$month $day, ${date.year} $hour:$minute WIB';
}

String _monthName(int month) {
  switch (month) {
    case 1:
      return 'January';
    case 2:
      return 'February';
    case 3:
      return 'March';
    case 4:
      return 'April';
    case 5:
      return 'May';
    case 6:
      return 'June';
    case 7:
      return 'July';
    case 8:
      return 'August';
    case 9:
      return 'September';
    case 10:
      return 'October';
    case 11:
      return 'November';
    case 12:
      return 'December';
    default:
      return '';
  }
}
