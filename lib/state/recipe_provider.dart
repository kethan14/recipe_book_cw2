import 'package:flutter/foundation.dart';
import '../models/recipe.dart';
import '../data/recipes.dart';

class RecipeProvider extends ChangeNotifier {
  final List<Recipe> _all = recipesData;
  final Set<String> _favoriteIds = <String>{};

  List<Recipe> get allRecipes => List.unmodifiable(_all);
  List<Recipe> get favoriteRecipes =>
      _all.where((r) => _favoriteIds.contains(r.id)).toList(growable: false);

  bool isFavorite(String id) => _favoriteIds.contains(id);

  void toggleFavorite(String id) {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    notifyListeners();
  }
}
