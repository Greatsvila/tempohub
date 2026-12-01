import 'package:drift/drift.dart';
import 'package:tempohub/core/database/tables/categories_table.dart';

class ActivityPolicies extends Table {
  TextColumn get id => text()();

  TextColumn get categoryId => text().references(Categories, #id).unique()();

  IntColumn get targetSessionDuration =>
      integer().withDefault(const Constant(0))();

  IntColumn get targetDailyDuration =>
      integer().withDefault(const Constant(0))();

  BoolColumn get allowOvertime =>
      boolean().withDefault(const Constant(false))();

  BoolColumn get autoClosePause =>
      boolean().withDefault(const Constant(true))();

  BoolColumn get notificationsEnabled =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
