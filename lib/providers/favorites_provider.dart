import 'package:flutter/foundation.dart';

/// Garde en mémoire les identifiants des destinations marquées comme
/// favorites. Ne stocke que des identifiants — les objets [Destination]
/// complets restent la responsabilité du repository (séparation UI/données).
class FavoritesProvider extends ChangeNotifier {
  final Set<String> _favoriteIds = <String>{};

  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);

  int get count => _favoriteIds.length;

  bool isFavorite(String id) => _favoriteIds.contains(id);

  void toggleFavorite(String id) {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    notifyListeners();
  }

  void removeFavorite(String id) {
    if (_favoriteIds.remove(id)) {
      notifyListeners();
    }
  }
}
