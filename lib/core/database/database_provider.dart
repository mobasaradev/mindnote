import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/core/database/app_database.dart';

/// Lazily opened; closed when the provider container is disposed.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});
