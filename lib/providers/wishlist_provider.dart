
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/food.dart';

class WishlistProvider extends ChangeNotifier {
  final Set<String> _wishlistFoods = {};

  static const String _storageKey = 'wishlist_foods';

  late final Future<void> _initialization;

  WishlistProvider() {
    _initialization = _loadWishlist();
  }

  Set<String> get wishlistFoods => _wishlistFoods;

  Future<void> _loadWishlist() async {
    final prefs = await SharedPreferences.getInstance();

    final savedWishlist = prefs.getStringList(_storageKey) ?? [];

    _wishlistFoods.addAll(savedWishlist);

    notifyListeners();
  }

  bool isInWishlist(Food food) {
    return _wishlistFoods.contains(food.name);
  }

  Future<void> toggleWishlist(Food food) async {
    await _initialization;

    if (_wishlistFoods.contains(food.name)) {
      _wishlistFoods.remove(food.name);
    } else {
      _wishlistFoods.add(food.name);
    }

    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(
      _storageKey,
      _wishlistFoods.toList(),
    );

    notifyListeners();
  }
}
