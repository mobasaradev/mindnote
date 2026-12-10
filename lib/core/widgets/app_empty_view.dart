import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/widgets/app_message_view.dart';

class AppEmptyView extends StatelessWidget {
  const AppEmptyView({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) =>
      AppMessageView(icon: Icons.inbox_outlined, message: message);
}
