import 'package:flutter/material.dart';

class RecipeDetailScreen extends StatelessWidget {
  final Map<String, dynamic> recipeData;
  const RecipeDetailScreen({super.key, required this.recipeData});

  @override
  Widget build(BuildContext context) {
    final name = recipeData['name'];
    final emoji = recipeData['emoji'];
    final ingredients = recipeData['ingredients'] as List<dynamic>;
    final steps = recipeData['steps'] as List<dynamic>;

    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Text(emoji, style: const TextStyle(fontSize: 100))),
            const SizedBox(height: 16),
            const Text('Ingredients:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(ingredients.map((e) => '• $e').join('\n'), style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            const Text('Cooking Steps:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(steps.asMap().entries.map((e) => '${e.key + 1}. ${e.value}').join('\n'), style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}