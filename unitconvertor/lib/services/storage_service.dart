import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/conversion_history_item.dart';
import '../models/favorite_pair.dart';

class StorageService {
  static const _favoritesKey = 'mc_favorites_v1';
  static const _historyKey = 'mc_history_v1';
  static const _darkModeKey = 'mc_dark_mode_v1';

  Future<List<FavoritePair>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final serializedFavorites = prefs.getString(_favoritesKey);
    if (serializedFavorites == null || serializedFavorites.isEmpty) return [];

    try {
      final decodedFavorites = jsonDecode(serializedFavorites) as List<dynamic>;
      return decodedFavorites
          .map((entry) => FavoritePair.fromJson(entry as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveFavorites(List<FavoritePair> favorites) async {
    final prefs = await SharedPreferences.getInstance();
    final serializedFavorites =
        jsonEncode(favorites.map((favorite) => favorite.toJson()).toList());
    await prefs.setString(_favoritesKey, serializedFavorites);
  }

  Future<List<ConversionHistoryItem>> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final serializedHistory = prefs.getString(_historyKey);
    if (serializedHistory == null || serializedHistory.isEmpty) return [];

    try {
      final decodedHistory = jsonDecode(serializedHistory) as List<dynamic>;
      return decodedHistory
          .map((entry) =>
              ConversionHistoryItem.fromJson(entry as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveHistory(List<ConversionHistoryItem> history) async {
    final prefs = await SharedPreferences.getInstance();
    final serializedHistory =
        jsonEncode(history.map((historyItem) => historyItem.toJson()).toList());
    await prefs.setString(_historyKey, serializedHistory);
  }

  Future<bool?> loadDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_darkModeKey);
  }

  Future<void> saveDarkMode(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, isDark);
  }
}
