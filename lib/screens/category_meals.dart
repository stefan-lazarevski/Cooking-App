import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/api_service.dart';
import '../widgets/meal_item.dart';
import 'meal_details.dart';

class CategoryMealsScreen extends StatefulWidget {
  static const routeName = '/category-meals';

  @override
  _CategoryMealsScreenState createState() => _CategoryMealsScreenState();
}

class _CategoryMealsScreenState extends State<CategoryMealsScreen> {
  late String category;
  late Future<List<Meal>> _futureMeals;
  String _query = '';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments;
    category = args as String;
    _futureMeals = ApiService.fetchMealsByCategory(category);
  }

  void _searchWithinCategory(String q) {
    setState(() {
      _query = q.trim();
      if (_query.isEmpty) {
        _futureMeals = ApiService.fetchMealsByCategory(category);
      } else {
        _futureMeals = ApiService.searchMeals(_query).then((list) {
          return list.where((m) => true
          ).toList();
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('$category meals'),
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
                  hintText: 'Search meals in this category',
                  hintStyle: TextStyle(color: Colors.grey.shade400),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                ),
                onChanged: _searchWithinCategory,
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Meal>>(
              future: _futureMeals,
              builder: (ctx, snap) {
                if (snap.connectionState != ConnectionState.done) {
                  return Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF2D9F8A),
                    ),
                  );
                }
                if (snap.hasError) return Center(child: Text('Failed to load meals'));
                final meals = snap.data ?? [];
                if (meals.isEmpty) return Center(child: Text('No meals found'));
                return GridView.builder(
                  padding: EdgeInsets.all(8),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    childAspectRatio: 3 / 4,
                  ),
                  itemCount: meals.length,
                  itemBuilder: (ctx, i) => MealGridItem(
                    meal: meals[i],
                    onTap: () {
                      Navigator.of(context).pushNamed(MealDetailsScreen.routeName, arguments: meals[i].id);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}