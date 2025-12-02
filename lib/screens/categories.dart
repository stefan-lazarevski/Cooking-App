import 'package:flutter/material.dart';
import '../models/category.dart';
import '../services/api_service.dart';
import '../services/firebase_messaging_service.dart';
import '../widgets/category_card.dart';
import 'category_meals.dart';
import 'meal_details.dart';
import 'favorites_screen.dart';

class CategoriesScreen extends StatefulWidget {
  static const routeName = '/categories';

  @override
  _CategoriesScreenState createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  late Future<List<CategoryModel>> _future;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = ApiService.fetchCategories();
  }

  void _openRandom() async {
    final meal = await ApiService.fetchRandomMeal();
    if (meal != null) {
      Navigator.of(context).pushNamed(MealDetailsScreen.routeName, arguments: meal.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recipe Categories'),
        actions: [
          IconButton(
            icon: Icon(Icons.info),
            onPressed: () async {
              final token = await FirebaseMessagingService.getToken();
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: Text('FCM Token'),
                  content: SelectableText(
                    token ?? 'No token available',
                    style: TextStyle(fontSize: 12),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: Text('Close'),
                    ),
                  ],
                ),
              );
            },
            tooltip: 'Show FCM Token',
          ),
          IconButton(
            icon: Icon(Icons.favorite),
            onPressed: () {
              Navigator.of(context).pushNamed(FavoritesScreen.routeName);
            },
            tooltip: 'Favorites',
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: OutlinedButton.icon(
              onPressed: _openRandom,
              icon: Icon(Icons.shuffle, size: 18),
              label: Text('Random'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: BorderSide(color: Colors.white, width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Color(0xFF68C9B4).withOpacity(0.3), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFF2D9F8A).withOpacity(0.08),
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, color: Color(0xFF2D9F8A)),
                  hintText: 'Search categories',
                  hintStyle: TextStyle(color: Colors.grey.shade400),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                ),
                onChanged: (v) => setState(() => _query = v.trim().toLowerCase()),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<CategoryModel>>(
              future: _future,
              builder: (ctx, snap) {
                if (snap.connectionState != ConnectionState.done) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF2D9F8A),
                    ),
                  );
                }
                if (snap.hasError) {
                  return Center(child: Text('Error loading categories'));
                }
                final categories = snap.data ?? [];
                final filtered = _query.isEmpty
                    ? categories
                    : categories.where((c) => c.name.toLowerCase().contains(_query) || c.description.toLowerCase().contains(_query)).toList();
                return ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (ctx, i) {
                    final cat = filtered[i];
                    return CategoryCard(
                      category: cat,
                      onTap: () {
                        Navigator.of(context).pushNamed(
                          CategoryMealsScreen.routeName,
                          arguments: cat.name,
                        );
                      },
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