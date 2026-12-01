import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tempohub/features/categories/controllers/category_controller.dart';
import 'package:tempohub/features/categories/models/category_model.dart';
import 'package:tempohub/features/categories/views/category_form_view.dart';
import 'package:tempohub/features/categories/views/archived_category_list_view.dart';

class CategoryListView extends StatefulWidget {
  const CategoryListView({super.key});

  @override
  State<CategoryListView> createState() => _CategoryListViewState();
}

class _CategoryListViewState extends State<CategoryListView> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CategoryController>().loadCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<CategoryController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Categorias de sessão')),

      body: Builder(
        builder: (_) {
          if (controller.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView(
            padding: const EdgeInsets.symmetric(vertical: 8),
            children: [
              if (controller.categories.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(child: Text('Nenhuma categoria encontrada')),
                ),

              ...controller.categories.map(
                (category) => _CategoryCard(
                  category: category,
                  onTap: () async {
                    final categoryController = context
                        .read<CategoryController>();

                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CategoryFormView(category: category),
                      ),
                    );

                    if (!mounted) return;

                    await categoryController.loadCategories();
                  },
                ),
              ),

              const SizedBox(height: 16),

              ListTile(
                leading: const Icon(Icons.archive_outlined),
                title: const Text('Categorias arquivadas'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  final categoryController = context.read<CategoryController>();

                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ArchivedCategoryListView(),
                    ),
                  );

                  if (!mounted) return;

                  await categoryController.loadCategories();
                },
              ),

              const SizedBox(height: 80),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final categoryController = context.read<CategoryController>();

          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CategoryFormView()),
          );

          if (!mounted) return;

          await categoryController.loadCategories();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final CategoryModel category;
  final VoidCallback onTap;

  const _CategoryCard({required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        onTap: onTap,

        leading: Text(category.icon, style: const TextStyle(fontSize: 28)),

        title: Text(
          category.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),

        subtitle: Text(
          category.countForWorkHours
              ? 'Conta para horas trabalhadas'
              : 'Não conta para horas trabalhadas',
        ),

        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
