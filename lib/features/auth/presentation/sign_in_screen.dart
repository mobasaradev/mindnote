import 'package:flutter/material.dart';
import 'package:mindnote/design_system/widgets/app_empty_view.dart';

/// Placeholder until the sign-in feature is built.
class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
    body: SafeArea(child: AppEmptyView(message: 'Sign in is coming soon.')),
  );
}
