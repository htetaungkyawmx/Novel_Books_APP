import 'package:flutter/material.dart';
import '../models/story.dart';
import '../services/local_db_service.dart';

class StoryProvider with ChangeNotifier {
  List<Story> _stories = [];
  bool _isLoading = false;
  String _error = '';

  List<Story> get stories => _stories;
  bool get isLoading => _isLoading;
  String get error => _error;

  List<Story> get featuredStories =>
      _stories.where((story) => story.isFeatured).toList();

  List<Story> getStoriesByCategory(String category) {
    return _stories.where((story) => story.category == category).toList();
  }

  List<String> get categories {
    return _stories.map((story) => story.category).toSet().toList();
  }

  Future<void> loadStories() async {
    _isLoading = true;
    notifyListeners();

    try {
      _stories = await LocalDbService.loadStories();
      _error = '';
    } catch (e) {
      _error = 'Failed to load stories: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void addStory(Story story) {
    _stories.insert(0, story);
    LocalDbService.saveStories(_stories);
    notifyListeners();
  }

  void deleteStory(String id) {
    _stories.removeWhere((story) => story.id == id);
    LocalDbService.saveStories(_stories);
    notifyListeners();
  }

  Story? getStoryById(String id) {
    try {
      return _stories.firstWhere((story) => story.id == id);
    } catch (e) {
      return null;
    }
  }
}