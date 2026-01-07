import 'package:flutter/material.dart';
import '../data/recipes.dart';
import 'recipe_detail_screen.dart';

class RecipeListScreen extends StatefulWidget {
  final String category;
  const RecipeListScreen({super.key, required this.category});

  @override
  State<RecipeListScreen> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {
  String searchText = '';
  List<String> favoriteRecipes = [];

  @override
  Widget build(BuildContext context) {
    final filteredRecipes = recipes
        .where((r) => r['category'] == widget.category)
        .where((r) => r['name'].toString().toLowerCase().contains(searchText.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text('${widget.category} Recipes')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Search Recipe',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (text) {
                setState(() {
                  searchText = text;
                });
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredRecipes.length,
              itemBuilder: (context, index) {
                final recipe = filteredRecipes[index];
                final isFavorite = favoriteRecipes.contains(recipe['name']);
                return ListTile(
                  leading: Text(recipe['emoji'], style: const TextStyle(fontSize: 35)),
                  title: Text(recipe['name']),
                  trailing: IconButton(
                    icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        if (isFavorite) {
                          favoriteRecipes.remove(recipe['name']);
                        } else {
                          favoriteRecipes.add(recipe['name']);
                        }
                      });
                    },
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => RecipeDetailScreen(recipeData: recipe),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}