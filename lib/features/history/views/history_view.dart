import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tempohub/features/history/controllers/history_controller.dart';
import 'package:tempohub/features/history/widgets/history_card.dart';
import 'package:tempohub/features/sessions/widgets/session_summary_bottom_sheet.dart';

class HistoryView extends StatefulWidget {
  const HistoryView({super.key});

  @override
  State<HistoryView> createState() => _HistoryViewState();
}

class _HistoryViewState extends State<HistoryView> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HistoryController>().loadSessions();
    });
  }

  Future<void> _openSessionSummary(
    BuildContext context,
    HistoryController controller,
    int index,
  ) async {
    final history = controller.sessions[index];

    final result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return SessionSummaryBottomSheet(
          session: history.session,
          category: history.category,
          pauses: history.session.pauses,
          historyPauses: history.pauses,
        );
      },
    );

    // Caso futuramente o resumo retorne true após uma exclusão,
    // podemos atualizar a tela aqui.
    if (result == true && mounted) {
      await controller.loadSessions();
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<HistoryController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Histórico')),

      body: Builder(
        builder: (_) {
          if (controller.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.sessions.isEmpty) {
            return const Center(child: Text('Nenhuma sessão encontrada'));
          }

          return ListView.builder(
            itemCount: controller.sessions.length,
            itemBuilder: (context, index) {
              final history = controller.sessions[index];

              return HistoryCard(
                history: history,
                onTap: () async {
                  await _openSessionSummary(context, controller, index);
                },
              );
            },
          );
        },
      ),
    );
  }
}
