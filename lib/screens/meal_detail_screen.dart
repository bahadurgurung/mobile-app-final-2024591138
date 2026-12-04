import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';

class MealDetailScreen extends StatefulWidget {
  const MealDetailScreen({super.key, required this.mealId});

  final String mealId;

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  Meal? meal;
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    loadMeal();
  }

  Future<void> loadMeal() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final result = await MealApi().fetchMealDetails(widget.mealId);
      if (!mounted) return;

      setState(() {
        meal = result;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Could not load the recipe. Please try again.';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recipe')),
      body: buildBody(),
    );
  }

  Widget buildBody() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (errorMessage.isNotEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(errorMessage, textAlign: TextAlign.center),
              ElevatedButton(
                onPressed: loadMeal,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final recipe = meal;
    if (recipe == null) {
      return const Center(child: Text('Recipe not found.'));
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Image.network(
          recipe.image,
          width: double.infinity,
          height: 240,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return const SizedBox(
              height: 240,
              child: Center(child: Icon(Icons.broken_image, size: 48)),
            );
          },
        ),
        const SizedBox(height: 12),
        Text(
          recipe.name,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          'Category: ${recipe.category.isEmpty ? 'Not provided' : recipe.category}',
        ),
        Text('Area / country: ${recipe.area.isEmpty ? 'Not provided' : recipe.area}'),
        const SizedBox(height: 20),
        const Text(
          'Ingredients',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        if (recipe.ingredients.isEmpty)
          const Text('Ingredients are not available.'),
        for (final ingredient in recipe.ingredients) Text('• $ingredient'),
        const SizedBox(height: 20),
        const Text(
          'Cooking instructions',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          recipe.instructions.isEmpty
              ? 'Instructions are not available.'
              : recipe.instructions,
          style: const TextStyle(fontSize: 16, height: 1.5),
        ),
      ],
    );
  }
}
