import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/core/database/app_database.dart';
import 'package:mindnote/core/database/database_provider.dart';
import 'package:mindnote/core/error/error_mapper.dart';
import 'package:mindnote/core/logging/app_logger.dart';
import 'package:mindnote/core/result/result.dart';

/// Remembers whether the user has finished the welcome flow, in `app_meta`.
class OnboardingRepository {
  OnboardingRepository(this._db, this._logger);

  static const completedKey = 'onboarding_completed';

  final AppDatabase _db;
  final AppLogger _logger;

  Future<Result<bool>> isCompleted() => guard(() async {
    final row = await (_db.select(
      _db.appMeta,
    )..where((t) => t.key.equals(completedKey))).getSingleOrNull();
    return row?.value == 'true';
  }, logger: _logger);

  Future<Result<void>> markCompleted() => guard(() async {
    await _db
        .into(_db.appMeta)
        .insertOnConflictUpdate(
          AppMetaCompanion.insert(key: completedKey, value: 'true'),
        );
  }, logger: _logger);
}

final onboardingRepositoryProvider = Provider<OnboardingRepository>(
  (ref) => OnboardingRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(appLoggerProvider),
  ),
);
