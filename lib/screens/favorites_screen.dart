import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/recipe_provider.dart';
import '../screens/details_screen.dart';
import '../widgets/recipe_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeProvider>();
    final favorites = provider.favoriteRecipes;

    return Scaffold(
      appBar: AppBar(title: const Text('Favorite Recipes')),
      body: favorites.isEmpty
          ? const Center(
              child: Text(
                'No favorites yet.\nMark some from the details screen!',
                textAlign: TextAlign.center,
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final recipe = favorites[index];
                return RecipeCard(
                  recipe: recipe,
                  isFavorite: true,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailsScreen(recipe: recipe),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
