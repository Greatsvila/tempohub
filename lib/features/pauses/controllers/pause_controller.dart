import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import 'package:tempohub/features/pauses/models/pause_model.dart';
import 'package:tempohub/features/pauses/repositories/pause_repository.dart';
import 'package:tempohub/features/pause_policies/repositories/pause_policy_repository.dart';
import 'package:tempohub/features/pause_policies/models/pause_policy_model.dart';
import 'package:tempohub/features/sessions/controllers/session_controller.dart';
import 'package:tempohub/core/notifications/notification_service.dart';
import 'package:tempohub/core/alarms/pause_auto_close_service.dart';

class PauseController extends ChangeNotifier {
  // ============================================================
  // DEPENDÊNCIAS
  // ============================================================

  final PauseRepository pauseRepository;
  final PausePolicyRepository pausePolicyRepository;

  PauseController(this.pauseRepository, this.pausePolicyRepository);

  // ============================================================
  // ESTADO
  // ============================================================

  PauseModel? get currentPause => _currentPause;

  PauseModel? _currentPause;

  PausePolicyModel? activePausePolicy;

  SessionController? _activeSessionController;

  Timer? _pauseTimer;

  bool _warningBeforeEndShown = false;

  bool get warningBeforeEndShown => _warningBeforeEndShown;

  bool _warningBeforeEndPending = false;

  // ============================================================
  // AVISO ANTES DO FIM
  // ============================================================

  bool consumeWarningBeforeEnd() {
    if (!_warningBeforeEndPending) {
      return false;
    }

    _warningBeforeEndPending = false;
    return true;
  }

  // ============================================================
  // IDs DAS NOTIFICAÇÕES
  // ============================================================

  int _warningNotificationId(String pauseId) {
    return pauseId.hashCode.abs() + 10000;
  }

  int _limitNotificationId(String pauseId) {
    return pauseId.hashCode.abs() + 20000;
  }

  int _exceededNotificationId(String pauseId) {
    return pauseId.hashCode.abs() + 30000;
  }

  // ============================================================
  // GETTERS
  // ============================================================

  bool get isPaused => _currentPause != null;

  Duration get currentPauseDuration {
    if (_currentPause == null) {
      return Duration.zero;
    }

    return DateTime.now().difference(_currentPause!.startTime);
  }

  Duration? get pauseLimit {
    if (activePausePolicy == null) {
      return null;
    }

    if (activePausePolicy!.maxDuration <= 0) {
      return null;
    }

    return Duration(minutes: activePausePolicy!.maxDuration);
  }

  bool get pauseLimitReached {
    final limit = pauseLimit;

    if (limit == null || _currentPause == null) {
      return false;
    }

    return currentPauseDuration >= limit;
  }

  // ============================================================
  // LIMPAR ESTADO
  // ============================================================

  void clear() {
    _currentPause = null;
    activePausePolicy = null;
    _activeSessionController = null;

    _warningBeforeEndShown = false;
    _warningBeforeEndPending = false;

    _stopPauseTimer();

    notifyListeners();
  }

  // ============================================================
  // TIMER DA PAUSA
  // ============================================================

  void _startPauseTimer(SessionController sessionController) {
    _pauseTimer?.cancel();

    _activeSessionController = sessionController;

    _pauseTimer = Timer.periodic(const Duration(seconds: 1), (_) async {
      if (_currentPause == null) {
        _stopPauseTimer();
        return;
      }

      // Verifica se o Alarm Manager encerrou a pausa
      // enquanto o aplicativo estava em segundo plano.
      await _syncPauseWithDatabase();

      // A pausa pode ter sido encerrada durante a sincronização.
      if (_currentPause == null) {
        return;
      }

      _checkPauseWarning();

      notifyListeners();
    });
  }

  // ============================================================
  // SINCRONIZAÇÃO COM O BANCO
  // ============================================================

