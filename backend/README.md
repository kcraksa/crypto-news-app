# Crypto Fire News App - Backend API

A Laravel REST API backend for the Crypto Fire News mobile application. Provides authentication, news management, and user features.

## Requirements

- PHP 8.2+
- Composer
- MySQL 8.0+
- Laravel 12

## Installation

1. **Navigate to backend directory**
   ```bash
   cd backend
   ```

2. **Install dependencies**
   ```bash
   composer install
   ```

3. **Setup environment file**
   ```bash
   cp .env.example .env
   ```

4. **Generate app key**
   ```bash
   php artisan key:generate
   ```

5. **Configure database** (Update .env with your MySQL credentials)
   ```
   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=crypto_fire_news
   DB_USERNAME=root
   DB_PASSWORD=
   ```

6. **Run migrations**
   ```bash
   php artisan migrate
   ```

7. **Seed sample data**
   ```bash
   php artisan db:seed
   ```

## Running the Server

Start the development server:
```bash
php artisan serve
```

The API will be available at `http://localhost:8000/api`

## API Endpoints

### Authentication (Public)
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login

### News (Public)
- `GET /api/news` - Get all news with pagination
- `GET /api/news/{id}` - Get news detail
- `GET /api/news/search?q=query` - Search news

### Protected Routes (Requires Authentication)

#### Authentication
- `GET /api/auth/profile` - Get current user profile
- `POST /api/auth/logout` - User logout

#### User Features
- `GET /api/user/saved-news` - Get saved news
- `POST /api/user/saved-news/{newsId}` - Save news
- `DELETE /api/user/saved-news/{newsId}` - Unsave news
- `GET /api/user/reading-history` - Get reading history

## Database Schema

### Users Table
- id
- username (unique)
- name
- email (unique)
- password
- created_at
- updated_at

### News Table
- id
- title
- content
- summary
- image (optional)
- category
- author
- views
- published_at
- created_at
- updated_at

### Personal Access Tokens Table
- id
- tokenable_id
- tokenable_type
- name
- token (hashed)
- abilities
- last_used_at
- created_at
- updated_at

## Authentication

The API uses Laravel Sanctum for token-based authentication. After login, users receive an access token that should be included in subsequent requests:

```
Authorization: Bearer {token}
```

## CORS Configuration

Update `config/cors.php` if you need to allow requests from specific origins for your Flutter app.

## Development

### Create new migration
```bash
php artisan make:migration migration_name
```

### Create new model
```bash
php artisan make:model ModelName -m
```

### Create new controller
```bash
php artisan make:controller Api/ControllerName
```

### Run tests
```bash
php artisan test
```

## Project Structure

```
backend/
├── app/
│   ├── Http/
│   │   ├── Controllers/
│   │   │   └── Api/
│   │   │       ├── AuthController.php
│   │   │       └── NewsController.php
│   │   └── Middleware/
│   ├── Models/
│   │   ├── User.php
│   │   └── News.php
│   └── Providers/
├── database/
│   ├── migrations/
│   └── seeders/
├── routes/
│   └── api.php
├── .env
├── .env.example
├── composer.json
└── artisan
```

## Notes

- All timestamps are returned in ISO 8601 format
- Pagination defaults to 10 items per page
- News views are automatically incremented when accessed

## Support

For issues or questions, please create an issue in the project repository.

Laravel is a web application framework with expressive, elegant syntax. We believe development must be an enjoyable and creative experience to be truly fulfilling. Laravel takes the pain out of development by easing common tasks used in many web projects, such as:

- [Simple, fast routing engine](https://laravel.com/docs/routing).
- [Powerful dependency injection container](https://laravel.com/docs/container).
- Multiple back-ends for [session](https://laravel.com/docs/session) and [cache](https://laravel.com/docs/cache) storage.
- Expressive, intuitive [database ORM](https://laravel.com/docs/eloquent).
- Database agnostic [schema migrations](https://laravel.com/docs/migrations).
- [Robust background job processing](https://laravel.com/docs/queues).
- [Real-time event broadcasting](https://laravel.com/docs/broadcasting).

Laravel is accessible, powerful, and provides tools required for large, robust applications.

## Learning Laravel

Laravel has the most extensive and thorough [documentation](https://laravel.com/docs) and video tutorial library of all modern web application frameworks, making it a breeze to get started with the framework. You can also check out [Laravel Learn](https://laravel.com/learn), where you will be guided through building a modern Laravel application.

If you don't feel like reading, [Laracasts](https://laracasts.com) can help. Laracasts contains thousands of video tutorials on a range of topics including Laravel, modern PHP, unit testing, and JavaScript. Boost your skills by digging into our comprehensive video library.

## Laravel Sponsors

We would like to extend our thanks to the following sponsors for funding Laravel development. If you are interested in becoming a sponsor, please visit the [Laravel Partners program](https://partners.laravel.com).

### Premium Partners

- **[Vehikl](https://vehikl.com)**
- **[Tighten Co.](https://tighten.co)**
- **[Kirschbaum Development Group](https://kirschbaumdevelopment.com)**
- **[64 Robots](https://64robots.com)**
- **[Curotec](https://www.curotec.com/services/technologies/laravel)**
- **[DevSquad](https://devsquad.com/hire-laravel-developers)**
- **[Redberry](https://redberry.international/laravel-development)**
- **[Active Logic](https://activelogic.com)**

## Contributing

Thank you for considering contributing to the Laravel framework! The contribution guide can be found in the [Laravel documentation](https://laravel.com/docs/contributions).

## Code of Conduct

In order to ensure that the Laravel community is welcoming to all, please review and abide by the [Code of Conduct](https://laravel.com/docs/contributions#code-of-conduct).

## Security Vulnerabilities

If you discover a security vulnerability within Laravel, please send an e-mail to Taylor Otwell via [taylor@laravel.com](mailto:taylor@laravel.com). All security vulnerabilities will be promptly addressed.

## License

The Laravel framework is open-sourced software licensed under the [MIT license](https://opensource.org/licenses/MIT).
