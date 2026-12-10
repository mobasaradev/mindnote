import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/widgets/app_field_frame.dart';

/// Row of boxes showing a numeric code, driven by one invisible text field so
/// the system keyboard, paste and backspace all work. The highlighted box is
/// the last one entered (the first when empty).
class OtpCodeField extends StatefulWidget {
  const OtpCodeField({this.length = 4, this.onChanged, super.key});

  final int length;
  final ValueChanged<String>? onChanged;

  @override
  State<OtpCodeField> createState() => _OtpCodeFieldState();
}

class _OtpCodeFieldState extends State<OtpCodeField> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller.addListener(_refresh);
    _focusNode.addListener(_refresh);
  }

  @override
  void dispose() {
    _controller.removeListener(_refresh);
    _focusNode.removeListener(_refresh);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final code = _controller.text;
    final activeIndex = code.isEmpty ? 0 : code.length - 1;
    final digitStyle = Theme.of(context).textTheme.headlineLarge!.copyWith(
      color: AppColors.neutral60,
      fontWeight: FontWeight.w500,
    );
    return Semantics(
      label: 'Verification code',
      child: Stack(
        children: [
          ExcludeSemantics(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (var i = 0; i < widget.length; i++)
                  SizedBox.square(
                    dimension: 68,
                    child: AppFieldFrame(
                      focused: _focusNode.hasFocus && i == activeIndex,
                      padding: EdgeInsets.zero,
                      child: Center(
                        child: Text(
                          i < code.length ? code[i] : '',
                          style: digitStyle,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          // Invisible input on top so taps anywhere open the keyboard.
          Positioned.fill(
            child: Opacity(
              opacity: 0,
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                autofocus: true,
                keyboardType: TextInputType.number,
                showCursor: false,
                enableInteractiveSelection: false,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(widget.length),
                ],
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  counterText: '',
                ),
                onChanged: widget.onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
