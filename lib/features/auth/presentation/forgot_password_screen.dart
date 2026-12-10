import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/widgets/app_primary_button.dart';
import 'package:mindnote/core/widgets/app_text_field.dart';
import 'package:mindnote/features/auth/presentation/widgets/auth_form_page.dart';
import 'package:mindnote/features/auth/presentation/widgets/auth_header.dart';

/// Step 1 of password reset. UI only: no code is sent.
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) => AuthFormPage(
    children: [
      const AuthHeader(
        title: 'Reset Password',
        subtitle:
            'To reset your password, enter your email and we’ll send you an '
            'OTP code in the next step.',
      ),
      const AppTextField(
        label: 'Email Address',
        hint: 'Your email address',
        leadingAsset: AppAssets.mailField,
        keyboardType: TextInputType.emailAddress,
        textInputAction: TextInputAction.done,
      ),
      AppPrimaryButton(
        label: 'Continue',
        onPressed: () => context.push(AppRoutes.verifyCode),
      ),
    ],
  );
}
