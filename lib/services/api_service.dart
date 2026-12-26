import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/categories.dart';
import '../models/meal_summary.dart';
import '../models/meal_details.dart';

class ApiService {
  static const String _host = 'www.themealdb.com';
  static const String _path = '/api/json/v1/1';

  Future<Map<String, dynamic>> _get(
    String endpoint, [
    Map<String, String>? params,
  ]) async {
    final uri = Uri.https(_host, '$_path/$endpoint', params);
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Грешка од серверот: ${response.statusCode}');
    }

    return jsonDecode(response.body);
  }

  Future<List<Categories>> fetchCategories() async {
    final data = await _get('categories.php');
    final List<dynamic> list = data['categories'];
    return list.map((item) => Categories.fromJson(item)).toList();
  }

  Future<List<MealSummary>> fetchMealsByCategory(String category) async {
    final data = await _get('filter.php', {'c': category});
    final List<dynamic>? meals = data['meals'];
    if (meals == null) return [];
    return meals.map((item) => MealSummary.fromJson(item)).toList();
  }

  Future<List<MealSummary>> searchMealsInCategory(
    String query,
    String category,
  ) async {
    final data = await _get('search.php', {'s': query});
    final List<dynamic>? meals = data['meals'];
    if (meals == null) return [];
    return meals
        .where((item) => item['strCategory'] == category)
        .map((item) => MealSummary.fromJson(item))
        .toList();
  }

  Future<MealDetails> fetchMealDetails(String mealId) async {
  final data = await _get('lookup.php', {'i': mealId});

  final List<dynamic>? meals = data['meals'];

  if (meals == null || meals.isEmpty) {
    throw Exception('Рецептот не е пронајден');
  }

  return MealDetails.fromJson(meals.first);
}

Future<MealDetails> fetchRandomMeal() async {
  final data = await _get('random.php');

  final List<dynamic>? meals = data['meals'];

  if (meals == null || meals.isEmpty) {
    throw Exception('Не може да се пронајде случаен рецепт');
  }

  return MealDetails.fromJson(meals.first);
}


}