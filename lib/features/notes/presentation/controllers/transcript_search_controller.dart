import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The text highlighted in the full transcript; empty means no highlight.
class TranscriptSearchController extends AutoDisposeNotifier<String> {
  @override
  String build() => '';

  void search(String query) => state = query.trim();
}

final transcriptSearchControllerProvider =
    AutoDisposeNotifierProvider<TranscriptSearchController, String>(
      TranscriptSearchController.new,
    );
