class NutritionItem {
  final String name;
  final int calories;
  bool isSelected;

  NutritionItem({
    required this.name,
    required this.calories,
    this.isSelected = false,
  });
}
