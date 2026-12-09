import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// Small key-value table for app-level metadata (for example, sync cursors
/// later). Feature tables are added by features as they are built.
@DataClassName('AppMetaEntry')
class AppMeta extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

@DriftDatabase(tables: [AppMeta])
class AppDatabase extends _$AppDatabase {
  /// On-device SQLite database.
  AppDatabase() : super(driftDatabase(name: 'mindnote'));

  /// Throwaway in-memory database for tests.
  AppDatabase.inMemory() : super(NativeDatabase.memory());

  /// Bump when tables change and add a step to [migration].
  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      // Add one `if (from < N)` step per schema version. Never edit old steps.
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
