class MealDetails {
  final String id;
  final String name;
  final String thumbnail;
  final String instructions;
  final String youtube;
  final List<String> ingredients;

  MealDetails({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.instructions,
    required this.youtube,
    required this.ingredients,
  });

  MealDetails.fromJson(Map<String, dynamic> json)
      : id = json['idMeal'] ?? '',
        name = json['strMeal'] ?? '',
        thumbnail = json['strMealThumb'] ?? '',
        instructions = json['strInstructions'] ?? '',
        youtube = json['strYoutube'] ?? '',
        ingredients = _getIngredients(json);

  static List<String> _getIngredients(Map<String, dynamic> json) {
    final List<String> result = [];

    for (int i = 1; i <= 20; i++) {
      final ingredient =
          (json['strIngredient$i'] ?? '').toString().trim();

      final measure =
          (json['strMeasure$i'] ?? '').toString().trim();

      if (ingredient.isNotEmpty) {
        result.add(
          measure.isEmpty ? ingredient : '$ingredient - $measure',
        );
      }
    }

    return result;
  }
}