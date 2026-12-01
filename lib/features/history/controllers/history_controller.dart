import 'package:flutter/foundation.dart';
import 'package:tempohub/features/categories/repositories/category_repository.dart';
import 'package:tempohub/features/history/models/history_session.dart';
import 'package:tempohub/features/sessions/repositories/session_repository.dart';
import 'package:tempohub/features/pauses/repositories/pause_repository.dart';
import 'package:tempohub/features/history/models/history_pause.dart';
import 'package:tempohub/features/pause_policies/repositories/pause_policy_repository.dart';

class HistoryController extends ChangeNotifier {
  final SessionRepository sessionRepository;
  final CategoryRepository categoryRepository;
  final PauseRepository pauseRepository;
  final PausePolicyRepository pausePolicyRepository;

  HistoryController(
    this.sessionRepository,
    this.categoryRepository,
    this.pauseRepository,
    this.pausePolicyRepository,
  );

  bool loading = false;

  List<HistorySession> sessions = [];

  Future<void> loadSessions() async {
    loading = true;
    notifyListeners();

    sessions.clear();

    final finishedSessions = await sessionRepository.findFinished();

    for (final session in finishedSessions) {
      final category = await categoryRepository.findById(session.categoryId);

      if (category == null) continue;

      // Carrega as pausas pertencentes a esta sessão
      final pauses = await pauseRepository.findBySession(session.id);

      final historyPauses = <HistoryPause>[];

      for (final pause in pauses) {
        final policy = await pausePolicyRepository.findById(
          pause.pausePolicyId,
        );

        if (policy == null) {
          continue;
        }

        historyPauses.add(HistoryPause(pause: pause, policy: policy));
      }

      // Cria uma sessão com as pausas carregadas
      final sessionWithPauses = session.copyWith(pauses: pauses);

      sessions.add(
        HistorySession(
          session: sessionWithPauses,
          category: category,
          pauses: historyPauses,
        ),
      );
    }

    loading = false;
    notifyListeners();
  }

  Future<void> deleteSession(String sessionId) async {
    // Primeiro exclui todas as pausas da sessão.
    await pauseRepository.deleteBySession(sessionId);

    // Depois exclui a sessão.
    await sessionRepository.delete(sessionId);

    // Remove imediatamente da lista em memória.
    sessions.removeWhere((history) => history.session.id == sessionId);

    notifyListeners();
  }
}
