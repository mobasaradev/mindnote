import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mindnote/core/theme/app_colors.dart';
import 'package:mindnote/core/theme/app_spacing.dart';
import 'package:mindnote/core/theme/app_text_styles.dart';
import 'package:mindnote/core/widgets/app_field_frame.dart';

/// Labeled text field from the kit: label, leading icon, optional trailing
/// icon. Masked text uses the kit's smaller dot style.
class AppTextField extends StatefulWidget {
  const AppTextField({
    required this.hint,
    this.label,
    this.controller,
    this.autofocus = false,
    this.readOnly = false,
    this.onTap,
    this.leadingAsset,
    this.trailingAsset,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.onChanged,
    this.onSubmitted,
    this.minLines,
    this.maxLines = 1,
    super.key,
  });

  /// Shown above the field; omit for label-less fields such as search.
  final String? label;
  final String hint;
  final TextEditingController? controller;
  final bool autofocus;

  /// A read-only field behaves like a button that shows its hint (see [onTap]).
  final bool readOnly;
  final VoidCallback? onTap;
  final String? leadingAsset;
  final String? trailingAsset;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  /// Set [minLines] and [maxLines] above 1 for a multi-line text area.
  final int? minLines;
  final int? maxLines;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final inputStyle = widget.obscureText
        // Masked dots use the kit's Body 2xs size.
        ? AppTextStyles.body2xs.copyWith(
            fontSize: 11,
            color: textTheme.bodyLarge!.color,
          )
        : textTheme.bodyLarge!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: textTheme.labelLarge!.copyWith(fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: AppSpacing.s8),
        ],
        Focus(
          onFocusChange: (focused) => setState(() => _focused = focused),
          child: AppFieldFrame(
            focused: _focused,
            child: Row(
              crossAxisAlignment: (widget.maxLines ?? 2) > 1
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              children: [
                if (widget.leadingAsset != null) ...[
                  SvgPicture.asset(widget.leadingAsset!, width: 24, height: 24),
                  const SizedBox(width: AppSpacing.s8),
                ],
                Expanded(
                  child: TextField(
                    controller: widget.controller,
                    autofocus: widget.autofocus,
                    readOnly: widget.readOnly,
                    onTap: widget.onTap,
                    obscureText: widget.obscureText,
                    obscuringCharacter: '●',
                    keyboardType: widget.keyboardType,
                    textInputAction: widget.textInputAction,
                    inputFormatters: widget.inputFormatters,
                    onChanged: widget.onChanged,
                    onSubmitted: widget.onSubmitted,
                    minLines: widget.minLines,
                    maxLines: widget.obscureText ? 1 : widget.maxLines,
                    style: inputStyle,
                    cursorColor: AppColors.brand50,
                    decoration: InputDecoration(
                      isCollapsed: true,
                      border: InputBorder.none,
                      hintText: widget.hint,
                      hintStyle: textTheme.bodyLarge!.copyWith(
                        color: AppColors.neutral30,
                      ),
                    ),
                  ),
                ),
                if (widget.trailingAsset != null) ...[
                  const SizedBox(width: AppSpacing.s12),
                  SvgPicture.asset(
                    widget.trailingAsset!,
                    width: 24,
                    height: 24,
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
