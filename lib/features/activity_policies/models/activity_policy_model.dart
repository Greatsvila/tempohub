class ActivityPolicyModel {
  final String id;
  final String categoryId;

  /// Duração sugerida da sessão (em segundos).
  final int targetSessionDuration;

  /// Meta diária da categoria (em segundos).
  /// Valor 0 significa que não existe meta diária.
  final int targetDailyDuration;

  /// Permite contabilizar horas extras.
  final bool allowOvertime;

  /// Encerra automaticamente pausas quando a sessão é finalizada.
  final bool autoClosePause;

  /// Habilita notificações para esta categoria.
  final bool notificationsEnabled;

  const ActivityPolicyModel({
    required this.id,
    required this.categoryId,
    this.targetSessionDuration = 0,
    this.targetDailyDuration = 0,
    this.allowOvertime = false,
    this.autoClosePause = true,
    this.notificationsEnabled = false,
  });

  ActivityPolicyModel copyWith({
    String? id,
    String? categoryId,
    int? targetSessionDuration,
    int? targetDailyDuration,
    bool? allowOvertime,
    bool? autoClosePause,
    bool? notificationsEnabled,
  }) {
    return ActivityPolicyModel(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      targetSessionDuration:
          targetSessionDuration ?? this.targetSessionDuration,
      targetDailyDuration: targetDailyDuration ?? this.targetDailyDuration,
      allowOvertime: allowOvertime ?? this.allowOvertime,
      autoClosePause: autoClosePause ?? this.autoClosePause,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}
