import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/categories_table.dart';
import 'tables/pauses_table.dart';
import 'tables/sessions_table.dart';
import 'tables/activity_policies_table.dart';
import 'tables/pause_policies_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Categories, ActivityPolicies, PausePolicies, Sessions, Pauses],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (Migrator m) async {
        await m.createAll();
      },

      onUpgrade: (Migrator m, int from, int to) async {
        if (from < 4) {
          await m.addColumn(sessions, sessions.observation);
        }
      },
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();

    final file = File(p.join(directory.path, 'tempohub.sqlite'));

    return NativeDatabase(file);
  });
}
