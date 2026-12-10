import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/core/result/result.dart';
import 'package:mindnote/features/home/data/home_repository_provider.dart';
import 'package:mindnote/features/home/domain/home_content.dart';

/// Loads the home content and holds task completion while the screen is open.
class HomeController extends AsyncNotifier<HomeContent> {
  @override
  Future<HomeContent> build() async {
    final result = await ref.watch(homeRepositoryProvider).load();
    return switch (result) {
      Ok(:final value) => value,
      Err(:final failure) => throw failure,
    };
  }

  /// Flips a task's done state. Not persisted yet.
  void toggleTask(String id) {
    final content = state.value;
    if (content == null) return;
    state = AsyncData(
      content.copyWith(
        tasks: [
          for (final task in content.tasks)
            if (task.id == id) task.copyWith(isDone: !task.isDone) else task,
        ],
      ),
    );
  }
}

final homeControllerProvider =
    AsyncNotifierProvider<HomeController, HomeContent>(HomeController.new);
