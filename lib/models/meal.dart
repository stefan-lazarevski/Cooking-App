class Meal {
  final String id;
  final String name;
  final String thumbnail;
  final String instructions;
  final String youtube;
  final Map<String, String> ingredients;

  Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.instructions,
    required this.youtube,
    required this.ingredients,
  });

  factory Meal.fromJsonDetailed(Map<String, dynamic> json) {
    final Map<String, String> ingr = {};
    for (int i = 1; i <= 20; i++) {
      final ingKey = 'strIngredient$i';
      final measureKey = 'strMeasure$i';
      final ingredient = (json[ingKey] ?? '').toString().trim();
      final measure = (json[measureKey] ?? '').toString().trim();
      if (ingredient.isNotEmpty) {
        if (measure.isNotEmpty) {
          ingr[ingredient] = measure;
        } else {
          ingr[ingredient] = '';
        }
      }
    }

    return Meal(
      id: json['idMeal'],
      name: json['strMeal'] ?? '',
      thumbnail: json['strMealThumb'] ?? '',
      instructions: json['strInstructions'] ?? '',
      youtube: json['strYoutube'] ?? '',
      ingredients: ingr,
    );
  }

  factory Meal.fromJsonShort(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'],
      name: json['strMeal'] ?? '',
      thumbnail: json['strMealThumb'] ?? '',
      instructions: '',
      youtube: '',
      ingredients: {},
    );
  }
}
