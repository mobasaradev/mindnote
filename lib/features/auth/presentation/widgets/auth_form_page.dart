import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_top_nav.dart';

/// Shared layout of the auth form screens: back arrow, then scrollable
/// content on the screen background with 32px between sections.
class AuthFormPage extends StatelessWidget {
  const AuthFormPage({required this.children, super.key});

  final List<Widget> children;

  void _back(BuildContext context) =>
      context.canPop() ? context.pop() : context.go(AppRoutes.login);

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Column(
        children: [
          AppTopNav(onBack: () => _back(context)),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenPadding,
                vertical: AppSpacing.s16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < children.length; i++) ...[
                    if (i > 0) const SizedBox(height: AppSpacing.s32),
                    children[i],
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