  Future<void> _syncPauseWithDatabase() async {
    if (_currentPause == null) {
      return;
    }

    final currentPauseId = _currentPause!.id;

    final pauseFromDatabase = await pauseRepository.findById(currentPauseId);

    if (pauseFromDatabase == null) {
      return;
    }

    // A pausa continua aberta.
    if (pauseFromDatabase.endTime == null) {
      return;
    }

    // ==========================================================
    // A PAUSA FOI ENCERRADA EXTERNAMENTE
    // ==========================================================

    final sessionId = pauseFromDatabase.sessionId;

    debugPrint('PAUSE CONTROLLER: pausa encerrada externamente.');

    debugPrint('PAUSE ID: $currentPauseId');

    debugPrint('END TIME: ${pauseFromDatabase.endTime}');

    // Busca todas as pausas novamente.
    final pauses = await pauseRepository.findBySession(sessionId);

    // Atualiza a sessão em memória.
    //
    // Isso é fundamental para que o TimeCalculator
    // passe a utilizar o endTime da pausa.
    _activeSessionController?.updatePauses(pauses);

    // Cancela qualquer notificação restante.
    await _cancelPauseNotifications(currentPauseId);

    // Remove a pausa ativa.
    _currentPause = null;

    // Remove a política ativa.
    activePausePolicy = null;

    // Limpa os avisos.
    _warningBeforeEndShown = false;
    _warningBeforeEndPending = false;

    // Para o contador da pausa.
    _stopPauseTimer();

    notifyListeners();
  }

  // ============================================================
  // CANCELAR NOTIFICAÇÕES
  // ============================================================

  Future<void> _cancelPauseNotifications(String pauseId) async {
    await NotificationService.cancelNotification(
      _warningNotificationId(pauseId),
    );

    await NotificationService.cancelNotification(_limitNotificationId(pauseId));

    await NotificationService.cancelNotification(
      _exceededNotificationId(pauseId),
    );
  }

  // ============================================================
  // VERIFICA AVISO ANTES DO FIM
  // ============================================================

  void _checkPauseWarning() {
    if (_currentPause == null || activePausePolicy == null) {
      return;
    }

    if (_warningBeforeEndShown) {
      return;
    }

    final warningMinutes = activePausePolicy!.warningBeforeEnd;

    final maxMinutes = activePausePolicy!.maxDuration;

    // 0 = aviso desativado.
    if (warningMinutes <= 0) {
      return;
    }

    // 0 = sem limite.
    if (maxMinutes <= 0) {
      return;
    }

    final warningAt = Duration(minutes: maxMinutes - warningMinutes);

    if (currentPauseDuration >= warningAt) {
      _warningBeforeEndShown = true;
      _warningBeforeEndPending = true;
    }
  }

  // ============================================================
  // PARAR TIMER
  // ============================================================

  void _stopPauseTimer() {
    _pauseTimer?.cancel();
    _pauseTimer = null;
  }

  // ============================================================
  // CARREGAR POLÍTICAS DE PAUSA
  // ============================================================

  Future<List<PausePolicyModel>> loadPausePolicies(String categoryId) async {
    final policies = await pausePolicyRepository.findByCategory(categoryId);

    return policies.where((policy) => policy.isEnabled).toList();
  }

  // ============================================================
  // INICIAR PAUSA
  // ============================================================

  Future<void> startPause({
    required String sessionId,
    required String pausePolicyId,
    required SessionController sessionController,
  }) async {
    // Não permite duas pausas simultaneamente.
    if (_currentPause != null) {
      return;
    }

    final policy = await pausePolicyRepository.findById(pausePolicyId);

    if (policy == null) {
      return;
    }

    final pause = PauseModel(
      id: const Uuid().v4(),
      sessionId: sessionId,
      pausePolicyId: pausePolicyId,
      startTime: DateTime.now(),
      countAsWorkTime: policy.countAsWorkTime,
    );

    await pauseRepository.save(pause);

    final pauses = await pauseRepository.findBySession(sessionId);

    activePausePolicy = policy;
    _currentPause = pause;
    _activeSessionController = sessionController;

    // Atualiza imediatamente a sessão.
    sessionController.updatePauses(pauses);

    // ==========================================================
    // CONFIGURAÇÃO DE TEMPO
    // ==========================================================

    if (policy.maxDuration > 0) {
      final maxDuration = Duration(minutes: policy.maxDuration);

      // ========================================================
      // AUTO CLOSE
      // ========================================================

      if (policy.autoClose) {
        final closeAt = pause.startTime.add(maxDuration);

        await PauseAutoCloseService.schedule(
          pauseId: pause.id,
          closeAt: closeAt,
        );
      }

      // ========================================================
      // AVISO ANTES DO FIM
      // ========================================================

      if (policy.warningBeforeEnd > 0) {
        final warningDelay =
            maxDuration - Duration(minutes: policy.warningBeforeEnd);

        if (warningDelay > Duration.zero) {
          await NotificationService.schedulePauseWarning(
            notificationId: _warningNotificationId(pause.id),
            pauseName: policy.name,
            delay: warningDelay,
          );
        }
      }

      // ========================================================
      // AVISO NO LIMITE
      //
      // Se for autoClose, NÃO agenda.
      // A pausa será encerrada automaticamente.
      // ========================================================

      if (!policy.autoClose) {
        await NotificationService.schedulePauseLimitWarning(
          notificationId: _limitNotificationId(pause.id),
          pauseName: policy.name,
          delay: maxDuration,
        );
      }

      // ========================================================
      // AVISO APÓS EXCEDER
      //
      // Só existe se NÃO houver autoClose.
      // ========================================================

      if (!policy.autoClose && policy.warningAfterExceeded > 0) {
        await NotificationService.schedulePauseExceededWarning(
          notificationId: _exceededNotificationId(pause.id),
          pauseName: policy.name,
          delay: maxDuration + Duration(minutes: policy.warningAfterExceeded),
        );
      } else {
        // Garante que não exista uma notificação
        // antiga agendada.
        await NotificationService.cancelNotification(
          _exceededNotificationId(pause.id),
        );
      }
    }

    // Inicia o contador da pausa.
    _startPauseTimer(sessionController);

    notifyListeners();
  }

