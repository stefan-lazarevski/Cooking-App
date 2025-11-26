import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/meal.dart';
import '../services/api_service.dart';
import 'package:cached_network_image/cached_network_image.dart';

class MealDetailsScreen extends StatefulWidget {
  static const routeName = '/meal-details';

  @override
  _MealDetailsScreenState createState() => _MealDetailsScreenState();
}

class _MealDetailsScreenState extends State<MealDetailsScreen> {
  late String mealId;
  late Future<Meal?> _futureMeal;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)!.settings.arguments;
    mealId = args as String;
    _futureMeal = ApiService.lookupMealById(mealId);
  }

  Widget _buildIngredients(Map<String, String> ingredients) {
    final items = ingredients.entries.map((e) {
      final measure = e.value.isNotEmpty ? ' - ${e.value}' : '';
      return ListTile(
        dense: true,
        title: Text(e.key),
        subtitle: measure.isNotEmpty ? Text(e.value) : null,
      );
    }).toList();
    return Column(children: items);
  }

  void _openYoutube(String url) async {
    if (url.isEmpty) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recipe'),
      ),
      body: FutureBuilder<Meal?>(
        future: _futureMeal,
        builder: (ctx, snap) {
          if (snap.connectionState != ConnectionState.done) return Center(child: CircularProgressIndicator());
          if (snap.hasError || snap.data == null) return Center(child: Text('Meal not found'));
          final meal = snap.data!;
          return SingleChildScrollView(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CachedNetworkImage(imageUrl: meal.thumbnail, width: double.infinity, height: 220, fit: BoxFit.cover),
                SizedBox(height: 12),
                Text(meal.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                SizedBox(height: 12),
                Text('Ingredients', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                _buildIngredients(meal.ingredients),
                SizedBox(height: 12),
                Text('Instructions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                SizedBox(height: 6),
                Text(meal.instructions),
                SizedBox(height: 12),
                if (meal.youtube.isNotEmpty)
                  ElevatedButton.icon(
                    icon: Icon(Icons.video_library),
                    label: Text('Watch on YouTube'),
                    onPressed: () => _openYoutube(meal.youtube),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
