import 'package:flutter/material.dart';
import 'package:tempohub/core/utils/duration_formatter.dart';
import 'package:tempohub/features/categories/models/category_model.dart';
import 'package:tempohub/features/pause_policies/models/pause_policy_model.dart';

class ActiveSessionHeader extends StatelessWidget {
  final CategoryModel category;
  final Duration productiveTime;
  final DateTime startTime;

  final bool isPaused;
  final PausePolicyModel? pausePolicy;
  final Duration? pauseDuration;

  const ActiveSessionHeader({
    super.key,
    required this.category,
    required this.productiveTime,
    required this.startTime,
    this.isPaused = false,
    this.pausePolicy,
    this.pauseDuration,
  });

  String _formatTime(DateTime dateTime) {
    return '${dateTime.hour.toString().padLeft(2, '0')}:'
        '${dateTime.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Categoria
          Row(
            children: [
              Text(category.icon, style: const TextStyle(fontSize: 40)),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  category.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Tempo produtivo
          Text(
            DurationFormatter.format(productiveTime),
            style: const TextStyle(fontSize: 38, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          Text(
            'Iniciado às ${_formatTime(startTime)}',
            style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
          ),

          // Informações da pausa
          if (isPaused && pausePolicy != null) ...[
            const SizedBox(height: 18),

            const Divider(),

            const SizedBox(height: 14),

            Row(
              children: [
                Text(
                  pausePolicy!.icon ?? '⏸',
                  style: const TextStyle(fontSize: 24),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        pausePolicy!.name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),

                      if (pauseDuration != null)
                        Text(
                          DurationFormatter.format(pauseDuration!),
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.orange.shade700,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
