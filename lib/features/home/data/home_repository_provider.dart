import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/features/home/data/sample_home_repository.dart';
import 'package:mindnote/features/home/domain/home_repository.dart';

final homeRepositoryProvider = Provider<HomeRepository>(
  (ref) => const SampleHomeRepository(),
);
