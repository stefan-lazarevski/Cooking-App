import 'dart:convert';
import "package:http/http.dart" as http;
import '../models/category.dart';
import '../models/meal.dart';

class ApiService {
  static const String base = 'https://www.themealdb.com/api/json/v1/1';

  static Future<List<CategoryModel>> fetchCategories() async {
    final url = Uri.parse('$base/categories.php');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final List categories = data['categories'];
      return categories.map((c) => CategoryModel.fromJson(c)).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  static Future<List<Meal>> fetchMealsByCategory(String category) async {
    final url = Uri.parse('$base/filter.php?c=$category');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final List meals = data['meals'] ?? [];
      return meals.map((m) => Meal.fromJsonShort(m)).toList();
    } else {
      throw Exception('Failed to load meals for $category');
    }
  }

  static Future<List<Meal>> searchMeals(String query) async {
    final url = Uri.parse('$base/search.php?s=$query');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final List? meals = data['meals'];
      if (meals == null) return [];
      return meals.map((m) => Meal.fromJsonDetailed(m)).toList();
    } else {
      throw Exception('Search failed');
    }
  }

  static Future<Meal?> lookupMealById(String id) async {
    final url = Uri.parse('$base/lookup.php?i=$id');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final List? meals = data['meals'];
      if (meals == null || meals.isEmpty) return null;
      return Meal.fromJsonDetailed(meals[0]);
    } else {
      throw Exception('Failed to lookup meal $id');
    }
  }

  static Future<Meal?> fetchRandomMeal() async {
    final url = Uri.parse('$base/random.php');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final List? meals = data['meals'];
      if (meals == null || meals.isEmpty) return null;
      return Meal.fromJsonDetailed(meals[0]);
    } else {
      throw Exception('Failed to fetch random meal');
    }
  }
}
