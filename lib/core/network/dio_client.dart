import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/core/config/app_config.dart';
import 'package:mindnote/core/logging/app_logger.dart';

/// Logs method, path and status only. Headers and bodies are never logged
/// because they can contain tokens and private note content.
class SafeLogInterceptor extends Interceptor {
  SafeLogInterceptor(this._logger);

  final AppLogger _logger;

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    _logger.debug(
      '${response.requestOptions.method} ${response.requestOptions.uri.path} '
      '-> ${response.statusCode}',
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _logger.warning(
      '${err.requestOptions.method} ${err.requestOptions.uri.path} '
      'failed: ${err.type.name} ${err.response?.statusCode ?? ''}',
    );
    handler.next(err);
  }
}

Dio createDio({required AppConfig config, required AppLogger logger}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: config.apiBaseUrl,
      connectTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      headers: const {'Accept': 'application/json'},
    ),
  );
  dio.interceptors.add(SafeLogInterceptor(logger));
  return dio;
}

final dioProvider = Provider<Dio>((ref) {
  final dio = createDio(
    config: ref.watch(appConfigProvider),
    logger: ref.watch(appLoggerProvider),
  );
  ref.onDispose(dio.close);
  return dio;
});
