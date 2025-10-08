import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'state/recipe_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const RecipeApp());
}

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => RecipeProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Recipe Book',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: const Color(0xFF6D4C41),
          brightness: Brightness.light,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
