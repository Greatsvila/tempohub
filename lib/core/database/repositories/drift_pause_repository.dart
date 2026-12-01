import 'package:tempohub/core/database/app_database.dart';
import 'package:tempohub/core/database/mappers/pauses_mapper.dart';
import 'package:tempohub/features/pauses/models/pause_model.dart';
import 'package:tempohub/features/pauses/repositories/pause_repository.dart';

class DriftPauseRepository implements PauseRepository {
  final AppDatabase database;

  DriftPauseRepository(this.database);

  @override
  Future<void> save(PauseModel pause) async {
    await database.into(database.pauses).insert(PauseMapper.toCompanion(pause));
  }

  @override
  Future<void> update(PauseModel pause) async {
    await (database.update(database.pauses)
          ..where((tbl) => tbl.id.equals(pause.id)))
        .write(PauseMapper.toCompanion(pause));
  }

  @override
  Future<PauseModel?> findById(String id) async {
    final data = await (database.select(
      database.pauses,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();

    if (data == null) {
      return null;
    }

    return PauseMapper.fromData(data);
  }

  @override
  Future<List<PauseModel>> findBySession(String sessionId) async {
    final data = await (database.select(
      database.pauses,
    )..where((tbl) => tbl.sessionId.equals(sessionId))).get();

    return data.map(PauseMapper.fromData).toList();
  }

  @override
  Future<PauseModel?> findActive(String sessionId) async {
    final data =
        await (database.select(database.pauses)
              ..where((tbl) => tbl.sessionId.equals(sessionId))
              ..where((tbl) => tbl.endTime.isNull()))
            .getSingleOrNull();

    if (data == null) {
      return null;
    }

    return PauseMapper.fromData(data);
  }

  @override
  Future<void> deleteBySession(String sessionId) async {
    await (database.delete(
      database.pauses,
    )..where((tbl) => tbl.sessionId.equals(sessionId))).go();
  }
}
