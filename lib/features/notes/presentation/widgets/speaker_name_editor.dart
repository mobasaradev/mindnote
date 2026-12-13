import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/constants/app_assets.dart';

/// Small bubble above a speaker to rename them: text field and a green tick.
class SpeakerNameEditor extends StatefulWidget {
  const SpeakerNameEditor({
    required this.initialName,
    required this.onSubmitted,
    super.key,
  });

  final String initialName;
  final ValueChanged<String> onSubmitted;

  @override
  State<SpeakerNameEditor> createState() => _SpeakerNameEditorState();
}

class _SpeakerNameEditorState extends State<SpeakerNameEditor> {
  late final _controller = TextEditingController(text: widget.initialName);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 128,
    height: 46,
    child: Stack(
      children: [
        Positioned.fill(child: SvgPicture.asset(AppAssets.namePopoverBg)),
        Positioned(
          left: 15,
          top: 2,
          width: 76,
          height: 40,
          child: Center(
            child: TextField(
              controller: _controller,
              autofocus: true,
              onSubmitted: widget.onSubmitted,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w500),
              decoration: const InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
              ),
            ),
          ),
        ),
        Positioned(
          left: 93,
          top: 10,
          child: InkResponse(
            onTap: () => widget.onSubmitted(_controller.text),
            radius: 16,
            child: SvgPicture.asset(
              AppAssets.tickSuccess,
              width: 24,
              height: 24,
              semanticsLabel: 'Save name',
            ),
          ),
        ),
      ],
    ),
  );
}
