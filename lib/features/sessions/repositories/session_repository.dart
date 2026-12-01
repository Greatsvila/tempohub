import 'package:tempohub/features/sessions/models/session_model.dart';

abstract class SessionRepository {
  Future<void> save(SessionModel session);

  Future<void> update(SessionModel session);

  Future<SessionModel?> findById(String id);

  Future<SessionModel?> findActive();

  Future<List<SessionModel>> findAll();

  Future<List<SessionModel>> findFinished();

  Future<void> delete(String id);

  Future<List<SessionModel>> findFinishedBetween(DateTime start, DateTime end);
}
