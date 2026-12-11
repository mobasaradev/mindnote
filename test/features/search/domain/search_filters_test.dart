import 'package:flutter_test/flutter_test.dart';
import 'package:mindnote/features/notes/domain/note_category.dart';
import 'package:mindnote/features/search/domain/search_filters.dart';

void main() {
  test('none is inactive; any choice makes it active', () {
    expect(SearchFilters.none.isActive, isFalse);
    expect(SearchFilters.none.withDate(DateFilter.today).isActive, isTrue);
    expect(
      SearchFilters.none.withDuration(DurationFilter.long).isActive,
      isTrue,
    );
    expect(
      SearchFilters.none.toggleCategory(NoteCategory.work).isActive,
      isTrue,
    );
  });

  test('toggleCategory adds, then removes', () {
    final added = SearchFilters.none.toggleCategory(NoteCategory.work);
    expect(added.categories, {NoteCategory.work});
    expect(added.toggleCategory(NoteCategory.work).categories, isEmpty);
  });

  test('withDate and withDuration keep the other choices', () {
    final filters = SearchFilters.none
        .toggleCategory(NoteCategory.ideas)
        .withDate(DateFilter.yesterday)
        .withDuration(DurationFilter.short);
    expect(filters.categories, {NoteCategory.ideas});
    expect(filters.date, DateFilter.yesterday);
    expect(filters.duration, DurationFilter.short);
    expect(filters.withDate(null).duration, DurationFilter.short);
  });

  test('equal when the choices are equal, regardless of order', () {
    final a = SearchFilters.none
        .toggleCategory(NoteCategory.work)
        .toggleCategory(NoteCategory.ideas);
    final b = SearchFilters.none
        .toggleCategory(NoteCategory.ideas)
        .toggleCategory(NoteCategory.work);
    expect(a, b);
    expect(a.hashCode, b.hashCode);
    expect(a, isNot(b.withDate(DateFilter.today)));
  });
}
