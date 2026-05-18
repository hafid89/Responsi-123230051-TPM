import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/meal.dart';
import '../models/meal_detail.dart';

class ApiService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // Fetch meals by category
  static Future<List<Meal>> getMealsByCategory(String category) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/filter.php?c=$category'),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final List<dynamic> mealsList = json['meals'] ?? [];
        // Convert to Meal and enrich with area from detail endpoint
        final List<Meal> meals = [];
        for (final m in mealsList) {
          final Meal basic = Meal.fromJson(m);
          try {
            final detail = await getMealDetail(basic.idMeal);
            meals.add(
              Meal(
                idMeal: basic.idMeal,
                strMeal: basic.strMeal,
                strMealThumb: basic.strMealThumb,
                strArea: detail.strArea,
              ),
            );
          } catch (_) {
            meals.add(basic);
          }
        }
        return meals;
      } else {
        throw Exception('Failed to load meals');
      }
    } catch (e) {
      rethrow;
    }
  }

  // Fetch meal details by ID
  static Future<MealDetail> getMealDetail(String mealId) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/lookup.php?i=$mealId'),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final List<dynamic> mealsList = json['meals'] ?? [];
        if (mealsList.isNotEmpty) {
          return MealDetail.fromJson(mealsList.first);
        } else {
          throw Exception('Meal not found');
        }
      } else {
        throw Exception('Failed to load meal detail');
      }
    } catch (e) {
      rethrow;
    }
  }
}
