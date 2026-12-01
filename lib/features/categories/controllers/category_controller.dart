import 'package:flutter/foundation.dart';
import 'package:tempohub/features/categories/models/category_model.dart';
import 'package:tempohub/features/categories/repositories/category_repository.dart';

class CategoryController extends ChangeNotifier {
  final CategoryRepository repository;

  CategoryController(this.repository);

  List<CategoryModel> categories = [];

  List<CategoryModel> archivedCategories = [];

  bool loading = false;

  Future<void> loadCategories() async {
    loading = true;
    notifyListeners();

    categories = await repository.findAll();

    loading = false;
    notifyListeners();
  }

  Future<void> saveCategory(CategoryModel category) async {
    await repository.save(category);

    await loadCategories();
  }

  Future<void> updateCategory(CategoryModel category) async {
    await repository.update(category);

    await loadCategories();
  }

  Future<void> archiveCategory(CategoryModel category) async {
    // Categorias padrão não podem ser arquivadas
    if (category.isDefault) {
      return;
    }

    await repository.archive(category.id);
    await loadCategories();
  }

  Future<void> loadArchivedCategories() async {
    archivedCategories = await repository.findArchived();

    notifyListeners();
  }

  Future<void> unarchiveCategory(String id) async {
    await repository.unarchive(id);

    await loadCategories();
    await loadArchivedCategories();
  }
}
