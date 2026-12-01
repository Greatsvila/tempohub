class CategoryDashboard {
  final String categoryId;
  final String name;
  final String icon;
  final Duration totalTime;
  final Duration productiveTime;

  const CategoryDashboard({
    required this.categoryId,
    required this.name,
    required this.icon,
    required this.totalTime,
    required this.productiveTime,
  });
}
