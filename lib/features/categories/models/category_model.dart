class CategoryModel {
  final String id;
  final String name;
  final String icon;
  final bool countForWorkHours;
  final bool isDefault;
  final bool isArchived;
  final int sortOrder;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.countForWorkHours,
    this.isDefault = false,
    this.isArchived = false,
    this.sortOrder = 0,
  });
}
