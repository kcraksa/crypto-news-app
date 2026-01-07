import 'package:flutter/material.dart';
import '../../domain/entities/news.dart';
import '../../data/datasources/api_service.dart';

class NewsProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<News> _newsList = [];
  List<News> _searchResults = [];
  List<News> _savedNews = [];
  News? _currentNews;

  bool _isLoading = false;
  bool _isSearching = false;
  String? _error;
  String _currentCategory = 'All';
  int _currentPage = 1;
  bool _hasMorePages = true;

  // Getters
  List<News> get newsList => _newsList;
  List<News> get searchResults => _searchResults;
  List<News> get savedNews => _savedNews;
  News? get currentNews => _currentNews;
  bool get isLoading => _isLoading;
  bool get isSearching => _isSearching;
  String? get error => _error;
  String get currentCategory => _currentCategory;
  bool get hasMorePages => _hasMorePages;

  // Get categories
  static const List<String> categories = [
    'All',
    'News',
    'Altcoin',
    'Ai'
  ];

  // Load initial news
  Future<void> loadNews({String? category}) async {
    if (category != null && category != _currentCategory) {
      _currentCategory = category;
      _currentPage = 1;
      _newsList = [];
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.getNews(
        page: _currentPage,
        category: _currentCategory != 'All' ? _currentCategory : null,
      );

      final List<dynamic> data = response['data'] ?? [];
      final List<News> news = data.map((item) {
        return News(
          id: item['id'],
          title: item['title'],
          content: item['content'],
          summary: item['summary'],
          image: item['image'],
          category: item['category'],
          author: item['author'],
          views: item['views'] ?? 0,
          publishedAt: DateTime.tryParse(item['published_at'] ?? '') ?? DateTime.now(),
        );
      }).toList();

      if (_currentPage == 1) {
        _newsList = news;
      } else {
        _newsList.addAll(news);
      }

      _hasMorePages = news.length == 10;
      _error = null;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMoreNews() async {
    if (!_hasMorePages || _isLoading) return;

    _currentPage++;
    await loadNews();
  }

  Future<void> changeCategory(String category) async {
    _currentCategory = category;
    _currentPage = 1;
    await loadNews();
  }

  Future<void> searchNews(String query) async {
    if (query.isEmpty) {
      _searchResults = [];
      notifyListeners();
      return;
    }

    _isSearching = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.searchNews(query: query);
      final List<dynamic> data = response['data'] ?? [];
      _searchResults = data.map((item) {
        return News(
          id: item['id'],
          title: item['title'],
          content: item['content'],
          summary: item['summary'],
          image: item['image'],
          category: item['category'],
          author: item['author'],
          views: item['views'] ?? 0,
          publishedAt: DateTime.tryParse(item['published_at'] ?? '') ?? DateTime.now(),
        );
      }).toList();
      _error = null;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isSearching = false;
      notifyListeners();
    }
  }

  Future<void> getNewsDetail(int id) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final newsDetail = await _apiService.getNewsDetail(id);
      _currentNews = News(
        id: newsDetail.id,
        title: newsDetail.title,
        content: newsDetail.content,
        summary: newsDetail.summary,
        image: newsDetail.image,
        category: newsDetail.category,
        author: newsDetail.author,
        views: newsDetail.views,
        publishedAt: newsDetail.publishedAt,
      );
      _error = null;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadSavedNews() async {
    print('DEBUG: loadSavedNews() - START');
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      print('DEBUG: loadSavedNews() - Calling API...');
      final news = await _apiService.getSavedNews();
      print('DEBUG: loadSavedNews() - API returned ${news.length} items');
      
      _savedNews = news.map((item) {
        print('DEBUG: Processing news item - ID: ${item.id}, Title: ${item.title}');
        return News(
          id: item.id,
          title: item.title,
          content: item.content,
          summary: item.summary,
          image: item.image,
          category: item.category,
          author: item.author,
          views: item.views,
          publishedAt: item.publishedAt,
        );
      }).toList();
      
      print('DEBUG: _savedNews updated with ${_savedNews.length} items');
      for (int i = 0; i < _savedNews.length; i++) {
        print('DEBUG: Saved news ${i + 1}: ${_savedNews[i].id} - ${_savedNews[i].title}');
      }
      _error = null;
      print('DEBUG: loadSavedNews() - SUCCESS');
    } catch (e) {
      print('DEBUG: Error in loadSavedNews: $e');
      _error = e.toString().replaceAll('Exception: ', '');
      print('DEBUG: loadSavedNews() - ERROR: $_error');
    } finally {
      _isLoading = false;
      print('DEBUG: loadSavedNews() - END (isLoading: $_isLoading)');
      notifyListeners();
    }
  }

  Future<bool> saveNews(int newsId) async {
    try {
      await _apiService.saveNews(newsId);
      // Reload saved news to reflect changes
      await loadSavedNews();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<bool> unsaveNews(int newsId) async {
    try {
      await _apiService.unsaveNews(newsId);
      // Remove from saved list immediately
      _savedNews.removeWhere((news) => news.id == newsId);
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  bool isSaved(int newsId) {
    return _savedNews.any((news) => news.id == newsId);
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  void resetSearch() {
    _searchResults = [];
    notifyListeners();
  }
}
