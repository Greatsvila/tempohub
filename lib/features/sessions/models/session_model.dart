import '../../pauses/models/pause_model.dart';

class SessionModel {
  final String id;
  final String categoryId;
  final DateTime startTime;
  final DateTime? endTime;
  final List<PauseModel> pauses;
  final String? observation;

  const SessionModel({
    required this.id,
    required this.categoryId,
    required this.startTime,
    this.endTime,
    this.pauses = const [],
    this.observation,
  });

  bool get isFinished => endTime != null;

  SessionModel copyWith({
    String? id,
    String? categoryId,
    DateTime? startTime,
    DateTime? endTime,
    List<PauseModel>? pauses,
    String? observation,
  }) {
    return SessionModel(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      pauses: pauses ?? this.pauses,
      observation: observation ?? this.observation,
    );
  }
}
