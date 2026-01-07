# Crypto Fire News App

A complete cryptocurrency news application built with Flutter and Laravel. Get the latest news, market updates, and crypto insights all in one place.

## 📱 Project Overview

**Crypto Fire News** is a modern mobile news application that delivers cryptocurrency and blockchain news to users. The app features a clean, intuitive interface with dark theme support, user authentication, personalized content, and more.

### Architecture
- **Frontend**: Flutter (Dart) - Cross-platform mobile app
- **Backend**: Laravel 12 - REST API server
- **Database**: MySQL 8.0+ - Data persistence
- **Authentication**: Laravel Sanctum - Token-based API authentication

## 📂 Project Structure

```
Crypto Fire News App/
├── frontend/               # Flutter mobile application
│   ├── lib/
│   │   ├── core/          # Constants, themes, utilities
│   │   ├── data/          # Models, repositories, data sources
│   │   ├── domain/        # Entities, abstract repositories
│   │   ├── presentation/  # UI screens, widgets, state management
│   │   └── main.dart      # App entry point
│   ├── pubspec.yaml       # Flutter dependencies
│   └── README.md          # Frontend documentation
│
├── backend/               # Laravel REST API
│   ├── app/
│   │   ├── Models/        # Data models
│   │   ├── Http/
│   │   │   └── Controllers/Api/  # API controllers
│   │   └── Providers/     # Service providers
│   ├── database/
│   │   ├── migrations/    # Database migrations
│   │   └── seeders/       # Database seeders
│   ├── routes/
│   │   └── api.php        # API routes
│   ├── .env               # Environment configuration
│   └── README.md          # Backend documentation
│
└── README.md              # This file
```

## 🚀 Quick Start

### Prerequisites
- **Flutter**: 3.9.2+
- **Dart**: 3.9.2+
- **PHP**: 8.2+
- **Composer**: Latest
- **MySQL**: 8.0+
- **Node.js**: 18+

### Backend Setup (Laravel)

1. **Navigate to backend directory**
   ```bash
   cd backend
   ```

2. **Install dependencies**
   ```bash
   composer install
   ```

3. **Setup environment**
   ```bash
   cp .env.example .env
   php artisan key:generate
   ```

4. **Configure database in .env**
   ```
   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=crypto_fire_news
   DB_USERNAME=root
   DB_PASSWORD=your_password
   ```

5. **Run migrations and seeders**
   ```bash
   php artisan migrate
   php artisan db:seed
   ```

6. **Start the server**
   ```bash
   php artisan serve
   ```
   
   Server runs at: `http://localhost:8000`

### Frontend Setup (Flutter)

1. **Navigate to frontend directory**
   ```bash
   cd frontend
   ```

2. **Get dependencies**
   ```bash
   flutter pub get
   ```

3. **Update API configuration**
   
   Edit `lib/core/constants/app_constants.dart`:
   ```dart
   static const String baseUrl = 'http://localhost:8000/api';
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 🎯 Features

### Phase 1 - UI Slicing ✅
- [x] Login Screen
- [x] Register Screen
- [x] Home Screen with news list and categories
- [x] Profile Screen (logged in & guest)
- [x] Splash Screen
- [x] Bottom Navigation

### Phase 2 - API Integration ⏳
- [ ] Authentication integration
- [ ] News API integration
- [ ] Search functionality
- [ ] Category filtering
- [ ] News detail screen

### Phase 3 - User Features ⏳
- [ ] Save articles
- [ ] Reading history
- [ ] User profile management
- [ ] Change password

### Phase 4 - Polish ⏳
- [ ] Push notifications
- [ ] Offline mode
- [ ] Performance optimization
- [ ] Testing & QA

## 📋 API Documentation

Full API documentation available in [backend/README.md](backend/README.md)

### Key Endpoints

**Public Routes:**
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login
- `GET /api/news` - Get all news with pagination
- `GET /api/news/{id}` - Get news detail
- `GET /api/news/search?q=query` - Search news

**Protected Routes (requires authentication):**
- `GET /api/auth/profile` - Get user profile
- `POST /api/auth/logout` - User logout
- `GET /api/user/saved-news` - Get saved articles
- `GET /api/user/reading-history` - Get reading history

## 🎨 Design System

### Colors
- **Primary**: `#4A90E2` (Blue)
- **Dark Background**: `#121212`
- **Secondary Background**: `#1E1E1E`
- **Text**: White with various opacity

### Typography
- Font Family: Poppins
- Sizes: 12px (small), 14px (body), 16px (normal), 20px (title), 28px (heading), 32px (display)

## 📦 Dependencies

### Frontend (Flutter)
- `provider` - State management
- `http` / `dio` - HTTP requests
- `shared_preferences` - Local storage
- `google_fonts` - Typography
- `cached_network_image` - Image caching
- `intl` - Internationalization
- `go_router` - Navigation

### Backend (Laravel)
- `laravel/framework` - Web framework
- `laravel/sanctum` - API authentication
- `laravel/tinker` - Interactive shell
- `laravel/sail` - Docker environment

## 🔧 Development

### Flutter Development
```bash
# Hot reload during development
flutter run
# Press 'r' to reload, 'R' to restart, 'q' to quit

# Build for production
flutter build apk          # Android
flutter build ios          # iOS
```

### Laravel Development
```bash
# Create new migration
php artisan make:migration migration_name

# Create new model
php artisan make:model ModelName -m

# Create new controller
php artisan make:controller Api/ControllerName

# Run tests
php artisan test
```

## 🗄️ Database Schema

### Users Table
```sql
- id (primary)
- username (unique)
- name
- email (unique)
- password
- created_at
- updated_at
```

### News Table
```sql
- id (primary)
- title
- content
- summary
- image
- category
- author
- views
- published_at
- created_at
- updated_at
```

## 🐛 Troubleshooting

### Common Issues

**Flutter: Packages not found**
```bash
flutter clean
flutter pub get
flutter run
```

**Laravel: Database connection failed**
- Check MySQL is running
- Verify `.env` database credentials
- Ensure database exists

**API: CORS errors**
- Check `config/cors.php` in Laravel
- Add frontend URL to allowed origins

**Port already in use**
```bash
# Kill process on port 8000
lsof -ti:8000 | xargs kill -9

# Or use different port
php artisan serve --port=8001
```

## 📚 Documentation

- [Frontend Documentation](frontend/README.md)
- [Backend Documentation](backend/README.md)
- [API Routes](backend/routes/api.php)
- [Project Design](https://www.figma.com/design/cFuOAAOfNC9ozl5szzs7Ia/APPS-BERITA)

## 👥 Team

- **Developer**: Krisna
- **Project Type**: Full-stack Mobile App

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🤝 Contributing

1. Create your feature branch (`git checkout -b feature/AmazingFeature`)
2. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
3. Push to the branch (`git push origin feature/AmazingFeature`)
4. Open a Pull Request

## 📞 Support

For questions or support, please create an issue in the repository or contact the development team.

## 🔗 Useful Links

- [Flutter Documentation](https://flutter.dev/docs)
- [Laravel Documentation](https://laravel.com/docs)
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [REST API Best Practices](https://restfulapi.net/)

---

**Last Updated**: January 5, 2026

**Status**: Phase 1 - UI Slicing Complete ✅
