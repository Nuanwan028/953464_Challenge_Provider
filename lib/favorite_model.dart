import 'package:flutter/material.dart';

class FavoriteModel extends ChangeNotifier {
  final List<int> _favorites = [];

  void toggleFavorite(int index) {
    if (_favorites.contains(index)) {
      _favorites.remove(index);
      notifyListeners();
    } else {
      _favorites.add(index);
      notifyListeners();
    }
  }

  bool isFavorite(int index) {
    return _favorites.contains(index);
  }
}
