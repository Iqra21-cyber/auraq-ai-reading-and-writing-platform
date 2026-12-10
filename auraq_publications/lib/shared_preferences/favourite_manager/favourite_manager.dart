import 'package:shared_preferences/shared_preferences.dart';

class FavoritesManager {
  static const String _favoritesKey = 'favorites';

  Future<Set<String>> getFavoriteIds() async {
    final prefs = await SharedPreferences.getInstance();
    return Set.from(prefs.getStringList(_favoritesKey) ?? []);
  }

  Future<void> addFavorite(String bookId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavoriteIds();
    favorites.add(bookId);
    await prefs.setStringList(_favoritesKey, favorites.toList());
  }

  Future<void> removeFavorite(String bookId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavoriteIds();
    favorites.remove(bookId);
    await prefs.setStringList(_favoritesKey, favorites.toList());
  }


}