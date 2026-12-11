import 'package:mindnote/features/notes/domain/note_category.dart';

enum DateFilter {
  today('Today'),
  yesterday('Yesterday'),
  last7Days('Last 7 Days'),
  custom('Custom');

  const DateFilter(this.label);
  final String label;
}

enum DurationFilter {
  short('Short (< 5m)'),
  medium('Medium (5-20m)'),
  long('Long (> 20m)');

  const DurationFilter(this.label);
  final String label;
}

/// The filters chosen in the filter sheet. Immutable; equal when the choices
/// are equal.
final class SearchFilters {
  const SearchFilters({this.date, this.categories = const {}, this.duration});

  static const none = SearchFilters();

  final DateFilter? date;
  final Set<NoteCategory> categories;
  final DurationFilter? duration;

  bool get isActive =>
      date != null || categories.isNotEmpty || duration != null;

  SearchFilters withDate(DateFilter? value) =>
      SearchFilters(date: value, categories: categories, duration: duration);

  SearchFilters withDuration(DurationFilter? value) =>
      SearchFilters(date: date, categories: categories, duration: value);

  SearchFilters toggleCategory(NoteCategory category) {
    final next = {...categories};
    if (!next.add(category)) next.remove(category);
    return SearchFilters(date: date, categories: next, duration: duration);
  }

  @override
  String toString() =>
      'SearchFilters(date: $date, categories: $categories, duration: $duration)';

  @override
  bool operator ==(Object other) =>
      other is SearchFilters &&
      other.date == date &&
      other.duration == duration &&
      other.categories.length == categories.length &&
      other.categories.containsAll(categories);

  @override
  int get hashCode =>
      Object.hash(date, duration, Object.hashAllUnordered(categories));
}
