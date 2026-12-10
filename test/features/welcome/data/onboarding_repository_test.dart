import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/core/database/app_database.dart';
import 'package:mindnote/core/logging/app_logger.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/welcome/data/onboarding_repository.dart';

void main() {
  late AppDatabase db;
  late OnboardingRepository repository;

  setUp(() {
    db = AppDatabase.inMemory();
    repository = OnboardingRepository(db, AppLogger());
  });
  tearDown(() => db.close());

  Future<bool> completed() async =>
      ((await repository.isCompleted()) as Ok<bool>).value;

  test('is not completed on a fresh database', () async {
    expect(await completed(), isFalse);
  });

  test('markCompleted persists and is idempotent', () async {
    expect(await repository.markCompleted(), isA<Ok<void>>());
    expect(await repository.markCompleted(), isA<Ok<void>>());
    expect(await completed(), isTrue);
  });
}
