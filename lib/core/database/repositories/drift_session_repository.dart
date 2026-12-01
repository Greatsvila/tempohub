import 'package:drift/drift.dart';
import 'package:tempohub/core/database/app_database.dart';
import 'package:tempohub/core/database/mappers/session_mapper.dart';
import 'package:tempohub/features/sessions/models/session_model.dart';
import 'package:tempohub/features/sessions/repositories/session_repository.dart';

class DriftSessionRepository implements SessionRepository {
  final AppDatabase database;

  DriftSessionRepository(this.database);

  @override
  Future<void> save(SessionModel session) async {
    await database
        .into(database.sessions)
        .insert(SessionMapper.toCompanion(session));
  }

  @override
  Future<void> update(SessionModel session) async {
    await (database.update(database.sessions)
          ..where((tbl) => tbl.id.equals(session.id)))
        .write(SessionMapper.toCompanion(session));
  }

  @override
  Future<SessionModel?> findById(String id) async {
    final data = await (database.select(
      database.sessions,
    )..where((tbl) => tbl.id.equals(id))).getSingleOrNull();

    if (data == null) {
      return null;
    }

    return SessionMapper.fromData(data);
  }

  @override
  Future<List<SessionModel>> findFinished() async {
    final data =
        await (database.select(database.sessions)
              ..where((tbl) => tbl.endTime.isNotNull())
              ..orderBy([
                (tbl) => OrderingTerm(
                  expression: tbl.startTime,
                  mode: OrderingMode.desc,
                ),
              ]))
            .get();
    return data.map(SessionMapper.fromData).toList();
  }

  @override
  Future<SessionModel?> findActive() async {
    final data = await (database.select(
      database.sessions,
    )..where((tbl) => tbl.endTime.isNull())).getSingleOrNull();

    if (data == null) {
      return null;
    }

    return SessionMapper.fromData(data);
  }

  @override
  Future<List<SessionModel>> findAll() async {
    final data = await database.select(database.sessions).get();

    return data.map(SessionMapper.fromData).toList();
  }

  @override
  Future<List<SessionModel>> findFinishedBetween(
    DateTime start,
    DateTime end,
  ) async {
    final data =
        await (database.select(database.sessions)
              ..where(
                (tbl) =>
                    tbl.endTime.isNotNull() &
                    tbl.startTime.isBiggerOrEqualValue(start) &
                    tbl.startTime.isSmallerThanValue(end),
              )
              ..orderBy([
                (tbl) => OrderingTerm(
                  expression: tbl.startTime,
                  mode: OrderingMode.desc,
                ),
              ]))
            .get();

    return data.map(SessionMapper.fromData).toList();
  }

  @override
  Future<void> delete(String id) async {
    await (database.delete(
      database.sessions,
    )..where((tbl) => tbl.id.equals(id))).go();
  }
}
