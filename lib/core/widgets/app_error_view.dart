import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/widgets/app_message_view.dart';

class AppErrorView extends StatelessWidget {
  const AppErrorView({required this.message, this.onRetry, super.key});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) => AppMessageView(
    icon: Icons.error_outline,
    message: message,
    actionLabel: 'Try again',
    onAction: onRetry,
  );
}
