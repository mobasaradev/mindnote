/// A label on a search result, e.g. "Work" (highlighted) or "Draft".
final class ResultTag {
  const ResultTag(this.label, {this.highlighted = false});

  final String label;
  final bool highlighted;
}

final class SearchResult {
  const SearchResult({
    required this.id,
    required this.title,
    required this.dateLabel,
    required this.excerpt,
    this.tags = const [],
  });

  final String id;
  final String title;
  final String dateLabel;
  final String excerpt;
  final List<ResultTag> tags;
}