  // ============================================================
  // ENCERRAR PAUSA MANUALMENTE
  // ============================================================

  Future<void> finishPause({
    required SessionController sessionController,
  }) async {
    if (_currentPause == null) {
      return;
    }

    final finishedAt = DateTime.now();

    final pauseId = _currentPause!.id;

    final sessionId = _currentPause!.sessionId;

    // Cancela o Auto Close.
    await PauseAutoCloseService.cancel(pauseId);

    // Cancela todas as notificações.
    await _cancelPauseNotifications(pauseId);

    // Atualiza a pausa no banco.
    final updatedPause = _currentPause!.copyWith(endTime: finishedAt);

    await pauseRepository.update(updatedPause);

    // Busca novamente as pausas.
    final pauses = await pauseRepository.findBySession(sessionId);

    // Atualiza o SessionController.
    sessionController.updatePauses(pauses);

    // Limpa estado.
    activePausePolicy = null;
    _currentPause = null;

    _warningBeforeEndShown = false;
    _warningBeforeEndPending = false;

    _stopPauseTimer();

    notifyListeners();
  }

  // ============================================================
  // CARREGAR PAUSA ATIVA
  // ============================================================

  Future<void> loadActivePause(
    String sessionId,
    SessionController sessionController,
  ) async {
    _activeSessionController = sessionController;

    final pause = await pauseRepository.findActive(sessionId);

    // ==========================================================
    // NÃO EXISTE PAUSA ATIVA
    // ==========================================================

    if (pause == null) {
      // Busca todas as pausas da sessão.
      //
      // Isso é especialmente importante quando:
      //
      // 1. O aplicativo foi fechado;
      // 2. O Alarm Manager encerrou a pausa;
      // 3. O aplicativo foi aberto novamente.
      //
      // Precisamos colocar a pausa encerrada dentro
      // da sessão que está em memória.

      final pauses = await pauseRepository.findBySession(sessionId);

      // Atualiza a sessão.
      sessionController.updatePauses(pauses);

      _currentPause = null;
      activePausePolicy = null;

      _warningBeforeEndShown = false;
      _warningBeforeEndPending = false;

      _stopPauseTimer();

      notifyListeners();

      return;
    }

    // ==========================================================
    // EXISTE UMA PAUSA ATIVA
    // ==========================================================

    _currentPause = pause;

    activePausePolicy = await pausePolicyRepository.findById(
      pause.pausePolicyId,
    );

    // Garante que a sessão também tenha
    // todas as pausas atualizadas.
    final pauses = await pauseRepository.findBySession(sessionId);

    sessionController.updatePauses(pauses);

    _startPauseTimer(sessionController);

    notifyListeners();
  }

  // ============================================================
  // ATUALIZAR PAUSAS DA SESSÃO
  // ============================================================

  Future<void> refreshSessionPauses(
    SessionController sessionController,
    String sessionId,
  ) async {
    final pauses = await pauseRepository.findBySession(sessionId);

    sessionController.updatePauses(pauses);
  }

  // ============================================================
  // CARREGAR PAUSAS
  // ============================================================

  Future<List<PauseModel>> loadPauses(String sessionId) async {
    return await pauseRepository.findBySession(sessionId);
  }

  // ============================================================
  // DISPOSE
  // ============================================================

  @override
  void dispose() {
    _stopPauseTimer();
    super.dispose();
  }
}
