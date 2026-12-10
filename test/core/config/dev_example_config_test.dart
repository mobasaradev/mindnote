import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/core/config/app_config.dart';

void main() {
  test('env/dev.example.json passes config validation', () {
    final json =
        jsonDecode(File('env/dev.example.json').readAsStringSync())
            as Map<String, dynamic>;
    final config = AppConfig(
      environment: AppEnvironment.parse(json['ENV'] as String),
      supabaseUrl: json['SUPABASE_URL'] as String,
      supabasePublishableKey: json['SUPABASE_PUBLISHABLE_KEY'] as String,
    );
    expect(config.missingKeys, isEmpty);
  });
}
