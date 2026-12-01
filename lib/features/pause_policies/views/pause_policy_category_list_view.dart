import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:tempohub/features/categories/controllers/category_controller.dart';
import 'package:tempohub/features/categories/models/category_model.dart';
import 'package:tempohub/features/pause_policies/views/pause_policy_list_view.dart';

class PausePolicyCategoryListView extends StatefulWidget {
  const PausePolicyCategoryListView({super.key});

  @override
  State<PausePolicyCategoryListView> createState() =>
      _PausePolicyCategoryListViewState();
}

class _PausePolicyCategoryListViewState
    extends State<PausePolicyCategoryListView> {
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
      appBar: AppBar(title: const Text('Tipos de pausa')),

      body: Builder(
        builder: (_) {
          if (controller.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.categories.isEmpty) {
            return const Center(child: Text('Nenhuma categoria cadastrada.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.categories.length,
            itemBuilder: (context, index) {
              final CategoryModel category = controller.categories[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: Text(
                    category.icon,
                    style: const TextStyle(fontSize: 28),
                  ),

                  title: Text(
                    category.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Text('Configure as pausas desta categoria'),

                  trailing: const Icon(Icons.chevron_right),

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PausePolicyListView(category: category),
                      ),
                    );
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
