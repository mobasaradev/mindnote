import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/features/notes/domain/note_detail.dart';
import 'package:mindnote/features/notes/domain/reader_settings.dart';

void main() {
  group('Speaker.initials', () {
    test('uses the first letters of the first two words', () {
      expect(const Speaker(id: 'a', name: 'Sarah Miller').initials, 'SM');
      expect(const Speaker(id: 'a', name: 'Speaker 2').initials, 'S2');
    });

    test('handles one word, extra spaces and lowercase', () {
      expect(const Speaker(id: 'a', name: 'david').initials, 'D');
      expect(
        const Speaker(id: 'a', name: '  ana   maria  luz ').initials,
        'AM',
      );
    });
  });

  group('ReaderSettings', () {
    test('body font size runs from 12 to 20 with 16 in the middle', () {
      expect(const ReaderSettings(textSize: 0).bodyFontSize, 12);
      expect(const ReaderSettings().bodyFontSize, 16);
      expect(const ReaderSettings(textSize: 1).bodyFontSize, 20);
    });

    test('compares by value', () {
      expect(const ReaderSettings(), const ReaderSettings());
      expect(
        const ReaderSettings(),
        isNot(const ReaderSettings(theme: ReaderTheme.sepia)),
      );
    });
  });
}
