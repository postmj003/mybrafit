import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteState extends ChangeNotifier {
  List<String> _favoriteIds = [];
  SharedPreferences? _prefs;

  List<String> get favoriteIds => _favoriteIds;

  FavoriteState() {
    _initPrefs();
  }

  Future<void> _initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
    _favoriteIds = _prefs?.getStringList('favorites') ?? [];
    notifyListeners();
  }

  bool isFavorite(String productId) {
    return _favoriteIds.contains(productId);
  }

  void toggleFavorite(String productId) {
    if (_favoriteIds.contains(productId)) {
      _favoriteIds.remove(productId);
    } else {
      _favoriteIds.add(productId);
    }
    _prefs?.setStringList('favorites', _favoriteIds);
    notifyListeners();
  }
}
