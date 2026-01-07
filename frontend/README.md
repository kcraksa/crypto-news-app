# Crypto Fire News - Flutter Mobile App

A modern Flutter mobile application for cryptocurrency news and market updates. Features include user authentication, news browsing, and personalized content.

## Features

- 🔐 User authentication (Login/Register)
- 📰 Browse latest cryptocurrency news
- 🔍 Search functionality
- 🔖 Save favorite news articles
- 📖 Reading history tracking
- 👤 User profile management
- 🌓 Dark theme support
- 📱 Responsive design for all screen sizes

## Requirements

- Flutter 3.9.2+
- Dart 3.9.2+
- Android Studio / Xcode
- A running Laravel backend server

## Installation

1. **Navigate to frontend directory**
   ```bash
   cd frontend
   ```

2. **Get dependencies**
   ```bash
   flutter pub get
   ```

3. **Update API configuration**
   
   Edit [lib/core/constants/app_constants.dart](lib/core/constants/app_constants.dart) and update the `baseUrl`:
   ```dart
   static const String baseUrl = 'http://your-backend-url/api';
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

   Or on specific device:
   ```bash
   flutter run -d <device-id>
   ```

## Project Structure

```
frontend/lib/
├── core/
│   ├── constants/
│   │   └── app_constants.dart
│   └── theme/
│       └── app_theme.dart
├── data/
│   ├── datasources/
│   ├── models/
│   │   ├── user_model.dart
│   │   └── news_model.dart
│   └── repositories/
├── domain/
│   ├── entities/
│   │   ├── user.dart
│   │   └── news.dart
│   └── repositories/
├── presentation/
│   ├── screens/
│   │   ├── auth/
│   │   │   ├── login_screen.dart
│   │   │   └── register_screen.dart
│   │   ├── home_screen.dart
│   │   ├── profile_screen.dart
│   │   ├── splash_screen.dart
│   │   └── bottom_nav_screen.dart
│   ├── widgets/
│   └── provider/
└── main.dart
```

## Screens

### Authentication
- **Login Screen** - User login with email and password
- **Register Screen** - New user registration
- **Splash Screen** - App splash with loading indicator

### Main App
- **Home Screen** - Browse latest cryptocurrency news with categories
- **Search Screen** - Search news articles (coming soon)
- **Bookmark Screen** - View saved news articles (coming soon)
- **Profile Screen** - User profile and settings
  - Logged-in: Profile info, saved news, reading history, account settings
  - Guest: Login/Register prompt with general settings

## Theming

The app uses a dark theme with Material Design 3. Colors can be customized in:
- [lib/core/theme/app_theme.dart](lib/core/theme/app_theme.dart)

### Color Palette
- Primary: `#4A90E2` (Blue)
- Dark Background: `#121212`
- Secondary Background: `#1E1E1E`
- Text: White with various opacity levels

## Dependencies

- **http** - HTTP client for API calls
- **dio** - Alternative HTTP client with interceptors
- **provider** - State management
- **shared_preferences** - Local storage
- **go_router** - Navigation and routing
- **google_fonts** - Beautiful typography
- **cached_network_image** - Image caching
- **intl** - Internationalization
- **get_it** - Service locator
- **logger** - Logging

## API Integration

The app communicates with the Laravel backend through REST API. All API endpoints are documented in the [backend README](../backend/README.md).

### Authentication Flow
1. User registers/logs in
2. Backend returns JWT/Sanctum token
3. Token stored locally using `shared_preferences`
4. Token included in Authorization header for protected routes

## Development

### Hot Reload
During development, Flutter supports hot reload for fast development:
```bash
flutter run
# Press 'r' to hot reload
# Press 'R' to hot restart
```

### Building for Production

**Android:**
```bash
flutter build apk
# or
flutter build appbundle
```

**iOS:**
```bash
flutter build ios
```

## Navigation Routes

- `/` - Splash Screen
- `/login` - Login Screen
- `/register` - Register Screen
- `/home` - Bottom Navigation (Home, Search, Bookmark, Profile)

## State Management

The app uses Provider for state management. Key providers:
- Auth Provider (coming soon)
- News Provider (coming soon)
- User Provider (coming soon)

## Testing

Run tests with:
```bash
flutter test
```

## Common Issues

### Port Already in Use
If the backend server can't start:
```bash
# Kill process on port 8000
lsof -ti:8000 | xargs kill -9
```

### Dependencies Not Updated
```bash
flutter clean
flutter pub get
flutter run
```

### Image Assets Not Loading
Ensure `assets/` directory is properly configured in `pubspec.yaml` and run:
```bash
flutter clean && flutter pub get
```

## Next Steps

1. ✅ Setup project structure
2. ✅ Create UI screens (Login, Register, Home, Profile)
3. ⏳ Implement authentication service
4. ⏳ Implement news API integration
5. ⏳ Add state management (Provider)
6. ⏳ Implement saved articles feature
7. ⏳ Add push notifications
8. ⏳ User testing and refinement

## Contributing

1. Create feature branch (`git checkout -b feature/amazing-feature`)
2. Commit changes (`git commit -m 'Add amazing feature'`)
3. Push to branch (`git push origin feature/amazing-feature`)
4. Open Pull Request

## License

This project is licensed under the MIT License.

## Support

For issues or questions, please create an issue in the project repository.

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
