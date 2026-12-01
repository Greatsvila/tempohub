import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:tempohub/features/categories/controllers/category_controller.dart';
import 'package:tempohub/features/categories/views/category_form_view.dart';

class ArchivedCategoryListView extends StatefulWidget {
  const ArchivedCategoryListView({super.key});

  @override
  State<ArchivedCategoryListView> createState() =>
      _ArchivedCategoryListViewState();
}

class _ArchivedCategoryListViewState extends State<ArchivedCategoryListView> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CategoryController>().loadArchivedCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<CategoryController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Categorias arquivadas')),
      body: Builder(
        builder: (_) {
          if (controller.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.archivedCategories.isEmpty) {
            return const Center(child: Text('Nenhuma categoria arquivada'));
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: controller.archivedCategories.length,
            itemBuilder: (context, index) {
              final category = controller.archivedCategories[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: ListTile(
                  leading: Text(
                    category.icon,
                    style: const TextStyle(fontSize: 28),
                  ),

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

                  onTap: () async {
                    final controller = context.read<CategoryController>();

                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CategoryFormView(
                          category: category,
                          archived: true,
                        ),
                      ),
                    );

                    if (!mounted) return;

                    await controller.loadArchivedCategories();
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
