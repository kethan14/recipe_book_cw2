import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/recipe.dart';
import '../state/recipe_provider.dart';

class DetailsScreen extends StatelessWidget {
  final Recipe recipe;

  const DetailsScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeProvider>();
    final fav = provider.isFavorite(recipe.id);

    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.title),
        actions: [
          IconButton(
            tooltip: fav ? 'Unfavorite' : 'Mark Favorite',
            icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
            onPressed: () =>
                context.read<RecipeProvider>().toggleFavorite(recipe.id),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            recipe.description,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Text('Ingredients', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          ...recipe.ingredients.map(
            (i) => ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.check_circle_outline),
              title: Text(i),
            ),
          ),
          const SizedBox(height: 16),
          Text('Instructions', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          ...recipe.instructions.asMap().entries.map(
            (e) => ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(radius: 12, child: Text('${e.key + 1}')),
              title: Text(e.value),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () =>
                context.read<RecipeProvider>().toggleFavorite(recipe.id),
            icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
            label: Text(fav ? 'Remove from Favorites' : 'Add to Favorites'),
          ),
        ],
      ),
    );
  }
}
