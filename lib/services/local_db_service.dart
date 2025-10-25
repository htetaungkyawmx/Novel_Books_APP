import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/story.dart';

class LocalDbService {
  static const String _storiesKey = 'user_stories';

  static Future<List<Story>> loadStories() async {
    final prefs = await SharedPreferences.getInstance();
    final userStoriesJson = prefs.getString(_storiesKey);

    // Load user-added stories from SharedPreferences
    final List<Story> userStories = [];
    if (userStoriesJson != null) {
      final List<dynamic> userStoriesList = json.decode(userStoriesJson);
      userStories.addAll(
        userStoriesList.map((storyJson) => Story.fromJson(storyJson)),
      );
    }

    // Load default stories from JSON asset
    final defaultStories = await _loadDefaultStories();

    // Combine both lists, user stories first
    return [...userStories, ...defaultStories];
  }

  static Future<List<Story>> _loadDefaultStories() async {
    try {
      final String jsonString =
      await rootBundle.loadString('data/stories.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((json) => Story.fromJson(json)).toList();
    } catch (e) {
      print('Error loading default stories: $e');
      return [];
    }
  }

  static Future<void> saveStories(List<Story> stories) async {
    final prefs = await SharedPreferences.getInstance();

    // Filter out default stories (those without user modifications)
    final userStories = stories.where((story) =>
    !story.id.startsWith('default_')).toList();

    final String storiesJson = json.encode(
      userStories.map((story) => story.toJson()).toList(),
    );

    await prefs.setString(_storiesKey, storiesJson);
  }
}