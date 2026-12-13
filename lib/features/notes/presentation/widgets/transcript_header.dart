import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';
import 'package:mindnote/features/notes/presentation/reader_palette.dart';

/// Reader header: close button and the transcript title.
class TranscriptHeader extends StatelessWidget {
  const TranscriptHeader({
    required this.title,
    required this.palette,
    required this.onClose,
    super.key,
  });

  final String title;
  final ReaderPalette palette;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: palette.headerBackground,
      border: Border(bottom: BorderSide(color: palette.headerBorder)),
    ),
    child: SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 48,
              child: Align(
                alignment: Alignment.centerRight,
                child: InkResponse(
                  onTap: onClose,
                  radius: 24,
                  child: SvgPicture.asset(
                    AppAssets.close,
                    width: 24,
                    height: 24,
                    semanticsLabel: 'Close transcript',
                  ),
                ),
              ),
            ),
            Semantics(
              header: true,
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                  color: palette.title,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
