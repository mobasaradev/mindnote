import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/core/logging/app_logger.dart';

void main() {
  test('redacts bearer tokens and credential fields', () {
    final out = AppLogger.redact(
      'Authorization: Bearer abc.def-123 access_token=xyz789 password: hunter2',
    );
    expect(out, isNot(contains('abc.def-123')));
    expect(out, isNot(contains('xyz789')));
    expect(out, isNot(contains('hunter2')));
    expect(out, contains('[REDACTED]'));
  });

  test('leaves ordinary messages unchanged', () {
    expect(AppLogger.redact('Loaded 3 items'), 'Loaded 3 items');
  });
}
