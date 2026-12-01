import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tempohub/core/utils/duration_formatter.dart';
import 'package:tempohub/core/utils/time_calculator.dart';
import 'package:tempohub/features/categories/models/category_model.dart';
import 'package:tempohub/features/history/models/history_pause.dart';
import 'package:tempohub/features/sessions/models/session_model.dart';
import 'package:tempohub/features/history/controllers/history_controller.dart';
import 'package:tempohub/features/pauses/models/pause_model.dart';

class SessionSummaryBottomSheet extends StatefulWidget {
  final SessionModel session;
  final CategoryModel category;
  final List<PauseModel> pauses;
  final List<HistoryPause>? historyPauses;

  // Usado somente quando a sessão ainda está ativa.
  final Future<void> Function(String? observation)? onConfirm;

  const SessionSummaryBottomSheet({
    super.key,
    required this.session,
    required this.category,
    required this.pauses,
    this.historyPauses,
    this.onConfirm,
  });

  bool get isReadOnly => onConfirm == null;

  @override
  State<SessionSummaryBottomSheet> createState() =>
      _SessionSummaryBottomSheetState();
}

class _SessionSummaryBottomSheetState extends State<SessionSummaryBottomSheet> {
  late final TextEditingController _observationController;

  bool _deleting = false;

  @override
  void initState() {
    super.initState();

    _observationController = TextEditingController(
      text: widget.session.observation ?? '',
    );
  }

  @override
  void dispose() {
    _observationController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  String _formatHour(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Excluir sessão?'),
          content: const Text(
            'Esta ação excluirá permanentemente esta sessão '
            'e todas as pausas registradas nela.\n\n'
            'Essa ação não poderá ser desfeita.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Excluir'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) {
      return;
    }

    setState(() {
      _deleting = true;
    });

    try {
      final controller = context.read<HistoryController>();

      await controller.deleteSession(widget.session.id);

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _deleting = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Erro ao excluir sessão: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final summary = TimeCalculator.calculate(widget.session);

    final totalTime = summary.totalTime;
    final productiveTime = summary.productiveTime;
    final totalPauseTime = summary.totalPauseTime;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Resumo da Sessão',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              const Divider(),

              const SizedBox(height: 20),

              Text(widget.category.icon, style: const TextStyle(fontSize: 48)),

              const SizedBox(height: 8),

              Text(
                widget.category.name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              _buildInfo('Data', _formatDate(widget.session.startTime)),

              _buildInfo('Início', _formatHour(widget.session.startTime)),

              _buildInfo(
                'Término',
                widget.session.endTime != null
                    ? _formatHour(widget.session.endTime!)
                    : 'Em andamento',
              ),

              const SizedBox(height: 20),

              const Divider(),

              const SizedBox(height: 20),

              _buildInfo('Tempo Total', DurationFormatter.format(totalTime)),

              _buildInfo(
                'Tempo Produtivo',
                DurationFormatter.format(productiveTime),
              ),

              _buildInfo(
                'Tempo em Pausas',
                DurationFormatter.format(totalPauseTime),
              ),

              const SizedBox(height: 20),

              const Divider(),

              const SizedBox(height: 20),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Pausas',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 12),

              _buildPauseList(),

              const SizedBox(height: 20),

              const Divider(),

              const SizedBox(height: 20),

              // Observação
              if (!widget.isReadOnly) ...[
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Observação',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 12),

                TextField(
                  controller: _observationController,
                  maxLength: 500,
                  maxLines: 4,
                  textInputAction: TextInputAction.newline,
                  decoration: const InputDecoration(
                    hintText: 'Adicione uma observação sobre esta sessão...',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                  ),
                ),

                const SizedBox(height: 8),
              ] else if (widget.session.observation != null &&
                  widget.session.observation!.trim().isNotEmpty) ...[
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Observação',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 12),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    widget.session.observation!,
                    style: const TextStyle(fontSize: 15),
                  ),
                ),

                const SizedBox(height: 8),
              ],

              const SizedBox(height: 16),

              const Divider(),

              const SizedBox(height: 24),

              if (widget.isReadOnly) ...[
                // Botão excluir
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _deleting ? null : _confirmDelete,
                    icon: _deleting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.delete_outline),
                    label: Text(_deleting ? 'Excluindo...' : 'Excluir sessão'),
                  ),
                ),

                const SizedBox(height: 12),

                // Botão fechar
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _deleting
                        ? null
                        : () {
                            Navigator.pop(context);
                          },
                    child: const Text('Fechar'),
                  ),
                ),
              ] else
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text('Cancelar'),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.check),
                        label: const Text('Encerrar'),
                        onPressed: () async {
                          final observation = _observationController.text
                              .trim();

                          await widget.onConfirm!(
                            observation.isEmpty ? null : observation,
                          );
                        },
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPauseList() {
    if (widget.pauses.isEmpty) {
      return const Text(
        'Nenhuma pausa registrada.',
        style: TextStyle(color: Colors.grey),
      );
    }

    return Column(
      children: widget.pauses.map((pause) {
        final endTime = pause.endTime ?? DateTime.now();
        final duration = pause.duration;

        String formatHour(DateTime dateTime) {
          return '${dateTime.hour.toString().padLeft(2, '0')}:'
              '${dateTime.minute.toString().padLeft(2, '0')}';
        }

        // Procura a política correspondente quando estamos
        // visualizando uma sessão pelo histórico.
        HistoryPause? historyPause;

        if (widget.historyPauses != null) {
          for (final item in widget.historyPauses!) {
            if (item.pause.id == pause.id) {
              historyPause = item;
              break;
            }
          }
        }

        final pauseName = historyPause?.policy.name;
        final pauseIcon = historyPause?.policy.icon;

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(pauseIcon ?? '⏸', style: const TextStyle(fontSize: 24)),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (pauseName != null)
                      Text(
                        pauseName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                    const SizedBox(height: 4),

                    Text(
                      '${formatHour(pause.startTime)} → '
                      '${formatHour(endTime)}',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      DurationFormatter.format(duration),
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildInfo(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 16)),

          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
