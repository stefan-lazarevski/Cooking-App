import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/api_service.dart';
import '../services/favorites_service.dart';
import '../widgets/meal_item.dart';
import 'meal_details.dart';

class FavoritesScreen extends StatefulWidget {
  static const routeName = '/favorites';

  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Meal> _favoriteMeals = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    setState(() => _isLoading = true);

    final favoriteIds = await FavoritesService.getFavorites();
    final meals = <Meal>[];

    for (final id in favoriteIds) {
      try {
        final meal = await ApiService.lookupMealById(id);
        if (meal != null) {
          meals.add(meal);
        }
      } catch (e) {
        print('Error loading meal $id: $e');
      }
    }

    setState(() {
      _favoriteMeals = meals;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Favorite Recipes'),
      ),
      body: _isLoading
          ? Center(
        child: CircularProgressIndicator(
          color: Color(0xFF2D9F8A),
        ),
      )
          : _favoriteMeals.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border,
              size: 80,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'No favorite recipes yet',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Start adding recipes to your favorites!',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      )
          : GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 3 / 4,
        ),
        itemCount: _favoriteMeals.length,
        itemBuilder: (ctx, i) => MealGridItem(
          meal: _favoriteMeals[i],
          onTap: () async {
            await Navigator.of(context).pushNamed(
              MealDetailsScreen.routeName,
              arguments: _favoriteMeals[i].id,
            );
            _loadFavorites();
          },
        ),
      ),
    );
  }
}
