import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/app.dart';
import 'package:mindnote/app/config_error_app.dart';
import 'package:mindnote/core/config/app_config.dart';
import 'package:mindnote/core/logging/app_logger.dart';
import 'package:mindnote/core/storage/secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Initializes the app in a fixed order, then runs it.
///
/// Order: bindings -> config -> logger and error hooks -> Supabase -> runApp.
/// The database and HTTP client are lazy providers and open on first use.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  final config = AppConfig.fromEnvironment();
  final logger = AppLogger();

  FlutterError.onError = (details) {
    logger.error('Flutter error', details.exception, details.stack);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    logger.error('Uncaught error', error, stack);
    return true;
  };

  if (!config.isValid) {
    runApp(ConfigErrorApp(missingKeys: config.missingKeys));
    return;
  }

  await Supabase.initialize(
    url: config.supabaseUrl,
    publishableKey: config.supabasePublishableKey,
    authOptions: const FlutterAuthClientOptions(
      localStorage: SecureSupabaseLocalStorage(appSecureStorage),
    ),
  );

  runApp(const ProviderScope(child: MindNoteApp()));
}
