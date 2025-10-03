import 'package:flutter/material.dart';

void main() {
  runApp(const RecipeApp());
}

// ---------------- Recipe Model ----------------
class Recipe {
  final String title;
  final String ingredients;
  final String instructions;
  bool isFavorite;

  Recipe({
    required this.title,
    required this.ingredients,
    required this.instructions,
    this.isFavorite = false,
  });
}

// ---------------- Main App ----------------
class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Recipe> sampleRecipes = [
      Recipe(
        title: "🍝 Spaghetti Bolognese",
        ingredients: "Pasta, minced meat, tomato sauce, garlic, onion",
        instructions: "1. Cook pasta\n2. Prepare sauce\n3. Mix and serve",
      ),
      Recipe(
        title: "🍛 Chicken Curry",
        ingredients: "Chicken, curry powder, coconut milk, spices",
        instructions:
            "1. Fry chicken\n2. Add spices & curry\n3. Add coconut milk",
      ),
      Recipe(
        title: "🥞 Pancakes",
        ingredients: "Flour, eggs, milk, sugar, butter",
        instructions: "1. Mix ingredients\n2. Fry batter\n3. Serve with syrup",
      ),
      Recipe(
        title: "🥦 Vegetable Stir Fry",
        ingredients: "Broccoli, bell peppers, soy sauce, garlic, sesame oil",
        instructions:
            "1. Chop vegetables\n2. Stir fry in oil\n3. Add soy sauce",
      ),
      Recipe(
        title: "🌮 Beef Tacos",
        ingredients: "Taco shells, minced beef, lettuce, cheese, salsa",
        instructions: "1. Cook beef\n2. Fill taco shells\n3. Add toppings",
      ),
      Recipe(
        title: "🥗 Caesar Salad",
        ingredients: "Lettuce, croutons, parmesan, Caesar dressing",
        instructions:
            "1. Toss lettuce\n2. Add croutons & cheese\n3. Mix with dressing",
      ),
      Recipe(
        title: "🧀 Grilled Cheese Sandwich",
        ingredients: "Bread, butter, cheddar cheese",
        instructions:
            "1. Butter bread\n2. Place cheese between slices\n3. Grill until golden",
      ),
      Recipe(
        title: "🍅 Tomato Soup",
        ingredients: "Tomatoes, onion, garlic, cream, spices",
        instructions:
            "1. Cook tomatoes with spices\n2. Blend smooth\n3. Add cream",
      ),
      Recipe(
        title: "🍫 Chocolate Cake",
        ingredients: "Flour, cocoa powder, eggs, sugar, butter, baking powder",
        instructions:
            "1. Mix ingredients\n2. Bake in oven\n3. Frost with chocolate",
      ),
      Recipe(
        title: "🥚 Omelette",
        ingredients: "Eggs, onions, tomatoes, green chilies, oil",
        instructions:
            "1. Beat eggs with veggies\n2. Pour into pan\n3. Cook both sides",
      ),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe Book',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: HomeScreen(recipes: sampleRecipes),
    );
  }
}

// ---------------- Home Screen ----------------
class HomeScreen extends StatefulWidget {
  final List<Recipe> recipes;
  const HomeScreen({super.key, required this.recipes});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _goToFavorites() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FavoritesScreen(
          recipes: widget.recipes.where((r) => r.isFavorite).toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🍴 My Recipe Book"),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.redAccent),
            tooltip: "View Favorites ❤️",
            onPressed: _goToFavorites,
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: widget.recipes.length,
        itemBuilder: (context, index) {
          final recipe = widget.recipes[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                recipe.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                recipe.ingredients,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Icon(
                recipe.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: recipe.isFavorite ? Colors.red : Colors.grey,
              ),
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailsScreen(recipe: recipe),
                  ),
                );
                setState(() {}); // refresh favorites
              },
            ),
          );
        },
      ),
    );
  }
}

// ---------------- Details Screen ----------------
class DetailsScreen extends StatefulWidget {
  final Recipe recipe;
  const DetailsScreen({super.key, required this.recipe});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  void _toggleFavorite() {
    setState(() {
      widget.recipe.isFavorite = !widget.recipe.isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.recipe.title)),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "🛒 Ingredients",
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              widget.recipe.ingredients,
              style: const TextStyle(fontSize: 16),
            ),
            const Divider(height: 32, thickness: 1),

            Text(
              "👨‍🍳 Instructions",
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              widget.recipe.instructions,
              style: const TextStyle(fontSize: 16),
            ),

            const Spacer(),
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.recipe.isFavorite
                      ? Colors.redAccent
                      : Colors.deepPurple,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _toggleFavorite,
                icon: Icon(
                  widget.recipe.isFavorite
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: Colors.white,
                ),
                label: Text(
                  widget.recipe.isFavorite
                      ? "Unfavorite 💔"
                      : "Add to Favorites ❤️",
                  style: const TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- Favorites Screen ----------------
class FavoritesScreen extends StatelessWidget {
  final List<Recipe> recipes;
  const FavoritesScreen({super.key, required this.recipes});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("❤️ My Favorite Recipes")),
      body: recipes.isEmpty
          ? const Center(
              child: Text(
                "No favorites yet 😢\nTap the ❤️ button on a recipe!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: recipes.length,
              itemBuilder: (context, index) {
                final recipe = recipes[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    title: Text(
                      recipe.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailsScreen(recipe: recipe),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
