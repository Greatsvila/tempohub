import 'package:drift/drift.dart';
import 'package:tempohub/core/database/tables/pause_policies_table.dart';
import 'package:tempohub/core/database/tables/sessions_table.dart';

@DataClassName('PauseData')
class Pauses extends Table {
  TextColumn get id => text()();

  TextColumn get sessionId => text().references(Sessions, #id)();

  TextColumn get pausePolicyId => text().references(PausePolicies, #id)();

  DateTimeColumn get startTime => dateTime()();

  DateTimeColumn get endTime => dateTime().nullable()();

  BoolColumn get countAsWorkTime =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
