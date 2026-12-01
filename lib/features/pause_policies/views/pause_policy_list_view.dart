import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:tempohub/features/categories/models/category_model.dart';
import 'package:tempohub/features/pause_policies/controllers/pause_policy_controller.dart';
import 'package:tempohub/features/pause_policies/views/pause_policy_form_view.dart';

class PausePolicyListView extends StatefulWidget {
  final CategoryModel category;

  const PausePolicyListView({super.key, required this.category});

  @override
  State<PausePolicyListView> createState() => _PausePolicyListViewState();
}

class _PausePolicyListViewState extends State<PausePolicyListView> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PausePolicyController>().loadPolicies(widget.category.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<PausePolicyController>();

    return Scaffold(
      appBar: AppBar(title: Text('Pausas - ${widget.category.name}')),

      body: Builder(
        builder: (_) {
          if (controller.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.policies.isEmpty) {
            return const Center(
              child: Text('Nenhuma política de pausa cadastrada.'),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.policies.length,
            itemBuilder: (context, index) {
              final policy = controller.policies[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: Text(
                    policy.icon ?? '⏸️',
                    style: const TextStyle(fontSize: 28),
                  ),

                  title: Text(
                    policy.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Text(
                    policy.maxDuration == 0
                        ? 'Sem limite de duração'
                        : 'Máximo: ${policy.maxDuration} min',
                  ),

                  trailing: const Icon(Icons.chevron_right),

                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PausePolicyFormView(
                          categoryId: widget.category.id,
                          policy: policy,
                        ),
                      ),
                    );

                    if (!context.mounted) return;

                    context.read<PausePolicyController>().loadPolicies(
                      widget.category.id,
                    );
                  },
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  PausePolicyFormView(categoryId: widget.category.id),
            ),
          );

          if (!context.mounted) return;

          context.read<PausePolicyController>().loadPolicies(
            widget.category.id,
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Adicionar pausa'),
      ),
    );
  }
}
