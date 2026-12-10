import 'package:flutter/foundation.dart';

import '../favourite_manager/favourite_manager.dart';

class FavoritesProvider with ChangeNotifier {
  final FavoritesManager _manager = FavoritesManager();
  Set<String> _favoriteIds = {};

  FavoritesProvider() {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    _favoriteIds = await _manager.getFavoriteIds();
    notifyListeners();
  }

  bool isFavorite(String bookId) => _favoriteIds.contains(bookId);

  Future<void> toggleFavorite(String bookId) async {
    if (isFavorite(bookId)) {
      await _manager.removeFavorite(bookId);
    } else {
      await _manager.addFavorite(bookId);
    }
    await _loadFavorites();
  }
}