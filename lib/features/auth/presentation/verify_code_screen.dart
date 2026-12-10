import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/app/router/app_routes.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_primary_button.dart';
import 'package:mindnote/features/auth/presentation/widgets/auth_form_page.dart';
import 'package:mindnote/features/auth/presentation/widgets/auth_header.dart';
import 'package:mindnote/features/auth/presentation/widgets/otp_code_field.dart';

/// Step 2 of password reset: enter the 4-digit code. UI only: nothing is
/// verified. [errorMessage] shows the "incorrect code" state.
class VerifyCodeScreen extends StatelessWidget {
  const VerifyCodeScreen({this.errorMessage, super.key});

  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AuthFormPage(
      children: [
        const AuthHeader(
          title: 'Verify Your Code',
          subtitle:
              'A verification code has been sent to pe***an@domain.com.  '
              'Enter it below to continue.',
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const OtpCodeField(),
            if (errorMessage != null) ...[
              const SizedBox(height: AppSpacing.s24),
              Text(
                errorMessage!,
                style: textTheme.bodyLarge!.copyWith(
                  color: AppColors.destructive,
                ),
              ),
            ],
          ],
        ),
        AppPrimaryButton(
          label: 'Continue',
          onPressed: () => context.push(AppRoutes.newPassword),
        ),
        Center(
          child: Text(
            'Didn’t receive the code? Wait (24s)',
            style: textTheme.bodyMedium!.copyWith(color: AppColors.neutral40),
          ),
        ),
      ],
    );
  }
}
