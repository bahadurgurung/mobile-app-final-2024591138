import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';

class MealCard extends StatelessWidget {
  const MealCard({super.key, required this.meal, this.onTap});

  final Meal meal;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.network(
          meal.image,
          width: 56,
          height: 56,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Icon(Icons.broken_image, size: 32);
          },
        ),
        title: Text(meal.name),
        onTap: onTap,
      ),
    );
  }
}
