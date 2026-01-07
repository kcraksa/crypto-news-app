class AppConstants {
  // API Configuration
  static const String baseUrl = 'http://192.168.1.13:8000/api';
  static const String apiVersion = 'v1';
  
  // Endpoints
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String logoutEndpoint = '/auth/logout';
  static const String profileEndpoint = '/auth/profile';
  static const String newsEndpoint = '/news';
  static const String newsDetailEndpoint = '/news/';
  static const String savedNewsEndpoint = '/user/saved-news';
  static const String readingHistoryEndpoint = '/user/reading-history';
  
  // Local Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String refreshTokenKey = 'refresh_token';
  
  // Timeouts
  static const int connectTimeout = 10000; // 10 seconds
  static const int receiveTimeout = 10000; // 10 seconds
  
  // Pagination
  static const int pageSize = 10;
  
  // Messages
  static const String networkError = 'Terjadi kesalahan jaringan';
  static const String serverError = 'Kesalahan server';
  static const String unauthorizedError = 'Session anda telah berakhir';
  static const String validationError = 'Data tidak valid';
}
