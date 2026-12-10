import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/widgets/app_primary_button.dart';
import 'package:mindnote/core/widgets/app_text_field.dart';
import 'package:mindnote/features/auth/presentation/widgets/auth_form_page.dart';
import 'package:mindnote/features/auth/presentation/widgets/auth_header.dart';

/// Step 3 of password reset. UI only: Change Password does nothing yet.
class NewPasswordScreen extends StatelessWidget {
  const NewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) => const AuthFormPage(
    children: [
      AuthHeader(
        title: 'Create a new password',
        subtitle: 'Please enter your new password.',
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(
            label: 'Password',
            hint: 'Password',
            leadingAsset: AppAssets.lock,
            trailingAsset: AppAssets.eye,
            obscureText: true,
            textInputAction: TextInputAction.next,
          ),
          SizedBox(height: 24),
          AppTextField(
            label: 'Confirm password',
            hint: 'Confirm password',
            leadingAsset: AppAssets.lock,
            trailingAsset: AppAssets.eye,
            obscureText: true,
            textInputAction: TextInputAction.done,
          ),
        ],
      ),
      AppPrimaryButton(
        label: 'Change Password',
        leadingAsset: AppAssets.resetPassword,
        showArrow: false,
        onPressed: null,
      ),
    ],
  );
}
