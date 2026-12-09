import 'package:flutter/material.dart';
import 'package:mindnote/design_system/widgets/app_loading_view.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(body: AppLoadingView());
}
