import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/features/search/data/sample_search_repository.dart';
import 'package:mindnote/features/search/domain/search_repository.dart';

final searchRepositoryProvider = Provider<SearchRepository>(
  (ref) => const SampleSearchRepository(),
);
