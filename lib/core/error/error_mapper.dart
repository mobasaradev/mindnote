import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show DriftWrappedException;
import 'package:mindnote/core/error/failure.dart';
import 'package:mindnote/core/logging/app_logger.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Converts any thrown object into a safe, user-presentable [Failure].
Failure mapError(Object error) {
  switch (error) {
    case Failure():
      return error;
    case DioException():
      return _mapDio(error);
    case AuthException():
      return const UnauthorizedFailure();
    case PostgrestException():
      return ServerFailure(
        'The server had a problem. Try again shortly.',
        int.tryParse(error.code ?? ''),
      );
    case DriftWrappedException():
      return const DatabaseFailure();
    case SocketException() || TimeoutException():
      return const NetworkFailure();
    default:
      return const UnknownFailure();
  }
}

Failure _mapDio(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout ||
        DioExceptionType.connectionError:
      return const NetworkFailure();
    case DioExceptionType.badResponse:
      final status = error.response?.statusCode;
      if (status == 401 || status == 403) return const UnauthorizedFailure();
      return ServerFailure(
        'The server had a problem. Try again shortly.',
        status,
      );
    default:
      return const UnknownFailure();
  }
}

/// Runs [action], returning [Ok] or an [Err] with the mapped [Failure].
///
/// The raw error and stack trace are logged (redacted); only the safe
/// [Failure] reaches callers.
Future<Result<T>> guard<T>(
  Future<T> Function() action, {
  AppLogger? logger,
}) async {
  try {
    return Ok(await action());
  } on Object catch (error, stackTrace) {
    logger?.error('Operation failed', error, stackTrace);
    return Err(mapError(error));
  }
}
