class MealSummary {
  final String id;
  final String name;
  final String thumbnail;

  MealSummary({
    required this.id,
    required this.name,
    required this.thumbnail,
  });

  MealSummary.fromJson(Map<String, dynamic> data)
      : id = data['idMeal'],
        name = data['strMeal'],
        thumbnail = data['strMealThumb'];
}