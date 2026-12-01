import '../models/pause_model.dart';

abstract class PauseRepository {
  Future<void> save(PauseModel pause);

  Future<void> update(PauseModel pause);

  Future<PauseModel?> findById(String id);

  Future<List<PauseModel>> findBySession(String sessionId);

  Future<PauseModel?> findActive(String sessionId);

  Future<void> deleteBySession(String sessionId);
}
