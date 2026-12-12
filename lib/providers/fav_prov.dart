
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/food.dart';

class FavoriteProvider extends ChangeNotifier {
  final Set<String> _favoriteFoods = {};

  static const String _storageKey = 'favorite_foods';

  late final Future<void> _initialization;

  FavoriteProvider() {
    _initialization = _loadFavorites();
  }

  Set<String> get favoriteFoods => _favoriteFoods;

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final savedFavorites = prefs.getStringList(_storageKey) ?? [];

    _favoriteFoods.addAll(savedFavorites);

    notifyListeners();
  }

  bool isFavorite(Food food) {
    return _favoriteFoods.contains(food.name);
  }

  Future<void> toggleFavorite(Food food) async {
    await _initialization;

    if (_favoriteFoods.contains(food.name)) {
      _favoriteFoods.remove(food.name);
    } else {
      _favoriteFoods.add(food.name);
    }

    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(
      _storageKey,
      _favoriteFoods.toList(),
    );

    notifyListeners();
  }
}
