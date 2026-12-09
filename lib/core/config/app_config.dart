import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Deployment environment the app was built for.
enum AppEnvironment {
  dev,
  staging,
  prod;

  static AppEnvironment parse(String value) => AppEnvironment.values.firstWhere(
    (e) => e.name == value,
    orElse: () => AppEnvironment.dev,
  );
}

/// Build-time configuration, supplied with
/// `--dart-define-from-file=env/<name>.json`.
///
/// Only public client values belong here. The Supabase publishable (anon) key
/// is designed to be shipped in clients (Row Level Security protects data).
/// Never add a service-role key or any other server secret.
class AppConfig {
  const AppConfig({
    required this.environment,
    required this.supabaseUrl,
    required this.supabasePublishableKey,
    this.apiBaseUrl = '',
  });

  factory AppConfig.fromEnvironment() => AppConfig(
    environment: AppEnvironment.parse(const String.fromEnvironment('ENV')),
    supabaseUrl: const String.fromEnvironment('SUPABASE_URL'),
    supabasePublishableKey: const String.fromEnvironment(
      'SUPABASE_PUBLISHABLE_KEY',
    ),
    apiBaseUrl: const String.fromEnvironment('API_BASE_URL'),
  );

  final AppEnvironment environment;
  final String supabaseUrl;
  final String supabasePublishableKey;

  /// Optional base URL for non-Supabase HTTP APIs used through Dio.
  final String apiBaseUrl;

  /// Names (never values) of required settings that are missing or invalid.
  List<String> get missingKeys => [
    if (!_isHttpUrl(supabaseUrl)) 'SUPABASE_URL',
    if (supabasePublishableKey.isEmpty) 'SUPABASE_PUBLISHABLE_KEY',
  ];

  bool get isValid => missingKeys.isEmpty;

  static bool _isHttpUrl(String value) {
    final uri = Uri.tryParse(value);
    return uri != null && uri.hasAuthority && uri.scheme.startsWith('http');
  }
}

final appConfigProvider = Provider<AppConfig>(
  (ref) => AppConfig.fromEnvironment(),
);
