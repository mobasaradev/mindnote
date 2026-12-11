import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/widgets/section_heading.dart';
import 'package:mindnote/features/home/domain/category_summary.dart';
import 'package:mindnote/features/home/presentation/widgets/category_card.dart';

/// "Category": heading and a two-column grid of folder cards.
class CategoriesSection extends StatelessWidget {
  const CategoriesSection({required this.categories, super.key});

  final List<CategorySummary> categories;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeading(title: 'Category'),
        const SizedBox(height: AppSpacing.s16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: AppSpacing.s20,
            mainAxisSpacing: AppSpacing.s24,
            mainAxisExtent: 142,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) =>
              CategoryCard(summary: categories[index]),
        ),
      ],
    ),
  );
}
