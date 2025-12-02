class NutritionTip {
  final String id;
  final String foodName;
  final String description;

  NutritionTip({
    required this.id,
    required this.foodName,
    required this.description,
  });

  NutritionTip copyWith({
    String? id,
    String? foodName,
    String? description,
  }) {
    return NutritionTip(
      id: id ?? this.id,
      foodName: foodName ?? this.foodName,
      description: description ?? this.description,
    );
  }
}
