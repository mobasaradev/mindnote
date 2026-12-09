import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/core/error/error_mapper.dart';
import 'package:mindnote/core/error/failure.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

DioException _dio(DioExceptionType type, {int? status}) {
  final options = RequestOptions(path: '/x');
  return DioException(
    requestOptions: options,
    type: type,
    response: status == null
        ? null
        : Response<void>(requestOptions: options, statusCode: status),
  );
}

void main() {
  group('mapError', () {
    test('timeouts and connection errors are NetworkFailure', () {
      expect(
        mapError(_dio(DioExceptionType.connectionTimeout)),
        isA<NetworkFailure>(),
      );
      expect(
        mapError(_dio(DioExceptionType.connectionError)),
        isA<NetworkFailure>(),
      );
      expect(mapError(TimeoutException('t')), isA<NetworkFailure>());
    });

    test('401 and 403 are UnauthorizedFailure', () {
      expect(
        mapError(_dio(DioExceptionType.badResponse, status: 401)),
        isA<UnauthorizedFailure>(),
      );
      expect(
        mapError(_dio(DioExceptionType.badResponse, status: 403)),
        isA<UnauthorizedFailure>(),
      );
    });

    test('other bad responses are ServerFailure with status', () {
      final failure = mapError(_dio(DioExceptionType.badResponse, status: 500));
      expect(failure, isA<ServerFailure>());
      expect((failure as ServerFailure).statusCode, 500);
    });

    test('auth exceptions are UnauthorizedFailure', () {
      expect(mapError(const AuthException('bad')), isA<UnauthorizedFailure>());
    });

    test('unknown errors never leak their message', () {
      final failure = mapError(StateError('secret token abc'));
      expect(failure, isA<UnknownFailure>());
      expect(failure.message, isNot(contains('secret')));
    });
  });

  group('guard', () {
    test('returns Ok on success', () async {
      final result = await guard(() async => 1);
      expect(result, isA<Ok<int>>());
    });

    test('returns Err with mapped failure on throw', () async {
      final result = await guard<int>(() async => throw TimeoutException('t'));
      expect((result as Err<int>).failure, isA<NetworkFailure>());
    });
  });
}
