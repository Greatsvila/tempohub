import 'package:tempohub/features/categories/models/category_model.dart';

abstract class CategoryRepository {
  Future<void> save(CategoryModel category);

  Future<void> update(CategoryModel category);

  Future<List<CategoryModel>> findAll();

  Future<List<CategoryModel>> findArchived();

  Future<CategoryModel?> findById(String id);

  Future<void> archive(String id);

  Future<void> unarchive(String id);
}
