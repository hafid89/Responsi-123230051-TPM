import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String _favoritesBox = 'favorites';

  // Initialize Hive
  static Future<void> initHive() async {
    await Hive.initFlutter();
    await Hive.openBox<String>(_favoritesBox);
  }

  // Add meal to favorites
  static Future<void> addFavorite(String mealId) async {
    final box = Hive.box<String>(_favoritesBox);
    if (!box.containsKey(mealId)) {
      await box.put(mealId, mealId);
    }
  }

  // Remove meal from favorites
  static Future<void> removeFavorite(String mealId) async {
    final box = Hive.box<String>(_favoritesBox);
    if (box.containsKey(mealId)) {
      await box.delete(mealId);
    }
  }

  // Check if meal is favorite
  static bool isFavorite(String mealId) {
    final box = Hive.box<String>(_favoritesBox);
    return box.containsKey(mealId);
  }

  // Get all favorites
  static List<String> getAllFavorites() {
    final box = Hive.box<String>(_favoritesBox);
    return box.values.toList();
  }

  // Clear all favorites
  static Future<void> clearAllFavorites() async {
    final box = Hive.box<String>(_favoritesBox);
    await box.clear();
  }
}
