import '../models/recipe.dart';

const recipesData = <Recipe>[
  Recipe(
    id: 'r1',
    title: 'Classic Pancakes',
    description: 'Fluffy breakfast pancakes.',
    ingredients: [
      '1 cup all-purpose flour',
      '2 tbsp sugar',
      '2 tsp baking powder',
      '1/4 tsp salt',
      '1 cup milk',
      '1 egg',
      '2 tbsp melted butter',
    ],
    instructions: [
      'Whisk dry ingredients.',
      'Add milk, egg, butter; mix gently.',
      'Cook on greased pan until bubbles form; flip and finish.',
    ],
  ),
  Recipe(
    id: 'r2',
    title: 'Tomato Basil Pasta',
    description: 'Light, fresh, and quick.',
    ingredients: [
      '200g spaghetti',
      '2 tbsp olive oil',
      '2 cloves garlic, minced',
      '2 cups cherry tomatoes, halved',
      'Fresh basil, torn',
      'Salt & pepper',
    ],
    instructions: [
      'Boil pasta to al dente.',
      'Sauté garlic, add tomatoes; cook until soft.',
      'Toss pasta, basil, salt & pepper; serve warm.',
    ],
  ),
  Recipe(
    id: 'r3',
    title: 'Grilled Chicken Salad',
    description: 'Protein-packed salad bowl.',
    ingredients: [
      '1 chicken breast',
      'Mixed greens',
      'Cherry tomatoes',
      'Cucumber slices',
      'Olive oil & lemon juice',
      'Salt & pepper',
    ],
    instructions: [
      'Season and grill chicken; slice.',
      'Assemble greens & veggies.',
      'Dress with oil & lemon; top with chicken.',
    ],
  ),
];
