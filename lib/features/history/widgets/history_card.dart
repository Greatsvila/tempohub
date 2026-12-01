import 'package:flutter/material.dart';
import 'package:tempohub/core/utils/duration_formatter.dart';
import 'package:tempohub/core/utils/time_calculator.dart';
import 'package:tempohub/features/history/models/history_session.dart';

class HistoryCard extends StatelessWidget {
  final HistorySession history;
  final VoidCallback? onTap;

  const HistoryCard({super.key, required this.history, this.onTap});

  String _formatHour(DateTime dateTime) {
    return '${dateTime.hour.toString().padLeft(2, '0')}:'
        '${dateTime.minute.toString().padLeft(2, '0')}';
  }

  String _formatRelativeDate(DateTime date) {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);
    final sessionDay = DateTime(date.year, date.month, date.day);

    final difference = today.difference(sessionDay).inDays;

    if (difference == 0) {
      return 'Hoje';
    }
    if (difference == 1) {
      return 'Ontem';
    }

    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  String _pauseSummary() {
    final pauses = history.session.pauses.length;

    if (pauses == 0) {
      return 'Sem pausas';
    }

    final totalPause = TimeCalculator.totalPauseTime(history.session);

    return '☕ $pauses pausa${pauses > 1 ? 's' : ''}'
        ' • ${DurationFormatter.shortFormat(totalPause)}';
  }

  @override
  Widget build(BuildContext context) {
    final session = history.session;
    final category = history.category;

    final endTime = session.endTime ?? DateTime.now();

    final totalTime = TimeCalculator.totalTime(session);

    return Card(
      elevation: 1,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cabeçalho
              Row(
                children: [
                  Text(category.icon, style: const TextStyle(fontSize: 28)),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      category.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const Icon(Icons.chevron_right),
                ],
              ),

              const SizedBox(height: 16),

              // Horário
              Row(
                children: [
                  const Icon(Icons.schedule, size: 18, color: Colors.grey),

                  const SizedBox(width: 8),

                  Text(
                    '${_formatHour(session.startTime)} → ${_formatHour(endTime)}',
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Duração
              Row(
                children: [
                  const Icon(
                    Icons.timer_outlined,
                    size: 18,
                    color: Colors.grey,
                  ),

                  const SizedBox(width: 8),

                  Text(
                    DurationFormatter.shortFormat(totalTime),
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Text(
                _pauseSummary(),
                style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
              ),

              const SizedBox(height: 12),

              Text(
                _formatRelativeDate(session.startTime),
                style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
