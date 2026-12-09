import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/core/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase.inMemory());
  tearDown(() => db.close());

  test('opens and round-trips an app_meta row', () async {
    await db
        .into(db.appMeta)
        .insert(AppMetaCompanion.insert(key: 'k', value: 'v'));
    final rows = await db.select(db.appMeta).get();
    expect(rows.single.value, 'v');
  });

  test('primary key upsert replaces the value', () async {
    await db
        .into(db.appMeta)
        .insertOnConflictUpdate(AppMetaCompanion.insert(key: 'k', value: '1'));
    await db
        .into(db.appMeta)
        .insertOnConflictUpdate(AppMetaCompanion.insert(key: 'k', value: '2'));
    final rows = await db.select(db.appMeta).get();
    expect(rows, hasLength(1));
    expect(rows.single.value, '2');
  });
}
