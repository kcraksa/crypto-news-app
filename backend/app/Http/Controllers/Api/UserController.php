<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\SavedNews;
use App\Models\News;
use Illuminate\Http\Request;

class UserController extends Controller
{
    /**
     * Get user's saved news
     */
    public function getSavedNews(Request $request)
    {
        $user = $request->user();
        
        $savedNews = SavedNews::where('user_id', $user->id)
            ->with('news')
            ->latest()
            ->get()
            ->map(function($saved) {
                return $saved->news;
            })
            ->filter()
            ->values();

        return response()->json([
            'data' => $savedNews,
        ]);
    }

    /**
     * Save a news article
     */
    public function saveNews(Request $request, $newsId)
    {
        $user = $request->user();
        
        // Check if news exists
        $news = News::findOrFail($newsId);
        
        // Check if already saved
        $existing = SavedNews::where('user_id', $user->id)
            ->where('news_id', $newsId)
            ->first();
        
        if ($existing) {
            return response()->json([
                'message' => 'News already saved',
            ], 200);
        }
        
        // Save the news
        SavedNews::create([
            'user_id' => $user->id,
            'news_id' => $newsId,
        ]);
        
        return response()->json([
            'message' => 'News saved successfully',
        ], 201);
    }

    /**
     * Unsave a news article
     */
    public function unsaveNews(Request $request, $newsId)
    {
        $user = $request->user();
        
        // Check if news exists
        News::findOrFail($newsId);
        
        // Remove the saved news
        SavedNews::where('user_id', $user->id)
            ->where('news_id', $newsId)
            ->delete();
        
        return response()->json([
            'message' => 'News unsaved successfully',
        ], 200);
    }
}
