import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:final_project/models/meal.dart';

void main() {
  test('Ingredients keep measures, skip blanks, and include slot 20', () {
    final meal = Meal.fromJson({
      'idMeal': '100',
      'strMeal': 'Test recipe',
      'strMealThumb': 'https://example.com/recipe.jpg',
      'strIngredient1': ' Rice ',
      'strMeasure1': ' 2 cups ',
      'strIngredient2': '   ',
      'strMeasure2': '1 tbsp',
      'strIngredient3': 'Milk',
      'strMeasure3': null,
      'strIngredient20': 'Salt',
      'strMeasure20': '1 tsp',
    });

    expect(meal.ingredients, ['2 cups Rice', 'Milk', '1 tsp Salt']);
  });

  test('A saved meal summary can be read without full recipe fields', () {
    final meal = Meal.fromJson({
      'idMeal': '101',
      'strMeal': 'Soup',
      'strMealThumb': 'https://example.com/soup.jpg',
    });

    expect(meal.id, '101');
    expect(meal.name, 'Soup');
    expect(meal.ingredients, isEmpty);
    expect(meal.instructions, isEmpty);
    expect(meal.category, isEmpty);
  });

  test('Country is used when area is null or blank', () {
    for (final area in [null, '   ']) {
      final meal = Meal.fromJson({
        'strArea': area,
        'strCountry': ' Brazil ',
      });

      expect(meal.area, 'Brazil');
    }
  });

  test('An existing area is kept when country is also available', () {
    final meal = Meal.fromJson({
      'strArea': ' Japanese ',
      'strCountry': 'Japan',
    });

    expect(meal.area, 'Japanese');
  });

  test('Favorite summary survives JSON encoding and decoding', () {
    final original = Meal(
      id: '102',
      name: 'Rice "one" & vegetables',
      image: 'https://example.com/rice.jpg',
      instructions: 'Full instructions are fetched when opening the recipe.',
    );

    final saved = jsonEncode(original.toJson());
    final restored = Meal.fromJson(jsonDecode(saved));

    expect(restored.id, original.id);
    expect(restored.name, original.name);
    expect(restored.image, original.image);
  });
}
