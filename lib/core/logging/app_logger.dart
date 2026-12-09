import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

/// Thin wrapper over [Logger].
///
/// Debug builds log everything; release builds log warnings and above.
/// Messages and errors are redacted for credentials before being printed.
/// Never log note titles or content.
class AppLogger {
  AppLogger({Logger? logger, bool isRelease = kReleaseMode})
    : _logger =
          logger ??
          Logger(
            filter: ProductionFilter(),
            level: isRelease ? Level.warning : Level.debug,
            printer: PrettyPrinter(
              methodCount: 0,
              dateTimeFormat: DateTimeFormat.onlyTime,
            ),
          );

  final Logger _logger;

  static final _sensitive = RegExp(
    r'(bearer\s+|apikey[=:]\s*|access_token[=:"\s]+|refresh_token[=:"\s]+|password[=:"\s]+)[A-Za-z0-9._\-]+',
    caseSensitive: false,
  );

  /// Replaces credential-looking values with `[REDACTED]`.
  static String redact(String input) =>
      input.replaceAllMapped(_sensitive, (m) => '${m[1]}[REDACTED]');

  void debug(String message) => _logger.d(redact(message));
  void info(String message) => _logger.i(redact(message));
  void warning(String message) => _logger.w(redact(message));

  void error(String message, [Object? error, StackTrace? stackTrace]) =>
      _logger.e(
        redact(message),
        error: error == null ? null : redact(error.toString()),
        stackTrace: stackTrace,
      );
}

final appLoggerProvider = Provider<AppLogger>((ref) => AppLogger());
