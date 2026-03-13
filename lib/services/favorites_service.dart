import '../models/property_model.dart';

class FavoritesService {
  // Singleton
  static final FavoritesService _instance = FavoritesService._internal();
  factory FavoritesService() => _instance;
  FavoritesService._internal();

  final List<Property> _favorites = [];

  List<Property> get favorites => List.unmodifiable(_favorites);
  int get count => _favorites.length;

  bool isFavorite(String id) {
    return _favorites.any((p) => p.id == id);
  }

  void toggle(Property property) {
    if (isFavorite(property.id)) {
      _favorites.removeWhere((p) => p.id == property.id);
    } else {
      _favorites.insert(0, property);
    }
  }

  void remove(String id) {
    _favorites.removeWhere((p) => p.id == id);
  }
}
