import 'package:flutter/material.dart';

class SessionActionButtons extends StatelessWidget {
  final bool isPaused;

  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onFinish;

  const SessionActionButtons({
    super.key,
    required this.isPaused,
    required this.onPause,
    required this.onResume,
    required this.onFinish,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: double.infinity,
            height: 56,
            child: isPaused
                ? ElevatedButton.icon(
                    onPressed: onResume,
                    icon: const Icon(Icons.play_arrow, size: 20),
                    label: const Text(
                      'Retomar',
                      maxLines: 1,
                      overflow: TextOverflow.visible,
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                  )
                : ElevatedButton.icon(
                    onPressed: onPause,
                    icon: const Icon(Icons.pause, size: 20),
                    label: const Text(
                      'Pausar',
                      maxLines: 1,
                      overflow: TextOverflow.visible,
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                  ),
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            height: 56,
            child: OutlinedButton.icon(
              onPressed: onFinish,
              icon: const Icon(Icons.stop, size: 20),
              label: const Text(
                'Encerrar',
                maxLines: 1,
                overflow: TextOverflow.visible,
              ),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
