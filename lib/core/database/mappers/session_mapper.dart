import 'package:drift/drift.dart';

import 'package:tempohub/core/database/app_database.dart';
import 'package:tempohub/features/sessions/models/session_model.dart';

class SessionMapper {
  static SessionsCompanion toCompanion(SessionModel session) {
    return SessionsCompanion(
      id: Value(session.id),
      categoryId: Value(session.categoryId),
      startTime: Value(session.startTime),
      endTime: Value(session.endTime),
      observation: Value(session.observation),
    );
  }

  static SessionModel fromData(SessionData data) {
    return SessionModel(
      id: data.id,
      categoryId: data.categoryId,
      startTime: data.startTime,
      endTime: data.endTime,
      observation: data.observation,
    );
  }
}
