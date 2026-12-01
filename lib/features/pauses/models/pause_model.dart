class PauseModel {
  final String id;

  final String sessionId;

  final String pausePolicyId;

  final DateTime startTime;

  final DateTime? endTime;

  final bool countAsWorkTime;

  const PauseModel({
    required this.id,
    required this.sessionId,
    required this.pausePolicyId,
    required this.startTime,
    this.endTime,
    this.countAsWorkTime = false,
  });

  bool get isFinished => endTime != null;

  bool get isRunning => endTime == null;

  Duration get duration {
    final end = endTime ?? DateTime.now();
    return end.difference(startTime);
  }

  PauseModel copyWith({
    String? id,
    String? sessionId,
    String? pausePolicyId,
    DateTime? startTime,
    DateTime? endTime,
    bool? countAsWorkTime,
  }) {
    return PauseModel(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      pausePolicyId: pausePolicyId ?? this.pausePolicyId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      countAsWorkTime: countAsWorkTime ?? this.countAsWorkTime,
    );
  }
}
