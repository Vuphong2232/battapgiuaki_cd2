import 'dart:typed_data';
import 'package:flutter/material.dart';

import '../models/news_model.dart';
import '../services/api_service.dart';

class NewsProvider extends ChangeNotifier {
  final List<NewsModel> _allNews = [];
  final List<NewsModel> _favoriteNews = [];

  bool _isLoading = false;
  String _errorMessage = '';
  String _searchQuery = '';

  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  List<NewsModel> get favoriteNews => List.unmodifiable(_favoriteNews);

  List<NewsModel> get filteredNews {
    if (_searchQuery.trim().isEmpty) {
      return List.unmodifiable(_allNews);
    }

    return _allNews.where((news) {
      return news.title.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  Future<void> fetchNews() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final newsList = await ApiService.fetchNews();
      _allNews
        ..clear()
        ..addAll(newsList);
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> refreshNews() async {
    await fetchNews();
  }

  void searchNews(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleFavorite(NewsModel news) {
    final isExists = _favoriteNews.any((item) => item.id == news.id);

    if (isExists) {
      _favoriteNews.removeWhere((item) => item.id == news.id);
    } else {
      _favoriteNews.add(news);
    }

    notifyListeners();
  }

  bool isFavorite(int newsId) {
    return _favoriteNews.any((item) => item.id == newsId);
  }

  void addNews({
    required String title,
    required String description,
    required String content,
    required String publishedAt,
    String imagePath = '',
    Uint8List? imageBytes,
  }) {
    final newNews = NewsModel(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title,
      description: description,
      content: content,
      imageUrl: imagePath,
      publishedAt: publishedAt,
      isLocal: true,
      imageBytes: imageBytes,
    );

    _allNews.insert(0, newNews);
    notifyListeners();
  }
}