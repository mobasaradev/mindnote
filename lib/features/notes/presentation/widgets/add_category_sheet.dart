import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/app_bottom_sheet.dart';
import 'package:mindnote/core/widgets/app_primary_button.dart';
import 'package:mindnote/core/widgets/app_text_field.dart';

Future<void> showAddCategorySheet(BuildContext context) =>
    showAppBottomSheet<void>(context, builder: (_) => const AddCategorySheet());

/// Name and description for a new category. Custom categories are not built
/// yet, so the button only closes the sheet.
class AddCategorySheet extends StatefulWidget {
  const AddCategorySheet({super.key});

  @override
  State<AddCategorySheet> createState() => _AddCategorySheetState();
}

class _AddCategorySheetState extends State<AddCategorySheet> {
  final _name = TextEditingController();
  final _description = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AppSheetFrame(
    title: 'Add Category',
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          label: 'Category Name',
          hint: 'e.g. Fitness',
          controller: _name,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: AppSpacing.s24),
        AppTextField(
          label: 'Description (optional)',
          hint: 'What is this category for?',
          controller: _description,
          minLines: 4,
          maxLines: 4,
          keyboardType: TextInputType.multiline,
        ),
        const SizedBox(height: AppSpacing.s24),
        // TODO(notes): save the new category.
        AppPrimaryButton(
          label: 'Add Category',
          leadingAsset: AppAssets.tick,
          showArrow: false,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    ),
  );
}
