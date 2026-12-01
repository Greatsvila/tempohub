import 'package:drift/drift.dart';
import 'package:tempohub/core/database/app_database.dart';
import 'package:tempohub/features/pauses/models/pause_model.dart';

class PauseMapper {
  static PausesCompanion toCompanion(PauseModel pause) {
    return PausesCompanion(
      id: Value(pause.id),
      sessionId: Value(pause.sessionId),
      pausePolicyId: Value(pause.pausePolicyId),
      startTime: Value(pause.startTime),
      endTime: Value(pause.endTime),
      countAsWorkTime: Value(pause.countAsWorkTime),
    );
  }

  static PauseModel fromData(PauseData data) {
    return PauseModel(
      id: data.id,
      sessionId: data.sessionId,
      pausePolicyId: data.pausePolicyId,
      startTime: data.startTime,
      endTime: data.endTime,
      countAsWorkTime: data.countAsWorkTime,
    );
  }
}
