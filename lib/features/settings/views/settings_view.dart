import 'package:flutter/material.dart';
import 'package:tempohub/features/categories/views/category_list_view.dart';
import 'package:tempohub/features/pause_policies/views/pause_policy_category_list_view.dart';
import 'package:tempohub/core/notifications/notification_service.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.category_outlined),
            title: const Text('Categorias de sessão'),
            subtitle: const Text('Gerencie suas categorias de atividade'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CategoryListView()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.pause_circle_outline),
            title: const Text('Tipos de pausa'),
            subtitle: const Text('Configure as pausas de cada categoria'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PausePolicyCategoryListView(),
                ),
              );
            },
          ),
          // Apenas para testar a notificação no android excluir depois de testado
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text('Testar notificações'),
            onTap: () async {
              await NotificationService.showTestNotification();
            },
          ),
          ListTile(
            leading: const Icon(Icons.timer),
            title: const Text('Testar notificação agendada'),
            onTap: () async {
              var permitted =
                  await NotificationService.canScheduleExactAlarms();

              if (!permitted) {
                permitted =
                    await NotificationService.requestExactAlarmsPermission();
              }

              if (!context.mounted) return;

              if (!permitted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Permissão para alarmes exatos não foi concedida.',
                    ),
                  ),
                );

                return;
              }

              await NotificationService.schedulePauseWarning(
                notificationId: 2000,
                pauseName: 'Teste',
                delay: const Duration(seconds: 10),
              );

              if (!context.mounted) return;

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notificação agendada para 10 segundos.'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
