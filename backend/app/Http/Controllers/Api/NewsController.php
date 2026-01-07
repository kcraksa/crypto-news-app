<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

class NewsController extends Controller
{
    public function index(Request $request)
    {
        $page = $request->get('page', 1);
        $perPage = $request->get('per_page', 10);
        $category = $request->get('category');

        $query = \App\Models\News::query();

        if ($category) {
            $query->where('category', $category);
        }

        $news = $query->orderBy('published_at', 'desc')
            ->paginate($perPage, ['*'], 'page', $page);

        return response()->json([
            'data' => $news->items(),
            'pagination' => [
                'current_page' => $news->currentPage(),
                'per_page' => $news->perPage(),
                'total' => $news->total(),
                'last_page' => $news->lastPage(),
            ],
        ]);
    }

    public function show($id)
    {
        $news = \App\Models\News::findOrFail($id);
        $news->increment('views');

        return response()->json([
            'data' => $news,
        ]);
    }

    public function search(Request $request)
    {
        $query = $request->get('q');

        if (!$query) {
            return response()->json([
                'message' => 'Search query is required',
            ], 400);
        }

        $news = \App\Models\News::where('title', 'like', "%{$query}%")
            ->orWhere('summary', 'like', "%{$query}%")
            ->orderBy('published_at', 'desc')
            ->paginate(10);

        return response()->json([
            'data' => $news->items(),
            'pagination' => [
                'current_page' => $news->currentPage(),
                'per_page' => $news->perPage(),
                'total' => $news->total(),
                'last_page' => $news->lastPage(),
            ],
        ]);
    }

    public function getImage(Request $request)
    {
        $imagePath = $request->get('path');
        
        if (!$imagePath) {
            return response()->json(['error' => 'Image path not provided'], 400);
        }

        // Remove leading slash and add public path
        $imagePath = ltrim($imagePath, '/');
        $fullPath = public_path($imagePath);

        // Security: prevent directory traversal
        if (!str_contains($fullPath, 'assets') || !file_exists($fullPath)) {
            return response()->json(['error' => 'Image not found'], 404);
        }

        return response()->file($fullPath);
    }
}

