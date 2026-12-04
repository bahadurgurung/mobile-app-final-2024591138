import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoritesStorage {
  static const String storageKey = 'mealmate_favorites';
  final SharedPreferencesAsync preferences = SharedPreferencesAsync();

  Future<List<Meal>> readFavorites() async {
    final saved = await preferences.getStringList(storageKey) ?? [];
    final List<Meal> meals = [];

    for (final text in saved) {
      meals.add(Meal.fromJson(jsonDecode(text)));
    }

    return meals;
  }

  Future<bool> isFavorite(String id) async {
    final meals = await readFavorites();

    for (final meal in meals) {
      if (meal.id == id) {
        return true;
      }
    }

    return false;
  }

  Future<void> setFavorite(Meal meal, bool shouldSave) async {
    final meals = await readFavorites();
    meals.removeWhere((item) => item.id == meal.id);

    if (shouldSave) {
      meals.add(meal);
    }

    final List<String> saved = [];
    for (final item in meals) {
      saved.add(jsonEncode(item.toJson()));
    }

    await preferences.setStringList(storageKey, saved);
  }
}
