import 'package:drift/drift.dart';
import 'package:tempohub/core/database/app_database.dart';
import 'package:tempohub/features/categories/models/category_model.dart';
import 'package:tempohub/features/categories/repositories/category_repository.dart';

class DriftCategoryRepository implements CategoryRepository {
  final AppDatabase database;
  DriftCategoryRepository(this.database);

  @override
  Future<void> archive(String id) async {
    await (database.update(database.categories)
          ..where((tbl) => tbl.id.equals(id)))
        .write(CategoriesCompanion(isArchived: const Value(true)));
  }

  @override
  Future<List<CategoryModel>> findAll() async {
    final rows = await (database.select(
      database.categories,
    )..where((tbl) => tbl.isArchived.equals(false))).get();

    return rows.map((row) {
      return CategoryModel(
        id: row.id,
        name: row.name,
        icon: row.icon,
        countForWorkHours: row.countForWorkHours,
        isDefault: row.isDefault,
        isArchived: row.isArchived,
        sortOrder: row.sortOrder,
      );
    }).toList();
  }

  @override
  Future<CategoryModel?> findById(String id) async {
    final row = await (database.select(
      database.categories,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();
    if (row == null) {
      return null;
    }
    return CategoryModel(
      id: row.id,
      name: row.name,
      icon: row.icon,
      countForWorkHours: row.countForWorkHours,
      isDefault: row.isDefault,
      isArchived: row.isArchived,
      sortOrder: row.sortOrder,
    );
  }

  @override
  Future<List<CategoryModel>> findArchived() async {
    final rows = await (database.select(
      database.categories,
    )..where((tbl) => tbl.isArchived.equals(true))).get();

    return rows.map((row) {
      return CategoryModel(
        id: row.id,
        name: row.name,
        icon: row.icon,
        countForWorkHours: row.countForWorkHours,
        isDefault: row.isDefault,
        isArchived: row.isArchived,
        sortOrder: row.sortOrder,
      );
    }).toList();
  }

  @override
  Future<void> save(CategoryModel category) async {
    await database
        .into(database.categories)
        .insert(
          CategoriesCompanion.insert(
            id: category.id,
            name: category.name,
            icon: category.icon,
            countForWorkHours: category.countForWorkHours,
            isDefault: Value(category.isDefault),
            isArchived: Value(category.isArchived),
            sortOrder: Value(category.sortOrder),
          ),
        );
  }

  @override
  Future<void> unarchive(String id) async {
    await (database.update(database.categories)
          ..where((tbl) => tbl.id.equals(id)))
        .write(const CategoriesCompanion(isArchived: Value(false)));
  }

  @override
  Future<void> update(CategoryModel category) async {
    await (database.update(
      database.categories,
    )..where((tbl) => tbl.id.equals(category.id))).write(
      CategoriesCompanion(
        name: Value(category.name),
        icon: Value(category.icon),
        countForWorkHours: Value(category.countForWorkHours),
        isDefault: Value(category.isDefault),
        isArchived: Value(category.isArchived),
        sortOrder: Value(category.sortOrder),
      ),
    );
  }
}
