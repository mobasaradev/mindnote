enum ReaderTheme {
  light('Light'),
  sepia('Sepia');

  const ReaderTheme(this.label);

  final String label;
}

/// How the full transcript is displayed.
final class ReaderSettings {
  const ReaderSettings({this.textSize = 0.5, this.theme = ReaderTheme.light});

  /// 0 (smallest) to 1 (largest).
  final double textSize;
  final ReaderTheme theme;

  /// Body text size in logical pixels: 12 to 20, 16 in the middle.
  double get bodyFontSize => 12 + 8 * textSize;

  ReaderSettings copyWith({double? textSize, ReaderTheme? theme}) =>
      ReaderSettings(
        textSize: textSize ?? this.textSize,
        theme: theme ?? this.theme,
      );

  @override
  bool operator ==(Object other) =>
      other is ReaderSettings &&
      other.textSize == textSize &&
      other.theme == theme;

  @override
  int get hashCode => Object.hash(textSize, theme);
}
