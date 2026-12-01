import 'package:drift/drift.dart';
import 'package:tempohub/core/database/tables/categories_table.dart';

class PausePolicies extends Table {
  TextColumn get id => text()();

  TextColumn get categoryId => text().references(Categories, #id)();

  TextColumn get name => text()();

  IntColumn get maxDuration => integer().withDefault(const Constant(0))();

  IntColumn get warningBeforeEnd => integer().withDefault(const Constant(0))();

  IntColumn get warningAfterExceeded =>
      integer().withDefault(const Constant(0))();

  BoolColumn get autoClose => boolean().withDefault(const Constant(false))();

  BoolColumn get countAsWorkTime =>
      boolean().withDefault(const Constant(true))();

  BoolColumn get isEnabled => boolean().withDefault(const Constant(true))();

  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  TextColumn get icon => text().nullable()();

  IntColumn get color => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};

  @override
  List<Set<Column>> get uniqueKeys => [
    {categoryId, name},
  ];
}
