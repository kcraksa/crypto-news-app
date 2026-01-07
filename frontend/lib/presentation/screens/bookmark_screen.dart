import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/auth_provider.dart';
import '../providers/news_provider.dart';
import '../../domain/entities/news.dart';
import '../../core/constants/app_constants.dart';
import 'news_detail_screen.dart';

// Simple helper to build image URL  
String _buildImageUrl(String? imagePath) {
  if (imagePath == null || imagePath.isEmpty) {
    return 'https://picsum.photos/80/80';
  }
  
  // If already a complete URL (http/https), convert to API endpoint
  if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
    // Extract path from full URL
    final uri = Uri.parse(imagePath);
    imagePath = uri.path;
  }
  
  // Use API endpoint for images (has proper CORS headers)
  return '${AppConstants.baseUrl}/news/image?path=$imagePath';
}

class BookmarkScreen extends StatefulWidget {
  const BookmarkScreen({Key? key}) : super(key: key);

  @override
  State<BookmarkScreen> createState() => _BookmarkScreenState();
}

class _BookmarkScreenState extends State<BookmarkScreen> {
  bool _hasLoadedOnce = false;

  @override
  void initState() {
    super.initState();
    
    // Load saved news after the frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadSavedNewsIfNeeded();
    });
  }
  
  void _loadSavedNewsIfNeeded() {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final newsProvider = Provider.of<NewsProvider>(context, listen: false);
    
    print('DEBUG: BookmarkScreen _loadSavedNewsIfNeeded - isLoggedIn: ${authProvider.isLoggedIn}');
    print('DEBUG: BookmarkScreen _loadSavedNewsIfNeeded - hasLoadedOnce: $_hasLoadedOnce');
    
    if (authProvider.isLoggedIn && !_hasLoadedOnce) {
      _hasLoadedOnce = true;
      print('DEBUG: BookmarkScreen - Loading saved news...');
      newsProvider.loadSavedNews();
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final newsProvider = context.watch<NewsProvider>();

    if (!authProvider.isLoggedIn) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.bookmark_border,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                'Please login to view bookmarks',
                style: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      );
    }

    print('DEBUG: BookmarkScreen rebuild - isLoading: ${newsProvider.isLoading}, savedNews count: ${newsProvider.savedNews.length}, error: ${newsProvider.error}');

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // Search bar
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF121212),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search,
                    color: Colors.grey[400],
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Search',
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            
            // Recent Bookmark title
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              width: double.infinity,
              child: const Text(
                'Recent Bookmark',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Content
            Expanded(
              child: _buildBookmarkContent(newsProvider),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookmarkContent(NewsProvider newsProvider) {
    if (newsProvider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.orange),
        ),
      );
    }

    if (newsProvider.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'Error: ${newsProvider.error}',
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _hasLoadedOnce = false;
                });
                _loadSavedNewsIfNeeded();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (newsProvider.savedNews.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.bookmark_border,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No bookmarked articles yet',
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      backgroundColor: Colors.grey[900],
      color: Colors.orange,
      onRefresh: () async {
        setState(() {
          _hasLoadedOnce = false;
        });
        await newsProvider.loadSavedNews();
      },
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: newsProvider.savedNews.length,
        itemBuilder: (context, index) {
          final News article = newsProvider.savedNews[index];
          return _buildBookmarkItem(article, context);
        },
      ),
    );
  }

  Widget _buildBookmarkItem(News article, BuildContext context) {
    final DateTime publishedDate = article.publishedAt;
    final String category = article.category;
    final subtitle = '$category | ${_formatWibDateTime(publishedDate)}';
    
    final String imageUrl = _buildImageUrl(article.image);
    print('DEBUG: BookmarkItem - Article: ${article.title}, Image: ${article.image}, URL: $imageUrl');

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => NewsDetailScreen(
                newsId: article.id,
              ),
            ),
          );
        },
        child: Container(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Content section (left)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      article.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    const SizedBox(height: 8),
                    
                    // Category and date
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 12,
                        height: 1.4,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    const SizedBox(height: 8),
                    
                    // Bottom icons row (like design)
                    Row(
                      children: const [
                        Icon(
                          Icons.favorite_border,
                          color: Colors.white,
                          size: 18,
                        ),
                        SizedBox(width: 16),
                        Icon(
                          Icons.bookmark,
                          color: Color(0xFF316BFF),
                          size: 18,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(width: 12),
              
              // Image section (right)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey[800],
                    child: Icon(
                      Icons.image,
                      color: Colors.grey[600],
                      size: 24,
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey[800],
                    child: Icon(
                      Icons.broken_image,
                      color: Colors.grey[600],
                      size: 24,
                    ),
                  ),
                ),
              ),
            ],
          ),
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
}
