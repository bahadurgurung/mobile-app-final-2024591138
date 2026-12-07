import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key, required this.isActive});

  final bool isActive;

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesStorage storage = FavoritesStorage();
  List<Meal> favorites = [];
  bool isLoading = false;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    if (widget.isActive) {
      loadFavorites();
    }
  }

  @override
  void didUpdateWidget(covariant FavoritesScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      loadFavorites();
    }
  }

  Future<void> loadFavorites() async {
    if (!mounted || isLoading) return;

    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final result = await storage.readFavorites();
      if (!mounted) return;

      setState(() {
        favorites = result;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Could not load saved favorites. Please try again.';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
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
                onPressed: loadFavorites,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (favorites.isEmpty) {
      return const Center(
        child: Text('No favorites yet. Open a recipe and tap its heart.'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final meal = favorites[index];

        return MealCard(
          meal: meal,
          onTap: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MealDetailScreen(mealId: meal.id),
              ),
            );
            if (!mounted) return;
            await loadFavorites();
          },
        );
      },
    );
  }
}
