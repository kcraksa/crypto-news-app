<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\NewsController;
use App\Http\Controllers\Api\UserController;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
*/

// Public Routes
Route::prefix('auth')->group(function () {
    Route::post('/register', [AuthController::class, 'register']);
    Route::post('/login', [AuthController::class, 'login']);
});

// News Routes (Public)
Route::prefix('news')->group(function () {
    Route::get('/', [NewsController::class, 'index']);
    Route::get('/search', [NewsController::class, 'search']);
    Route::get('/image', [NewsController::class, 'getImage']);
    Route::get('/{id}', [NewsController::class, 'show']);
});

// Protected Routes
Route::middleware('auth:sanctum')->group(function () {
    Route::prefix('auth')->group(function () {
        Route::get('/profile', [AuthController::class, 'profile']);
        Route::post('/logout', [AuthController::class, 'logout']);
    });

    // User News Routes
    Route::prefix('user')->group(function () {
        Route::get('/saved-news', [UserController::class, 'getSavedNews']);
        Route::post('/saved-news/{newsId}', [UserController::class, 'saveNews']);
        Route::delete('/saved-news/{newsId}', [UserController::class, 'unsaveNews']);
        Route::get('/reading-history', function () {
            return response()->json(['message' => 'Get reading history']);
        });
    });
});

