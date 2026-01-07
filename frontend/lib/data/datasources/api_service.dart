import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../models/news_model.dart';
import '../../core/constants/app_constants.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();

  ApiService._internal();

  factory ApiService() {
    return _instance;
  }

  String? _authToken;

  // Get stored token
  Future<String?> getToken() async {
    if (_authToken != null) return _authToken;

    final prefs = await SharedPreferences.getInstance();
    _authToken = prefs.getString(AppConstants.tokenKey);
    return _authToken;
  }

  // Set token after login
  Future<void> setToken(String token) async {
    _authToken = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.tokenKey, token);
  }

  // Clear token on logout
  Future<void> clearToken() async {
    _authToken = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(AppConstants.tokenKey);
  }

  // Get auth headers
  Future<Map<String, String>> _getHeaders() async {
    final token = await getToken();
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'User-Agent': 'CryptoFireNews/1.0',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // AUTHENTICATION ENDPOINTS

  Future<Map<String, dynamic>> register({
    required String username,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('${AppConstants.baseUrl}/auth/register'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode({
              'username': username,
              'email': email,
              'password': password,
              'password_confirmation': passwordConfirmation,
            }),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw Exception('Request timeout'),
          );

      if (response.statusCode == 201) {
        try {
          final data = jsonDecode(response.body);
          await setToken(data['token']);
          return data;
        } catch (e) {
          throw Exception('Invalid response format from server');
        }
      } else {
        try {
          final errorData = jsonDecode(response.body);
          throw Exception(errorData['message'] ?? 'Registration failed');
        } catch (e) {
          throw Exception('Registration failed: ${response.statusCode}');
        }
      }
    } on FormatException {
      throw Exception('Invalid response format from server');
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      print('DEBUG: login() called with email: $email');
      
      final response = await http
          .post(
            Uri.parse('${AppConstants.baseUrl}/auth/login'),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
            body: jsonEncode({
              'email': email,
              'password': password,
            }),
          )
          .timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw Exception('Request timeout'),
          );

      print('DEBUG: login() - Status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        try {
          final data = jsonDecode(response.body);
          print('DEBUG: login() - Token saved: ${data['token'].substring(0, 10)}...');
          await setToken(data['token']);
          return data;
        } catch (e) {
          throw Exception('Invalid response format from server');
        }
      } else {
        try {
          final errorData = jsonDecode(response.body);
          throw Exception(errorData['message'] ?? 'Login failed');
        } catch (e) {
          throw Exception('Login failed: ${response.statusCode}');
        }
      }
    } on FormatException {
      throw Exception('Invalid response format from server');
    } catch (e) {
      rethrow;
    }
  }

  Future<UserModel?> getProfile() async {
    try {
      final headers = await _getHeaders();
      print('DEBUG: getProfile() called with headers');
      
      final response = await http
          .get(
            Uri.parse('${AppConstants.baseUrl}/auth/profile'),
            headers: headers,
          )
          .timeout(const Duration(seconds: 30));

      print('DEBUG: getProfile() - Status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print('DEBUG: getProfile() - Success, user: ${data['user']['email']}');
        return UserModel.fromJson(data['user']);
      } else if (response.statusCode == 401) {
        print('DEBUG: getProfile() - 401, clearing token');
        await clearToken();
        return null;
      } else {
        throw Exception('Failed to get profile: ${response.statusCode}');
      }
    } catch (e) {
      print('DEBUG: getProfile() - Exception: $e');
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      final headers = await _getHeaders();
      await http
          .post(
            Uri.parse('${AppConstants.baseUrl}/auth/logout'),
            headers: headers,
          )
          .timeout(const Duration(seconds: 30));

      await clearToken();
    } catch (e) {
      await clearToken();
      rethrow;
    }
  }

  // NEWS ENDPOINTS

  Future<Map<String, dynamic>> getNews({
    int page = 1,
    int perPage = 10,
    String? category,
  }) async {
    try {
      String url = '${AppConstants.baseUrl}/news?page=$page&per_page=$perPage';
      if (category != null && category != 'All') {
        url += '&category=$category';
      }

      final response = await http
          .get(
            Uri.parse(url),
            headers: {'Accept': 'application/json'},
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        try {
          return jsonDecode(response.body);
        } catch (e) {
          throw Exception('Invalid response format from server');
        }
      } else {
        throw Exception('Failed to fetch news: ${response.statusCode}');
      }
    } on FormatException {
      throw Exception('Invalid response format from server');
    } catch (e) {
      rethrow;
    }
  }

  Future<NewsModel> getNewsDetail(int id) async {
    try {
      final response = await http
          .get(
            Uri.parse('${AppConstants.baseUrl}/news/$id'),
            headers: {'Accept': 'application/json'},
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return NewsModel.fromJson(data['data']);
      } else {
        throw Exception('Failed to fetch news detail');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> searchNews({
    required String query,
    int page = 1,
    int perPage = 10,
  }) async {
    try {
      final response = await http
          .get(
            Uri.parse(
              '${AppConstants.baseUrl}/news/search?q=$query&page=$page&per_page=$perPage',
            ),
            headers: {'Accept': 'application/json'},
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Search failed');
      }
    } catch (e) {
      rethrow;
    }
  }

  // USER FEATURES

  Future<List<NewsModel>> getSavedNews() async {
    try {
      final headers = await _getHeaders();
      final token = await getToken();
      print('DEBUG: getSavedNews() - Token exists: ${token != null}');
      print('DEBUG: getSavedNews() - Headers: $headers');
      
      final response = await http
          .get(
            Uri.parse('${AppConstants.baseUrl}/user/saved-news'),
            headers: headers,
          )
          .timeout(const Duration(seconds: 30));

      print('DEBUG: getSavedNews() - Status code: ${response.statusCode}');
      print('DEBUG: getSavedNews() - Response body: ${response.body}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print('DEBUG: getSavedNews() - Decoded data: $data');
        final List<dynamic> newsList = data['data'] ?? [];
        print('DEBUG: getSavedNews() - Parsed ${newsList.length} items');
        if (newsList.isNotEmpty) {
          print('DEBUG: getSavedNews() - First item: ${newsList[0]}');
        }
        return newsList.map((item) {
          try {
            return NewsModel.fromJson(item);
          } catch (e) {
            print('DEBUG: getSavedNews() - Error parsing item: $item, Error: $e');
            rethrow;
          }
        }).toList();
      } else if (response.statusCode == 401) {
        await clearToken();
        throw Exception('Session expired');
      } else {
        throw Exception('Failed to fetch saved news: ${response.statusCode}');
      }
    } catch (e) {
      print('DEBUG: getSavedNews() - Exception: $e');
      rethrow;
    }
  }

  Future<void> saveNews(int newsId) async {
    try {
      final headers = await _getHeaders();
      final response = await http
          .post(
            Uri.parse('${AppConstants.baseUrl}/user/saved-news/$newsId'),
            headers: headers,
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 401) {
        await clearToken();
        throw Exception('Session expired');
      } else if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('Failed to save news');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<void> unsaveNews(int newsId) async {
    try {
      final headers = await _getHeaders();
      final response = await http
          .delete(
            Uri.parse('${AppConstants.baseUrl}/user/saved-news/$newsId'),
            headers: headers,
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 401) {
        await clearToken();
        throw Exception('Session expired');
      } else if (response.statusCode != 200) {
        throw Exception('Failed to unsave news');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getReadingHistory() async {
    try {
      final headers = await _getHeaders();
      final response = await http
          .get(
            Uri.parse('${AppConstants.baseUrl}/user/reading-history'),
            headers: headers,
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else if (response.statusCode == 401) {
        await clearToken();
        throw Exception('Session expired');
      } else {
        throw Exception('Failed to fetch reading history');
      }
    } catch (e) {
      rethrow;
    }
  }
}
