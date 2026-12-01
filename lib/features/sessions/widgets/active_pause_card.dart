import 'package:flutter/material.dart';
import 'package:tempohub/core/utils/duration_formatter.dart';
import 'package:tempohub/features/pause_policies/models/pause_policy_model.dart';

class ActivePauseCard extends StatelessWidget {
  final PausePolicyModel pausePolicy;
  final Duration pauseDuration;

  const ActivePauseCard({
    super.key,
    required this.pausePolicy,
    required this.pauseDuration,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(pausePolicy.icon ?? '⏸', style: const TextStyle(fontSize: 36)),

            const SizedBox(height: 6),

            Text(
              pausePolicy.name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 10),

            Text(
              DurationFormatter.format(pauseDuration),
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 4),

            Text(
              'Tempo em pausa',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}
