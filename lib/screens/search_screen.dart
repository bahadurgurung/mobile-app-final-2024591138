import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController = TextEditingController();
  List<Meal> meals = [];
  bool isLoading = false;
  bool hasSearched = false;
  String errorMessage = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> searchMeals() async {
    if (isLoading) return;

    final query = searchController.text.trim();
    if (query.isEmpty) {
      setState(() {
        meals = [];
        hasSearched = false;
        errorMessage = '';
      });
      return;
    }

    setState(() {
      isLoading = true;
      hasSearched = true;
      errorMessage = '';
      meals = [];
    });

    try {
      final result = await MealApi().searchMeals(query);
      if (!mounted) return;

      setState(() {
        meals = result;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Could not search meals. Check your internet.';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: searchController,
                  enabled: !isLoading,
                  textInputAction: TextInputAction.search,
                  decoration: const InputDecoration(
                    labelText: 'Meal name',
                    hintText: 'Try chicken',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (value) {
                    searchMeals();
                  },
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: isLoading ? null : searchMeals,
                child: const Text('Search'),
              ),
            ],
          ),
        ),
        Expanded(child: buildResults()),
      ],
    );
  }

  Widget buildResults() {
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
                onPressed: searchMeals,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (!hasSearched) {
      return const Center(child: Text('Type a meal name to search.'));
    }

    if (meals.isEmpty) {
      return const Center(child: Text('No meals found. Try another name.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: meals.length,
      itemBuilder: (context, index) {
        final meal = meals[index];

        return MealCard(
          meal: meal,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MealDetailScreen(mealId: meal.id),
              ),
            );
          },
        );
      },
    );
  }
}
