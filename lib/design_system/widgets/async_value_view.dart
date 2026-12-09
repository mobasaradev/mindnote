import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindnote/core/error/failure.dart';
import 'package:mindnote/design_system/widgets/app_empty_view.dart';
import 'package:mindnote/design_system/widgets/app_error_view.dart';
import 'package:mindnote/design_system/widgets/app_loading_view.dart';

/// Renders the loading, error, empty and success states of an [AsyncValue].
/// Screens should use this so every async screen handles all four states.
class AsyncValueView<T> extends StatelessWidget {
  const AsyncValueView({
    required this.value,
    required this.builder,
    this.isEmpty,
    this.emptyMessage = 'Nothing here yet.',
    this.onRetry,
    super.key,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) builder;

  /// Returns true when [data] should show the empty state.
  final bool Function(T data)? isEmpty;
  final String emptyMessage;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => value.when(
    loading: () => const AppLoadingView(),
    error: (error, _) => AppErrorView(
      message: error is Failure
          ? error.message
          : const UnknownFailure().message,
      onRetry: onRetry,
    ),
    data: (data) => (isEmpty?.call(data) ?? false)
        ? AppEmptyView(message: emptyMessage)
        : builder(data),
  );
}
