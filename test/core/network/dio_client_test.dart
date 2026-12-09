import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/core/config/app_config.dart';
import 'package:mindnote/core/logging/app_logger.dart';
import 'package:mindnote/core/network/dio_client.dart';

void main() {
  test('createDio applies base URL, timeouts and the safe interceptor', () {
    final dio = createDio(
      config: const AppConfig(
        environment: AppEnvironment.dev,
        supabaseUrl: 'https://x.supabase.co',
        supabasePublishableKey: 'k',
        apiBaseUrl: 'https://api.example.com',
      ),
      logger: AppLogger(),
    );
    expect(dio.options.baseUrl, 'https://api.example.com');
    expect(dio.options.connectTimeout, isNotNull);
    expect(dio.interceptors.whereType<SafeLogInterceptor>(), hasLength(1));
  });
}
