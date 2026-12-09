import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/core/error/failure.dart';
import 'package:mindnote/core/result/result.dart';

void main() {
  test('fold returns the success branch for Ok', () {
    const Result<int> result = Ok(2);
    expect(result.fold((_) => -1, (v) => v * 2), 4);
  });

  test('fold returns the failure branch for Err', () {
    const Result<int> result = Err(NetworkFailure());
    expect(
      result.fold((f) => f.message, (_) => ''),
      const NetworkFailure().message,
    );
  });
}
