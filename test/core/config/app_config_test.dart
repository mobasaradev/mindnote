import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/core/config/app_config.dart';

void main() {
  test('valid config has no missing keys', () {
    const config = AppConfig(
      environment: AppEnvironment.dev,
      supabaseUrl: 'https://example.supabase.co',
      supabasePublishableKey: 'key',
    );
    expect(config.isValid, isTrue);
    expect(config.missingKeys, isEmpty);
  });

  test('reports names of missing or invalid settings', () {
    const config = AppConfig(
      environment: AppEnvironment.dev,
      supabaseUrl: 'not a url',
      supabasePublishableKey: '',
    );
    expect(config.missingKeys, ['SUPABASE_URL', 'SUPABASE_PUBLISHABLE_KEY']);
  });

  test('unknown environment falls back to dev', () {
    expect(AppEnvironment.parse('nope'), AppEnvironment.dev);
    expect(AppEnvironment.parse('prod'), AppEnvironment.prod);
  });
}
