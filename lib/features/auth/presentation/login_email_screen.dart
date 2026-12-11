import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/widgets/app_checkbox_label.dart';
import 'package:mindnote/core/widgets/app_primary_button.dart';
import 'package:mindnote/core/widgets/app_text_field.dart';
import 'package:mindnote/features/auth/presentation/widgets/auth_footer.dart';
import 'package:mindnote/features/auth/presentation/widgets/auth_form_page.dart';
import 'package:mindnote/features/auth/presentation/widgets/auth_header.dart';

/// Email and password sign-in. UI only: Sign In does nothing yet.
class LoginEmailScreen extends StatefulWidget {
  const LoginEmailScreen({super.key});

  @override
  State<LoginEmailScreen> createState() => _LoginEmailScreenState();
}

class _LoginEmailScreenState extends State<LoginEmailScreen> {
  bool _keepSignedIn = false;

  @override
  Widget build(BuildContext context) => AuthFormPage(
    children: [
      const AuthHeader(
        title: 'Login with email',
        subtitle: 'Please enter your email address and password.',
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const AppTextField(
            label: 'Email Address',
            hint: 'Your email address',
            leadingAsset: AppAssets.mailField,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 24),
          const AppTextField(
            label: 'Password',
            hint: 'Password',
            leadingAsset: AppAssets.lock,
            trailingAsset: AppAssets.eye,
            obscureText: true,
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: AppCheckboxLabel(
                  label: 'Keep me signed in',
                  value: _keepSignedIn,
                  onChanged: (value) => setState(() => _keepSignedIn = value),
                ),
              ),
              const SizedBox(width: 12),
              InkWell(
                onTap: () => context.push(AppRoutes.forgotPassword),
                child: Text(
                  'Forgot password',
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.brand50,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      AppPrimaryButton(
        label: 'Sign In',
        leadingAsset: AppAssets.loginCircle,
        showArrow: false,
        // TODO(auth): replace with a real sign-in. Stand-in so the app can be
        // walked through while auth is UI-only.
        onPressed: () => context.go(AppRoutes.home),
      ),
      AuthFooter(
        prompt: 'Don’t have an account?',
        actionLabel: 'Sign Up',
        onAction: () => context.pushReplacement(AppRoutes.signUp),
      ),
    ],
  );
}
