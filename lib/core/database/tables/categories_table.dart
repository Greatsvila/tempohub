import 'package:drift/drift.dart';

@DataClassName('CategoryData')
class Categories extends Table {
  TextColumn get id => text()();

  TextColumn get name => text()();

  TextColumn get icon => text()();

  BoolColumn get countForWorkHours => boolean()();

  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();

  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();

  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}
