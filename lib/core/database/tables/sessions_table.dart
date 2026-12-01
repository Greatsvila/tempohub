import 'package:drift/drift.dart';
import 'package:tempohub/core/database/tables/categories_table.dart';

@DataClassName('SessionData')
class Sessions extends Table {
  TextColumn get id => text()();

  TextColumn get categoryId => text().references(Categories, #id)();

  DateTimeColumn get startTime => dateTime()();

  DateTimeColumn get endTime => dateTime().nullable()();

  TextColumn get observation => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
